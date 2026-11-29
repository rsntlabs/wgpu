use super::helpers::{validate, validate_with_options_and_capabilities};
use naga::front::cuda::{parse_str, Options};
use naga::valid::Capabilities;

#[test]
fn cuda_limits_headers_preserve_all_twelve_promoted_source_types() {
    for header in ["limits.h", "climits"] {
        let mut source = format!(
            "#include <{header}>\ntemplate<class T> __device__ unsigned marker(){{return 7u;}}\n"
        );
        let cases = [
            ("SHRT_MIN", "int"),
            ("SHRT_MAX", "int"),
            ("USHRT_MAX", "int"),
            ("INT_MIN", "int"),
            ("INT_MAX", "int"),
            ("UINT_MAX", "unsigned"),
            ("LONG_MIN", "long"),
            ("LONG_MAX", "long"),
            ("ULONG_MAX", "unsigned long"),
            ("LLONG_MIN", "long long"),
            ("LLONG_MAX", "long long"),
            ("ULLONG_MAX", "unsigned long long"),
        ];
        for (index, (name, _)) in cases.iter().enumerate() {
            source.push_str(&format!("constexpr auto value_{index}={name};\n"));
        }
        source.push_str("__global__ void kernel(unsigned*out){");
        for (index, (_, ty)) in cases.iter().enumerate() {
            source.push_str(&format!(
                "out[{}]=marker<decltype(value_{index})>();out[{}]=marker<const {ty}>();",
                index * 2,
                index * 2 + 1
            ));
        }
        source.push('}');
        let (module, _) = validate_with_options_and_capabilities(
            &source,
            &Options::default(),
            Capabilities::SHADER_INT64,
        );
        let mut targets = Vec::new();
        naga::proc::any_statement(&module.entry_points[0].function.body, &mut |statement| {
            if let naga::Statement::Call { function, .. } = statement {
                targets.push(*function);
            }
            false
        });
        assert_eq!(targets.len(), 24);
        for pair in targets.chunks_exact(2) {
            assert_eq!(pair[0], pair[1], "{header}: type identity differs");
        }
        assert_ne!(
            targets[12], targets[18],
            "long and long long must remain distinct"
        );
        assert_ne!(
            targets[16], targets[22],
            "unsigned long and unsigned long long must remain distinct"
        );
    }
}

#[test]
fn cuda_limits_headers_preprocess_widened_arithmetic_without_importing_stdint() {
    validate(
        r#"
        #include <climits>
        #if SHRT_MIN != (-32767-1) || SHRT_MAX != 32767 || USHRT_MAX != 65535
        #error short limits
        #endif
        #if INT_MIN != (-2147483647-1) || INT_MAX != 2147483647 || UINT_MAX != 4294967295U
        #error int limits
        #endif
        #if LONG_MIN != (-9223372036854775807L-1L) || LONG_MAX != 9223372036854775807L || ULONG_MAX != 18446744073709551615UL
        #error long limits
        #endif
        #if LLONG_MIN != (-9223372036854775807LL-1LL) || LLONG_MAX != 9223372036854775807LL || ULLONG_MAX != 18446744073709551615ULL
        #error long long limits
        #endif
        #if USHRT_MAX+1 != 65536 || USHRT_MAX < -1 || UINT_MAX+1U != 4294967296UL
        #error preprocessing must use intmax and uintmax widths
        #endif
        #if ULONG_MAX+1UL != 0UL || ULLONG_MAX+1ULL != 0ULL || LONG_MIN+LONG_MAX != -1L || LLONG_MIN+LLONG_MAX != -1LL
        #error widened extrema arithmetic
        #endif
        #ifdef UINT32_MAX
        #error limits must not import stdint
        #endif
        __global__ void kernel(unsigned*out){static_assert(USHRT_MAX+1==65536);static_assert(UINT_MAX+1U==0U);out[0]=UINT_MAX;}
    "#,
    );
    assert!(parse_str(
        "#include <limits.h>\n__global__ void kernel(){uint32_t value=1u;}",
        &Options::default()
    )
    .is_err());
}

#[test]
fn cuda_limits_headers_share_guard_and_follow_existing_macro_ownership() {
    validate(
        r#"
        #if defined(INT_MAX) || defined(LONG_MAX)
        #error early definitions
        #endif
        #if 0
        #include <limits.h>
        #endif
        #ifdef INT_MAX
        #error inactive include
        #endif
        #include <limits.h>
        #include <climits>
        #undef INT_MAX
        #include <climits>
        #include <limits.h>
        #ifdef INT_MAX
        #error restored macro
        #endif
        #include <stdint.h>
        #ifdef INT_MAX
        #error stdint must not restore limits
        #endif
        #define INT_MAX 7
        __global__ void kernel(unsigned*out){out[0]=INT_MAX;}
    "#,
    );
    validate("#if defined(INT_MAX)||defined(SHRT_MAX)||defined(LLONG_MAX)\n#error leaked macros\n#endif\n__global__ void kernel(){}");
    validate("#define SHRT_MIN (-32767 - 1)\n#define INT_MAX 2147483647\n#define ULONG_MAX 18446744073709551615UL\n#include <climits>\n__global__ void kernel(){}");
    for (name, replacement) in [
        ("USHRT_MAX", "65535U"),
        ("LONG_MAX", "9223372036854775807LL"),
        ("ULLONG_MAX", "18446744073709551615UL"),
    ] {
        let source = format!(
            "#define {name} {replacement}\n#include <limits.h>\n__global__ void kernel(){{}}"
        );
        let error = parse_str(&source, &Options::default()).unwrap_err();
        assert!(
            error
                .message
                .contains("conflicting CUDA macro redefinition"),
            "{error}"
        );
        assert_eq!(&source[error.span.to_range().unwrap()], "include");
    }
}

#[test]
fn cuda_limits_headers_charge_exact_independent_and_combined_definition_counts() {
    for (headers, cost) in [
        ("#include <limits.h>\n#include <climits>\n", 12usize),
        (
            "#include <stdint.h>\n#include <climits>\n#include <cstdint>\n#include <limits.h>\n",
            27,
        ),
    ] {
        let mut source = String::new();
        for index in 0..4096 - cost {
            source.push_str(&format!("#define USER_{index} 1\n"));
        }
        source.push_str(headers);
        source.push_str("__global__ void kernel(){}\n");
        assert!(
            parse_str(&source, &Options::default()).is_ok(),
            "exact macro boundary"
        );
        source.push_str("#define EXCESS 1\n");
        let error = parse_str(&source, &Options::default()).unwrap_err();
        assert!(
            error.message.contains("macro definition limit exceeded"),
            "{error}"
        );
    }
}
