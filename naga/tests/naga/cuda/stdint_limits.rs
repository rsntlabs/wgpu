use super::helpers::validate;
use naga::front::cuda::{parse_str, Options};

#[test]
fn cuda_stdint32_limits_have_exact_values_promoted_types_and_precedence() {
    let (module, info)=validate("#include <stdint.h>\n
        #if INT32_MIN != (-2147483647 - 1) || INT32_MAX != 2147483647 || UINT32_MAX != 4294967295U\n#error incorrect limits\n#endif\n
        __device__ unsigned kind(int value) { return 1u; }
        __device__ unsigned kind(unsigned value) { return 2u; }
        __global__ void kernel(unsigned *out) {
            static_assert(sizeof(INT32_MIN)==sizeof(int));
            static_assert(sizeof(INT32_MAX)==sizeof(int));
            static_assert(sizeof(UINT32_MAX)==sizeof(unsigned));
            static_assert(INT32_MIN < 0 && INT32_MAX > 0);
            static_assert(INT32_MIN / 2 == -1073741824);
            static_assert(2 * (INT32_MIN / 2) == INT32_MIN);
            static_assert(UINT32_MAX >> 31 == 1u);
            static_assert(~UINT32_MAX == 0u);
            static_assert(UINT32_MAX + 1u == 0u);
            out[0]=kind(INT32_MIN); out[1]=kind(INT32_MAX); out[2]=kind(UINT32_MAX);
        }");
    let mut types = Vec::new();
    naga::proc::any_statement(&module.entry_points[0].function.body, &mut |statement| {
        let naga::Statement::Call { function, .. } = *statement else {
            return false;
        };
        let callee = &module.functions[function];
        if callee.name.as_deref() == Some("kind") {
            types.push(module.types[callee.arguments[0].ty].inner.clone());
        }
        false
    });
    assert_eq!(
        types,
        vec![
            naga::TypeInner::Scalar(naga::Scalar::I32),
            naga::TypeInner::Scalar(naga::Scalar::I32),
            naga::TypeInner::Scalar(naga::Scalar::U32)
        ]
    );
    #[cfg(all(feature = "wgsl-in", feature = "wgsl-out"))]
    super::helpers::wgsl_roundtrip(
        &module,
        &info,
        naga::back::wgsl::WriterFlags::EXPLICIT_TYPES,
    );
    let _ = info;
}

#[test]
fn cuda_stdint32_limits_share_first_active_header_guard_and_normal_undef() {
    validate("#if defined(INT32_MIN) || defined(INT32_MAX) || defined(UINT32_MAX)\n#error limits appeared before include\n#endif\n#if 0\n#include <stdint.h>\n#endif\n#if defined(INT32_MIN) || defined(INT32_MAX) || defined(UINT32_MAX)\n#error inactive include defined limits\n#endif\n#include <stddef.h>\n#include <stdint.h>\n#include <cstddef>\n#include <stdint.h>\n#ifndef INT32_MIN\n#error missing minimum\n#endif\n#ifndef INT32_MAX\n#error missing maximum\n#endif\n#ifndef UINT32_MAX\n#error missing unsigned maximum\n#endif\n#undef INT32_MIN\n#undef INT32_MAX\n#undef UINT32_MAX\n#include <stdint.h>\n#if defined(INT32_MIN) || defined(INT32_MAX) || defined(UINT32_MAX)\n#error repeat resurrected limits\n#endif\n#define INT32_MIN (-7)\n#define INT32_MAX 7\n#define UINT32_MAX 15U\n#include <stdint.h>\n__global__ void kernel(uint32_t *out) { static_assert(INT32_MIN == -7 && INT32_MAX == 7 && UINT32_MAX == 15u); out[0]=UINT32_MAX; }");
    validate("__global__ void kernel() {\n#if defined(INT32_MIN) || defined(INT32_MAX) || defined(UINT32_MAX)\n#error parser state leaked\n#endif\n}");
}

#[test]
fn cuda_stdint32_limits_preserve_compatible_predefinitions_and_include_diagnostics() {
    validate("#define INT32_MIN (-2147483647 - 1)\n#define INT32_MAX 2147483647\n#define UINT32_MAX 4294967295U\n#include <stdint.h>\n__global__ void kernel(uint32_t *out) { out[0]=UINT32_MAX; }");
    for (name, replacement) in [("INT32_MIN", "0"), ("INT32_MAX", "7"), ("UINT32_MAX", "1U")] {
        let source = format!(
            "#define {name} {replacement}\n#include <stdint.h>\n__global__ void kernel() {{}}"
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
}

#[test]
fn cuda_stdint32_limits_do_not_retroactively_expand_header_typedef_tokens() {
    validate("#define int32_t INT32_MAX\n#include <stdint.h>\n#undef int32_t\n#undef INT32_MIN\n#undef INT32_MAX\n#undef UINT32_MAX\n__global__ void kernel(uint32_t *out) { INT32_MAX value=-1; out[0]=uint32_t(value); }");
    // Equivalent ordinary source is well-formed; no predefined macro is needed.
    validate("#define int32_t INT32_MAX\ntypedef int int32_t;\n#define INT32_MAX 2147483647\n#undef int32_t\n#undef INT32_MAX\n__global__ void kernel(unsigned *out) { INT32_MAX value=-1; out[0]=unsigned(value); }");
}

#[test]
fn cuda_stdint32_limits_obey_the_macro_definition_budget() {
    use core::fmt::Write as _;
    for (count, succeeds) in [(4093usize, true), (4094, false)] {
        let mut source = String::new();
        for index in 0..count {
            writeln!(source, "#define LIMIT_CONTROL_{index} 0").unwrap();
        }
        validate(&format!("{source}__global__ void control() {{}}"));
        source.push_str("#include <stdint.h>\n#include <stdint.h>\n__global__ void kernel(uint32_t *out) { out[0]=UINT32_MAX; }");
        if succeeds {
            validate(&source);
        } else {
            let error = parse_str(&source, &Options::default()).unwrap_err();
            assert!(
                error.message.contains("macro definition limit exceeded"),
                "{error}"
            );
            assert_eq!(&source[error.span.to_range().unwrap()], "include");
        }
    }
}
