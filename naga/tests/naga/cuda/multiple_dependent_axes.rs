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
fn cuda_multiple_dependent_axes_merge_grouped_adjusted_and_alias_declarations() {
    validate(
        r#"
        using Row3=int[3];
        using ReadOnlyRow3=const int[3];
        constexpr int Middle=2;
        template<int N,int M> __device__ int read(ReadOnlyRow3(*rows)[N][Middle][M]);
        template<int Width,int Height> __device__ int read(const Row3 rows[][Width][2][Height]);
        #define SHAPE(A,B) [A][sizeof(int[2])/sizeof(int)][B][3]
        template<int W,int H> __device__ int read(const int(*rows) SHAPE(W,H)){return rows[0][W-1][1][H-1][2];}
        template<int N> __device__ int repeated(int(*rows)[N][3][N]);
        template<int Width> __device__ int repeated(int rows[][Width][3][Width]){return rows[0][Width-1][2][Width-1];}
        __global__ void kernel(int*out){
            int a[1][2][2][3][3]{},b[1][2][3][2]{};
            Row3 c[1][4][2][5]{};
            out[0]=read(a);
            out[1]=repeated(b);
            {const int Middle=5;out[2]=read<4,5>(c);}
        }
        "#,
    );
}

#[test]
fn cuda_multiple_dependent_axes_deduce_repeated_slots_and_partially_explicit_arguments() {
    validate(
        r#"
        template<class T=float,int M=7,int N=8> __device__ T read(const T values[][M][2][N],unsigned& reads);
        template<class U,int P,int Q> __device__ U read(const U(*rows)[P][2][Q],unsigned& reads){++reads;return rows[0][P-1][1][Q-1];}
        template<int M,int N,class T> __device__ T first(T(*rows)[M][2][N]){return rows[0][M-1][0][N-1];}
        template<class T,int N,int M> __device__ int combine(const T(*a)[N][3][M],const T b[][M][3][N],T add){return int(a[0][N-1][2][M-1]+b[0][M-1][2][N-1]+add);}
        template<class T,int M,int N> __device__ int difference(T(*)[M][2][N]){return M-N;}
        template<class T,int A,int B,int C> __device__ T third(const T values[][A][B][A][C]){return values[0][A-1][B-1][A-1][C-1];}
        __global__ void kernel(int*out){
            int a[2][3][2][4]{},c[1][3][3][4]{};
            const int d[1][4][3][3]{},e[1][2][3][2][4]{};
            float b[1][5][2][6]{};
            unsigned cursor=0u,reads=0u;
            out[0]=read(a+cursor++,reads);
            out[1]=int(read(b,reads));
            out[2]=read<int,3>(a,reads);
            out[3]=int(first<5,6>(b));
            out[4]=combine(c,d,1);
            out[5]=difference<int,3,4>(nullptr);
            out[6]=int(cursor+reads);
            out[7]=third(e);
        }
        "#,
    );
}

#[test]
fn cuda_multiple_dependent_axes_check_repeated_slots_fixed_extents_and_cv() {
    let no_match = Some("no matching function template or ordinary overload `f`");
    for source in [
        "template<class T,int N> __device__ int f(T(*)[N][3][N]){return N;}__global__ void kernel(){int a[1][3][3][4]{};f(a);}",
        "template<class T,int N,int M> __device__ int f(T(*)[N][3][M],T(*)[M][3][N]){return N;}__global__ void kernel(){int a[1][2][3][4]{},b[1][2][3][4]{};f(a,b);}",
        "template<class T,int N,int M> __device__ int f(T(*)[N][3][M],T(*)[M][3][N]){return N;}__global__ void kernel(){int a[1][2][3][4]{};float b[1][4][3][2]{};f(a,b);}",
        "template<class T,int N,int M> __device__ int f(T(*)[2][N][3][M][4]){return N;}__global__ void kernel(){int a[1][3][4][3][5][4]{};f(a);}",
        "template<class T,int N,int M> __device__ int f(T(*)[2][N][3][M][4]){return N;}__global__ void kernel(){int a[1][2][4][2][5][4]{};f(a);}",
        "template<class T,int N,int M> __device__ int f(T(*)[2][N][3][M][4]){return N;}__global__ void kernel(){int a[1][2][4][3][5][5]{};f(a);}",
        "template<class T,int N,int M> __device__ int f(T(*)[N][3][M]){return N;}__global__ void kernel(){int a[1][2][3][4]{};f<int,3>(a);}",
        "template<class T,int N,int M> __device__ int f(T(*)[N][3][M]){return N;}__global__ void kernel(){int a[1][2][3][4]{};f<int,2,5>(a);}",
        "template<class T,int N,int M> __device__ int f(T(*)[N][3][M]){return N;}__global__ void kernel(){const int a[1][2][3][4]{};f<int>(a);}",
        "template<class T,int N,int M> __device__ int f(T(*)[N][3][M]){return N;}__global__ void kernel(){f<int,2>(nullptr);}",
        "template<class T,int N,int M> __device__ int f(T(*)[N][3][M]){return N;}__global__ void kernel(){f<int,0,2>(nullptr);}",
        "template<class T,int N,int M> __device__ int f(T(*)[N][3][M]){return N;}__global__ void kernel(){f<int,2,-1>(nullptr);}",
        "template<class T,int N,bool M> __device__ int f(T(*)[N][3][M]){return N;}__global__ void kernel(){int a[1][2][3][4]{};f(a);}",
        "template<class T,int N,short M> __device__ int f(T(*)[N][3][M]){return N;}__global__ void kernel(){int a[1][2][3][32768]{};f(a);}",
    ] {
        reject(source, no_match);
    }
}

