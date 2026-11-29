use super::helpers::{validate, validate_with_options_and_capabilities};
use super::stdint64_header::call_tags;
use naga::front::cuda::{parse_str, Options};
use naga::valid::Capabilities;

#[test]
fn cuda_stdint64_limits_keep_exact_lp64_source_types() {
    for header in ["stdint.h", "cstdint"] {
        let source = format!(
            r#"
            #include <{header}>
            __device__ int kind(long value) {{ return 1; }}
            __device__ int kind(long long value) {{ return 2; }}
            __device__ int kind(unsigned long value) {{ return 3; }}
            __device__ int kind(unsigned long long value) {{ return 4; }}
            __global__ void kernel(int *out) {{
                static_assert(INT64_MIN == (-9223372036854775807L - 1L));
                static_assert(INT64_MAX == 9223372036854775807L);
                static_assert(UINT64_MAX == 18446744073709551615UL);
                static_assert(INT64_MIN + INT64_MAX == -1L);
                static_assert(2L*(INT64_MIN/2L) == INT64_MIN);
                static_assert(INT64_MIN+1L == -INT64_MAX);
                static_assert(UINT64_MAX+1UL == 0UL);
                out[0]=kind(INT64_MIN); out[1]=kind(INT64_MAX); out[2]=kind(UINT64_MAX);
            }}
        "#
        );
        let (module, _) = validate_with_options_and_capabilities(
            &source,
            &Options::default(),
            Capabilities::SHADER_INT64,
        );
        assert_eq!(
            call_tags(&module, &module.entry_points[0].function.body),
            [1, 1, 3]
        );
    }
}

#[test]
fn cuda_stdint64_limits_preprocess_exact_extrema_without_shader64_types() {
    for header in ["stdint.h", "cstdint"] {
        let source = format!(
            r#"
            #include <{header}>
            #if INT64_MIN != (-9223372036854775807L - 1L) || INT64_MAX != 9223372036854775807L || UINT64_MAX != 18446744073709551615UL
            #error wrong extrema
            #endif
            #if INT64_MIN >= 0 || UINT64_MAX < 0 || UINT64_MAX + 1UL != 0UL || (UINT64_MAX >> 63) != 1UL
            #error wrong signedness or wrapping
            #endif
            #if INT64_MIN + INT64_MAX != -1L || 2L * (INT64_MIN / 2L) != INT64_MIN || INT64_MIN + 1L != -INT64_MAX
            #error wrong signed arithmetic
            #endif
            __global__ void kernel(unsigned *out) {{out[0]=7u;}}
        "#
        );
        let (module, _) = validate(&source);
        assert!(!module.types.iter().any(|(_, ty)| matches!(
            ty.inner,
            naga::TypeInner::Scalar(naga::Scalar { width: 8, .. })
        )));
    }
}

#[test]
fn cuda_stdint64_limits_share_active_header_guard_and_undef_ownership() {
    validate(
        r#"
        #if defined(INT64_MIN) || defined(INT64_MAX) || defined(UINT64_MAX)
        #error premature macros
        #endif
        #if 0
        #include <cstdint>
        #endif
        #if defined(INT64_MIN) || defined(INT64_MAX) || defined(UINT64_MAX)
        #error inactive header
        #endif
        #include <stdint.h>
        #include <cstdint>
        #ifndef INT64_MIN
        #error missing minimum
        #endif
        #ifndef INT64_MAX
        #error missing maximum
        #endif
        #ifndef UINT64_MAX
        #error missing unsigned maximum
        #endif
        #undef INT64_MIN
        #undef INT64_MAX
        #undef UINT64_MAX
        #include <cstdint>
        #include <stdint.h>
        #if defined(INT64_MIN) || defined(INT64_MAX) || defined(UINT64_MAX)
        #error resurrected macros
        #endif
        #define INT64_MIN (-7)
        #define INT64_MAX 7
        #define UINT64_MAX 15
        #include <cstdint>
        __global__ void kernel(unsigned *out) {static_assert(INT64_MIN==-7 && INT64_MAX==7 && UINT64_MAX==15);out[0]=UINT64_MAX;}
    "#,
    );
    validate("#if defined(INT64_MIN) || defined(INT64_MAX) || defined(UINT64_MAX)\n#error leaked macros\n#endif\n__global__ void kernel(){}");
}

#[test]
fn cuda_stdint64_limits_keep_normal_redefinition_diagnostics() {
    validate("#define INT64_MIN (-9223372036854775807L - 1L)\n#define INT64_MAX 9223372036854775807L\n#define UINT64_MAX 18446744073709551615UL\n#include <cstdint>\n__global__ void kernel(){}");
    for (name, replacement) in [
        ("INT64_MIN", "(-9223372036854775807LL - 1LL)"),
        ("INT64_MAX", "9223372036854775807LL"),
        ("UINT64_MAX", "18446744073709551615ULL"),
    ] {
        let source = format!(
            "#define {name} {replacement}\n#include <stdint.h>\n__global__ void kernel(){{}}"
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
