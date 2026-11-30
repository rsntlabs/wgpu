use naga::front::cuda::Options;
use naga::valid::{Capabilities, ModuleInfo};
use naga::{Expression, Function, Handle, Literal, Module, Scalar, ScalarKind, TypeInner};

use super::helpers::{root_expression, validate, validate_with_options_and_capabilities};

fn direct_index(function: &Function, mut handle: Handle<Expression>) -> Option<u32> {
    loop {
        match function.expressions[handle] {
            Expression::As {
                expr,
                target: Scalar::U32,
            } => handle = expr,
            Expression::Literal(Literal::I32(value)) => return u32::try_from(value).ok(),
            Expression::Literal(Literal::U32(value)) => return Some(value),
            _ => return None,
        }
    }
}

fn direct_indices(function: &Function) -> Vec<u32> {
    function
        .expressions
        .iter()
        .filter_map(|(_, expression)| match *expression {
            Expression::Access { index, .. } => direct_index(function, index),
            Expression::AccessIndex { index, .. } => Some(index),
            _ => None,
        })
        .collect()
}

fn assert_portable_indices(source: &str, control: &str) {
    let (control, _) = validate(control);
    let (module, _) = validate(source);
    let function = &module.entry_points[0].function;
    assert!(function.expressions.iter().all(|(_, expression)| {
        match *expression {
            Expression::Literal(Literal::I64(_) | Literal::U64(_)) => false,
            Expression::As { target, .. } => target.width != 8,
            _ => true,
        }
    }));
    assert_eq!(
        direct_indices(function),
        direct_indices(&control.entry_points[0].function),
        "{source}"
    );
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
fn cuda_portable_constant_indices_lower_size_and_alignment_of_retained_rows() {
    let source = |row: &str, column: &str| {
        format!(
            "__global__ void read(const int(*rows)[4][4][3],int*out){{out[0]=rows[0][{row}][{column}][2];}}"
        )
    };
    assert_portable_indices(
        &source("sizeof(int)-1", "alignof(int)-1"),
        &source("3u", "3u"),
    );
}

#[test]
fn cuda_portable_constant_indices_lower_exact_wide_literals_in_local_and_retained_arrays() {
    let source = |index: &str| {
        format!(
            "__global__ void read(const int rows[][4],int*out){{int local[4]{{1,2,3,4}};out[0]=local[{index}];out[1]=rows[0][{index}];}}"
        )
    };
    for (wide, narrow) in [
        ("sizeof(int)-1", "3u"),
        ("alignof(int)-2", "2u"),
        ("1L", "1u"),
        ("2ULL", "2u"),
        ("0LL", "0u"),
        ("0UL", "0u"),
        ("3LL-1LL", "2u"),
    ] {
        assert_portable_indices(&source(wide), &source(narrow));
    }
}

#[test]
fn cuda_portable_constant_indices_keep_wide_fallback_outside_known_bounds() {
    for (index, literal) in [
        ("-1L", Literal::I64(1)),
        ("4UL", Literal::U64(4)),
        ("4294967298UL", Literal::U64(4294967298)),
        ("4294967296UL+2UL", Literal::U64(4294967296)),
    ] {
        let source = format!(
            "__global__ void read(const int rows[][4],int*out){{int local[4]{{}};out[0]=local[{index}];out[1]=rows[0][{index}];}}"
        );
        let (module, info) = validate_with_options_and_capabilities(
            &source,
            &Options::default(),
            Capabilities::SHADER_INT64,
        );
        assert_eq!(wide_index_casts(&module, &info), 2, "{index}");
        assert!(module.entry_points[0]
            .function
            .expressions
            .iter()
            .any(|(_, expression)| *expression == Expression::Literal(literal)));
    }
}

#[test]
fn cuda_portable_constant_indices_preserve_side_effects_of_wide_fallback() {
    let (module, info) = validate_with_options_and_capabilities(
        r#"
        __global__ void read(const int rows[][4],int*out,unsigned start){
            unsigned cursor=start;
            out[0]=rows[0][(cursor++,2UL)];
            out[1]=int(cursor);
        }
        "#,
        &Options::default(),
        Capabilities::SHADER_INT64,
    );
    assert_eq!(wide_index_casts(&module, &info), 1);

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
