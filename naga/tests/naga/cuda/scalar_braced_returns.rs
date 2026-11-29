use super::helpers::validate;
use naga::front::cuda::{parse_str, Options};

#[test]
fn cuda_scalar_braced_returns_accept_portable_empty_single_and_trailing_lists() {
    let (module, _) = validate(
        r#"
        __device__ int signed_value(){return {-7};}
        __device__ unsigned word(){return {11,};}
        __device__ float real(){return {13};}
        __device__ bool bit(){return {1};}
        __device__ int zero_int(){return {};}
        __device__ unsigned zero_word(){return {};}
        __device__ float zero_real(){return {};}
        __device__ bool zero_bit(){return {};}
        __global__ void kernel(int*out){out[0]=signed_value();out[1]=int(word());out[2]=int(real());out[3]=int(bit());out[4]=zero_int()+int(zero_word())+int(zero_real())+int(zero_bit());}
    "#,
    );
    for (name, scalar) in [
        ("signed_value", naga::Scalar::I32),
        ("word", naga::Scalar::U32),
        ("real", naga::Scalar::F32),
        ("bit", naga::Scalar::BOOL),
    ] {
        let (_, function) = module
            .functions
            .iter()
            .find(|(_, function)| function.name.as_deref() == Some(name))
            .unwrap();
        assert_eq!(
            module.types[function.result.as_ref().unwrap().ty].inner,
            naga::TypeInner::Scalar(scalar)
        );
    }
}

#[test]
fn cuda_scalar_braced_returns_execute_once_in_reference_expansion_and_forward_calls() {
    validate(
        r#"
        __device__ int observe(int&counter,bool early);
        __device__ int wrapper(int&counter,bool early){return {observe(counter,early)};}
        __device__ int observe(int&counter,bool early){if(early)return {++counter};counter+=3;return {++counter};}
        __global__ void kernel(int*out,unsigned flag){int counter=0;out[0]=wrapper(counter,flag!=0);out[1]=counter;out[2]=wrapper(counter,false);out[3]=counter;}
    "#,
    );
}

#[test]
fn cuda_scalar_braced_returns_use_concrete_template_result_and_copy_list_bool() {
    validate(
        r#"
        template<class T> __device__ T copied(T value){return {value};}
        __device__ bool direct_null(){return bool{nullptr};}
        __global__ void kernel(unsigned*out){out[0]=unsigned(copied(7));out[1]=copied(11u);out[2]=unsigned(copied(13.0f));out[3]=unsigned(copied(true));out[4]=unsigned(direct_null());}
    "#,
    );
    for source in [
        "__device__ bool f(){return {nullptr};}",
        "__device__ bool f(){return {2};}",
        "__device__ bool f(int x){return {x};}",
        "__device__ float f(int x){return {x};}",
        "__device__ int f(){return {1.0f};}",
        "__device__ unsigned f(){return {-1};}",
    ] {
        assert!(
            parse_str(
                &format!("{source} __global__ void kernel(){{}}"),
                &Options::default()
            )
            .is_err(),
            "{source}"
        );
    }
}

#[test]
fn cuda_scalar_braced_returns_keep_arity_and_non_scalar_context_rejections() {
    for source in [
        "__device__ int f(){return {1,2};}",
        "__device__ int f(){return {{1}};}",
        "__device__ int f(){return {1}, 2;}",
        "__device__ void f(){return {};}",
        "__global__ void kernel(){return {1};}",
        "__device__ int2 f(){return {1,2,3};}",
    ] {
        let source = if source.contains("__global__") {
            source.to_string()
        } else {
            format!("{source} __global__ void kernel(){{}}")
        };
        let error = parse_str(&source, &Options::default()).unwrap_err();
        let range = error.span.to_range().unwrap();
        assert!(
            !range.is_empty() && source.get(range).is_some(),
            "{source}: {error}"
        );
    }
}
