use super::helpers::validate;
use naga::front::cuda::{parse_str, Options};

fn reject(source: &str) {
    let error = parse_str(source, &Options::default()).unwrap_err();
    let range = error.span.to_range().unwrap();
    assert!(
        !range.is_empty() && source.get(range).is_some(),
        "{source}: {error}"
    );
}

#[test]
fn cuda_grouped_template_row_parameters_merge_raw_alias_and_grouped_signatures() {
    validate(
        r#"
        using Row=int[3];
        template<int Bias> __device__ int read(const int(*)[3]);
        template<int Offset> __device__ int read(const Row*values);
        template<int Shift> __device__ int read(const int values[999][3]);
        template<int N> __device__ int read(const int(*rows)[3]){return rows[0][2]+N;}
        template<int N> __device__ int size(const int(*rows)[3], int bytes=sizeof(*rows)){return bytes+N;}
        __global__ void kernel(int*out){int rows[2][3]={{3,5,7},{11,13,17}};out[0]=read<7>(rows);out[1]=size<1>(rows);}
    "#,
    );
}

#[test]
fn cuda_grouped_template_row_parameters_keep_object_const_and_pointee_const_distinct() {
    validate(
        r#"
        template<int N> __device__ int retarget(int(*rows)[3]){rows=rows+1;rows[0][2]=N;return rows[0][0];}
        template<int N> __device__ int fixed(int(*rows)[3]);
        template<int N> __device__ int fixed(int(*const rows)[3]){rows[0][1]=N;return rows[0][1];}
        template<int N> __device__ int read(const int(*rows)[3]){return rows[0][2]+N;}
        template<int N> __device__ int shape(int(*rows)[3]){return 3;}
        template<int N> __device__ int shape(int(*rows)[4]){return 4;}
        __global__ void kernel(int*out){int rows[2][3]={{3,5,7},{11,13,17}};int other[2][4]{};int(*pointer)[3]=rows;out[0]=retarget<19>(pointer);out[1]=pointer[0][2];out[2]=rows[1][2];out[3]=fixed<23>(pointer);out[4]=read<29>(pointer);out[5]=shape<0>(rows);out[6]=shape<0>(other);}
    "#,
    );
}

#[test]
fn cuda_grouped_template_row_parameters_preserve_rank_aliases_and_argument_capture() {
    validate(
        r#"
        using Row=int[3];constexpr unsigned Width=3u;
        template<int N> __device__ int rank(const Row(*planes)[2]){return planes[1][1][2]+N;}
        template<int N> __device__ int direct(const int(*planes)[2][3]){return planes[1][1][2]+N;}
        template<int N> __device__ int read(const int(*rows)[Width],unsigned&counter){++counter;return rows[0][2]+N;}
        __global__ void kernel(int*out){int planes[2][2][3]{};planes[1][1][2]=31;out[0]=rank<7>(planes);out[1]=direct<7>(planes);int rows[3][3]={{3,5,7},{11,13,17},{19,23,29}};unsigned cursor=1u,counter=0u;{constexpr unsigned Width=4u;out[2]=read<3>(rows+cursor++,counter);}out[3]=int(cursor);out[4]=int(counter);}
    "#,
    );
}

#[test]
fn cuda_grouped_template_row_parameters_keep_kernel_row_abi_and_canonical_instantiation() {
    let (module, _) = validate(
        r#"
        using Row=int[3];using Pair=int[2];
        template<int Bias> __global__ void tile(const int(*input)[3],int(*output)[2]){unsigned lane=threadIdx.x;output[lane][0]=input[lane][2]+Bias;output[lane][1]=input[lane][0];}
        template __global__ void tile<7>(const int[][3],int[][2]);
        template __global__ void tile<11>(const Row*,Pair*);
    "#,
    );
    assert_eq!(
        module
            .entry_points
            .iter()
            .map(|entry| entry.name.as_str())
            .collect::<Vec<_>>(),
        ["tile<7>", "tile<11>"]
    );
    for (binding, count, access) in [
        (0, 3, naga::StorageAccess::LOAD),
        (1, 2, naga::StorageAccess::LOAD | naga::StorageAccess::STORE),
    ] {
        let (_, global) = module
            .global_variables
            .iter()
            .find(|(_, g)| g.binding == Some(naga::ResourceBinding { group: 0, binding }))
            .unwrap();
        assert_eq!(global.space, naga::AddressSpace::Storage { access });
        let naga::TypeInner::Array {
            base: row,
            stride,
            size: naga::ArraySize::Dynamic,
        } = module.types[global.ty].inner
        else {
            panic!("expected dynamic row storage");
        };
        assert_eq!(stride, count * 4);
        let naga::TypeInner::Array {
            stride: 4,
            size: naga::ArraySize::Constant(actual),
            ..
        } = module.types[row].inner
        else {
            panic!("expected fixed row");
        };
        assert_eq!(actual.get(), count);
    }
    reject("using Row=int[3];template<int N> __global__ void tile(int(*rows)[3]){}template __global__ void tile<7>(int[][3]);template __global__ void tile<7>(Row*);");
}

#[test]
fn cuda_grouped_template_row_parameters_keep_dependent_inner_and_declarator_exclusions() {
    for source in [
        "template<class T,int N,int M> __device__ int f(T(*rows)[N][M+0]){return 1;}__global__ void kernel(){}",
        "template<int N> __device__ int f(int(*rows)[N+1]){return 1;}__global__ void kernel(){}",
        "template<int N> __global__ void f(int(*rows)[N+1]){}",
        "template<class T> __device__ int f(int(*rows)[sizeof(T)]){return 1;}__global__ void kernel(){}",
        "template<int N> __device__ int f(int(*rows)[false?N:3]){return 1;}__global__ void kernel(){}",
        "template<int N> __device__ int f(int(*const rows)[3]){rows=nullptr;return N;}__global__ void kernel(){int rows[2][3]{};f<1>(rows);}",
        "template<int N> __device__ int f(const int(*rows)[3]){rows[0][0]=N;return 1;}__global__ void kernel(){int rows[2][3]{};f<1>(rows);}",
        "template<int N> __device__ int f(int(*rows)[3]){return N;}__global__ void kernel(){int rows[2][4]{};f<1>(rows);}",
        "template<int N> __device__ int f(int(**rows)[3]){return N;}__global__ void kernel(){}",
        "template<int N> __device__ int f(int(*rows)[3]=nullptr){return N;}__global__ void kernel(){}",
        "template<int N> __device__ int f(int(*rows)[]){return N;}__global__ void kernel(){}",
    ] {reject(source);}
}
