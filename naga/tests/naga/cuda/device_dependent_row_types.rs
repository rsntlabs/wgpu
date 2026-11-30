use naga::front::cuda::{parse_str, Options};
use naga::valid::Capabilities;

use super::helpers::{validate, validate_with_options_and_capabilities};

fn reject(source: &str, expected: &str) {
    let error = parse_str(source, &Options::default()).unwrap_err();
    assert_eq!(error.message, expected, "{source}");
    let range = error.span.to_range().unwrap();
    assert!(!range.is_empty() && source.get(range).is_some(), "{error}");
}

#[test]
fn cuda_device_dependent_row_types_deduce_both_slots_and_match_renamed_declarations() {
    validate(
        r#"
        template<class T=float,int Width=7> __device__ T sample(const T rows[][Width],unsigned& reads);
        template<class U,int Count> __device__ U sample(const U(*rows)[Count],unsigned& reads){++reads;return rows[0][Count-1];}
        template<int N,class T> __device__ T last(T(*rows)[N]){return rows[0][N-1];}
        template<class T,int N> __device__ int width(T(*)[N]){return N;}
        __global__ void kernel(int*out){
            int a[2][3]{{1,2,3},{4,5,6}};
            float b[1][4]{{1.0f,2.0f,3.0f,4.0f}};
            unsigned cursor=0u,reads=0u;
            out[0]=sample(a+cursor++,reads);
            out[1]=int(sample(b,reads));
            out[2]=sample<int>(a,reads);
            out[3]=int(last<4>(b));
            out[4]=width<int,3>(nullptr);
            out[5]=int(cursor+reads);
        }
        "#,
    );
}

#[test]
fn cuda_device_dependent_row_types_unify_extent_and_element_constraints() {
    validate(
        r#"
        template<class T,int N> __device__ int combine(const T(*a)[N],const T b[][N],T add){return int(a[0][N-1]+b[0][0]+add);}
        __global__ void kernel(int*out){int a[1][3]{};const int b[1][3]{};out[0]=combine(a,b,1);out[1]=combine<int>(b,a,1);}
        "#,
    );
    let diagnostic = "no matching function template or ordinary overload `combine`";
    for source in [
        "template<class T,int N> __device__ int combine(T(*)[N],T(*)[N]){return N;}__global__ void kernel(){int a[1][3]{},b[1][4]{};combine(a,b);}",
        "template<class T,int N> __device__ int combine(T(*)[N],T(*)[N]){return N;}__global__ void kernel(){int a[1][3]{};float b[1][3]{};combine(a,b);}",
        "template<class T,int N> __device__ int combine(const T(*)[N],T){return N;}__global__ void kernel(){int a[1][3]{};combine(a,1.0f);}",
        "template<class T,int N> __device__ int combine(T(*)[N]){return N;}__global__ void kernel(){const int a[1][3]{};combine<int>(a);}",
        "template<class T,int N> __device__ int combine(T(*)[N]){return N;}__global__ void kernel(){float a[1][3]{};combine<int>(a);}",
        "template<class T,int N> __device__ int combine(T(*)[N]){return N;}__global__ void kernel(){int a[1][3]{};combine<int,4>(a);}",
    ] {
        reject(source, diagnostic);
    }
}

#[test]
fn cuda_device_dependent_row_types_order_fixed_axes_and_repeated_elements() {
    for reverse in [false, true] {
        for (general, constrained, arguments) in [
            (
                "template<class T> __device__ int pick(T*){return T::must_not_instantiate;}",
                "template<class T,int N> __device__ int pick(T(*)[N]){return N;}",
                "a",
            ),
            (
                "template<class T,int N> __device__ int pick(T(*)[N]){static_assert(N!=3);return 1;}",
                "template<class T> __device__ int pick(T(*)[3]){return 2;}",
                "a",
            ),
            (
                "template<class T,int N> __device__ int pick(T(*)[N],T){static_assert(N!=3);return 1;}",
                "template<int N> __device__ int pick(int(*)[N],int){return N;}",
                "a,3",
            ),
            (
                "template<class T,int N> __device__ int pick(T(*)[N]){return N;}",
                "template<class T> __device__ int pick(T(*)[2][3]){return 2;}",
                "deep",
            ),
            (
                "template<class T,int N> __device__ int pick(T(*)[N]){return N;}",
                "template<int N> __device__ int pick(Row(*)[N]){return N;}",
                "deep",
            ),
            (
                "template<class T,int N> __device__ int pick(T(*)[N]){static_assert(N!=3);return 1;}",
                "template<class T,int N> __device__ int pick(const T(*)[N]){return N;}",
                "frozen",
            ),
        ] {
            let declarations = if reverse {
                format!("{constrained}{general}")
            } else {
                format!("{general}{constrained}")
            };
            validate(&format!(
                "using Row=int[3];{declarations}__global__ void kernel(int*out){{int a[1][3]{{}},deep[1][2][3]{{}};const int frozen[1][3]{{}};out[0]=pick({arguments});}}"
            ));
        }
    }
}

#[test]
fn cuda_device_dependent_row_types_preserve_crossed_ambiguity() {
    let same_width =
        "template<class A,class B,int N> __device__ int pick(A(*)[N],B(*)[N]){return 1;}";
    let same_type = "template<class T,int N,int M> __device__ int pick(T(*)[N],T(*)[M]){return 2;}";
    for declarations in [
        format!("{same_width}{same_type}"),
        format!("{same_type}{same_width}"),
    ] {
        reject(
            &format!(
                "{declarations}__global__ void kernel(){{int a[1][3]{{}},b[1][3]{{}};pick(a,b);}}"
            ),
            "ambiguous function template or ordinary overload `pick`",
        );
    }
}

#[test]
fn cuda_device_dependent_row_types_check_extent_ranges_and_require_a_deducible_row() {
    validate_with_options_and_capabilities(
        r#"
        template<class T,bool N> __device__ int flag(T(*)[N]){return int(N);}
        template<class T,short N> __device__ int narrow(T(*)[N]){return int(N);}
        __global__ void kernel(int*out){int a[1][1]{};float b[1][3]{};out[0]=flag(a);out[1]=narrow(b);}
        "#,
        &Options::default(),
        Capabilities::SHADER_INT16,
    );
    for source in [
        "template<class T,bool N> __device__ int f(T(*)[N]){return int(N);}__global__ void kernel(){int a[1][3]{};f(a);}",
        "template<class T,short N> __device__ int f(T(*)[N]){return int(N);}__global__ void kernel(){int a[1][32768]{};f(a);}",
        "template<class T,int N> __device__ int f(T(*)[N]){return N;}__global__ void kernel(){f<int>(nullptr);}",
        "template<int N,class T> __device__ int f(T(*)[N]){return N;}__global__ void kernel(){f<3>(nullptr);}",
        "template<class T,int N> __device__ int f(T(*)[N]){return N;}__global__ void kernel(){f<int,0>(nullptr);}",
    ] {
        reject(source, "no matching function template or ordinary overload `f`");
    }
}

#[test]
fn cuda_device_dependent_row_types_keep_selected_array_type_error() {
    reject(
        "__device__ int choose(bool){return 2;}template<class T,int N> __device__ int choose(T(*rows)[N]){return N;}__global__ void kernel(int*out){int values[2][3][3]{};out[0]=choose(values);}",
        "template array types and array reference parameters are unsupported",
    );
}
