use naga::front::cuda::{parse_str, Options};

use super::helpers::validate;

fn rejection(source: &str) -> naga::front::cuda::ParseError {
    let error = parse_str(source, &Options::default()).unwrap_err();
    let range = error.span.to_range().unwrap();
    assert!(!range.is_empty() && source.get(range).is_some(), "{error}");
    error
}

fn reject(source: &str, expected: &str) {
    assert_eq!(rejection(source).message, expected, "{source}");
}

#[test]
fn cuda_kernel_dependent_extent_expressions_merge_grouped_adjusted_and_renamed_parameters() {
    let (module, _) = validate(
        r#"
        constexpr int Columns=2;
        template<class T=int,int N=2,int M=3>
        __global__ void read(const T (*rows)[N+1][M][Columns][(N+1)*2-M],T*out);
        #define ROW_SHAPE(A,B) [((A+0x1))][(B)][Columns][((A+0x1)*0x2-(B))]
        template<class U,int Width,int Height>
        __global__ __launch_bounds__(Width+1) void read(const U rows[] ROW_SHAPE(Width,Height),U*out){
            out[0]=rows[0][Width][Height-1][Columns-1][(Width+1)*2-Height-1];
        }
        template __global__ void read<>(const int (*)[3][3][2][3],int*);
        template __global__ void read<float,3,2>(const float[][4][2][2][6],float*);
        "#,
    );
    assert_eq!(
        module
            .entry_points
            .iter()
            .map(|entry| entry.name.as_str())
            .collect::<Vec<_>>(),
        ["read<int,2,3>", "read<float,3,2>"]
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
    assert_eq!(strides, [216, 384]);
}

#[test]
fn cuda_kernel_dependent_extent_expressions_merge_aliases_and_fold_declared_globals() {
    validate(
        r#"
        using Row2=int[2];
        using ConstRow2=const Row2;
        constexpr int Initial=1;
        constexpr int Planes=3;
        template<int N=Initial,int M=3>
        __global__ void read(ConstRow2 (*rows)[N+1][Planes][M],int*out);
        template<int Width,int Height>
        __global__ void read(const int rows[Width+10][(Width+1)][Planes][Height][2],int*out){
            out[0]=rows[0][Width][Planes-1][Height-1][1];
        }
        using MutableRows=int[2][3][3][2];
        using ConstRows=const MutableRows;
        template __global__ void read<>(ConstRows*,int*);
        template __global__ void read<0,2>(const int(*)[1][3][2][2],int*);
        template<int N> __global__ void independent(int(*rows)[sizeof(N)]){}
        template __global__ void independent<2>(int(*)[4]);
        template<int N> __global__ void bitwise(int(*rows)[((N<<1)|1)%8][(~N&3)+1][!N+1]){}
        template __global__ void bitwise<3>(int(*)[7][1][1]);
        "#,
    );
    rejection(
        "template<int N> __global__ void read(int(*)[N+1][Late]){}constexpr int Late=1;template __global__ void read<2>(int(*)[3][1]);",
    );
}

#[test]
fn cuda_kernel_dependent_extent_expressions_distinguish_operator_trees_and_typed_literals() {
    for (first, second) in [
        ("N+1", "M+2"),
        ("N+1", "1+M"),
        ("N+2*3", "M+6"),
        ("N+1", "M+1u"),
    ] {
        let grouped = format!("template<int N> __global__ void read(int(*)[{first}]);");
        let adjusted = format!("template<int M> __global__ void read(int[][{second}]);");
        for declarations in [
            format!("{grouped}{adjusted}"),
            format!("{adjusted}{grouped}"),
        ] {
            reject(
                &format!("{declarations}__global__ void kernel(){{}}"),
                "kernel template overloading is unsupported",
            );
        }
    }
}

#[test]
fn cuda_kernel_dependent_extent_expressions_match_explicit_widths_and_normalized_defaults() {
    let incompatible = "incompatible explicit kernel instantiation signature or arguments";
    let template =
        "template<class T=int,int N=2,int M=3> __global__ void read(const T(*rows)[N+1][M]){}";
    for instantiation in [
        "template __global__ void read<>(const int(*)[4][3]);",
        "template __global__ void read<int,2,3>(const int[][3][4]);",
        "template __global__ void read<float,3>(const int(*)[4][3]);",
        "template __global__ void read<int,3,4>(int(*)[4][4]);",
    ] {
        reject(&format!("{template}{instantiation}"), incompatible);
    }
    reject(
        &format!(
            "{template}template __global__ void read<>(const int(*)[3][3]);template __global__ void read<int,2,3>(const int[][3][3]);"
        ),
        "duplicate explicit kernel instantiation",
    );
}

#[test]
fn cuda_kernel_dependent_extent_expressions_check_replayed_width_and_byte_limits() {
    let invalid_extent = "array extent must be a positive integral constant expression";
    for source in [
        "template<int N> __global__ void read(int(*)[N-1][2]){}template __global__ void read<1>(int(*)[1][2]);",
        "template<int N> __global__ void read(int(*)[N-1][2]){}template __global__ void read<0>(int(*)[1][2]);",
        "template<unsigned long N> __global__ void read(int(*)[2][N+1UL]){}template __global__ void read<4294967295UL>(int(*)[2][1]);",
    ] {
        reject(source, invalid_extent);
    }
    reject(
        "template<unsigned N> __global__ void read(int(*)[N+1u][2]){}template __global__ void read<2147483646u>(int(*)[1][2]);",
        "array exceeds Naga's type size limit",
    );
}

#[test]
fn cuda_kernel_dependent_extent_expressions_count_declared_and_aliased_rank() {
    let concrete = |suffix: usize| {
        format!(
            "using Row=int{};template<int N> __global__ void read(Row(*rows)[N+1]){{}}template __global__ void read<0>(Row(*)[1]);",
            "[1]".repeat(suffix)
        )
    };
    let dependent = |middle: usize| {
        let fixed = "[1]".repeat(middle);
        format!(
            "template<class T,int N,int M> __global__ void read(T(*rows)[N+1]{fixed}[M]){{}}template __global__ void read<int,0,1>(int(*)[1]{fixed}[1]);",
        )
    };
    validate(&concrete(63));
    validate(&dependent(62));
    reject(&concrete(64), "CUDA array rank limit exceeded");
    reject(&dependent(63), "CUDA array rank limit exceeded");
}

#[test]
fn cuda_kernel_dependent_extent_expressions_keep_device_and_runtime_extents_unsupported() {
    for source in [
        "template<int N> __device__ int read(int(*)[N+1]){return N;}__global__ void kernel(){}",
        "template<class T,int N,int M> __device__ void read(T rows[][N][M+1]){}__global__ void kernel(){}",
        "template<int N> __global__ void read(int count,int(*)[count]){}template __global__ void read<2>(int,int(*)[2]);",
        "template<int N> __global__ void read(int count,int values[][count+N]){}template __global__ void read<2>(int,int[][3]);",
        "template<int N> __global__ void read(int(*)[N+0.5f]){}template __global__ void read<2>(int(*)[2]);",
        "template<int N> __global__ void read(int(*)[N+]){}__global__ void kernel(){}",
    ] {
        rejection(source);
    }
    let nested = format!("{}N+1{}", "(".repeat(65), ")".repeat(65));
    reject(
        &format!("template<int N> __global__ void read(int(*rows)[{nested}]){{}}"),
        "CUDA expression nesting limit exceeded",
    );
}
