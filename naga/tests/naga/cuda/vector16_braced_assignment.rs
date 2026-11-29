use naga::front::cuda::{parse_str, Options};
use naga::valid::Capabilities;

use super::helpers::validate_with_options_and_capabilities;

fn validate(source: &str) -> naga::Module {
    validate_with_options_and_capabilities(source, &Options::default(), Capabilities::SHADER_INT16)
        .0
}

#[test]
fn cuda_vector16_braced_assignment_accepts_all_eight_builtin_types() {
    for (ty, count) in [
        ("short1", 1),
        ("short2", 2),
        ("short3", 3),
        ("short4", 4),
        ("ushort1", 1),
        ("ushort2", 2),
        ("ushort3", 3),
        ("ushort4", 4),
    ] {
        let clauses = (0..count)
            .map(|i| (i + 3).to_string())
            .collect::<Vec<_>>()
            .join(",");
        validate(&format!(
            r#"
            __global__ void kernel(unsigned *out) {{
                {ty} value{{}};
                value = {{{clauses},}};
                decltype(value) copy{{}};
                copy = {{value}};
                out[0] = unsigned(copy.x);
                value = {{7}};
                out[1] = unsigned(value.x);
                value = {{}};
                out[2] = unsigned(value.x);
            }}
        "#
        ));
    }
}

#[test]
fn cuda_vector16_braced_assignment_preserves_packed_one_and_three_layout() {
    let module = validate(
        r#"
        struct Wrapped{short before;short3 value;short after;};
        __global__ void kernel(short1 *one, short3 *three, ushort3 *unsigned_three,
                               Wrapped *records) {
            one[0] = {7};
            three[0] = {11, 13, 17};
            unsigned_three[0] = {37u, 41u, 43u};
            records[0].value = {19, 23, 29};
        }
    "#,
    );
    for (binding, stride, offsets) in [
        (0, 2, vec![0]),
        (1, 6, vec![0, 2, 4]),
        (2, 6, vec![0, 2, 4]),
        (3, 10, vec![0, 2, 8]),
    ] {
        let (_, global) = module
            .global_variables
            .iter()
            .find(|(_, global)| global.binding == Some(naga::ResourceBinding { group: 0, binding }))
            .unwrap();
        let naga::TypeInner::Array {
            base,
            stride: actual,
            ..
        } = module.types[global.ty].inner
        else {
            panic!("expected runtime array");
        };
        assert_eq!(actual, stride);
        let naga::TypeInner::Struct { ref members, span } = module.types[base].inner else {
            panic!("expected source struct representation");
        };
        assert_eq!(span, stride);
        assert_eq!(
            members
                .iter()
                .map(|member| member.offset)
                .collect::<Vec<_>>(),
            offsets
        );
    }
    let error =
        naga::valid::Validator::new(naga::valid::ValidationFlags::all(), Capabilities::empty())
            .validate(&module)
            .unwrap_err();
    assert!(format!("{error:?}").contains("SHADER_INT16"), "{error:?}");
}

#[test]
fn cuda_vector16_braced_assignment_orders_rhs_and_keeps_lvalue_aliases() {
    validate(
        r#"
        __device__ short next(unsigned& counter){unsigned saved=counter++;return short(saved*10u+1u);}
        __global__ void kernel(unsigned*out,unsigned flag) {
            short3 values[3]={{10,11,12},{20,21,22},{30,31,32}};
            unsigned cursor=0u,counter=0u;
            values[cursor++]={(cursor=1u,next(counter)),next(counter),next(counter)};
            out[0]=cursor;out[1]=counter;out[2]=unsigned(values[0].x);
            out[3]=unsigned(values[1].x);out[4]=unsigned(values[1].y);out[5]=unsigned(values[1].z);
            short3 a{3,5,7},b{};a={a.z,a.x,a.y};
            short3& result=(b=a={11,13,17});result.x=19;
            (flag?a:b)={23,29,31};
            out[6]=unsigned(a.x);out[7]=unsigned(b.x);
        }
    "#,
    );
}

#[test]
fn cuda_vector16_braced_assignment_keeps_narrowing_and_other_type_boundaries() {
    for body in [
        "short2 a{};a={32768,0};",
        "ushort2 a{};a={-1,0};",
        "short3 a{};a={1.0f,2,3};",
        "short1 a{};a={input};",
        "short4 a{};a={1,2,3,4,5};",
        "const short2 a{1,2};a={3,4};",
        "ushort2 a{};a+={1,2};",
        "struct Fake{short x;short y;short z;};Fake a{1,2,3};a={4,5,6};",
    ] {
        let source = format!("__global__ void kernel(int input){{{body}}}");
        let error = parse_str(&source, &Options::default()).unwrap_err();
        let range = error.span.to_range().unwrap();
        assert!(
            !range.is_empty() && source.get(range).is_some(),
            "{source}: {error}"
        );
    }
}