#[test]
fn cuda_multiple_dependent_axes_order_equal_widths_and_concrete_constraints() {
    for reverse in [false, true] {
        for (general, constrained, selected, introduce_distinct) in [
            (
                "template<class T,int A,int B> __device__ int pick(T(*)[A][3][B]){static_assert(A!=B);return 1;}",
                "template<class T,int N> __device__ int pick(T(*)[N][3][N]){return N;}",
                "a",
                "int b[1][2][3][4]{};out[1]=pick(b);",
            ),
            (
                "template<class T,int A,int B> __device__ int pick(T(*)[A][3][B]){static_assert(A!=2 || B!=2);return 1;}",
                "template<class T> __device__ int pick(T(*)[2][3][2]){return 2;}",
                "a",
                "",
            ),
            (
                "template<class T,int A,int B> __device__ int pick(T(*)[A][B][3],T){static_assert(A!=2 || B!=4);return 1;}",
                "template<int X,int Y> __device__ int pick(Row3(*)[X][Y],int){return X+Y;}",
                "c,3",
                "",
            ),
            (
                "template<class T,int A,int B> __device__ int pick(T(*)[A][B]){return 1;}",
                "template<class T,int A,int B> __device__ int pick(T(*)[A][B][3]){return A+B;}",
                "c",
                "",
            ),
            (
                "template<class T,int A,int B> __device__ int pick(T(*)[A][B][3],T(*)[B][A][3]){static_assert(A!=B);return 1;}",
                "template<class T,int N> __device__ int pick(T(*)[N][N][3],T(*)[N][N][3]){return N;}",
                "d,d",
                "",
            ),
            (
                "template<class T> __device__ int pick(T(*)[2],T*){return 1;}",
                "template<class U,int N,int M> __device__ int pick(U(*)[2][N][3][M],U(*)[N][3][M]){return N+M;}",
                "deep,tail",
                "",
            ),
        ] {
            let declarations = if reverse {
                format!("{constrained}{general}")
            } else {
                format!("{general}{constrained}")
            };
            validate(&format!(
                "using Row3=int[3];{declarations}__global__ void kernel(int*out){{int a[1][2][3][2]{{}},c[1][2][4][3]{{}},d[1][2][2][3]{{}},deep[1][2][4][3][5]{{}},tail[1][4][3][5]{{}};out[0]=pick({selected});{introduce_distinct}}}"
            ));
        }
    }
}

