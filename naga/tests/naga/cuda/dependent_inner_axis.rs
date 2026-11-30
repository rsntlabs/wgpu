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
fn cuda_dependent_inner_axis_merges_grouped_adjusted_and_alias_declarations() {
    validate(
        r#"
        using Row3=int[3];
        using ReadOnlyRow3=const int[3];
        constexpr unsigned Planes=2u;
        template<int N> __device__ int read(ReadOnlyRow3(*rows)[2][N]);
        template<int Count> __device__ int read(const Row3 rows[][Planes][Count]);
        #define SHAPE(W) [sizeof(int[2])/sizeof(int)][W][3]
        template<int Width> __device__ int read(const int(*rows) SHAPE(Width)){return rows[0][1][Width-1][2];}
        __global__ void kernel(int*out){
            int a[1][2][3][3]{};
            Row3 b[1][2][4]{};
            out[0]=read(a);
            out[1]=read(b);
            {constexpr unsigned Planes=5u;out[2]=read<3>(a);}
        }
        "#,
    );
}

#[test]
fn cuda_dependent_inner_axis_deduces_width_and_both_leaf_types() {
    validate(
        r#"
        template<class T=float,int N=7> __device__ T read(const T values[][2][N][3],unsigned& reads);
        template<class U,int W> __device__ U read(const U(*rows)[2][W][3],unsigned& reads){++reads;return rows[0][1][W-1][2];}
        template<int N,class T> __device__ T first(T(*rows)[sizeof(int[2])/sizeof(int)][N][3]){return rows[0][0][0][0];}
        template<class T,int N> __device__ int combine(const T(*a)[2][N][3],const T b[][2][N][3],T add){return int(a[0][1][N-1][2]+b[0][0][0][0]+add);}
        template<class T,int N> __device__ int width(T(*)[2][N][3]){return N;}
        __global__ void kernel(int*out){
            int a[2][2][3][3]{};
            const int b[1][2][3][3]{};
            float c[1][2][4][3]{};
            unsigned cursor=0u,reads=0u;
            out[0]=read(a+cursor++,reads);
            out[1]=int(read(c,reads));
            out[2]=read<int>(a,reads);
            out[3]=int(first<4>(c));
            out[4]=combine(a,b,1);
            out[5]=width<int,3>(nullptr);
            out[6]=int(cursor+reads);
        }
        "#,
    );
}

#[test]
fn cuda_dependent_inner_axis_checks_both_fixed_sides_and_inferred_slots() {
    let no_match = "no matching function template or ordinary overload `f`";
    for source in [
        "template<class T,int N> __device__ int f(T(*)[2][N][3]){return N;}__global__ void kernel(){int a[1][3][4][3]{};f(a);}",
        "template<class T,int N> __device__ int f(T(*)[2][N][3]){return N;}__global__ void kernel(){int a[1][2][4][5]{};f(a);}",
        "template<class T,int N> __device__ int f(T(*)[2][N][3]){return N;}__global__ void kernel(){int a[1][2][4]{};f(a);}",
        "template<int N> __device__ int f(int(*)[2][N][3]){return N;}__global__ void kernel(){float a[1][2][4][3]{};f(a);}",
        "template<int N> __device__ int f(int(*)[2][N][3]){return N;}__global__ void kernel(){int a[1][2][4][5]{};f<4>(a);}",
        "template<class T,int N> __device__ int f(T(*)[2][N][3]){return N;}__global__ void kernel(){int a[1][2][4][3]{};f<int,3>(a);}",
        "template<class T,int N> __device__ int f(T(*)[2][N][3]){return N;}__global__ void kernel(){const int a[1][2][4][3]{};f<int>(a);}",
        "template<class T,int N> __device__ int f(const T(*)[2][N][3],const T(*)[2][N][3]){return N;}__global__ void kernel(){int a[1][2][3][3]{},b[1][2][4][3]{};f(a,b);}",
        "template<class T,int N> __device__ int f(const T(*)[2][N][3],const T(*)[2][N][3]){return N;}__global__ void kernel(){int a[1][2][4][3]{};float b[1][2][4][3]{};f(a,b);}",
        "template<class T,int N> __device__ int f(T(*)[2][N][3]){return N;}__global__ void kernel(){f<int>(nullptr);}",
    ] {
        reject(source, no_match);
    }
}

