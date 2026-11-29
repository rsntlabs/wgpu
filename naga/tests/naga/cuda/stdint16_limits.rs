use super::helpers::validate_with_options_and_capabilities;
use naga::front::cuda::{parse_str, Options};
use naga::valid::Capabilities;

fn strict32(source: &str) -> naga::Module {
    validate_with_options_and_capabilities(source, &Options::default(), Capabilities::empty()).0
}

#[test]
fn cuda_stdint16_limits_have_promoted_int_type_and_exact_arithmetic() {
    for header in ["stdint.h", "cstdint"] {
        let source = format!("#include <{header}>\n
            #if INT16_MIN != (-32767 - 1) || INT16_MAX != 32767 || UINT16_MAX != 65535\n#error bad limits\n#endif\n
            #if UINT16_MAX < -1\n#error unsigned limit spelling\n#endif\n
            __device__ unsigned kind(short value) {{return 1u;}}
            __device__ unsigned kind(unsigned short value) {{return 2u;}}
            __device__ unsigned kind(int value) {{return 3u;}}
            __device__ unsigned kind(unsigned value) {{return 4u;}}
            template<int N> __device__ unsigned number() {{return unsigned(N);}}
            __global__ void kernel(unsigned *out) {{
                static_assert(INT16_MIN == -32768 && INT16_MAX == 32767 && UINT16_MAX == 65535);
                static_assert(sizeof(INT16_MIN)==4 && sizeof(INT16_MAX)==4 && sizeof(UINT16_MAX)==4);
                static_assert(2*INT16_MIN == -65536 && -INT16_MIN == 32768);
                static_assert(UINT16_MAX+1 == 65536 && ~UINT16_MAX == -65536);
                static_assert(!(UINT16_MAX < -1));
                out[0]=kind(INT16_MIN);out[1]=kind(INT16_MAX);out[2]=kind(UINT16_MAX);
                out[3]=kind(UINT32_MAX);out[4]=number<INT16_MIN>();out[5]=number<UINT16_MAX>();
            }}");
        let module = validate_with_options_and_capabilities(
            &source,
            &Options::default(),
            Capabilities::SHADER_INT16,
        )
        .0;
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
                naga::TypeInner::Scalar(naga::Scalar::I32),
                naga::TypeInner::Scalar(naga::Scalar::U32)
            ]
        );
        let narrow_free = strict32(&format!("#include <{header}>\n__global__ void kernel(unsigned*out) {{ static_assert(UINT16_MAX+1==65536 && 2*INT16_MIN==-65536); out[0]=unsigned(INT16_MIN);out[1]=INT16_MAX;out[2]=UINT16_MAX; }}"));
        assert!(!narrow_free.types.iter().any(|(_, ty)| matches!(
            ty.inner,
            naga::TypeInner::Scalar(naga::Scalar { width: 2, .. })
        )));
    }
}

#[test]
fn cuda_stdint16_limits_share_first_active_guard_and_normal_undef() {
    strict32("#if defined(INT16_MIN) || defined(INT16_MAX) || defined(UINT16_MAX)\n#error premature limits\n#endif\n#if 0\n#include <cstdint>\n#endif\n#if defined(INT16_MIN) || defined(INT16_MAX) || defined(UINT16_MAX)\n#error inactive include\n#endif\n#include <stdint.h>\n#include <cstdint>\n#ifndef INT16_MIN\n#error missing minimum\n#endif\n#ifndef INT16_MAX\n#error missing maximum\n#endif\n#ifndef UINT16_MAX\n#error missing unsigned maximum\n#endif\n#undef INT16_MIN\n#undef INT16_MAX\n#undef UINT16_MAX\n#include <stdint.h>\n#include <cstdint>\n#if defined(INT16_MIN) || defined(INT16_MAX) || defined(UINT16_MAX)\n#error resurrected limits\n#endif\n#define INT16_MIN (-7)\n#define INT16_MAX 7\n#define UINT16_MAX 15\n#include <cstdint>\n__global__ void kernel(unsigned*out){static_assert(INT16_MIN==-7 && INT16_MAX==7 && UINT16_MAX==15);out[0]=UINT16_MAX;}");
    strict32("#if defined(INT16_MIN) || defined(INT16_MAX) || defined(UINT16_MAX)\n#error parser leak\n#endif\n__global__ void kernel(){}");
}

#[test]
fn cuda_stdint16_limits_redefinitions_use_normal_include_diagnostics() {
    strict32("#define INT16_MIN (-32767 - 1)\n#define INT16_MAX 32767\n#define UINT16_MAX 65535\n#include <cstdint>\n__global__ void kernel(unsigned*out){out[0]=UINT16_MAX;}");
    for (name, replacement) in [
        ("INT16_MIN", "0"),
        ("INT16_MAX", "7"),
        ("UINT16_MAX", "65535U"),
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
