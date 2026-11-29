use super::helpers::{validate, validate_with_options_and_capabilities};
use super::stdint64_header::call_tags;
use naga::front::cuda::{parse_str, Options};
use naga::valid::Capabilities;

#[test]
fn cuda_stdint64_constant_macros_keep_lp64_identity_and_exact_bases() {
    for header in ["stdint.h", "cstdint"] {
        let source = format!(
            r#"
            #include <{header}>
            __device__ int kind(long x) {{return 1;}}
            __device__ int kind(long long x) {{return 2;}}
            __device__ int kind(unsigned long x) {{return 3;}}
            __device__ int kind(unsigned long long x) {{return 4;}}
            __global__ void kernel(int *out) {{
                out[0]=kind(INT64_C(0)); out[1]=kind(INT64_C(1));
                out[2]=kind(INT64_C(9223372036854775807));
                out[3]=kind(INT64_C(0777777777777777777777));
                out[4]=kind(INT64_C(0x7fffffffffffffff));
                out[5]=kind(UINT64_C(0)); out[6]=kind(UINT64_C(1));
                out[7]=kind(UINT64_C(18446744073709551615));
                out[8]=kind(UINT64_C(01777777777777777777777));
                out[9]=kind(UINT64_C(0xffffffffffffffff));
                static_assert(-INT64_C(9223372036854775807)-1L==INT64_MIN);
                static_assert(INT64_C(9223372036854775807)==INT64_MAX);
                static_assert(INT64_C(0777777777777777777777)==INT64_MAX);
                static_assert(INT64_C(0x7fffffffffffffff)==INT64_MAX);
                static_assert(UINT64_C(18446744073709551615)==UINT64_MAX);
                static_assert(UINT64_C(01777777777777777777777)==UINT64_MAX);
                static_assert(UINT64_C(0xffffffffffffffff)==UINT64_MAX);
                static_assert(UINT64_C(18446744073709551615)+1UL==0UL);
                static_assert(2L*INT64_C(3)+1L==7L);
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
            [1, 1, 1, 1, 1, 3, 3, 3, 3, 3]
        );
    }
}

#[test]
fn cuda_stdint64_constant_macros_preprocess_without_wide_shader_types() {
    let (module, _) = validate(
        r#"
        #include <cstdint>
        #if INT64_C(9223372036854775807)!=INT64_MAX || UINT64_C(18446744073709551615)!=UINT64_MAX
        #error wrong limits
        #endif
        #if -INT64_C(9223372036854775807)-1L!=INT64_MIN || UINT64_C(18446744073709551615)+1UL!=0UL
        #error wrong arithmetic
        #endif
        #if (UINT64_C(0xffffffffffffffff)>>63)!=1UL || INT64_C(1)<-1 || UINT64_C(1)>-1
        #error wrong sign or shift
        #endif
        __global__ void kernel(unsigned *out) {out[0]=7u;}
    "#,
    );
    assert!(!module.types.iter().any(|(_, ty)| matches!(
        ty.inner,
        naga::TypeInner::Scalar(naga::Scalar { width: 8, .. })
    )));
}

#[test]
fn cuda_stdint64_constant_macros_use_raw_paste_then_rescan() {
    let (module, _) = validate_with_options_and_capabilities(
        r#"
        #include <stdint.h>
        #define N 7
        #define NL 19L
        #define NUL 23UL
        #define SIGNED_FORWARD(x) INT64_C(x)
        #define UNSIGNED_FORWARD(x) UINT64_C(x)
        __global__ void kernel(unsigned *out) {
            static_assert(INT64_C(N)==19L && UINT64_C(N)==23UL);
            static_assert(SIGNED_FORWARD(N)==7L && UNSIGNED_FORWARD(N)==7UL);
            out[0]=unsigned(SIGNED_FORWARD(N)); out[1]=unsigned(UNSIGNED_FORWARD(N));
        }
    "#,
        &Options::default(),
        Capabilities::SHADER_INT64,
    );
    assert_eq!(module.entry_points.len(), 1);
}

#[test]
fn cuda_stdint64_constant_macros_share_header_guard_and_normal_conflicts() {
    validate(
        r#"
        #if defined(INT64_C) || defined(UINT64_C)
        #error premature macros
        #endif
        #if 0
        #include <cstdint>
        #endif
        #ifdef INT64_C
        #error inactive macro
        #endif
        #include <stdint.h>
        #include <cstdint>
        #ifndef INT64_C
        #error missing signed macro
        #endif
        #ifndef UINT64_C
        #error missing unsigned macro
        #endif
        #undef INT64_C
        #undef UINT64_C
        #include <stdint.h>
        #include <cstdint>
        #if defined(INT64_C) || defined(UINT64_C)
        #error restored macro
        #endif
        #define INT64_C(value) 11
        #define UINT64_C(value) 13U
        __global__ void kernel(unsigned *out) {out[0]=INT64_C(1);out[1]=UINT64_C(1);}
    "#,
    );
    validate("#define INT64_C(value) value ## L\n#define UINT64_C(value) value ## UL\n#include <cstdint>\n__global__ void kernel(){}");
    for (name, replacement) in [("INT64_C", "value ## LL"), ("UINT64_C", "value ## ULL")] {
        let source=format!("#define {name}(value) {replacement}\n#include <stdint.h>\n__global__ void kernel(){{}}");
        let error = parse_str(&source, &Options::default()).unwrap_err();
        assert!(
            error
                .message
                .contains("conflicting CUDA macro redefinition"),
            "{error}"
        );
        assert_eq!(&source[error.span.to_range().unwrap()], "include");
    }
    validate("#if defined(INT64_C)||defined(UINT64_C)\n#error leaked state\n#endif\n__global__ void kernel(){}");
}

#[test]
fn cuda_stdint64_constant_macros_keep_normal_invalid_invocation_errors() {
    for expression in [
        "INT64_C()",
        "UINT64_C()",
        "INT64_C(1,2)",
        "UINT64_C(1,2)",
        "INT64_C(1LL)",
        "UINT64_C(1U)",
    ] {
        let source=format!("#include <cstdint>\n__global__ void kernel(){{unsigned value=unsigned({expression});}}");
        let error = parse_str(&source, &Options::default()).unwrap_err();
        let range = error.span.to_range().unwrap();
        assert!(
            !range.is_empty() && source.get(range).is_some(),
            "{source}: {error}"
        );
    }
}
