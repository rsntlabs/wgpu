use super::helpers::validate_with_options_and_capabilities;
use naga::front::cuda::{parse_str, Options};
use naga::valid::Capabilities;

fn strict32(source: &str) -> naga::Module {
    validate_with_options_and_capabilities(source, &Options::default(), Capabilities::empty()).0
}

#[test]
fn cuda_stdint16_constructors_have_promoted_int_types_and_literal_bases() {
    for header in ["stdint.h", "cstdint"] {
        for (name, spelling, scalar) in [
            ("INT16_C", "0", naga::Scalar::I32),
            ("INT16_C", "32767", naga::Scalar::I32),
            ("INT16_C", "077777", naga::Scalar::I32),
            ("INT16_C", "0x7fff", naga::Scalar::I32),
            ("UINT16_C", "0", naga::Scalar::I32),
            ("UINT16_C", "32768", naga::Scalar::I32),
            ("UINT16_C", "65535", naga::Scalar::I32),
            ("UINT16_C", "0177777", naga::Scalar::I32),
            ("UINT16_C", "0xffff", naga::Scalar::I32),
            ("UINT32_C", "65535", naga::Scalar::U32),
        ] {
            let source = format!(
                r#"#include <{header}>
                __device__ unsigned kind(int value) {{ return 1u; }}
                __device__ unsigned kind(unsigned value) {{ return 2u; }}
                __global__ void kernel(unsigned *out) {{
                    static_assert(sizeof({name}({spelling})) == 4);
                    out[0] = kind({name}({spelling}));
                }}"#
            );
            let module = strict32(&source);
            let mut calls = 0;
            naga::proc::any_statement(&module.entry_points[0].function.body, &mut |statement| {
                let naga::Statement::Call { function, .. } = *statement else {
                    return false;
                };
                let callee = &module.functions[function];
                if callee.name.as_deref() == Some("kind") {
                    assert_eq!(
                        module.types[callee.arguments[0].ty].inner,
                        naga::TypeInner::Scalar(scalar),
                        "{source}"
                    );
                    calls += 1;
                }
                false
            });
            assert_eq!(calls, 1, "{source}");
        }
    }
    strict32(
        r#"#include <cstdint>
           #if INT16_C(32767) != INT16_MAX || UINT16_C(65535) != UINT16_MAX || UINT16_C(65535) < -1
           #error wrong constructors
           #endif
           __global__ void kernel(unsigned *out) {
               static_assert(-INT16_C(32767) - 1 == INT16_MIN);
               static_assert(UINT16_C(65535) + 1 == 65536);
               static_assert(~UINT16_C(65535) == -65536);
               static_assert(!(UINT16_C(65535) < -1));
               static_assert(2 * INT16_C(3) + 1 == 7);
               out[0] = UINT16_C(65535) + 1;
           }"#,
    );
}

#[test]
fn cuda_stdint16_constructors_prescan_and_share_normal_header_state() {
    strict32(
        r#"#if defined(INT16_C) || defined(UINT16_C)
           #error early constructors
           #endif
           #if 0
           #include <cstdint>
           #endif
           #ifdef UINT16_C
           #error inactive constructor
           #endif
           #include <stdint.h>
           #include <cstdint>
           #define N 65535
           #define NU 19U
           #define FORWARD(x) UINT16_C(x)
           #define SIGNED_N 32767
           __global__ void kernel(unsigned *out) {
               static_assert(UINT16_C(N) == 65535);
               static_assert(INT16_C(SIGNED_N) == 32767);
               static_assert(FORWARD(N) == 65535);
               static_assert(UINT32_C(N) == 19u);
               out[0] = UINT16_C(N) + 1;
           }"#,
    );
    strict32(
        r#"#define INT16_C(value) value
           #define UINT16_C(value) value
           #include <cstdint>
           #undef INT16_C
           #undef UINT16_C
           #include <stdint.h>
           #include <cstdint>
           #if defined(INT16_C) || defined(UINT16_C)
           #error resurrected constructors
           #endif
           #define INT16_C(value) 11
           #define UINT16_C(value) 13
           #include <cstdint>
           __global__ void kernel(unsigned *out) {
               static_assert(INT16_C(1) == 11 && UINT16_C(1) == 13);
               out[0] = UINT16_C(1);
           }"#,
    );
    strict32(
        r#"#include <stdint.h>
           __global__ void kernel(unsigned *out) {
               int INT16_C = 7;
               int UINT16_C = 9;
               out[0] = INT16_C + UINT16_C;
           }"#,
    );
    strict32(
        r#"#if defined(INT16_C) || defined(UINT16_C)
           #error parser leak
           #endif
           __global__ void kernel() {}"#,
    );
}

#[test]
fn cuda_stdint16_constructors_keep_normal_definition_and_call_errors() {
    for name in ["INT16_C", "UINT16_C"] {
        let source = format!(
            "#define {name}(value) value ## U\n#include <stdint.h>\n__global__ void kernel() {{}}"
        );
        let error = parse_str(&source, &Options::default()).unwrap_err();
        assert!(
            error
                .message
                .contains("conflicting CUDA macro redefinition"),
            "{source}: {error}"
        );
        assert_eq!(&source[error.span.to_range().unwrap()], "include");
    }
    for expression in ["INT16_C()", "UINT16_C()", "INT16_C(1,2)", "UINT16_C(1,2)"] {
        let source = format!(
            "#include <cstdint>\n__global__ void kernel(unsigned *out) {{ out[0] = {expression}; }}"
        );
        let error = parse_str(&source, &Options::default()).unwrap_err();
        let range = error.span.to_range().unwrap();
        assert!(
            !range.is_empty() && source.get(range).is_some(),
            "{source}: {error}"
        );
    }
}
