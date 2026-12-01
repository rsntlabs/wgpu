use naga::front::cuda::{parse_str, Options};
use naga::valid::{Capabilities, ModuleInfo};
use naga::{BinaryOperator, Expression, Literal, Module, Scalar, ScalarKind, Statement, TypeInner};

use super::helpers::{
    root_expression, source_binding_initializer, validate, validate_with_options_and_capabilities,
};

fn wide_integer_cast_targets(module: &Module, info: &ModuleInfo) -> Vec<Scalar> {
    let types = info.get_entry_point(0);
    module.entry_points[0]
        .function
        .expressions
        .iter()
        .filter_map(|(_, expression)| {
            let Expression::As { expr, target } = *expression else {
                return None;
            };
            matches!(
                types[expr].ty.inner_with(&module.types),
                TypeInner::Scalar(Scalar {
                    kind: ScalarKind::Uint | ScalarKind::Sint,
                    width: 8,
                })
            )
            .then_some(target)
        })
        .collect()
}

#[test]
fn cuda_portable_constant_scalar_initializers_fold_copy_and_parenthesized_forms() {
    let (module, _) = validate(
        r#"
        __global__ void write(int* signed_out,unsigned* unsigned_out){
            using Word = unsigned;
            int size=sizeof(int);
            int aligned(alignof(int)-1);
            int smallest(-2147483648LL);
            int biggest=2147483647ULL;
            Word adjusted=sizeof(Word)+1UL;
            Word signed_max(4294967295LL);
            Word unsigned_max=4294967295ULL;
            Word zero(0LL);
            signed_out[0]=size;
            signed_out[1]=aligned;
            signed_out[2]=smallest;
            signed_out[3]=biggest;
            unsigned_out[0]=adjusted;
            unsigned_out[1]=signed_max;
            unsigned_out[2]=unsigned_max;
            unsigned_out[3]=zero;
        }
        "#,
    );
    let function = &module.entry_points[0].function;
    for (name, literal) in [
        ("size", Literal::I32(4)),
        ("aligned", Literal::I32(3)),
        ("smallest", Literal::I32(i32::MIN)),
        ("biggest", Literal::I32(i32::MAX)),
        ("adjusted", Literal::U32(5)),
        ("signed_max", Literal::U32(u32::MAX)),
        ("unsigned_max", Literal::U32(u32::MAX)),
        ("zero", Literal::U32(0)),
    ] {
        let value = source_binding_initializer(function, name);
        assert_eq!(function.expressions[value], Expression::Literal(literal));
    }
}

#[test]
fn cuda_portable_constant_scalar_initializers_cover_condition_and_reference_locals() {
    let (module, _) = validate(
        r#"
        template<class T> __device__ void change(T& value){value+=1;}
        __global__ void write(int*out){
            int count=alignof(int);
            change(count);
            out[0]=count;
            if(int flag=sizeof(int)-3){
                change(flag);
                out[1]=flag;
            }
            switch(unsigned which=3LL){
                case 3u: out[2]=int(which); break;
                default: out[2]=0; break;
            }
        }
        "#,
    );
    let function = &module.entry_points[0].function;
    let mut mutable_locals = Vec::new();
    naga::proc::any_statement(&function.body, &mut |statement| {
        if let Statement::Store { pointer, value } = *statement {
            if let Expression::LocalVariable(local) =
                function.expressions[root_expression(function, pointer)]
            {
                if matches!(
                    function.expressions[value],
                    Expression::Binary {
                        op: BinaryOperator::Add,
                        ..
                    }
                ) {
                    mutable_locals.push(function.local_variables[local].name.as_deref());
                }
            }
        }
        false
    });
    assert_eq!(mutable_locals, [Some("count"), Some("flag")]);
}

#[test]
fn cuda_portable_constant_scalar_initializers_keep_wrapping_and_runtime_conversions() {
    let (module, info) = validate_with_options_and_capabilities(
        r#"
        __global__ void write(int* signed_out,unsigned* unsigned_out,long long runtime_i,unsigned long long runtime_u){
            int past_max=2147483648ULL;
            int unsigned_max(18446744073709551615ULL);
            int runtime_copy=runtime_u;
            unsigned negative(-1LL);
            unsigned too_wide=4294967296ULL;
            unsigned runtime_direct(runtime_i);
            signed_out[0]=past_max;
            signed_out[1]=unsigned_max;
            signed_out[2]=runtime_copy;
            unsigned_out[0]=negative;
            unsigned_out[1]=too_wide;
            unsigned_out[2]=runtime_direct;
        }
        "#,
        &Options::default(),
        Capabilities::SHADER_INT64,
    );
    assert_eq!(
        wide_integer_cast_targets(&module, &info),
        [
            Scalar::I32,
            Scalar::I32,
            Scalar::I32,
            Scalar::U32,
            Scalar::U32,
            Scalar::U32
        ]
    );
}

#[test]
fn cuda_portable_constant_scalar_initializers_preserve_effects_inside_loops() {
    let (module, info) = validate_with_options_and_capabilities(
        r#"
        __global__ void write(unsigned*out,unsigned start){
            unsigned counter=start;
            for(unsigned i=0;i<3;++i){
                unsigned value=((counter+=2u),7LL);
                out[i]=value+counter;
            }
            out[3]=counter;
        }
        "#,
        &Options::default(),
        Capabilities::SHADER_INT64,
    );
    assert_eq!(wide_integer_cast_targets(&module, &info), [Scalar::U32]);
    let function = &module.entry_points[0].function;
    let mut loop_stores = Vec::new();
    assert!(naga::proc::any_statement(
        &function.body,
        &mut |statement| {
            let Statement::Loop { body, .. } = statement else {
                return false;
            };
            naga::proc::any_statement(body, &mut |statement| {
                if let Statement::Store { pointer, .. } = *statement {
                    match function.expressions[root_expression(function, pointer)] {
                        Expression::LocalVariable(local) => {
                            if function.local_variables[local].name.as_deref() == Some("counter") {
                                loop_stores.push("counter");
                            }
                        }
                        Expression::GlobalVariable(_) => loop_stores.push("out"),
                        _ => {}
                    }
                }
                false
            });
            true
        }
    ));
    assert_eq!(loop_stores, ["counter", "out"]);
}

#[test]
fn cuda_portable_constant_scalar_initializers_preserve_inferred_types_and_list_checks() {
    let (module, info) = validate_with_options_and_capabilities(
        r#"
        __global__ void write(unsigned*out){
            auto width=sizeof(int);
            out[0]=static_cast<unsigned>(width);
        }
        "#,
        &Options::default(),
        Capabilities::SHADER_INT64,
    );
    let function = &module.entry_points[0].function;
    let width = source_binding_initializer(function, "width");
    assert_eq!(
        *info.get_entry_point(0)[width].ty.inner_with(&module.types),
        TypeInner::Scalar(Scalar::U64)
    );
    assert_eq!(wide_integer_cast_targets(&module, &info), [Scalar::U32]);
    for initializer in ["{2147483648ULL}", "={2147483648ULL}"] {
        let source =
            format!("__global__ void write(int*out){{int width{initializer};out[0]=width;}}");
        let error = parse_str(&source, &Options::default()).unwrap_err();
        assert!(error
            .to_string()
            .contains("narrowing conversion in initializer list"));
    }
}
