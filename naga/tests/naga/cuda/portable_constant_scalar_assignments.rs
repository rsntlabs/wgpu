use naga::front::cuda::Options;
use naga::valid::{Capabilities, ModuleInfo};
use naga::{BinaryOperator, Expression, Literal, Module, Scalar, ScalarKind, Statement, TypeInner};

use super::helpers::{root_expression, validate, validate_with_options_and_capabilities};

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
fn cuda_portable_constant_scalar_assignments_narrow_exact_same_and_cross_signed_values() {
    let (module, _) = validate(
        r#"
        __global__ void write(int* signed_out,unsigned* unsigned_out){
            signed_out[0]=sizeof(int);
            signed_out[1]=alignof(int)-1;
            signed_out[2]=-5LL;
            signed_out[3]=0UL;
            signed_out[4]=-2147483648LL;
            signed_out[5]=2147483647ULL;
            unsigned_out[0]=sizeof(int)+1UL;
            unsigned_out[1]=9LL;
            unsigned_out[2]=4294967295LL;
            unsigned_out[3]=4294967295ULL;
            unsigned_out[4]=0LL;
        }
        "#,
    );
    let function = &module.entry_points[0].function;
    let mut actual = [Vec::new(), Vec::new()];
    naga::proc::any_statement(&function.body, &mut |statement| {
        if let Statement::Store { pointer, value } = *statement {
            if let Expression::GlobalVariable(global) =
                function.expressions[root_expression(function, pointer)]
            {
                let binding = module.global_variables[global].binding.unwrap().binding;
                let Expression::Literal(literal) = function.expressions[value] else {
                    panic!("expected a narrowed assignment value");
                };
                actual[binding as usize].push(literal);
            }
        }
        false
    });
    assert_eq!(
        actual[0],
        [
            Literal::I32(4),
            Literal::I32(3),
            Literal::I32(-5),
            Literal::I32(0),
            Literal::I32(i32::MIN),
            Literal::I32(i32::MAX),
        ]
    );
    assert_eq!(
        actual[1],
        [
            Literal::U32(5),
            Literal::U32(9),
            Literal::U32(u32::MAX),
            Literal::U32(u32::MAX),
            Literal::U32(0),
        ]
    );
}

#[test]
fn cuda_portable_constant_scalar_assignments_preserve_reference_and_result_lvalue() {
    let (module, _) = validate(
        r#"
        __device__ void update(int& target){target=19ULL;}
        __global__ void write(int*out,bool choose){
            int first=11,second=13;
            int& result=(first=(second=sizeof(int)));
            result=-9LL;
            out[0]=first;
            out[1]=second;
            (choose?first:second)=7ULL;
            out[2]=(second=alignof(int));
            update((out[3]=4LL));
        }
        "#,
    );
    let function = &module.entry_points[0].function;
    let mut alias_destinations = Vec::new();
    naga::proc::any_statement(&function.body, &mut |statement| {
        if let Statement::Store { pointer, value } = *statement {
            if function.expressions[value] == Expression::Literal(Literal::I32(-9)) {
                let Expression::LocalVariable(root) =
                    function.expressions[root_expression(function, pointer)]
                else {
                    panic!("assignment result must refer to the source local");
                };
                alias_destinations.push(function.local_variables[root].name.as_deref().unwrap());
            }
        }
        false
    });
    assert_eq!(alias_destinations, ["first"]);
}

#[test]
fn cuda_portable_constant_scalar_assignments_keep_wrapping_and_runtime_conversions() {
    let (module, info) = validate_with_options_and_capabilities(
        r#"
        __global__ void write(int* signed_out,unsigned* unsigned_out,long long runtime_i,unsigned long long runtime_u){
            signed_out[0]=2147483648ULL;
            signed_out[1]=-2147483649LL;
            signed_out[2]=runtime_u;
            signed_out[3]=18446744073709551615ULL;
            unsigned_out[0]=-1LL;
            unsigned_out[1]=4294967296ULL;
            unsigned_out[2]=runtime_i;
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
            Scalar::I32,
            Scalar::U32,
            Scalar::U32,
            Scalar::U32
        ]
    );
}

#[test]
fn cuda_portable_constant_scalar_assignments_preserve_rhs_effects_and_order() {
    let (module, info) = validate_with_options_and_capabilities(
        r#"
        __global__ void write(int*out,unsigned start){
            unsigned order=start;
            out[(order+=1u)]=((order*=8u),3ULL);
            out[0]=int(order);
        }
        "#,
        &Options::default(),
        Capabilities::SHADER_INT64,
    );
    assert_eq!(wide_integer_cast_targets(&module, &info), [Scalar::I32]);
    let function = &module.entry_points[0].function;
    let mut order = Vec::new();
    naga::proc::any_statement(&function.body, &mut |statement| {
        if let Statement::Store { pointer, value } = *statement {
            match function.expressions[root_expression(function, pointer)] {
                Expression::LocalVariable(local)
                    if function.local_variables[local].name.as_deref() == Some("order") =>
                {
                    if let Expression::Binary { op, .. } = function.expressions[value] {
                        order.push(Some(op));
                    }
                }
                Expression::GlobalVariable(_) => order.push(None),
                _ => {}
            }
        }
        false
    });
    assert_eq!(
        order,
        [
            Some(BinaryOperator::Multiply),
            Some(BinaryOperator::Add),
            None,
            None
        ]
    );
}

#[test]
fn cuda_portable_constant_scalar_assignments_leave_compound_and_access_conversions_wide() {
    let (module, info) = validate_with_options_and_capabilities(
        r#"
        __global__ void write(int*out){
            int signed_value=3;
            unsigned unsigned_value=8u;
            signed_value+=5LL;
            unsigned_value-=2ULL;
            int local[4]{3,5,7,11};
            out[0]=signed_value+int(unsigned_value);
            out[1]=local[static_cast<unsigned>(4ULL)];
        }
        "#,
        &Options::default(),
        Capabilities::SHADER_INT64,
    );
    assert_eq!(
        wide_integer_cast_targets(&module, &info),
        [Scalar::I32, Scalar::U32, Scalar::U32]
    );
}
