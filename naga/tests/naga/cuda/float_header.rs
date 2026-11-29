use super::helpers::validate;
use super::stdint64_header::call_tags;
use naga::front::cuda::{parse_str, Options};

#[test]
fn cuda_float_headers_preserve_integer_and_binary32_literal_types_and_bits() {
    for header in ["float.h", "cfloat"] {
        let source = format!(
            r#"
            #include <{header}>
            __device__ int kind(int value){{return 1;}}
            __device__ int kind(float value){{return 2;}}
            __global__ void kernel(int*out){{
                out[0]=kind(FLT_RADIX);out[1]=kind(FLT_MANT_DIG);out[2]=kind(FLT_DIG);out[3]=kind(FLT_DECIMAL_DIG);
                out[4]=kind(FLT_MIN_EXP);out[5]=kind(FLT_MAX_EXP);out[6]=kind(FLT_MIN_10_EXP);out[7]=kind(FLT_MAX_10_EXP);
                out[8]=kind(FLT_MAX);out[9]=kind(FLT_MIN);out[10]=kind(FLT_EPSILON);out[11]=kind(FLT_TRUE_MIN);
            }}
        "#
        );
        let (module, _) = validate(&source);
        assert_eq!(
            call_tags(&module, &module.entry_points[0].function.body),
            [1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2]
        );
        let bits: Vec<_> = module.entry_points[0]
            .function
            .expressions
            .iter()
            .filter_map(|(_, expression)| match expression {
                naga::Expression::Literal(naga::Literal::F32(value)) => Some(value.to_bits()),
                _ => None,
            })
            .collect();
        for expected in [0x7f7fffff, 0x00800000, 0x34000000, 0x00000001] {
            assert!(
                bits.contains(&expected),
                "{header}: missing {expected:08x} in {bits:x?}"
            );
        }
        assert!(!module.types.iter().any(|(_, ty)| matches!(
            ty.inner,
            naga::TypeInner::Scalar(naga::Scalar { width: 8, .. })
        )));
    }
}

#[test]
fn cuda_float_headers_preprocess_integer_traits_but_not_floating_expressions() {
    validate(
        r#"
        #include <cfloat>
        #if FLT_RADIX!=2 || FLT_MANT_DIG!=24 || FLT_DIG!=6 || FLT_DECIMAL_DIG!=9
        #error wrong precision
        #endif
        #if FLT_MIN_EXP!=-125 || FLT_MAX_EXP!=128 || FLT_MIN_10_EXP!=-37 || FLT_MAX_10_EXP!=38
        #error wrong exponent limits
        #endif
        #if 2*FLT_MIN_EXP != -250 || FLT_MAX_EXP-FLT_MIN_EXP != 253
        #error parenthesization or integer type
        #endif
        __global__ void kernel(unsigned*out){out[0]=FLT_MANT_DIG;}
    "#,
    );
    for condition in [
        "FLT_MAX > 0",
        "FLT_MIN == 0",
        "FLT_EPSILON < 1",
        "FLT_TRUE_MIN != 0",
    ] {
        let source =
            format!("#include <float.h>\n#if {condition}\n#endif\n__global__ void kernel(){{}}");
        let error = parse_str(&source, &Options::default()).unwrap_err();
        let range = error.span.to_range().unwrap();
        assert!(
            !range.is_empty() && source.get(range).is_some(),
            "{source}: {error}"
        );
    }
}

#[test]
fn cuda_float_headers_share_guard_and_keep_other_header_state_independent() {
    validate(
        r#"
        #if defined(FLT_MAX)||defined(FLT_MANT_DIG)
        #error early macros
        #endif
        #if 0
        #include <cfloat>
        #endif
        #ifdef FLT_MAX
        #error inactive include
        #endif
        #include <float.h>
        #include <cfloat>
        #if defined(INT_MAX)||defined(UINT32_MAX)||defined(DBL_MAX)||defined(FLT_ROUNDS)||defined(FLT_EVAL_METHOD)||defined(FLT_HAS_SUBNORM)
        #error unpromised header surface
        #endif
        #undef FLT_MANT_DIG
        #undef FLT_MAX
        #include <cfloat>
        #include <float.h>
        #include <limits.h>
        #include <stdint.h>
        #if defined(FLT_MANT_DIG)||defined(FLT_MAX)
        #error resurrected macros
        #endif
        #define FLT_MANT_DIG 7
        __global__ void kernel(unsigned*out){out[0]=FLT_MANT_DIG;}
    "#,
    );
    validate("#if defined(FLT_MAX)||defined(FLT_MANT_DIG)\n#error leaked macros\n#endif\n__global__ void kernel(){}");
    validate("#define FLT_MAX 0x1.fffffep+127f\n#define FLT_MIN_EXP (-125)\n#include <cfloat>\n__global__ void kernel(){}");
    for (name, replacement) in [
        ("FLT_MANT_DIG", "23"),
        ("FLT_MAX", "3.4028234663852886e+38f"),
        ("FLT_MIN_EXP", "-125"),
    ] {
        let source = format!(
            "#define {name} {replacement}\n#include <float.h>\n__global__ void kernel(){{}}"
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
fn cuda_float_headers_charge_exact_independent_and_combined_definition_counts() {
    for (headers, cost) in [
        ("#include <float.h>\n#include <cfloat>\n", 12usize),
        (
            "#include <stdint.h>\n#include <climits>\n#include <cfloat>\n#include <float.h>\n",
            39,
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
            "exact macro definition boundary"
        );
        source.push_str("#define EXCESS 1\n");
        let error = parse_str(&source, &Options::default()).unwrap_err();
        assert!(
            error.message.contains("macro definition limit exceeded"),
            "{error}"
        );
    }
}
