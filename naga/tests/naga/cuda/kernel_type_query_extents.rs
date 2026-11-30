use naga::front::cuda::{parse_str, Options};

use super::helpers::validate;

fn reject(source: &str, expected: Option<&str>) {
    let error = parse_str(source, &Options::default()).unwrap_err();
    let range = error.span.to_range().unwrap();
    assert!(!range.is_empty() && source.get(range).is_some(), "{error}");
    if let Some(expected) = expected {
        assert_eq!(error.message, expected, "{source}");
    }
}

#[test]
fn cuda_kernel_type_query_extents_merge_type_only_templates_and_concrete_row_aliases() {
    let (module, _) = validate(
        r#"
        using Measure=int;
        using Tail=const int[3];
        struct Triple{int x;unsigned y;float z;};
        template<class Measure=int>
        __global__ void read(Tail (*rows)[sizeof(Measure)][alignof(Measure)],int*out);
        #define SHAPE(T) [sizeof(T)][alignof(T)][3]
        template<class U>
        __global__ void read(const int rows[] SHAPE(U),int*out){
            constexpr unsigned outer=sizeof(U)-1;
            constexpr unsigned inner=alignof(U)-1;
            out[0]=rows[0][outer][inner][2];
        }
        #undef SHAPE
        template __global__ void read<>(const int (*)[4][4][3],int*);
        template __global__ void read<Triple>(const int[][12][4][3],int*);
        "#,
    );
    let mut strides = module
        .global_variables
        .iter()
        .filter_map(|(_, global)| {
            if global.binding.as_ref()?.binding != 0 {
                return None;
            }
            assert_eq!(
                global.space,
                naga::AddressSpace::Storage {
                    access: naga::StorageAccess::LOAD,
                }
            );
            let naga::TypeInner::Array {
                size: naga::ArraySize::Dynamic,
                stride,
                ..
            } = module.types[global.ty].inner
            else {
                panic!("expected row storage");
            };
            Some(stride)
        })
        .collect::<Vec<_>>();
    strides.sort_unstable();
    assert_eq!(strides, [192, 576]);
}

#[test]
fn cuda_kernel_type_query_extents_merge_visible_scalar_aliases_in_mixed_shapes() {
    validate(
        r#"
        using Unit=const float;
        using Pitch=unsigned;
        template<class T=float,int N=2>
        __global__ void read(const T (*rows)[N+sizeof(Unit)][alignof(Pitch)+N][2],T*out);
        template<class U,int Width>
        __global__ void read(const U rows[][Width+sizeof(const float)][alignof(unsigned int)+Width][2],U*out){
            out[0]=rows[0][Width+3][Width+3][1];
        }
        template __global__ void read<>(const float (*)[6][6][2],float*);
        template __global__ void read<int,1>(const int[][5][5][2],int*);
        template<class T>
        __global__ void type_only(const T (*rows)[sizeof(T)],T*out){out[0]=rows[0][0];}
        template __global__ void type_only<int>(const int(*)[4],int*);
        template<class T> __global__ void pointer_layout(int(*rows)[sizeof(T*)][alignof(T*)]){}
        template __global__ void pointer_layout<int>(int(*)[8][8]);
        "#,
    );
}

#[test]
fn cuda_kernel_type_query_extents_distinguish_operators_source_types_and_literals() {
    let aliases = "using Word=int;using Frozen=const int;using Long=long;using LongLong=long long;";
    for (first, second) in [
        ("sizeof(T)", "alignof(U)"),
        ("sizeof(Word)+N", "sizeof(float)+M"),
        ("sizeof(Word)+N", "sizeof(Frozen)+M"),
        ("sizeof(Long)+N", "sizeof(LongLong)+M"),
        ("sizeof(Word)+N", "4UL+M"),
        ("alignof(T)+N", "4UL+M"),
    ] {
        let grouped = format!("template<class T,int N> __global__ void read(int(*rows)[{first}]);");
        let adjusted =
            format!("template<class U,int M> __global__ void read(int rows[][{second}]);");
        for declarations in [
            format!("{grouped}{adjusted}"),
            format!("{adjusted}{grouped}"),
        ] {
            reject(
                &format!("{aliases}{declarations}__global__ void kernel(){{}}"),
                Some("kernel template overloading is unsupported"),
            );
        }
    }
}

#[test]
fn cuda_kernel_type_query_extents_match_explicit_shapes_and_const() {
    let prefix = "struct Triple{int a,b,c;};template<class T=Triple> __global__ void read(const int(*rows)[sizeof(T)][alignof(T)]){}";
    validate(&format!(
        "{prefix}template __global__ void read<>(const int(*)[12][4]);template __global__ void read<int>(const int[][4][4]);"
    ));
    for selector in [
        "read<>(const int(*)[4][4]);",
        "read<>(const int[][12][12]);",
        "read<Triple>(int(*)[12][4]);",
        "read<int>(const int(*)[12][4]);",
    ] {
        reject(
            &format!("{prefix}template __global__ void {selector}"),
            Some("incompatible explicit kernel instantiation signature or arguments"),
        );
    }
}

#[test]
fn cuda_kernel_type_query_extents_check_replayed_extent_and_byte_limits() {
    for extent in ["sizeof(T)-alignof(T)", "sizeof(T)*1073741824UL"] {
        reject(
            &format!("template<class T> __global__ void read(int(*rows)[{extent}]){{}}template __global__ void read<int>(int(*)[1]);"),
            Some("array extent must be a positive integral constant expression"),
        );
    }
    reject(
        "template<class T> __global__ void read(int(*rows)[sizeof(T)*536870912UL]){}template __global__ void read<int>(int(*)[1]);",
        Some("array exceeds Naga's type size limit"),
    );
}

#[test]
fn cuda_kernel_type_query_extents_count_aliased_array_rank() {
    let declaration = |rank: usize| {
        format!(
            "using Tail=int{};template<class T> __global__ void read(Tail(*rows)[sizeof(T)]){{}}template __global__ void read<int>(Tail(*)[4]);",
            "[1]".repeat(rank)
        )
    };
    validate(&declaration(63));
    reject(&declaration(64), Some("CUDA array rank limit exceeded"));
}

#[test]
fn cuda_kernel_type_query_extents_keep_object_operands_and_device_signatures_unsupported() {
    for source in [
        "template<class T> __device__ void read(int(*rows)[sizeof(T)]){}__global__ void kernel(){}",
        "template<class T,int N> __device__ void read(T rows[][N+alignof(T)]){}__global__ void kernel(){}",
        "template<int N> __device__ void read(int(*rows)[N+sizeof(int)]){}__global__ void kernel(){}",
        "template<int N> __global__ void read(int(*rows)[N+sizeof(N)]){}template __global__ void read<1>(int(*)[5]);",
        "constexpr int Value=2;template<int N> __global__ void read(int(*rows)[N+sizeof(Value)]){}template __global__ void read<1>(int(*)[5]);",
        "template<class T,int N> __global__ void read(int(*rows)[N+sizeof(T*)]){}template __global__ void read<int,1>(int(*)[9]);",
        "template<class T> __global__ void read(int(*rows)[alignof(const T)]){}template __global__ void read<int>(int(*)[4]);",
        "template<int N> __global__ void read(int(*rows)[N+sizeof(Later)]){}using Later=int;template __global__ void read<1>(int(*)[5]);",
    ] {
        reject(source, None);
    }
}
