use naga::front::cuda::{parse_str, Options};

use super::helpers::validate;

#[test]
fn cuda_vector1_braced_assignment_reuses_list_copy_and_lvalue_semantics() {
    validate(
        r#"
        __global__ void kernel(unsigned *out,unsigned flag) {
            int1 a=make_int1(3),b=make_int1(5);
            a={a.x+1};out[0]=unsigned(a.x);
            int1 &result=(a=b={7});result.x=11;
            out[1]=unsigned(a.x);out[2]=unsigned(b.x);
            (flag?a:b)={13};out[3]=unsigned(a.x);out[4]=unsigned(b.x);
            a={};out[5]=unsigned(a.x);
            uint1 word=make_uint1(1u);word={{17u},};
            decltype(word) copy=make_uint1(0u);copy={word};out[6]=copy.x;
            float1 real=make_float1(0.0f);real={19};out[7]=unsigned(real.x);
            int1 values[3]={{31},{37},{41}};unsigned cursor=0u;
            values[cursor++]={int(cursor=1u)};
            out[8]=cursor;out[9]=unsigned(values[0].x);out[10]=unsigned(values[1].x);
        }
    "#,
    );
}

#[test]
fn cuda_vector1_braced_assignment_retains_four_byte_struct_layout() {
    let (module, _) = validate(
        r#"
        struct Wrapped{unsigned before;int1 value;unsigned after;};
        __global__ void kernel(int1 *out,Wrapped *records){out[0]={7};out[1]={11};records[0].value={13};}
    "#,
    );
    for (binding, expected_stride, expected_offsets) in [(0, 4, vec![0]), (1, 12, vec![0, 4, 8])] {
        let (_, global) = module
            .global_variables
            .iter()
            .find(|(_, global)| global.binding == Some(naga::ResourceBinding { group: 0, binding }))
            .unwrap();
        let naga::TypeInner::Array { base, stride, .. } = module.types[global.ty].inner else {
            panic!("expected array");
        };
        assert_eq!(stride, expected_stride);
        let naga::TypeInner::Struct { ref members, span } = module.types[base].inner else {
            panic!("expected source struct");
        };
        assert_eq!(span, expected_stride);
        assert_eq!(
            members
                .iter()
                .map(|member| member.offset)
                .collect::<Vec<_>>(),
            expected_offsets
        );
    }
}

#[test]
fn cuda_vector1_braced_assignment_keeps_narrowing_and_builtin_identity_checks() {
    for body in [
        "int1 a{};a={1,2};",
        "int1 a{};a={1.0f};",
        "uint1 a{};a={-1};",
        "const int1 a{1};a={2};",
        "int1 a{};a+={1};",
        "short1 a{};a={1};",
        "struct Fake{int x;};Fake a{1};a={2};",
        "dim3 a;a={1u};",
        "int a=0;a={1};",
    ] {
        let source = format!("__global__ void kernel(){{{body}}}");
        let error = parse_str(&source, &Options::default()).unwrap_err();
        let range = error.span.to_range().unwrap();
        assert!(
            !range.is_empty() && source.get(range).is_some(),
            "{source}: {error}"
        );
    }
    assert!(parse_str(
        "__global__ void kernel(int input){float1 a{};a={input};}",
        &Options::default()
    )
    .is_err());
}
