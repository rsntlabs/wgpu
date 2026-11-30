use naga::front::cuda::{parse_str, Options};

use super::helpers::validate;

fn reject(source: &str, expected: &str) {
    let error = parse_str(source, &Options::default()).unwrap_err();
    assert_eq!(error.message, expected, "{source}");
    let range = error.span.to_range().unwrap();
    assert!(!range.is_empty() && source.get(range).is_some(), "{error}");
}

#[test]
fn cuda_dependent_row_tail_bounds_merge_grouped_adjusted_and_alias_declarations() {
    validate(
        r#"
        using Row3=int[3];
        constexpr unsigned Columns=3u;
        template<int N> __device__ int sum(const Row3(*rows)[N]);
        template<int Width> __device__ int sum(const int rows[][Width][Columns]);
        template<int Count> __device__ int sum(const int(*rows)[Count][3]){return rows[0][Count-1][2];}
        __global__ void kernel(int*out){
            int a[2][2][3]{};
            int b[1][4][3]{};
            out[0]=sum(a);
            out[1]=sum(b);
            {constexpr unsigned Columns=5u;out[2]=sum<2>(a);}
        }
        "#,
    );
}

#[test]
fn cuda_dependent_row_tail_bounds_deduce_leaf_width_and_repeated_slots() {
    validate(
        r#"
        template<class T=float,int N=7> __device__ T read(const T rows[][N][3],unsigned& reads);
        template<class U,int W> __device__ U read(const U(*rows)[W][3],unsigned& reads){++reads;return rows[0][W-1][2];}
        template<int N,class T> __device__ T first(T(*rows)[N][3]){return rows[0][0][0];}
        template<class T,int N> __device__ int combine(const T(*a)[N][3],const T b[][N][3],T add){return int(a[0][N-1][2]+b[0][0][0]+add);}
        template<class T,int N> __device__ int width(T(*)[N][3]){return N;}
        __global__ void kernel(int*out){
            int a[2][2][3]{};
            const int b[1][2][3]{};
            float c[1][4][3]{};
            unsigned cursor=0u,reads=0u;
            out[0]=read(a+cursor++,reads);
            out[1]=int(read(c,reads));
            out[2]=read<int>(a,reads);
            out[3]=int(first<4>(c));
            out[4]=combine(a,b,1);
            out[5]=width<int,2>(nullptr);
            out[6]=int(cursor+reads);
        }
        "#,
    );
}

#[test]
fn cuda_dependent_row_tail_bounds_check_suffix_leaf_and_repeated_width_before_replay() {
    let no_match = "no matching function template or ordinary overload `f`";
    for source in [
        "template<class T,int N> __device__ int f(T(*)[N][3]){return N;}__global__ void kernel(){int a[1][2][4]{};f(a);}",
        "template<class T,int N> __device__ int f(T(*)[N][3]){return N;}__global__ void kernel(){int a[1][2]{};f(a);}",
        "template<int N> __device__ int f(int(*)[N][3]){return N;}__global__ void kernel(){float a[1][2][3]{};f(a);}",
        "template<int N> __device__ int f(int(*)[N][3]){return N;}__global__ void kernel(){int a[1][2][4]{};f<2>(a);}",
        "template<class T,int N> __device__ int f(T(*)[N][3]){return N;}__global__ void kernel(){int a[1][4][3]{};f<int,2>(a);}",
        "template<class T,int N> __device__ int f(T(*)[N][3]){return N;}__global__ void kernel(){const int a[1][2][3]{};f<int>(a);}",
        "template<class T,int N> __device__ int f(const T(*)[N][3],const T(*)[N][3]){return N;}__global__ void kernel(){int a[1][2][3]{},b[1][4][3]{};f(a,b);}",
        "template<class T,int N> __device__ int f(const T(*)[N][3],const T(*)[N][3]){return N;}__global__ void kernel(){int a[1][2][3]{};float b[1][2][3]{};f(a,b);}",
        "template<class T,int N> __device__ int f(T(*)[N][3]){return N;}__global__ void kernel(){f<int>(nullptr);}",
    ] {
        reject(source, no_match);
    }
}

