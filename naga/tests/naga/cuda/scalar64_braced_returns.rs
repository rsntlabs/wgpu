use super::helpers::validate_with_options_and_capabilities;
use naga::front::cuda::{parse_str, Options};
use naga::valid::Capabilities;

fn validate(source: &str) -> naga::Module {
    validate_with_options_and_capabilities(source, &Options::default(), Capabilities::SHADER_INT64)
        .0
}

#[test]
fn cuda_scalar64_braced_returns_preserve_four_source_result_identities() {
    let module = validate(
        r#"
        #include <cstdint>
        __device__ long signed_long(){return {1};}
        __device__ unsigned long unsigned_long(){return {1};}
        __device__ long long signed_long_long(){return {1};}
        __device__ unsigned long long unsigned_long_long(){return {1};}
        __device__ std::int64_t alias_signed(){return {};}
        __device__ std::uint64_t alias_unsigned(){return {7,};}
        __device__ int kind(long value){return 1;}
        __device__ int kind(unsigned long value){return 2;}
        __device__ int kind(long long value){return 3;}
        __device__ int kind(unsigned long long value){return 4;}
        __global__ void kernel(int*out) {
            out[0]=kind(signed_long());out[1]=kind(unsigned_long());
            out[2]=kind(signed_long_long());out[3]=kind(unsigned_long_long());
            out[4]=kind(alias_signed());out[5]=kind(alias_unsigned());
        }
    "#,
    );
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
    assert_eq!(tags, [1, 2, 3, 4, 1, 2]);
    let error =
        naga::valid::Validator::new(naga::valid::ValidationFlags::all(), Capabilities::empty())
            .validate(&module)
            .unwrap_err();
    assert!(format!("{error:?}").contains("SHADER_INT64"), "{error:?}");
}

#[test]
fn cuda_scalar64_braced_returns_accept_extrema_and_full_range_widening() {
    validate(
        r#"
        __device__ long minimum_long(){return {-9223372036854775807L-1L};}
        __device__ unsigned long maximum_long(){return {18446744073709551615UL};}
        __device__ long long minimum_long_long(){return {-9223372036854775807LL-1LL};}
        __device__ unsigned long long maximum_long_long(){return {18446744073709551615ULL};}
        __device__ long widened_signed(int value){return {value};}
        __device__ long long widened_unsigned(unsigned value){return {value};}
        __device__ unsigned long widened_word(unsigned value){return {value};}
        __device__ unsigned long long positive_constant(){return {9223372036854775807L};}
        __device__ long representable_unsigned(){return {9223372036854775807ULL};}
        __global__ void kernel(unsigned long long*out,int signed_input,unsigned word){
            out[0]=static_cast<unsigned long long>(minimum_long());out[1]=maximum_long();
            out[2]=static_cast<unsigned long long>(minimum_long_long());out[3]=maximum_long_long();
            out[4]=static_cast<unsigned long long>(widened_signed(signed_input));
            out[5]=static_cast<unsigned long long>(widened_unsigned(word));out[6]=widened_word(word);
            out[7]=positive_constant();out[8]=static_cast<unsigned long long>(representable_unsigned());
        }
    "#,
    );
}

#[test]
fn cuda_scalar64_braced_returns_keep_template_and_expanded_reference_paths() {
    validate(
        r#"
        template<class T> __device__ T copied(T value){return {value};}
        __device__ long step(unsigned&counter,bool early);
        __device__ long wrap(unsigned&counter,bool early){return {step(counter,early)};}
        __device__ long step(unsigned&counter,bool early){if(early)return {long(++counter)};counter+=3u;return {long(++counter)};}
        __global__ void kernel(long*out,unsigned flag) {
            unsigned counter=0u;out[0]=wrap(counter,flag!=0);out[1]=long(counter);
            out[2]=wrap(counter,false);out[3]=long(counter);
            out[4]=copied(7L);out[5]=long(copied(11UL));
            out[6]=long(copied(13LL));out[7]=long(copied(17ULL));
        }
    "#,
    );
}

#[test]
fn cuda_scalar64_braced_returns_reject_range_loss_and_invalid_lists() {
    for helper in [
        "__device__ long f(){return {18446744073709551615ULL};}",
        "__device__ long long f(){return {18446744073709551615UL};}",
        "__device__ unsigned long f(){return {-1};}",
        "__device__ unsigned long long f(long value){return {value};}",
        "__device__ long f(unsigned long long value){return {value};}",
        "__device__ long long f(){return {1.0f};}",
        "__device__ long f(){return {1,2};}",
        "__device__ long f(){return {{1}};}",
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
