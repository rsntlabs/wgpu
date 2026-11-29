use super::helpers::validate;
use naga::front::cuda::{parse_str, Options};

#[test]
fn cuda_stdint_constant_macros_preserve_promoted_integer_types_and_literal_bases() {
    for (macro_name, spelling, scalar) in [
        ("INT32_C", "0", naga::Scalar::I32),
        ("INT32_C", "2147483647", naga::Scalar::I32),
        ("INT32_C", "017777777777", naga::Scalar::I32),
        ("INT32_C", "0x7fffffff", naga::Scalar::I32),
        ("UINT32_C", "0", naga::Scalar::U32),
        ("UINT32_C", "2147483648", naga::Scalar::U32),
        ("UINT32_C", "4294967295", naga::Scalar::U32),
        ("UINT32_C", "037777777777", naga::Scalar::U32),
        ("UINT32_C", "0xffffffff", naga::Scalar::U32),
        ("UINT32_C", "0x1", naga::Scalar::U32),
    ] {
        let source=format!("#include <stdint.h>\n__device__ unsigned kind(int value) {{return 1u;}} __device__ unsigned kind(unsigned value) {{return 2u;}} __global__ void kernel(unsigned *out) {{ static_assert(sizeof({macro_name}({spelling}))==4); out[0]=kind({macro_name}({spelling})); }}");
        let (module, _) = validate(&source);
        let mut calls = 0;
        naga::proc::any_statement(&module.entry_points[0].function.body, &mut |statement| {
            let naga::Statement::Call { function, .. } = *statement else {
                return false;
            };
            let callee = &module.functions[function];
            if callee.name.as_deref() == Some("kind") {
                assert_eq!(
                    module.types[callee.arguments[0].ty].inner,
                    naga::TypeInner::Scalar(scalar)
                );
                calls += 1;
            }
            false
        });
        assert_eq!(calls, 1, "{source}");
    }
    validate("#include <cstdint>\n#if UINT32_C(4294967295) != UINT32_MAX || INT32_C(2147483647) != INT32_MAX\n#error bad constructor\n#endif\n__global__ void kernel(unsigned *out) { static_assert(-INT32_C(2147483647)-1 == INT32_MIN); static_assert(2*INT32_C(3)+1==7); static_assert(UINT32_C(0xffffffff)+1u==0u); out[0]=UINT32_C(4294967295); }");
}

#[test]
fn cuda_stdint_constant_macros_use_normal_paste_rescan_and_shared_header_state() {
    validate("#if defined(INT32_C) || defined(UINT32_C)\n#error early macros\n#endif\n#if 0\n#include <cstdint>\n#endif\n#ifdef UINT32_C\n#error inactive macro\n#endif\n#include <stdint.h>\n#include <cstdint>\n#define N 7\n#define NU 19u\n#define FORWARD(x) UINT32_C(x)\n__global__ void kernel(unsigned *out) { static_assert(INT32_C(N)==7); static_assert(UINT32_C(N)==19u); static_assert(FORWARD(N)==7u); out[0]=FORWARD(N); }");
    validate("#include <cstdint>\n#undef INT32_C\n#undef UINT32_C\n#include <stdint.h>\n#include <cstdint>\n#if defined(INT32_C) || defined(UINT32_C)\n#error resurrected macros\n#endif\n#define INT32_C(value) 11\n#define UINT32_C(value) 13U\n#include <cstdint>\n__global__ void kernel(unsigned *out) { static_assert(INT32_C(1)==11 && UINT32_C(1)==13u); out[0]=UINT32_C(1); }");
    validate("#define INT32_C(value) value\n#define UINT32_C(value) value ## U\n#include <stdint.h>\n__global__ void kernel(unsigned *out) {out[0]=UINT32_C(7);}");
    validate("#if defined(INT32_C) || defined(UINT32_C)\n#error parser state leaked\n#endif\n__global__ void kernel() {}");
}

#[test]
fn cuda_stdint_constant_macros_keep_normal_definition_and_call_errors() {
    for name in ["INT32_C", "UINT32_C"] {
        let source =
            format!("#define {name}(value) 7\n#include <stdint.h>\n__global__ void kernel() {{}}");
        let error = parse_str(&source, &Options::default()).unwrap_err();
        assert!(
            error
                .message
                .contains("conflicting CUDA macro redefinition"),
            "{source}: {error}"
        );
        assert_eq!(&source[error.span.to_range().unwrap()], "include");
    }
    for expression in [
        "INT32_C()",
        "UINT32_C()",
        "INT32_C(1,2)",
        "UINT32_C(1,2)",
        "UINT32_C(1U)",
    ] {
        let source = format!(
            "#include <cstdint>\n__global__ void kernel(unsigned *out) {{out[0]={expression};}}"
        );
        let error = parse_str(&source, &Options::default()).unwrap_err();
        let range = error.span.to_range().unwrap();
        assert!(
            !range.is_empty() && source.get(range).is_some(),
            "{source}: {error}"
        );
    }
}
