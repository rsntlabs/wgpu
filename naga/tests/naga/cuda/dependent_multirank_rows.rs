use super::helpers::validate;
use super::stdint64_header::call_tags;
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
fn cuda_dependent_multirank_rows_merge_spellings_deduce_base_and_capture_arguments() {
    validate(
        r#"
        constexpr unsigned Planes=2u;
        constexpr unsigned Columns=3u;
        template<class T> __device__ T sample(const T values[][Planes][Columns],unsigned&counter);
        template<class U> __device__ U sample(const U(*values)[Planes][Columns],unsigned&counter){++counter;U value=values[0][1][2];return value;}
        __global__ void kernel(unsigned*out){int a[2][2][3]{};a[1][1][2]=31;unsigned cursor=1u,counter=0u;out[0]=unsigned(sample(a+cursor++,counter));out[1]=cursor;out[2]=counter;float b[2][2][3]{};b[0][1][2]=37.0f;{constexpr unsigned Columns=7u;out[3]=unsigned(sample<float>(b,counter));}out[4]=counter;}
    "#,
    );
}

#[test]
fn cuda_dependent_multirank_rows_order_full_shape_before_shorter_and_generic() {
    let (module, _) = validate(
        r#"
        template<int Value> __device__ int tag(){return Value;}
        template<class T> __device__ int choose(T*){return tag<1>();}
        template<class T> __device__ int choose(T(*)[2]){return tag<2>();}
        template<class T> __device__ int choose(T(*)[2][3]){return tag<3>();}
        template<class T> __device__ int cv(T(*)[2][3]){return tag<4>();}
        template<class T> __device__ int cv(const T(*)[2][3]){return tag<5>();}
        template<class T> __device__ int repeated(T(*)[2],T(*)[4]){return tag<6>();}
        template<class U> __device__ int repeated(U(*)[2][3],U(*)[4][3]){return tag<7>();}
        __global__ void kernel(int*out){int a[2][2][3]{};const int b[2][2][3]{};out[0]=choose(a);out[1]=choose(b);out[2]=cv(a);out[3]=cv(b);int other[2][4][3]{};out[4]=repeated(a,other);}
    "#,
    );
    assert_eq!(
        call_tags(&module, &module.entry_points[0].function.body),
        [3, 3, 4, 5, 7]
    );
    for reverse in [false, true] {
        let dependent =
            "template<class T> __device__ int fixed(T(*)[2][3]){return T::must_not_instantiate;}";
        let concrete = "template<int Tag=0> __device__ int fixed(int(*)[2][3]){return 7;}";
        let declarations = if reverse {
            format!("{concrete}{dependent}")
        } else {
            format!("{dependent}{concrete}")
        };
        validate(&format!("{declarations}__global__ void kernel(int*out){{int values[2][2][3]{{}};out[0]=fixed(values);}}"));
    }
}

#[test]
fn cuda_dependent_multirank_rows_repeat_types_and_preserve_object_const() {
    validate(
        r#"
        template<class T> __device__ int repeated(const T(*rows)[2][3],T value){return int(rows[0][1][2])+int(value);}
        template<class T> __device__ void fixed(T(*const rows)[2][3]){rows[0][1][2]=T(41);}
        __global__ void kernel(int*out){int a[2][2][3]{};const int b[2][2][3]={{{3,5,7},{11,13,17}},{{19,23,29},{31,37,41}}};fixed(a);out[0]=a[0][1][2];out[1]=repeated(b,1);}
    "#,
    );
}