#[test]
fn cuda_multiple_dependent_axes_preserve_crossed_shape_ambiguity_and_array_diagnostics() {
    for (first, second, extents) in [
        (
            "template<class T,int A,int B> __device__ int pick(T(*)[A][2][B]){return 1;}",
            "template<class T,int A,int B> __device__ int pick(T(*)[2][A][B]){return 2;}",
            "[2][2][3]",
        ),
        (
            "template<class T,int A,int B> __device__ int pick(T(*)[A][3][B]){return 1;}",
            "template<class T,int A,int B> __device__ int pick(T(*)[A][B][A]){return 2;}",
            "[2][3][2]",
        ),
        (
            "template<class T,int A,int B> __device__ int pick(T(*)[A][A][B]){return 1;}",
            "template<class T,int A,int B> __device__ int pick(T(*)[A][B][B]){return 2;}",
            "[2][2][2]",
        ),
    ] {
        for declarations in [format!("{first}{second}"), format!("{second}{first}")] {
            reject(
                &format!(
                    "{declarations}__global__ void kernel(){{int a[1]{extents}{{}};pick(a);}}"
                ),
                Some("ambiguous function template or ordinary overload `pick`"),
            );
        }
    }
    reject(
        "__device__ int pick(bool){return 2;}template<class T,int A,int B> __device__ int pick(T(*rows)[A][2][B]){return 1;}__global__ void kernel(int*out){int a[1][2][2][3][5]{};out[0]=pick(a);}",
        Some("template array types and array reference parameters are unsupported"),
    );
}

#[test]
fn cuda_multiple_dependent_axes_keep_dependent_expressions_unsupported() {
    for source in [
        "template<class T,int N,int M> __device__ void f(T(*)[N+1][M]){}__global__ void kernel(){}",
        "template<class T,int N,int M> __device__ void f(T(*)[N][M+1]){}__global__ void kernel(){}",
        "template<class T,int N,int M> __device__ void f(T(*)[N][(M)]){}__global__ void kernel(){}",
        "template<class T,int N,int M> __global__ void f(T values[][N][N+M]){}template __global__ void f<int,2,3>(int[][2][5]);",
    ] {
        reject(source, None);
    }
}

#[test]
fn cuda_multiple_dependent_axes_count_fixed_symbolic_and_alias_rank() {
    let grouped = |middle: usize| {
        format!(
            "template<class T,int A,int B> __device__ void f(T(*)[1][A]{}[B][1]){{}}__global__ void kernel(){{}}",
            "[1]".repeat(middle)
        )
    };
    let alias = |suffix: usize| {
        format!(
            "using Row=int{};template<int A,int B> __device__ void f(Row(*)[A][2][B]){{}}__global__ void kernel(){{}}",
            "[1]".repeat(suffix)
        )
    };
    let rank_limit = Some("CUDA array rank limit exceeded");
    validate(&grouped(60));
    validate(&alias(61));
    reject(&grouped(61), rank_limit);
    reject(&alias(62), rank_limit);
    reject(
        "template<class T,unsigned A,unsigned B> __device__ int f(T(*)[A][2][B]){return 1;}__global__ void kernel(int*out){out[0]=f<int,2147483647u,3>(nullptr);}",
        Some("array exceeds Naga's type size limit"),
    );
}

#[test]
fn cuda_multiple_dependent_axes_replay_explicit_kernel_instantiations() {
    let (module, _) = validate(
        r#"
        template<class T,int M,int N> __global__ void read(const T values[][M][2][N],T*out);
        template<class U,int P,int Q> __global__ void read(const U(*values)[P][2][Q],U*out){out[0]=values[0][P-1][1][Q-1];}
        template __global__ void read<int,3,4>(const int(*)[3][2][4],int*);
        template __global__ void read<float,4,5>(const float[][4][2][5],float*);
        template<class T,int N> __global__ void repeated(T(*rows)[N][3][N],T*out){out[0]=rows[0][N-1][2][N-1];}
        template __global__ void repeated<int,3>(int[][3][3][3],int*);
        "#,
    );
    assert_eq!(
        module
            .entry_points
            .iter()
            .map(|entry| entry.name.as_str())
            .collect::<Vec<_>>(),
        ["read<int,3,4>", "read<float,4,5>", "repeated<int,3>"]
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
    assert_eq!(strides, [96, 108, 160]);
}

#[test]
fn cuda_multiple_dependent_axes_reject_explicit_kernel_width_conflicts() {
    let incompatible = Some("incompatible explicit kernel instantiation signature or arguments");
    for source in [
        "template<class T,int A,int B> __global__ void read(const T(*)[A][2][B]){}template __global__ void read<int,3,4>(const int(*)[4][2][4]);",
        "template<class T,int A,int B> __global__ void read(const T(*)[A][2][B]){}template __global__ void read<int,3,4>(const int[][3][2][3]);",
        "template<class T,int N> __global__ void read(T(*)[N][3][N]){}template __global__ void read<int,3>(int(*)[3][3][2]);",
    ] {
        reject(source, incompatible);
    }
}
