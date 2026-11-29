use naga::front::cuda::{parse_str, Options};
use naga::valid::Capabilities;

use super::helpers::validate_with_options_and_capabilities;

fn validate(source: &str) -> naga::Module {
    validate_with_options_and_capabilities(source, &Options::default(), Capabilities::SHADER_INT16)
        .0
}

#[test]
fn cuda_scalar16_braced_returns_preserve_exact_result_and_overload_types() {
    let module = validate(
        r#"
        using Signed=short;using Word=unsigned short;
        __device__ Signed minimum(){return {-32768};}
        __device__ Signed maximum(){return {32767,};}
        __device__ Word full_word(){return {65535};}
        __device__ Signed zero_signed(){return {};}
        __device__ Word zero_word(){return {};}
        __device__ int kind(short value){return 1;}
        __device__ int kind(unsigned short value){return 2;}
        __device__ int kind(int value){return 3;}
        __global__ void kernel(int*out){
            out[0]=kind(minimum());out[1]=kind(full_word());
            out[2]=int(maximum());out[3]=int(zero_signed())+int(zero_word());
        }
    "#,
    );
    for (name, scalar) in [
        ("minimum", naga::Scalar::I16),
        ("maximum", naga::Scalar::I16),
        ("full_word", naga::Scalar::U16),
        ("zero_signed", naga::Scalar::I16),
        ("zero_word", naga::Scalar::U16),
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
    // Only kind functions have an I32 literal return; inspect their calls directly.
    let mut tags = Vec::new();
    naga::proc::any_statement(&module.entry_points[0].function.body, &mut |statement| {
        if let naga::Statement::Call { function, .. } = statement {
            let callee = &module.functions[*function];
            if callee.name.as_deref() == Some("kind") {
                naga::proc::any_statement(&callee.body, &mut |statement| {
                    if let naga::Statement::Return { value: Some(value) } = statement {
                        let naga::Expression::Literal(naga::Literal::I32(tag)) =
                            callee.expressions[*value]
                        else {
                            panic!("expected kind tag");
                        };
                        tags.push(tag);
                    }
                    false
                });
            }
        }
        false
    });
    assert_eq!(tags, [1, 2]);
    let error =
        naga::valid::Validator::new(naga::valid::ValidationFlags::all(), Capabilities::empty())
            .validate(&module)
            .unwrap_err();
    assert!(format!("{error:?}").contains("SHADER_INT16"), "{error:?}");
}

#[test]
fn cuda_scalar16_braced_returns_replay_template_alias_and_reference_parameter_bodies() {
    validate(
        r#"
        using Signed=short;using Word=unsigned short;
        template<class T> __device__ T copied(T value){return {value};}
        __device__ Signed step(unsigned& counter,bool early);
        __device__ Signed wrap(unsigned& counter,bool early){return {step(counter,early)};}
        __device__ Signed step(unsigned& counter,bool early){if(early)return {short(++counter)};counter+=3u;return {short(++counter)};}
        __global__ void kernel(int*out,unsigned flag){
            unsigned counter=0u;out[0]=int(wrap(counter,flag!=0));out[1]=int(counter);
            out[2]=int(wrap(counter,false));out[3]=int(counter);
            out[4]=int(copied(Signed(-7)));out[5]=int(copied(Word(65535)));
        }
    "#,
    );
}

#[test]
fn cuda_scalar16_braced_returns_accept_representable_constants_not_runtime_narrowing() {
    validate(
        r#"
        __device__ short signed_copy(short input){return {input};}
        __device__ unsigned short unsigned_copy(unsigned short input){return {input,};}
        __device__ short constant_from_unsigned(){return {32767u};}
        __device__ unsigned short constant_from_signed(){return {65535};}
        __global__ void kernel(unsigned*out){out[0]=unsigned(signed_copy(short(7)));out[1]=unsigned(unsigned_copy((unsigned short)11));out[2]=unsigned(constant_from_unsigned());out[3]=unsigned(constant_from_signed());}
    "#,
    );
}

#[test]
fn cuda_scalar16_braced_returns_reject_range_loss_and_invalid_lists() {
    for helper in [
        "__device__ short f(){return {32768};}",
        "__device__ short f(){return {-32769};}",
        "__device__ unsigned short f(){return {65536};}",
        "__device__ unsigned short f(){return {-1};}",
        "__device__ short f(int value){return {value};}",
        "__device__ short f(unsigned short value){return {value};}",
        "__device__ unsigned short f(short value){return {value};}",
        "__device__ short f(short value){return {value+1};}",
        "__device__ unsigned short f(unsigned short value){return {value+1};}",
        "__device__ short f(){return {1.0f};}",
        "__device__ short f(){return {1,2};}",
        "__device__ short f(){return {{1}};}",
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
