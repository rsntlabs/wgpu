use super::helpers::validate;
use naga::front::cuda::{parse_str, Options};

fn reject(source: &str) -> naga::front::cuda::ParseError {
    let error = parse_str(source, &Options::default()).unwrap_err();
    let range = error.span.to_range().unwrap();
    assert!(
        !range.is_empty() && source.get(range).is_some(),
        "{source}: {error}"
    );
    error
}

#[test]
fn cuda_kernel_dependent_row_bounds_merge_grouped_raw_and_renamed_prototypes() {
    let (module, _) = validate(
        r#"
        template<int Width> __global__ void bound_rows(const int input[][Width],int output[][2]);
        template<int Count> __global__ void bound_rows(const int(*input)[Count],int(*output)[2]){unsigned lane=threadIdx.x;output[lane][0]=input[lane][Count-1];output[lane][1]=input[lane][0];}
        template __global__ void bound_rows<3>(const int(*)[3],int(*)[2]);
        template __global__ void bound_rows<4>(const int[][4],int[][2]);
    "#,
    );
    assert_eq!(
        module
            .entry_points
            .iter()
            .map(|entry| entry.name.as_str())
            .collect::<Vec<_>>(),
        ["bound_rows<3>", "bound_rows<4>"]
    );
    let mut strides = module
        .global_variables
        .iter()
        .filter_map(|(_, g)| {
            if g.binding
                != Some(naga::ResourceBinding {
                    group: 0,
                    binding: 0,
                })
            {
                return None;
            }
            assert_eq!(
                g.space,
                naga::AddressSpace::Storage {
                    access: naga::StorageAccess::LOAD
                }
            );
            let naga::TypeInner::Array {
                stride,
                size: naga::ArraySize::Dynamic,
                ..
            } = module.types[g.ty].inner
            else {
                panic!("expected row storage");
            };
            Some(stride)
        })
        .collect::<Vec<_>>();
    strides.sort_unstable();
    strides.dedup();
    assert_eq!(strides, [12, 16]);
}

#[test]
fn cuda_kernel_dependent_row_bounds_keep_type_defaults_and_parameter_index_identity() {
    let (module, _) = validate(
        r#"
        template<class T=int,int Width=3> __global__ void typed_rows(const T(*input)[Width],T(*output)[2]);
        template<class U,int Count> __global__ void typed_rows(const U input[][Count],U output[][2]){output[threadIdx.x][0]=input[threadIdx.x][Count-1];}
        template __global__ void typed_rows<>(const int[][3],int[][2]);
        template __global__ void typed_rows<float,4>(const float(*)[4],float(*)[2]);
    "#,
    );
    assert_eq!(
        module
            .entry_points
            .iter()
            .map(|entry| entry.name.as_str())
            .collect::<Vec<_>>(),
        ["typed_rows<int,3>", "typed_rows<float,4>"]
    );
    validate(
        r#"
        constexpr int Width=3;
        template<int Width=Width> __global__ void defaults(int(*rows)[Width]){rows[0][Width-1]=7;}
        template __global__ void defaults<>(int(*)[3]);
    "#,
    );
}

#[test]
fn cuda_kernel_dependent_row_bounds_preserve_object_const_and_explicit_alias_signature() {
    validate(
        r#"
        using Row=int[3];
        template<int Width> __global__ void fixed(int(*rows)[Width]);
        template<int Count> __global__ void fixed(int(*const rows)[Count]){rows[0][Count-1]=11;}
        template __global__ void fixed<3>(Row*);
        template<int Width> __global__ void layered(Row rows[][Width]);
        template<int Count> __global__ void layered(Row(*rows)[Count]){rows[0][Count-1][2]=11;}
        template __global__ void layered<2>(int(*)[2][3]);
    "#,
    );
    reject("template<int Width> __global__ void fixed(int(*const rows)[Width]){rows=nullptr;}template __global__ void fixed<3>(int(*)[3]);");
    reject("template<int Width> __global__ void read(const int(*rows)[Width]){rows[0][0]=1;}template __global__ void read<3>(const int(*)[3]);");
    reject("using Pointer=int*;template<class T,int N> __global__ void f(T(*rows)[N]){}template __global__ void f<Pointer,3>(int(*)[3]);");
    reject("using Null=decltype(nullptr);template<class T,int N> __global__ void f(T rows[][N]){}template __global__ void f<Null,3>(int[][3]);");
}

#[test]
fn cuda_kernel_dependent_row_bounds_reject_invalid_explicit_extents_cv_and_duplicate_keys() {
    let incompatible = "incompatible explicit kernel instantiation signature or arguments";
    let invalid_extent = "array extent must be a positive integral constant expression";
    let duplicate = "duplicate explicit kernel instantiation";
    for (source, expected) in [
        ("template<int N> __global__ void f(int(*rows)[N]){}template __global__ void f<3>(int(*)[4]);", incompatible),
        ("template<int N> __global__ void f(const int(*rows)[N]){}template __global__ void f<3>(int(*)[3]);", incompatible),
        ("template<int N> __global__ void f(int(*rows)[N]){}template __global__ void f<0>(int(*)[3]);", invalid_extent),
        ("template<int N> __global__ void f(int(*rows)[N]){}template __global__ void f<-1>(int(*)[3]);", invalid_extent),
        ("template<unsigned long N> __global__ void f(int(*rows)[N]){}template __global__ void f<4294967296UL>(int(*)[3]);", invalid_extent),
        ("template<unsigned N> __global__ void f(int(*rows)[N]){}template __global__ void f<2147483647u>(int(*)[3]);", "array exceeds Naga's type size limit"),
        ("template<int N=3> __global__ void f(int(*rows)[N]){}template __global__ void f<>(int(*)[3]);template __global__ void f<3>(int[][3]);", duplicate),
        ("template<class T=int,int N=3> __global__ void f(T(*rows)[N]){}template __global__ void f<>(int(*)[3]);template __global__ void f<int,3>(int[][3]);", duplicate),
    ] {
        assert_eq!(reject(source).message, expected, "{source}");
    }
}

#[test]
fn cuda_kernel_dependent_row_bounds_reject_dependent_expressions_and_multiple_retained_bounds() {
    for source in [
        "template<int N> __device__ int f(int(*rows)[N+1]){return N;}__global__ void kernel(){}",
        "template<class T,int N> __device__ int f(T rows[][N+1]){return N;}__global__ void kernel(){}",
        "template<int N> __global__ void f(int(*rows)[N+1]){}__global__ void kernel(){}",
        "template<int N> __global__ void f(int(*rows)[(N)]){}__global__ void kernel(){}",
        "template<int N,int M> __global__ void f(int(*rows)[N][M]){}__global__ void kernel(){}",
        "template<int N> __global__ void f(int(*rows)[false?N:3]){}__global__ void kernel(){}",
        "template<int N> __global__ void f(int count,int(*rows)[count]){}__global__ void kernel(){}",
    ] {reject(source);}
}