#[test]
fn cuda_dependent_multirank_rows_keep_kernel_shapes_and_explicit_directives() {
    let (module, _) = validate(
        r#"
        template<class T> __global__ void multi_rows(const T input[][2][3],int output[][2]);
        template<class U> __global__ void multi_rows(const U(*input)[2][3],int(*output)[2]){unsigned lane=threadIdx.x;output[lane][0]=int(input[lane][1][2]);output[lane][1]=int(input[lane][0][0]);}
        template __global__ void multi_rows<int>(const int(*)[2][3],int(*)[2]);
        template __global__ void multi_rows<float>(const float[][2][3],int[][2]);
    "#,
    );
    assert_eq!(
        module
            .entry_points
            .iter()
            .map(|entry| entry.name.as_str())
            .collect::<Vec<_>>(),
        ["multi_rows<int>", "multi_rows<float>"]
    );
    for (_, global) in module
        .global_variables
        .iter()
        .filter(|(_, g)| g.binding.is_some())
    {
        let binding = global.binding.as_ref().unwrap().binding;
        let expected = if binding == 0 { 24 } else { 8 };
        let naga::TypeInner::Array {
            base: row,
            stride,
            size: naga::ArraySize::Dynamic,
        } = module.types[global.ty].inner
        else {
            panic!("dynamic outer array");
        };
        assert_eq!(stride, expected);
        if binding == 0 {
            let naga::TypeInner::Array {
                base: inner,
                stride: 12,
                size: naga::ArraySize::Constant(two),
            } = module.types[row].inner
            else {
                panic!("retained outer extent2");
            };
            assert_eq!(two.get(), 2);
            let naga::TypeInner::Array {
                stride: 4,
                size: naga::ArraySize::Constant(three),
                ..
            } = module.types[inner].inner
            else {
                panic!("retained inner extent3");
            };
            assert_eq!(three.get(), 3);
        }
    }
}

#[test]
fn cuda_dependent_multirank_rows_respect_cv_priority_and_selected_array_error() {
    let source="template<class T> __device__ int choose(T(*)[2]){return 1;}template<class T> __device__ int choose(const T(*)[2][3]){return 2;}__global__ void kernel(int*out){int values[2][2][3]{};out[0]=choose(values);}";
    let error = parse_str(source, &Options::default()).unwrap_err();
    assert_eq!(
        error.message,
        "template array types and array reference parameters are unsupported"
    );
    validate("template<class T> __device__ int choose(T(*)[2]){return 1;}template<class T> __device__ int choose(const T(*)[2][3]){return 2;}__global__ void kernel(int*out){const int values[2][2][3]{};out[0]=choose(values);}");
    let ambiguous = "template<class T> __device__ int choose(const T(*)[2]){return 1;}template<class T> __device__ int choose(T(*)[2][3]){return 2;}__global__ void kernel(){const int values[2][2][3]{};choose(values);}";
    let error = parse_str(ambiguous, &Options::default()).unwrap_err();
    assert!(
        error.message.contains("ambiguous function template"),
        "{error}"
    );
}

#[test]
fn cuda_dependent_multirank_rows_reject_mismatched_order_repeats_and_nonfixed_bounds() {
    for source in [
        "template<class T> __device__ void f(T(*)[2][3],T){}__global__ void kernel(){const int a[2][2][3]{};f(a,1);}",
        "template<class T> __device__ void f(T(*)[2][3]){}__global__ void kernel(){int a[2][3][2]{};f(a);}",
        "template<class T> __device__ void f(T(*)[2][3]){}__global__ void kernel(){const int a[2][2][3]{};f<int>(a);}",
        "template<class T,int N,int M> __device__ void f(T(*)[N][M+0]){}__global__ void kernel(){}",
        "template<class T> __device__ void f(T(*)[2][]){}__global__ void kernel(){}",
        "template<class T> __device__ void f(T(*)[0][3]){}__global__ void kernel(){}",
        "template<class T> __device__ int f(T(*)[2][3],T){return 1;}template<class U> __device__ int f(int(*)[2][3],U){return 2;}__global__ void kernel(){int a[2][2][3]{};f(a,1);}",
    ] {reject(source);}
    let declaration = |rank| {
        format!(
            "template<class T> __device__ void f(T(*rows){}){{}}__global__ void kernel(){{}}",
            "[1]".repeat(rank)
        )
    };
    validate(&declaration(64));
    let error = parse_str(&declaration(65), &Options::default()).unwrap_err();
    assert_eq!(error.message, "CUDA array rank limit exceeded");
}
