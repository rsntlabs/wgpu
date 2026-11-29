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
fn cuda_grouped_row_parameters_merge_unnamed_alias_and_adjusted_prototypes() {
    validate(
        r#"
        constexpr int width=3;
        using Row=int[3];
        __device__ int read(const int(*const)[3]);
        __device__ int read(const Row*renamed);
        __device__ int read(const int rows[999][3]);
        __device__ int read(const int(*width)[width]){return width[0][0]+width[1][2];}
        template<int Bias> __device__ int wrapper(const Row*rows){return read(rows)+Bias;}
        __global__ void kernel(int*out){int values[2][3]={{3,5,7},{11,13,17}};out[0]=read(values);out[1]=wrapper<7>(values);}
    "#,
    );
    let (module, _) = validate(
        r#"
        template<int Bias> __global__ void raw(const int input[][3],int output[][2]){output[0][0]=input[0][2]+Bias;}
        template __global__ void raw<7>(const int(*)[3],int(*)[2]);
    "#,
    );
    assert_eq!(module.entry_points.len(), 1);
    assert_eq!(module.entry_points[0].name, "raw<7>");
}

#[test]
fn cuda_grouped_row_parameters_keep_const_object_rank_order_and_local_retarget() {
    validate(
        r#"
        using Row=int[3];
        __device__ void change(int(*rows)[3]){rows=rows+1;rows[0][2]=19;}
        __device__ int frozen(int(*const rows)[3]){rows[0][1]=23;return rows[0][1];}
        __device__ int cube(const int(*planes)[2][3]){return planes[1][1][2];}
        __device__ int alias(const Row(*planes)[2]){return planes[1][1][2];}
        __global__ void kernel(int*out){int values[2][3]={{3,5,7},{11,13,17}};Row*row=values;change(row);out[0]=row[0][2];out[1]=values[1][2];out[2]=frozen(row);int planes[2][2][3]{};planes[1][1][2]=29;out[3]=cube(planes);out[4]=alias(planes);}
    "#,
    );
}

#[test]
fn cuda_grouped_row_parameters_capture_argument_effects_once_and_preserve_source_elements() {
    validate(
        r#"
        using Null=decltype(nullptr);
        struct Item{int value;};
        __device__ int read(Null erased,const int(*rows)[3],unsigned&counter){++counter;return rows[0][2];}
        __device__ int item(Item(*rows)[3]){rows[0][1].value=31;return rows[0][1].value;}
        __device__ int vector(int3(*rows)[2]){rows[0][1].z=37;return rows[0][1].z;}
        __global__ void kernel(int*out){int values[3][3]={{3,5,7},{11,13,17},{19,23,29}};unsigned cursor=1u,counter=0u;out[0]=read(nullptr,values+cursor++,counter);out[1]=int(cursor);out[2]=int(counter);Item items[2][3]{};out[3]=item(items);int3 triples[2][2]{};out[4]=vector(triples);}
    "#,
    );
}

#[test]
fn cuda_grouped_row_parameters_expose_readonly_and_writable_kernel_row_abi() {
    let (module, _) = validate(
        r#"
        __global__ void grouped_row_parameters_runtime(const int(*input)[3],int(*output)[2]) {
            unsigned lane=threadIdx.x;output[lane][0]=input[lane][2];output[lane][1]=input[lane][0];
        }
    "#,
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
            base: element,
            stride: 4,
            size: naga::ArraySize::Constant(actual),
        } = module.types[row].inner
        else {
            panic!("expected retained fixed row");
        };
        assert_eq!(actual.get(), count);
        assert_eq!(
            module.types[element].inner,
            naga::TypeInner::Scalar(naga::Scalar::I32)
        );
    }
}

#[test]
fn cuda_grouped_row_parameters_keep_extent_cv_and_unsupported_declarator_boundaries() {
    for source in [
        "__device__ int f(int(*rows)[3]){return 1;}__global__ void kernel(){int rows[2][4]{};f(rows);}",
        "__device__ int f(int(*rows)[3]){return 1;}__global__ void kernel(){const int rows[2][3]{};f(rows);}",
        "__device__ void f(int(*const rows)[3]){rows=nullptr;}__global__ void kernel(){}",
        "__device__ void f(int(*volatile rows)[3]){}__global__ void kernel(){}",
        "__device__ void f(int(*rows)[3]=nullptr);__global__ void kernel(){}",
        "__global__ void kernel(const int(*input)[3]){input[0][0]=1;}",
        "__global__ void kernel(int(*)[3]){}",
        "__device__ void f(int(*rows)[]){}__global__ void kernel(){}",
        "__device__ void f(int(*rows)[0]){}__global__ void kernel(){}",
        "__device__ void f(int count,int(*rows)[count]){}__global__ void kernel(){}",
        "__device__ void f(int(**rows)[3]){}__global__ void kernel(){}",
        "__device__ void f(int(&rows)[3]){}__global__ void kernel(){}",
        "__device__ void f(int(*rows)(int)){}__global__ void kernel(){}",
        "__device__ void f(int((*rows))[3]){}__global__ void kernel(){}",
        "template<class T> __device__ int f(T(*rows)[3]){return 1;}__global__ void kernel(){}",
        "template<int N> __device__ int f(int(*rows)[3]){return N;}__global__ void kernel(){}",
        "template<int N> __global__ void f(int(*rows)[3]){}",
    ] {reject(source);}
}
