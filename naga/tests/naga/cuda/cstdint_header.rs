use super::helpers::validate;
use naga::front::cuda::{parse_str, Options};

fn reject(source: &str) {
    let error = parse_str(source, &Options::default()).unwrap_err();
    let range = error.span.to_range().unwrap();
    assert!(
        !range.is_empty() && source.get(range).is_some(),
        "{source}: {error}"
    );
}

#[test]
fn cuda_cstdint32_names_have_fixed_standard_identity_independent_of_local_shadows() {
    let (module,info)=validate("#define STD_INT std::int32_t\n#include <cstdint>\nnamespace standard=std;
        __device__ unsigned kind(int value) { return 1u; }
        __device__ unsigned kind(unsigned value) { return 2u; }
        template<class T> __device__ T identity(T value) { std::uint32_t saved=7u; return T(saved)+value; }
        __global__ void kernel(std::uint32_t *out) {
            STD_INT a=-1; out[0]=kind(a);
            ::std::uint32_t b=1u; out[1]=kind(b);
            standard::int32_t c=-3; out[2]=kind(c);
            { using int32_t=unsigned; int32_t local=3u; out[3]=kind(local); out[4]=kind(std::int32_t(-1)); }
            { int uint32_t=7; std::uint32_t local=std::uint32_t(uint32_t); out[5]=kind(local); }
            out[6]=identity<std::uint32_t>(3u);
            static_assert(sizeof(std::int32_t)==4 && sizeof(std::uint32_t)==4);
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
            naga::TypeInner::Scalar(naga::Scalar::U32),
            naga::TypeInner::Scalar(naga::Scalar::I32),
            naga::TypeInner::Scalar(naga::Scalar::U32),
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
fn cuda_cstdint32_headers_share_contents_but_only_cpp_header_exposes_std_names() {
    for headers in [
        "#include <stdint.h>\n#include <cstdint>\n#include <cstdint>\n#include <stdint.h>\n",
        "#include <cstdint>\n#include <stdint.h>\n#include <cstdint>\n",
    ] {
        validate(&format!("{headers}__global__ void kernel(std::uint32_t *out) {{ int32_t a=-1; std::int32_t b=a; out[0]=std::uint32_t(b)&UINT32_MAX; }}"));
    }
    validate("#include <stdint.h>\n#undef INT32_MIN\n#undef INT32_MAX\n#undef UINT32_MAX\n#include <cstdint>\n#if defined(INT32_MIN) || defined(INT32_MAX) || defined(UINT32_MAX)\n#error cstdint resurrected macros\n#endif\n__global__ void kernel(std::uint32_t *out) { std::int32_t a=3; out[0]=std::uint32_t(a); }");
    reject("#include <stdint.h>\n__global__ void kernel() { std::int32_t a=3; }");
}

#[test]
fn cuda_cstdint32_visibility_uses_the_member_token_position() {
    validate("#if 0\n#include <cstdint>\n#endif\n#include <cstdint>\n__global__ void kernel(std::uint32_t *out) { out[0]=1u; }");
    validate("#include <stdint.h>\n__device__ int echo(\n#include <cstdint>\nstd::int32_t value) { return value; } __global__ void kernel(int *out) { out[0]=echo(7); }");
    validate("#include <stdint.h>\n__device__ std::\n#include <cstdint>\nuint32_t echo(unsigned value) { return value; } __global__ void kernel(unsigned *out) { out[0]=echo(7u); }");
    for source in [
        "__global__ void kernel() { std::int32_t a=3; }",
        "#if 0\n#include <cstdint>\n#endif\n__global__ void kernel() { std::uint32_t a=3u; }",
        "#include <stdint.h>\n__device__ std::int32_t\n#include <cstdint>\necho(int value) { return value; } __global__ void kernel(int *out) { out[0]=echo(7); }",
        "#include <stdint.h>\n__device__ int echo(std::int32_t\n#include <cstdint>\nvalue) { return value; } __global__ void kernel(int *out) { out[0]=echo(7); }",
        "#define RETURN std::int32_t\n#include <stdint.h>\n__device__ RETURN\n#include <cstdint>\necho(int value) { return value; } __global__ void kernel(int *out) { out[0]=echo(7); }",
        "template<class T> __device__ T before(T value) { std::uint32_t saved=7u; return T(saved)+value; }\n#include <cstdint>\n__global__ void kernel(unsigned *out) { out[0]=before<unsigned>(3u); }",
    ] { reject(source); }
    // No source-independent/predeclared std exact-width aliases, even after another parse.
    reject("__global__ void kernel() { std::uint32_t a=3u; }");
}

#[test]
fn cuda_cstdint32_does_not_expose_other_widths_or_namespace_macro_members() {
    for member in ["int64_t", "uint16_t", "INT32_MAX"] {
        reject(&format!(
            "#include <cstdint>\n__global__ void kernel() {{ std::{member} value=0; }}"
        ));
    }
    for header in ["\"cstdint\"", "<cstdint.h>", "<cstdint >"] {
        let source = format!("#include {header}\n__global__ void kernel() {{}}");
        let error = parse_str(&source, &Options::default()).unwrap_err();
        assert!(error.message.contains("unsupported"), "{source}: {error}");
    }
}

#[test]
fn cuda_cstdint32_pragma_type_queries_respect_header_activation() {
    validate("#include <cstdint>\n__global__ void kernel(unsigned *out) { unsigned total=0u;\n#pragma unroll(sizeof(std::uint32_t))\nfor (unsigned i=0u;i<4u;++i) total+=i; out[0]=total; }");
    reject("#include <stdint.h>\n__global__ void kernel(unsigned *out) { unsigned total=0u;\n#pragma unroll(sizeof(std::uint32_t))\nfor (unsigned i=0u;i<4u;++i) total+=i; out[0]=total; }");
    let template = "template<class T> __device__ T before(T value) {\n#pragma unroll(sizeof(std::uint32_t))\nfor (unsigned i=0u;i<4u;++i) value+=T(i); return value; }";
    let kernel = "__global__ void kernel(unsigned *out) { out[0]=before<unsigned>(0u); }";
    validate(&format!("#include <cstdint>\n{template}\n{kernel}"));
    reject(&format!(
        "#include <stdint.h>\n{template}\n#include <cstdint>\n{kernel}"
    ));
    // The pragma precedes activation even though both directives share a token index.
    reject("#include <stdint.h>\n__global__ void kernel(unsigned *out) { unsigned total=0u;\n#pragma unroll(sizeof(std::uint32_t))\n#include <cstdint>\nfor (unsigned i=0u;i<4u;++i) total+=i; out[0]=total; }");
}
