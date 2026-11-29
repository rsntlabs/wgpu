use super::helpers::validate_with_options_and_capabilities;
use naga::front::cuda::{parse_str, Options};

fn validate(source: &str) {
    let (module, info) = validate_with_options_and_capabilities(
        source,
        &Options::default(),
        naga::valid::Capabilities::empty(),
    );
    #[cfg(all(feature = "wgsl-in", feature = "wgsl-out"))]
    super::helpers::wgsl_roundtrip(
        &module,
        &info,
        naga::back::wgsl::WriterFlags::EXPLICIT_TYPES,
    );
    let _ = (module, info);
}

fn reject(source: &str) {
    let error = parse_str(source, &Options::default()).unwrap_err();
    let range = error.span.to_range().unwrap();
    assert!(
        !range.is_empty() && source.get(range).is_some(),
        "{source}: {error}"
    );
}

#[test]
fn cuda_stdint32_header_has_real_typedef_identity_and_normal_scope() {
    validate(
        "#include <stdint.h>\n
        __device__ int32_t select(int32_t value);
        __device__ int select(int value) { return value; }
        __device__ uint32_t select(uint32_t value) { return value; }
        template<class T> __device__ T identity(T value) { return value; }
        template<uint32_t N> __device__ uint32_t number() { return N; }
        __global__ void kernel(uint32_t *out) {
            int32_t signed_value=-1; uint32_t unsigned_value=7u;
            out[0]=uint32_t(select(signed_value)); out[1]=select(unsigned_value);
            out[2]=identity<uint32_t>(9u); out[3]=number<11u>();
            { using uint32_t=int; uint32_t local=-1; out[4]=unsigned(local); }
            { int int32_t=3; out[5]=unsigned(int32_t); }
            int32_t restored=-2; uint32_t restored_unsigned=13u;
            out[6]=uint32_t(restored); out[7]=restored_unsigned;
        }",
    );
}

#[test]
fn cuda_stdint32_header_repeats_independently_of_stddef_order() {
    for includes in [
        "#include <stdint.h>\n#include <stdint.h>\n#include <stddef.h>\n#include <cstddef>\n",
        "#include <stddef.h>\n#include <stdint.h>\n#include <cstddef>\n#include <stdint.h>\n",
        "#include <cstddef>\n#include <stddef.h>\n#include <stdint.h>\n#include <stdint.h>\n",
    ] {
        validate(&format!("{includes}\nstruct Record {{ int first; unsigned second; }};
            __global__ void kernel(uint32_t *out) {{ static_assert(offsetof(Record,second) == 4u); int32_t value=-3; out[0]=uint32_t(value); }}"));
    }
}

#[test]
fn cuda_stdint32_header_respects_active_include_and_prior_visibility() {
    validate("#if 0\n#include <stdint.h>\n#endif\n#include <stdint.h>\n__global__ void kernel(uint32_t *out) { int32_t value=3; out[0]=uint32_t(value); }");
    for source in [
        "#if 0\n#include <stdint.h>\n#endif\n__global__ void kernel() { int32_t value=3; }",
        "__device__ int32_t before(int value);\n#include <stdint.h>\n__global__ void kernel() {}",
        "__device__ int before() { uint32_t value=3u; return int(value); }\n#include <stdint.h>\n__global__ void kernel() {}",
        "template<class T> __device__ T before(T value) { int32_t local=3; return T(local); }\n#include <stdint.h>\n__global__ void kernel(int *out) { out[0]=before<int>(0); }",
    ] { reject(source); }
    // A separate parser must not inherit the active-header flag or its aliases.
    reject("__global__ void kernel() { uint32_t value=3u; }");
}

#[test]
fn cuda_stdint32_header_aliases_are_not_macros_or_a_full_standard_library() {
    validate("#include <stdint.h>\n#ifdef int32_t\n#error typedef became a macro\n#endif\n#ifdef uint32_t\n#error typedef became a macro\n#endif\n#undef int32_t\n#undef uint32_t\n#include <stdint.h>\n__global__ void kernel(uint32_t *out) { int32_t value=-1; out[0]=uint32_t(value); }");
    validate("#define int32_t ImportedInt\n#include <stdint.h>\n#undef int32_t\n__global__ void kernel(uint32_t *out) { ImportedInt value=-1; out[0]=uint32_t(value); }");
    let source = "#define int32_t 7\n#include <stdint.h>\n__global__ void kernel() {}";
    let error = parse_str(source, &Options::default()).unwrap_err();
    assert_eq!(&source[error.span.to_range().unwrap()], "include");
    for header in [
        "\"stdint.h\"",
        "<cstdint>",
        "<stdint>",
        "<stdint.h/>",
        "<stdint .h>",
        "<stdint.h >",
        "<stdint.h> extra",
    ] {
        let source = format!("#include {header}\n__global__ void kernel() {{}}");
        let error = parse_str(&source, &Options::default()).unwrap_err();
        assert!(error.message.contains("unsupported"), "{header}: {error}");
    }
    reject("#define HEADER <stdint.h>\n#include HEADER\n__global__ void kernel() {}");
    reject("#include <stdint.h>\n__global__ void kernel() { int64_t value=0; }");
}
