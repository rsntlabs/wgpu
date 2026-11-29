use naga::front::cuda::{parse_str, Options};
use naga::valid::Capabilities;

use super::helpers::validate_with_options_and_capabilities;

fn validate(source: &str) -> naga::Module {
    validate_with_options_and_capabilities(source, &Options::default(), Capabilities::SHADER_INT16)
        .0
}

fn reject(body: &str) {
    let source = format!("__global__ void kernel(int input, unsigned short word) {{{body}}}");
    let error = parse_str(&source, &Options::default()).unwrap_err();
    let range = error.span.to_range().unwrap();
    assert!(
        !range.is_empty() && source.get(range).is_some(),
        "{source}: {error}"
    );
}

#[test]
fn cuda_scalar16_braced_assignment_accepts_exact_ranges_and_preserves_source_type() {
    let module = validate(
        r#"
        using Signed=short;using Word=unsigned short;
        __device__ int kind(short value){return 1;}
        __device__ int kind(unsigned short value){return 2;}
        __device__ int kind(int value){return 3;}
        __global__ void kernel(int*out) {
            Signed a=0;a={-32768};out[0]=int(a);a={32767,};out[1]=int(a);
            Word b=0;b={65535};out[2]=int(b);
            out[3]=kind(a={7});out[4]=kind(b={11});
            decltype(a) copy=0;copy={a};out[5]=kind(copy);
            a={};b={};out[6]=int(a);out[7]=int(b);
        }
    "#,
    );
    let mut tags = Vec::new();
    naga::proc::any_statement(&module.entry_points[0].function.body, &mut |statement| {
        if let naga::Statement::Call { function, .. } = statement {
            let callee = &module.functions[*function];
            naga::proc::any_statement(&callee.body, &mut |statement| {
                if let naga::Statement::Return { value: Some(value) } = statement {
                    let naga::Expression::Literal(naga::Literal::I32(tag)) =
                        callee.expressions[*value]
                    else {
                        panic!("expected overload tag");
                    };
                    tags.push(tag);
                }
                false
            });
        }
        false
    });
    assert_eq!(tags, [1, 2, 1]);
}

#[test]
fn cuda_scalar16_braced_assignment_keeps_two_byte_storage_and_feature_gate() {
    let module = validate(
        r#"
        __global__ void kernel(short*signed_out,unsigned short*unsigned_out) {
            signed_out[1]={-32768};unsigned_out[1]={65535};
        }
    "#,
    );
    for (binding, scalar) in [(0, naga::Scalar::I16), (1, naga::Scalar::U16)] {
        let (_, global) = module
            .global_variables
            .iter()
            .find(|(_, global)| global.binding == Some(naga::ResourceBinding { group: 0, binding }))
            .unwrap();
        let naga::TypeInner::Array {
            base,
            stride: 2,
            size: naga::ArraySize::Dynamic,
        } = module.types[global.ty].inner
        else {
            panic!("expected2byte runtime stride");
        };
        assert_eq!(module.types[base].inner, naga::TypeInner::Scalar(scalar));
    }
    let error =
        naga::valid::Validator::new(naga::valid::ValidationFlags::all(), Capabilities::empty())
            .validate(&module)
            .unwrap_err();
    assert!(format!("{error:?}").contains("SHADER_INT16"), "{error:?}");
}

#[test]
fn cuda_scalar16_braced_assignment_sequences_rhs_and_returns_original_reference() {
    validate(
        r#"
        __device__ short next(unsigned&counter){return short(++counter*3u);}
        __global__ void kernel(unsigned*out,unsigned flag) {
            short values[3]={31,37,41};unsigned cursor=0u,counter=0u;
            values[cursor++]={(cursor=1u,next(counter))};
            out[0]=cursor;out[1]=counter;out[2]=unsigned(values[0]);out[3]=unsigned(values[1]);
            short a=1,b=2;short&result=(a=b={7});result=11;
            out[4]=unsigned(a);out[5]=unsigned(b);
            (flag?a:b)={13};out[6]=unsigned(a);out[7]=unsigned(b);
            (void)(a={next(counter)});out[8]=unsigned(a);out[9]=counter;
        }
    "#,
    );
}

#[test]
fn cuda_scalar16_braced_assignment_rejects_narrowing_and_outside_scope() {
    for body in [
        "short a=0;a={32768};",
        "short a=0;a={-32769};",
        "unsigned short a=0;a={65536};",
        "unsigned short a=0;a={-1};",
        "short a=0;a={input};",
        "short a=0;a={word};",
        "short a=0;a={a+1};",
        "unsigned short a=0;a={a+1};",
        "short a=0;a={1.0f};",
        "short a=0;a={1,2};",
        "short a=0;a={{1}};",
        "const short a=1;a={2};",
        "unsigned short a=0;a+={1};",
    ] {
        reject(body);
    }
}