#[test]
fn cuda_dependent_row_tail_bounds_order_suffix_alias_fixed_head_and_cv_patterns() {
    for reverse in [false, true] {
        for (general, constrained, args) in [
            (
                "template<class T,int N> __device__ int pick(T(*)[N]){return N;}",
                "template<class T,int N> __device__ int pick(T(*)[N][3]){return N;}",
                "a",
            ),
            (
                "template<class T,int N> __device__ int pick(T(*)[N][3]){static_assert(N!=2);return 1;}",
                "template<class T> __device__ int pick(T(*)[2][3]){return 2;}",
                "a",
            ),
            (
                "template<class T,int N> __device__ int pick(T(*)[N][3]){static_assert(N!=2);return 1;}",
                "template<int N> __device__ int pick(Row3(*)[N]){return N;}",
                "a",
            ),
            (
                "template<class T,int N> __device__ int pick(T(*)[N][3],T){static_assert(N!=2);return 1;}",
                "template<int N> __device__ int pick(Row3(*)[N],int){return N;}",
                "a,3",
            ),
            (
                "template<class T,int N> __device__ int pick(T(*)[N][3],T(*)[N][3]){static_assert(N!=2);return 1;}",
                "template<int N> __device__ int pick(Row3(*)[N],int(*)[N][3]){return N;}",
                "a,a",
            ),
            (
                "template<class T,int N> __device__ int pick(T(*)[N][3]){static_assert(N!=2);return 1;}",
                "template<class T,int N> __device__ int pick(const T(*)[N][3]){return N;}",
                "frozen",
            ),
        ] {
            let declarations = if reverse {
                format!("{constrained}{general}")
            } else {
                format!("{general}{constrained}")
            };
            validate(&format!(
                "using Row3=int[3];{declarations}__global__ void kernel(int*out){{int a[1][2][3]{{}};const int frozen[1][2][3]{{}};out[0]=pick({args});}}"
            ));
        }
    }
}

#[test]
fn cuda_dependent_row_tail_bounds_preserve_crossed_ambiguity_and_selected_array_type_failure() {
    let head = "template<class T> __device__ int pick(T(*)[2]){return 1;}";
    let suffix = "template<class T,int N> __device__ int pick(T(*)[N][3]){return 2;}";
    for declarations in [format!("{head}{suffix}"), format!("{suffix}{head}")] {
        reject(
            &format!("{declarations}__global__ void kernel(){{int a[1][2][3]{{}};pick(a);}}"),
            "ambiguous function template or ordinary overload `pick`",
        );
    }
    reject(
        "__device__ int pick(bool){return 2;}template<class T,int N> __device__ int pick(T(*)[N][3]){return N;}__global__ void kernel(int*out){int a[1][2][3][5]{};out[0]=pick(a);}",
        "template array types and array reference parameters are unsupported",
    );
}

#[test]
fn cuda_dependent_row_tail_bounds_count_retained_head_suffix_and_alias_rank() {
    let grouped = |suffix: usize| {
        format!(
            "template<class T,int N> __device__ void f(T(*)[N]{}){{}}__global__ void kernel(){{}}",
            "[1]".repeat(suffix)
        )
    };
    let alias = |suffix: usize| {
        format!(
            "using Row=int{};template<int N> __device__ void f(Row(*)[N][1]){{}}__global__ void kernel(){{}}",
            "[1]".repeat(suffix)
        )
    };
    validate(&grouped(63));
    validate(&alias(62));
    reject(&grouped(64), "CUDA array rank limit exceeded");
    reject(&alias(63), "CUDA array rank limit exceeded");
}

#[test]
fn cuda_dependent_row_tail_bounds_replay_explicit_kernel_instantiations() {
    let (module, _) = validate(
        r#"
        template<class T,int N> __global__ void read(const T values[][N][3],T*out);
        template<class U,int W> __global__ void read(const U(*values)[W][3],U*out){out[0]=values[0][W-1][2];}
        template __global__ void read<int,2>(const int(*)[2][3],int*);
        template __global__ void read<float,4>(const float[][4][3],float*);
        "#,
    );
    assert_eq!(
        module
            .entry_points
            .iter()
            .map(|entry| entry.name.as_str())
            .collect::<Vec<_>>(),
        ["read<int,2>", "read<float,4>"]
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
    assert_eq!(strides, [24, 48]);
}
