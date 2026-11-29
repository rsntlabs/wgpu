#![cfg(feature = "cuda-in")]

use super::helpers::{validate, validate_with_options_and_capabilities};
use naga::front::cuda::{parse_str, Options};

fn reject(source: &str, message: &str) {
    let error = parse_str(source, &Options::default()).unwrap_err();
    assert!(error.message.contains(message), "{source}: {error}");
    let range = error.span.to_range().unwrap();
    assert!(
        !range.is_empty() && source.get(range).is_some(),
        "{source}: {error}"
    );
}

#[test]
fn cuda_conditional_array_subscripts_sequence_selected_base_before_index() {
    validate(
        r#"
        __global__ void kernel(unsigned *out, unsigned flag) {
            unsigned a[4]={10u,11u,12u,13u};
            unsigned b[4]={20u,21u,22u,23u};
            unsigned counter=0u;
            out[0]=(flag ? (++counter,a) : (counter+=2u,b))[counter++];
            out[1]=counter;
            counter=0u;
            (flag ? (++counter,a) : (counter+=2u,b))[counter++]=77u;
            out[2]=a[1]; out[3]=b[2]; out[4]=counter;
        }
    "#,
    );
}

#[test]
fn cuda_conditional_array_subscripts_freeze_selection_and_reference_index() {
    validate(
        r#"
        __global__ void kernel(unsigned *out, unsigned flag) {
            unsigned a[4]={10u,11u,12u,13u};
            unsigned b[4]={20u,21u,22u,23u};
            unsigned index=1u;
            unsigned &selected=(flag ? a : b)[(flag=!flag,index++)];
            index=3u;
            selected+=7u;
            out[0]=a[1]; out[1]=b[1]; out[2]=index; out[3]=flag;
        }
    "#,
    );
}

#[test]
fn cuda_conditional_array_subscripts_keep_nested_shapes_and_record_fields() {
    validate(
        r#"
        struct Tile { unsigned rows[2][3]; };
        __global__ void kernel(unsigned *out, unsigned flag) {
            unsigned a[2][3]={{1u,2u,3u},{4u,5u,6u}};
            unsigned b[2][3]={{11u,12u,13u},{14u,15u,16u}};
            unsigned i=0u,j=1u;
            (flag ? a : b)[i++][j++]=37u;
            Tile left={{{1u,2u,3u},{4u,5u,6u}}};
            Tile right={{{11u,12u,13u},{14u,15u,16u}}};
            (flag ? left : right).rows[1][2]=43u;
            out[0]=a[0][1]; out[1]=b[0][1]; out[2]=i; out[3]=j;
            out[4]=left.rows[1][2]; out[5]=right.rows[1][2];
        }
    "#,
    );
}

#[test]
fn cuda_conditional_array_subscripts_nested_choices_and_discarded_addresses() {
    validate(
        r#"
        __global__ void kernel(unsigned *out, unsigned outer, unsigned inner) {
            unsigned a[4]={10u,11u,12u,13u};
            unsigned b[4]={20u,21u,22u,23u};
            unsigned d[4]={30u,31u,32u,33u};
            unsigned c=0u;
            out[0]=(outer ? (inner ? (++c,a) : (c+=2u,b)) : (c+=3u,d))[c++ % 4u];
            out[1]=c;
            c=0u;
            (void)((outer ? (++c,a) : (c+=2u,b))[c++]);
            out[2]=c;
        }
    "#,
    );
}

#[test]
fn cuda_conditional_array_subscripts_preserve_const_element_reads() {
    validate(
        r#"
        __global__ void kernel(unsigned *out, unsigned flag) {
            const unsigned a[2]={3u,5u}; unsigned b[2]={7u,11u};
            out[0]=(flag ? a : b)[1];
        }
    "#,
    );
    reject(
        r#"
        __global__ void kernel(unsigned flag) {
            const unsigned a[2]={3u,5u}; unsigned b[2]={7u,11u};
            (flag ? a : b)[1]=17u;
        }
    "#,
        "cannot modify a const value",
    );
}

#[test]
fn cuda_conditional_array_subscripts_keep_pointer_decay_for_different_extents() {
    validate(
        r#"
        __global__ void kernel(unsigned *out, unsigned flag) {
            unsigned a[2] = {3u, 5u}, b[3] = {7u, 11u, 13u};
            out[0] = (flag ? a : b)[1];
        }
    "#,
    );
    reject(
        r#"
        __global__ void kernel(unsigned flag) {
            unsigned a[2]={3u,5u},b[2]={7u,11u};
            (flag ? a : b)[1.5f]=17u;
        }
    "#,
        "operator requires integral operands",
    );
}

#[test]
fn cuda_conditional_array_subscripts_keep_constant_address_provenance() {
    validate(
        r#"
        __global__ void kernel(int *out) {
            __shared__ int a[2];
            __shared__ int b[2];
            int &element = (true ? a : b)[1];
            constexpr int count = (element, 4);
            out[0] = count;
        }
    "#,
    );
    for (arrays, selection) in [
        ("int a[2]; int b[2];", "true ? a : b"),
        ("__shared__ int a[2]; __shared__ int b[2];", "flag ? a : b"),
        (
            "__shared__ int a[2]; __shared__ int b[2];",
            "true ? (++counter, a) : b",
        ),
    ] {
        reject(
            &format!(
                "__global__ void kernel(unsigned flag) {{
                    {arrays}
                    int counter = 0;
                    int &element = ({selection})[1];
                    constexpr int count = (element, 4);
                }}"
            ),
            "constant",
        );
    }
}

#[test]
fn cuda_conditional_array_subscripts_discard_storage_without_ordinary_loads() {
    for (qualifier, expected_loads) in [("", 0), ("volatile", 2)] {
        let source = format!(
            "using Row = unsigned[4];
            __global__ void kernel({qualifier} Row *left, {qualifier} Row *right,
                                   unsigned *out, unsigned flag) {{
                unsigned index=0u;
                (void)((flag ? *left : *right)[index++]);
                out[0]=index;
            }}"
        );
        let (module, _) = validate_with_options_and_capabilities(
            &source,
            &Options::default(),
            naga::valid::Capabilities::MEMORY_DECORATION_VOLATILE,
        );
        let function = &module.entry_points[0].function;
        let loads = function
            .expressions
            .iter()
            .filter(|(_, expression)| {
                let naga::Expression::Load { mut pointer } = **expression else {
                    return false;
                };
                loop {
                    match function.expressions[pointer] {
                        naga::Expression::Access { base, .. }
                        | naga::Expression::AccessIndex { base, .. } => pointer = base,
                        naga::Expression::GlobalVariable(global) => {
                            return matches!(
                                module.global_variables[global].name.as_deref(),
                                Some("left" | "right")
                            );
                        }
                        _ => return false,
                    }
                }
            })
            .count();
        // One static load per branch represents one selected volatile read.
        assert_eq!(loads, expected_loads, "{qualifier}: {source}");
    }
}