#[test]
fn cuda_dependent_inner_axis_orders_concrete_width_element_and_shape_constraints() {
    for reverse in [false, true] {
        for (general, constrained, args) in [
            (
                "template<class T,int N> __device__ int pick(T(*)[2][N][3]){static_assert(N!=4);return 1;}",
                "template<class T> __device__ int pick(T(*)[2][4][3]){return 2;}",
                "a",
            ),
            (
                "template<class T,int N> __device__ int pick(T(*)[2][N][3],T){static_assert(N!=4);return 1;}",
                "template<int Tag=0> __device__ int pick(int(*)[2][4][3],int){return 2;}",
                "a,3",
            ),
            (
                "template<class T,int N> __device__ int pick(T(*)[2][N][3],T){static_assert(N!=4);return 1;}",
                "template<int N> __device__ int pick(Row3(*)[2][N],int){return N;}",
                "a,3",
            ),
            (
                "template<class T,int N> __device__ int pick(T(*)[2][N]){return N;}",
                "template<class T,int N> __device__ int pick(T(*)[2][N][3]){return N;}",
                "a",
            ),
            (
                "template<class T,int A,int B> __device__ int pick(T(*)[2][A][3],T(*)[2][B][3]){static_assert(A!=B);return 1;}",
                "template<class T,int N> __device__ int pick(T(*)[2][N][3],T(*)[2][N][3]){return N;}",
                "a,a",
            ),
            (
                "template<class T> __device__ int pick(T(*)[2],T*){return 1;}",
                "template<class U,int N> __device__ int pick(U(*)[2][5][N][3],U(*)[5][N][3]){return N;}",
                "deep,tail",
            ),
        ] {
            let declarations = if reverse {
                format!("{constrained}{general}")
            } else {
                format!("{general}{constrained}")
            };
            validate(&format!(
                "using Row3=int[3];{declarations}__global__ void kernel(int*out){{int a[1][2][4][3]{{}},deep[1][2][5][4][3]{{}},tail[1][5][4][3]{{}};out[0]=pick({args});}}"
            ));
        }
    }
}

#[test]
fn cuda_dependent_inner_axis_preserves_crossed_ambiguity_and_selected_array_type_failure() {
    for suffix in ["", "[3]"] {
        let inner =
            format!("template<class T,int N> __device__ int pick(T(*)[2][N]{suffix}){{return 1;}}");
        let outer =
            format!("template<class T,int N> __device__ int pick(T(*)[N][2]{suffix}){{return 2;}}");
        for declarations in [format!("{inner}{outer}"), format!("{outer}{inner}")] {
            reject(
                &format!(
                    "{declarations}__global__ void kernel(){{int a[1][2][2]{suffix}{{}};pick(a);}}"
                ),
                "ambiguous function template or ordinary overload `pick`",
            );
        }
    }
    reject(
        "__device__ int pick(bool){return 2;}template<class T,int N> __device__ int pick(T(*rows)[2][N][3]){return N;}__global__ void kernel(int*out){int a[1][2][4][3][5]{};out[0]=pick(a);}",
        "template array types and array reference parameters are unsupported",
    );
}

#[test]
fn cuda_dependent_inner_axis_still_rejects_multiple_symbolic_extents_and_expressions() {
    for source in [
        "template<class T,int N,int M> __device__ void f(T(*)[2][N][M]){}__global__ void kernel(){}",
        "template<class T,int N,int M> __device__ void f(T(*)[N][2][M]){}__global__ void kernel(){}",
        "template<class T,int N> __device__ void f(T(*)[2][N+1][3]){}__global__ void kernel(){}",
        "template<class T,int N> __device__ void f(T(*)[2][(N)][3]){}__global__ void kernel(){}",
    ] {
        rejection(source);
    }
}

#[test]
fn cuda_dependent_inner_axis_counts_fixed_prefix_symbolic_extent_suffix_and_alias_rank() {
    let grouped = |prefix: usize, suffix: usize| {
        format!(
            "template<class T,int N> __device__ void f(T(*){}[N]{}){{}}__global__ void kernel(){{}}",
            "[1]".repeat(prefix),
            "[1]".repeat(suffix)
        )
    };
    let alias = |suffix: usize| {
        format!(
            "using Row=int{};template<int N> __device__ void f(Row(*)[1][N]){{}}__global__ void kernel(){{}}",
            "[1]".repeat(suffix)
        )
    };
    validate(&grouped(1, 62));
    validate(&grouped(62, 1));
    validate(&alias(62));
    reject(&grouped(1, 63), "CUDA array rank limit exceeded");
    reject(&grouped(63, 1), "CUDA array rank limit exceeded");
    reject(&alias(63), "CUDA array rank limit exceeded");
    reject(
        "template<class T,unsigned N> __device__ int f(T(*)[2][N][3]){return 1;}__global__ void kernel(int*out){out[0]=f<int,2147483647u>(nullptr);}",
        "array exceeds Naga's type size limit",
    );
}

#[test]
fn cuda_dependent_inner_axis_replays_explicit_kernel_instantiations() {
    let (module, _) = validate(
        r#"
        template<class T,int N> __global__ void read(const T values[][2][N][3],T*out);
        template<class U,int W> __global__ void read(const U(*values)[2][W][3],U*out){out[0]=values[0][1][W-1][2];}
        template __global__ void read<int,3>(const int(*)[2][3][3],int*);
        template __global__ void read<float,4>(const float[][2][4][3],float*);
        "#,
    );
    assert_eq!(
        module
            .entry_points
            .iter()
            .map(|entry| entry.name.as_str())
            .collect::<Vec<_>>(),
        ["read<int,3>", "read<float,4>"]
    );
    let mut strides = module
        .global_variables
        .iter()
        .filter_map(|(_, global)| {
            if global.binding.as_ref()?.binding != 0 {
                return None;
            }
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
    strides.dedup();
    assert_eq!(strides, [72, 96]);
}
