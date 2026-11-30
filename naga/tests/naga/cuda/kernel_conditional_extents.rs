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
fn cuda_kernel_conditional_extents_merge_grouped_adjusted_and_renamed_declarations() {
    let (module, _) = validate(
        r#"
        template<class T=int,int N=2,int M=3>
        __global__ void read(const T (*rows)[N<M?N+1:N==M?5:M+2][N>=M&&M!=0||N==1?2:3][2],T*out);
        #define SHAPE(A,B) [(A<B)?(A+0x1):((A==B)?0x5:(B+0x2))][(((A>=B)&&(B!=0))||(A==0x1))?(0x2):(0x3)][2]
        template<class U,int Width,int Height>
        __global__ void read(const U rows[] SHAPE(Width,Height),U*out){
            out[0]=rows[0][0][0][1];
        }
        #undef SHAPE
        template __global__ void read<>(const int (*)[3][3][2],int*);
        template __global__ void read<float,1,3>(const float[][2][2][2],float*);
        template __global__ void read<int,4,4>(const int (*)[5][2][2],int*);
        "#,
    );
    assert_eq!(
        module
            .entry_points
            .iter()
            .map(|entry| entry.name.as_str())
            .collect::<Vec<_>>(),
        ["read<int,2,3>", "read<float,1,3>", "read<int,4,4>"]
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
    assert_eq!(strides, [32, 72, 80]);
}

#[test]
fn cuda_kernel_conditional_extents_replay_source_types_defaults_and_concrete_aliases() {
    validate(
        r#"
        constexpr int Initial=-1;
        constexpr unsigned DefaultWidth=2u;
        constexpr int TailSize=3;
        using ReadOnlyTail=const int[TailSize];
        template<int N=Initial,unsigned M=DefaultWidth>
        __global__ void read(ReadOnlyTail (*rows)[N<M?2:3][N<0?M:1],int*out);
        template<int Width,unsigned Breadth>
        __global__ void read(const int rows[][(Width<Breadth)?2:3][(Width<0)?Breadth:1][TailSize],int*out){
            out[0]=rows[0][0][0][TailSize-1];
        }
        template __global__ void read<>(const int(*)[3][2][3],int*);
        template __global__ void read<1,4u>(const int[][2][1][3],int*);
        template<bool Enabled,int N>
        __global__ void boolean_extent(int (*rows)[Enabled&&N<=3]){rows[0][0]=1;}
        template __global__ void boolean_extent<true,3>(int(*)[1]);
        template<int N> __global__ void nested(int(*rows)[N>0?N<3?2:3:4]){}
        template __global__ void nested<1>(int(*)[2]);
        template __global__ void nested<3>(int(*)[3]);
        template __global__ void nested<-1>(int(*)[4]);
        "#,
    );
}

#[test]
fn cuda_kernel_conditional_extents_skip_invalid_unused_branches_at_replay() {
    validate(
        r#"
        template<int N>
        __global__ void read(
            const int (*rows)
                [(N==1||9/(N-1)>0)?2:3]
                [(N!=1&&9/(N-1)>0)?3:2]
                [N==1?2:9/(N-1)],
            int*out){
            out[0]=rows[0][0][0][0];
        }
        template __global__ void read<1>(const int(*)[2][2][2],int*);
        template __global__ void read<4>(const int[][2][3][3],int*);
        "#,
    );
    for extent in [
        "N!=1||9/(N-1)>0?2:3",
        "N==1&&9/(N-1)>0?3:2",
        "N!=1?2:9/(N-1)",
        "N==1?9/(N-1):2",
        "N!=1",
        "N==1?0:2",
    ] {
        reject(
            &format!("template<int N> __global__ void read(int(*rows)[{extent}]){{}}template __global__ void read<1>(int(*)[2]);"),
            Some("array extent must be a positive integral constant expression"),
        );
    }
}

#[test]
fn cuda_kernel_conditional_extents_preserve_distinct_operator_trees() {
    for (first, second) in [
        ("N<2?1:N<3?2:3", "(N<2?1:N<3)?2:3"),
        ("N<2||N>=3&&N!=4?2:3", "(N<2||N>=3)&&N!=4?2:3"),
        ("N<2?N:3+1", "(N<2?N:3)+1"),
        ("N<2?2:3", "N<=2?2:3"),
    ] {
        let grouped = format!("template<int N> __global__ void read(int(*)[{first}]);");
        let adjusted = format!("template<int N> __global__ void read(int[][{second}]);");
        for declarations in [
            format!("{grouped}{adjusted}"),
            format!("{adjusted}{grouped}"),
        ] {
            reject(
                &format!("{declarations}__global__ void kernel(){{}}"),
                Some("kernel template overloading is unsupported"),
            );
        }
    }
}

#[test]
fn cuda_kernel_conditional_extents_match_explicit_selector_dimensions_and_const() {
    let prefix = "template<int N=3,int M=2> __global__ void read(const int(*rows)[N>=M?N+1:M][N==M||M!=0?M:1]){}";
    for selector in [
        "read<>(const int(*)[3][2]);",
        "read<3,2>(const int[][4][3]);",
        "read<3,2>(int(*)[4][2]);",
        "read<1,3>(const int(*)[2][3]);",
    ] {
        reject(
            &format!("{prefix}template __global__ void {selector}"),
            Some("incompatible explicit kernel instantiation signature or arguments"),
        );
    }
}

#[test]
fn cuda_kernel_conditional_extents_count_fixed_and_aliased_rank() {
    let make_source = |suffix: usize| {
        format!(
            "using Tail=int{};template<int N> __global__ void read(Tail(*rows)[N<=2?1:2]){{}}template __global__ void read<1>(Tail(*)[1]);",
            "[1]".repeat(suffix)
        )
    };
    validate(&make_source(63));
    reject(&make_source(64), Some("CUDA array rank limit exceeded"));
}

#[test]
fn cuda_kernel_conditional_extents_keep_other_dependent_operands_unsupported() {
    for source in [
        "template<int N> __device__ void read(int(*)[N<3?2:3]){}__global__ void kernel(){}",
        "template<class T,int N> __device__ void read(T values[][N>0&&N<=3]){}__global__ void kernel(){}",
        "constexpr int Width=2;template<int N> __global__ void read(int(*rows)[N<3?2:Width]){}template __global__ void read<1>(int(*)[2]);",
        "__device__ int width(int n){return n;}template<int N> __global__ void read(int(*rows)[N<3?2:width(N)]){}template __global__ void read<1>(int(*)[2]);",
        "template<int N> __global__ void read(int(*rows)[N<3?2:(int)N]){}template __global__ void read<1>(int(*)[2]);",
        "template<int N> __global__ void read(int width,int(*rows)[N<3?2:width]){}template __global__ void read<1>(int,int(*)[2]);",
        "template<int N> __global__ void read(int(*)[N?2]){}__global__ void kernel(){}",
        "template<int N> __global__ void read(int(*)[N?:2]){}__global__ void kernel(){}",
        "template<int N> __global__ void read(int(*rows)[N?2:]){}__global__ void kernel(){}",
        "template<int N> __global__ void read(int(*rows)[N?2:3:4]){}__global__ void kernel(){}",
    ] {
        reject(source, None);
    }
    let nested = format!("{}2", "N?1:".repeat(65));
    reject(
        &format!("template<int N> __global__ void read(int(*rows)[{nested}]){{}}"),
        Some("CUDA expression nesting limit exceeded"),
    );
}
