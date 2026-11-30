use naga::front::cuda::Options;
use naga::valid::{Capabilities, ModuleInfo};
use naga::{Expression, Literal, Module, Scalar, ScalarKind, TypeInner};

use super::helpers::{root_expression, validate, validate_with_options_and_capabilities};

fn portable_module(source: &str) -> Module {
    let (module, _) = validate(source);
    for function in module
        .entry_points
        .iter()
        .map(|entry| &entry.function)
        .chain(module.functions.iter().map(|(_, function)| function))
    {
        assert!(function.expressions.iter().all(|(_, expression)| {
            match *expression {
                Expression::Literal(Literal::I64(_) | Literal::U64(_)) => false,
                Expression::As { target, .. } => target.width != 8,
                _ => true,
            }
        }));
    }
    module
}

fn entry_has_literal(module: &Module, literal: Literal) -> bool {
    module.entry_points[0]
        .function
        .expressions
        .iter()
        .any(|(_, expression)| *expression == Expression::Literal(literal))
}

fn wide_index_casts(module: &Module, info: &ModuleInfo) -> usize {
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
fn cuda_portable_constant_pointer_offsets_lower_direct_query_subscripts() {
    let module = portable_module(
        r#"
        __global__ void read(const int (*rows)[4][3],int*out){
            out[0]=rows[sizeof(int)-1][alignof(int)-1][2];
        }
        "#,
    );
    assert!(entry_has_literal(&module, Literal::U32(3)));
}

#[test]
fn cuda_portable_constant_pointer_offsets_lower_commuted_subscripts_and_arithmetic() {
    let module = portable_module(
        r#"
        __global__ void read(int*out){
            int values[4]{13,29,41,53};
            const int* const p=values;
            out[0]=p[2ULL];
            out[1]=1LL[p];
            out[2]=*(p+3LL);
            out[3]=*(2UL+p);
            out[4]=*(p+0L);
        }
        "#,
    );
    assert!(entry_has_literal(&module, Literal::U32(2)));
}

#[test]
fn cuda_portable_constant_pointer_offsets_keep_negative_offsets_and_one_past_formation() {
    let module = portable_module(
        r#"
        __device__ int previous(const int*p){return p[-1];}
        __global__ void read(int*out){
            int values[4]{13,29,41,53};
            const int* const interior=&values[2];
            out[0]=interior[-1LL];
            out[1]=*(interior-1ULL);
            out[2]=*(interior- -1LL);
            out[3]=previous(values+4LL);
            out[4]=previous(&values[4ULL]);
        }
        "#,
    );
    assert!(entry_has_literal(&module, Literal::I32(-1)));
    assert!(entry_has_literal(&module, Literal::U32(4)));
}

#[test]
fn cuda_portable_constant_pointer_offsets_retain_wide_fallback_when_out_of_range() {
    for (body, literal) in [
        ("int values[3]{};out[0]=*(values+-1LL);", Literal::I64(1)),
        ("int values[3]{};out[0]=*(values+4LL);", Literal::I64(4)),
        ("int values[3]{};out[0]=*(values-1ULL);", Literal::U64(1)),
        ("out[0]=input[2147483648LL];", Literal::I64(2147483648)),
        ("out[0]=input[-2147483649LL];", Literal::I64(2147483649)),
        ("out[0]=input[4294967298ULL];", Literal::U64(4294967298)),
    ] {
        let source = format!("__global__ void read(const int* input,int*out){{{body}}}");
        let (module, info) = validate_with_options_and_capabilities(
            &source,
            &Options::default(),
            Capabilities::SHADER_INT64,
        );
        assert_eq!(wide_index_casts(&module, &info), 1, "{body}");
        assert!(entry_has_literal(&module, literal), "{body}");
    }
}

#[test]
fn cuda_portable_constant_pointer_offsets_capture_effectful_indices_once() {
    let (module, info) = validate_with_options_and_capabilities(
        r#"
        __global__ void read(const int* input,int*out,unsigned start){
            unsigned cursor=start;
            out[0]=input[(cursor++,1LL)];
            out[1]=int(cursor);
        }
        "#,
        &Options::default(),
        Capabilities::SHADER_INT64,
    );
    assert_eq!(wide_index_casts(&module, &info), 1);
    assert!(entry_has_literal(&module, Literal::I64(1)));

    let function = &module.entry_points[0].function;
    let mut increments = 0;
    naga::proc::any_statement(&function.body, &mut |statement| {
        if let naga::Statement::Store { pointer, value } = *statement {
            let root = root_expression(function, pointer);
            if matches!(function.expressions[root], Expression::LocalVariable(local) if function.local_variables[local].name.as_deref() == Some("cursor"))
                && matches!(
                    function.expressions[value],
                    Expression::Binary {
                        op: naga::BinaryOperator::Add,
                        ..
                    }
                )
            {
                increments += 1;
            }
        }
        false
    });
    assert_eq!(increments, 1);
}
