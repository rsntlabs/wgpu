use super::helpers::validate;
use naga::front::cuda::{parse_str, Options};

#[test]
fn cuda_nullptr_braced_returns_accept_empty_copy_and_trailing_lists_without_ir_result() {
    let (module, _) = validate(
        r#"
        using Null=decltype(nullptr);
        __device__ Null empty(){return {};}
        __device__ Null literal(){return {nullptr,};}
        __device__ Null zero(){return {0};}
        __device__ Null copied(Null value){return {value};}
        __global__ void kernel(unsigned*out){out[0]=unsigned(empty()==nullptr);out[1]=unsigned(literal()==nullptr);out[2]=unsigned(copied(nullptr)==nullptr);out[3]=unsigned(zero()==nullptr);}
    "#,
    );
    for name in ["empty", "literal", "zero", "copied"] {
        let (_, function) = module
            .functions
            .iter()
            .find(|(_, f)| f.name.as_deref() == Some(name))
            .unwrap();
        assert!(
            function.result.is_none(),
            "nullptr_t must retain erased result ABI"
        );
        assert!(
            function.arguments.is_empty(),
            "nullptr_t source params remain erased"
        );
    }
    assert_eq!(module.global_variables.len(), 1);
}

#[test]
fn cuda_nullptr_braced_returns_preserve_calls_and_reference_expansion_effects() {
    validate(
        r#"
        using Null=decltype(nullptr);
        __device__ Null step(unsigned&counter,bool early);
        __device__ Null step(unsigned&counter,bool early){if(early)return {(++counter,nullptr)};counter+=3u;return {(++counter,nullptr)};}
        __device__ Null wrapped(unsigned&counter,bool early){return {step(counter,early)};}
        __global__ void kernel(unsigned*out,unsigned flag){unsigned counter=0u;out[0]=unsigned(wrapped(counter,flag!=0)==nullptr);out[1]=counter;(void)wrapped(counter,false);out[2]=counter;}
    "#,
    );
}

#[test]
fn cuda_nullptr_braced_returns_replay_concrete_templates_without_new_value_types() {
    validate(
        r#"
        using Null=decltype(nullptr);
        template<class T> __device__ T copied(T value){return {value};}
        __device__ Null branch(bool flag){if(flag)return {};return {copied(nullptr)};}
        __global__ void kernel(unsigned*out,unsigned flag){Null value=branch(flag!=0);out[0]=unsigned(value==nullptr);out[1]=unsigned(copied(nullptr)==nullptr);}
    "#,
    );
}

#[test]
fn cuda_nullptr_braced_returns_keep_type_arity_and_copy_list_errors() {
    for helper in [
        "using Null=decltype(nullptr);__device__ Null f(){return {0+0};}",
        "using Null=decltype(nullptr);__device__ Null f(){return {1};}",
        "using Null=decltype(nullptr);__device__ Null f(int*value){return {value};}",
        "using Null=decltype(nullptr);__device__ Null f(){return {nullptr,nullptr};}",
        "using Null=decltype(nullptr);__device__ Null f(){return {{nullptr}};}",
        "__device__ bool f(){return {nullptr};}",
        "__device__ void f(){return {};}",
    ] {
        let source = format!("{helper} __global__ void kernel(){{}}");
        let error = parse_str(&source, &Options::default()).unwrap_err();
        let range = error.span.to_range().unwrap();
        assert!(
            !range.is_empty() && source.get(range).is_some(),
            "{source}: {error}"
        );
    }
}
