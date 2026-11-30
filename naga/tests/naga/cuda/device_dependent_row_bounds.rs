use naga::front::cuda::{parse_str, Options};
use naga::valid::Capabilities;

use super::helpers::{validate, validate_with_options_and_capabilities};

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
fn cuda_device_dependent_row_bounds_deduce_renamed_grouped_and_adjusted_parameters() {
    validate(
        r#"
        template<int Width> __device__ int sample(const int rows[][Width], unsigned& counter);
        template<int Count> __device__ int sample(const int(*rows)[Count], unsigned& counter){++counter;return rows[0][Count-1]+Count;}
        __global__ void kernel(int*out){int a[2][3]{{1,2,3},{4,5,6}},b[2][4]{};unsigned cursor=0u,counter=0u;out[0]=sample(a+cursor++,counter);out[1]=sample(b,counter);out[2]=sample<3>(a,counter);out[3]=int(cursor);out[4]=int(counter);}
    "#,
    );
    validate(
        r#"
        using Row=int[3];
        template<int N> __device__ int value(int(*const rows)[N]){rows[0][N-1]=7;return N;}
        template<int N> __device__ int read(const int(*rows)[N]){return rows[0][N-1];}
        __global__ void kernel(int*out){Row rows[2]{};const int fixed[1][3]{{1,2,3}};out[0]=value(rows);out[1]=read(fixed);}
    "#,
    );
}

#[test]
fn cuda_device_dependent_row_bounds_select_fixed_and_symbolic_winners() {
    for reverse in [false, true] {
        let symbolic = "template<int N> __device__ int pick(int(*)[N]){return 2;}";
        let generic = "template<class T> __device__ int pick(T*){return T::must_not_instantiate;}";
        let declarations = if reverse {
            format!("{symbolic}{generic}")
        } else {
            format!("{generic}{symbolic}")
        };
        validate(&format!("{declarations} __global__ void kernel(int*out){{int rows[1][3]{{}};out[0]=pick(rows);}}"));
        let symbolic =
            "template<int N> __device__ int fixed(int(*)[N]){static_assert(N!=3);return 1;}";
        let fixed = "template<int Tag=0> __device__ int fixed(int(*)[3]){return 3;}";
        let declarations = if reverse {
            format!("{symbolic}{fixed}")
        } else {
            format!("{fixed}{symbolic}")
        };
        validate(&format!("{declarations} __global__ void kernel(int*out){{int rows[1][3]{{}};out[0]=fixed(rows);}}"));
        let symbolic = "template<int N> __device__ int crossed(int(*)[N]){return 1;}";
        let typed = "template<class T> __device__ int crossed(T(*)[3]){return 2;}";
        let declarations = if reverse {
            format!("{symbolic}{typed}")
        } else {
            format!("{typed}{symbolic}")
        };
        let error = reject(&format!("{declarations} __global__ void kernel(int*out){{int rows[1][3]{{}};out[0]=crossed(rows);}}"));
        assert!(error.message.contains("ambiguous"), "{error}");
    }
}

#[test]
fn cuda_device_dependent_row_bounds_repeat_constraints_before_defaults_and_explicit_arguments() {
    validate(
        r#"
        template<int N=7> __device__ int repeat(int(*a)[N],const int(*b)[N]){static_assert(N==3);return a[0][N-1]+b[0][0];}
        template<int A,int B> __device__ int order(int(*)[A],int(*)[B]){static_assert(A!=B);return 1;}
        template<int A> __device__ int order(int(*)[A],int(*)[A]){return 2;}
        __global__ void kernel(int*out){int a[1][3]{},c[1][4]{};const int b[1][3]{};out[0]=repeat(a,b);out[1]=repeat<3>(a,b);out[2]=order(a,a);out[3]=order(a,c);}
    "#,
    );
    for source in [
        "template<int N=3> __device__ int f(int(*)[N],int(*)[N]){return N;}__global__ void kernel(int*out){int a[1][3]{},b[1][4]{};out[0]=f(a,b);}",
        "template<int N=3> __device__ int f(int(*)[N]){return N;}__global__ void kernel(int*out){int a[1][4]{};out[0]=f<3>(a);}",
        "template<int N> __device__ int f(int(*)[N]){return N;}__global__ void kernel(int*out){const int a[1][3]{};out[0]=f(a);}",
    ] { reject(source); }
}

#[test]
fn cuda_device_dependent_row_bounds_normalize_declared_integral_source_types() {
    let (module, _) = validate_with_options_and_capabilities(
        r#"
        __device__ int kind(int){return 1;}
        __device__ int kind(unsigned){return 2;}
        __device__ int kind(short){return 3;}
        __device__ int kind(long){return 4;}
        __device__ int kind(long long){return 5;}
        template<int N=7> __device__ int signed_width(int(*)[N]){return kind(N);}
        template<unsigned N> __device__ int unsigned_width(int(*)[N]){return kind(N);}
        template<short N> __device__ int short_width(int(*)[N]){return kind(N);}
        template<long N> __device__ int long_width(int(*)[N]){return kind(N);}
        template<long long N> __device__ int long_long_width(int(*)[N]){return kind(N);}
        __global__ void kernel(int*out){int a[1][3]{};out[0]=signed_width(a);out[1]=signed_width<3>(a);out[2]=unsigned_width(a);out[3]=short_width(a);out[4]=long_width(a);out[5]=long_long_width(a);}
    "#,
        &Options::default(),
        Capabilities::SHADER_INT16 | Capabilities::SHADER_INT64,
    );
    assert_eq!(
        super::stdint64_header::call_tags(&module, &module.entry_points[0].function.body),
        [1, 1, 2, 3, 4, 5]
    );
}

#[test]
fn cuda_device_dependent_row_bounds_reject_invalid_conversion_and_keep_null_deduction_honest() {
    validate(
        r#"
        template<bool N> __device__ int flag(int(*)[N]){return int(N);}
        template<int N=3> __device__ int null_default(int(*)[N]){return N;}
        template<int N> __device__ int null_explicit(int(*)[N]){return N;}
        __global__ void kernel(int*out){int one[1][1]{};out[0]=flag(one);out[1]=null_default<3>(nullptr);out[2]=null_explicit<4>(nullptr);}
    "#,
    );
    for source in [
        "template<bool N> __device__ int f(int(*)[N]){return int(N);}__global__ void kernel(int*out){int a[1][3]{};out[0]=f(a);}",
        "template<short N> __device__ int f(int(*)[N]){return int(N);}__global__ void kernel(int*out){int a[1][32768]{};out[0]=f(a);}",
        "template<int N> __device__ int f(int(*)[N]){return N;}__global__ void kernel(int*out){out[0]=f(nullptr);}",
        "template<int N=3> __device__ int f(int(*)[N]){return N;}__global__ void kernel(int*out){out[0]=f(nullptr);}",
        "template<int N> __device__ int f(int(*)[N]){return N;}__global__ void kernel(int*out){out[0]=f<0>(nullptr);}",
        "template<class T,int N,int M> __device__ int f(T(*)[N][M+0]){return N;}__global__ void kernel(){}",
        "template<int N> __device__ int f(int(*)[N+1]){return N;}__global__ void kernel(){}",
        "template<int N> __device__ int f(int(*)[(N)]){return N;}__global__ void kernel(){}",
        "template<int N,int M> __device__ int f(int(*)[N][M+0]){return N;}__global__ void kernel(){}",
    ] { reject(source); }
}
