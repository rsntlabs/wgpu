use naga::front::cuda::Options;
use naga::valid::{Capabilities, ModuleInfo};
use naga::{BinaryOperator, Expression, Literal, Module, Scalar, ScalarKind, Statement, TypeInner};

use super::helpers::{root_expression, validate, validate_with_options_and_capabilities};

fn wide_amount_casts(module: &Module, info: &ModuleInfo) -> usize {
    let types = info.get_entry_point(0);
    module.entry_points[0]
        .function
        .expressions
        .iter()
        .filter(|(_, expression)| {
            let Expression::As {
                expr,
                target: Scalar::U32,
            } = **expression
            else {
                return false;
            };
            matches!(
                types[expr].ty.inner_with(&module.types),
                TypeInner::Scalar(Scalar {
                    kind: ScalarKind::Uint | ScalarKind::Sint,
                    width: 8,
                })
            )
        })
        .count()
}

#[test]
fn cuda_portable_wide_pointer_updates_narrow_exact_signed_and_unsigned_amounts() {
    let (module, _) = validate(
        r#"
        __global__ void read(int*out){
            int values[7]{3,5,7,11,13,17,19};
            const int* pointer=values+1;
            pointer += sizeof(int)-1;
            out[0]=*pointer;
            (pointer -= -1LL) -= 2ULL;
            out[1]=*pointer;
            pointer += -1L;
            pointer += 0UL;
            out[2]=*pointer;
        }
        "#,
    );
    let function = &module.entry_points[0].function;
    for expected in [Literal::U32(3), Literal::I32(-1), Literal::U32(2)] {
        assert!(function
            .expressions
            .iter()
            .any(|(_, expression)| *expression == Expression::Literal(expected)));
    }
}

#[test]
fn cuda_portable_wide_pointer_updates_retain_local_and_storage_caller_origins() {
    let (module, _) = validate(
        r#"
        template<class T> __device__ void change(T* cursor){
            (cursor += sizeof(T)-1) -= -1LL;
            *cursor=73;
        }
        __global__ void read(int* input,int*out){
            int values[6]{3,5,7,11,13,17};
            int* local=values;
            int* storage=input;
            change(local);
            change(storage);
            out[0]=*local;
            out[1]=*storage;
            out[2]=values[4];
            out[3]=input[4];
        }
        "#,
    );
    let function = &module.entry_points[0].function;
    let mut origins = Vec::new();
    naga::proc::any_statement(&function.body, &mut |statement| {
        if let Statement::Store { pointer, value } = *statement {
            if function.expressions[value] == Expression::Literal(Literal::I32(73)) {
                origins.push(
                    match function.expressions[root_expression(function, pointer)] {
                        Expression::LocalVariable(local) => {
                            function.local_variables[local].name.as_deref().unwrap()
                        }
                        Expression::GlobalVariable(global) => {
                            let global = &module.global_variables[global];
                            assert_eq!(
                                global.binding,
                                Some(naga::ResourceBinding {
                                    group: 0,
                                    binding: 0,
                                })
                            );
                            global.name.as_deref().unwrap()
                        }
                        ref other => panic!("unexpected caller origin {other:?}"),
                    },
                );
            }
        }
        false
    });
    assert_eq!(origins, ["values", "input"]);
}

#[test]
fn cuda_portable_wide_pointer_updates_keep_unrepresentable_amounts_wide() {
    for (update, literal) in [
        ("pointer += 2147483648LL;", Literal::I64(2147483648)),
        ("pointer -= -2147483649LL;", Literal::I64(2147483649)),
        ("pointer -= 4294967298ULL;", Literal::U64(4294967298)),
        ("pointer += 4294967296ULL+2ULL;", Literal::U64(4294967296)),
    ] {
        let source = format!(
            "__global__ void read(const int* input,int*out){{const int* pointer=input;{update}out[0]=*pointer;}}"
        );
        let (module, info) = validate_with_options_and_capabilities(
            &source,
            &Options::default(),
            Capabilities::SHADER_INT64,
        );
        assert_eq!(wide_amount_casts(&module, &info), 1, "{update}");
        assert!(module.entry_points[0]
            .function
            .expressions
            .iter()
            .any(|(_, expression)| *expression == Expression::Literal(literal)));
    }
}

#[test]
fn cuda_portable_wide_pointer_updates_preserve_dynamic_wide_amounts() {
    let (module, info) = validate_with_options_and_capabilities(
        r#"
        __global__ void read(const int* input,int*out,long long add,unsigned long long subtract){
            const int* pointer=input;
            pointer += add;
            out[0]=*pointer;
            pointer -= subtract;
            out[1]=*pointer;
        }
        "#,
        &Options::default(),
        Capabilities::SHADER_INT64,
    );
    assert_eq!(wide_amount_casts(&module, &info), 2);
}

#[test]
fn cuda_portable_wide_pointer_updates_evaluate_effectful_rhs_before_lhs_and_update() {
    let (module, info) = validate_with_options_and_capabilities(
        r#"
        __global__ void read(const int* input,int*out,unsigned start){
            const int* pointer=input;
            unsigned order=start;
            ((order+=1u),pointer) += ((order*=8u),1LL);
            out[0]=*pointer;
            out[1]=int(order);
        }
        "#,
        &Options::default(),
        Capabilities::SHADER_INT64,
    );
    assert_eq!(wide_amount_casts(&module, &info), 1);
    let function = &module.entry_points[0].function;
    let order = function
        .body
        .iter()
        .filter_map(|statement| {
            let Statement::Store { pointer, value } = *statement else {
                return None;
            };
            let Expression::LocalVariable(local) =
                function.expressions[root_expression(function, pointer)]
            else {
                return None;
            };
            let name = function.local_variables[local].name.as_deref()?;
            let Expression::Binary { op, .. } = function.expressions[value] else {
                return None;
            };
            matches!(name, "order" | "pointer").then_some((name, op))
        })
        .collect::<Vec<_>>();
    assert_eq!(
        order,
        [
            ("order", BinaryOperator::Multiply),
            ("order", BinaryOperator::Add),
            ("pointer", BinaryOperator::Add),
        ]
    );
}
