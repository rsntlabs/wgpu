use naga::front::cuda::{parse_str, Options};
use naga::valid::Capabilities;

use super::helpers::{validate, validate_with_options_and_capabilities};

fn wide(source: &str) -> naga::Module {
    validate_with_options_and_capabilities(source, &Options::default(), Capabilities::SHADER_INT64)
        .0
}

fn reject(source: &str) {
    let error = parse_str(source, &Options::default()).unwrap_err();
    let range = error.span.to_range().unwrap();
    assert!(
        !range.is_empty() && source.get(range).is_some(),
        "{source}: {error}"
    );
}

pub(super) fn call_tags(module: &naga::Module, body: &naga::Block) -> Vec<i32> {
    let mut tags = Vec::new();
    naga::proc::any_statement(body, &mut |statement| {
        if let naga::Statement::Call { function, .. } = statement {
            let callee = &module.functions[*function];
            naga::proc::any_statement(&callee.body, &mut |statement| {
                if let naga::Statement::Return { value: Some(value) } = statement {
                    let naga::Expression::Literal(naga::Literal::I32(tag)) =
                        callee.expressions[*value]
                    else {
                        panic!("expected literal overload tag");
                    };
                    tags.push(tag);
                }
                false
            });
        }
        false
    });
    tags
}

#[test]
fn cuda_stdint64_aliases_preserve_lp64_overload_identity() {
    for header in ["stdint.h", "cstdint"] {
        let source = format!(
            r#"
            #include <{header}>
            __device__ int kind(long value) {{ return 1; }}
            __device__ int kind(long long value) {{ return 2; }}
            __device__ int kind(unsigned long value) {{ return 3; }}
            __device__ int kind(unsigned long long value) {{ return 4; }}
            __global__ void kernel(int *out) {{
                int64_t a=1L; uint64_t b=1UL;
                ::int64_t c=-1L; ::uint64_t d=1UL;
                out[0]=kind(a); out[1]=kind(b); out[2]=kind(c); out[3]=kind(d);
                out[4]=kind(1LL); out[5]=kind(1ULL);
            }}
        "#
        );
        let module = wide(&source);
        assert_eq!(
            call_tags(&module, &module.entry_points[0].function.body),
            [1, 3, 1, 3, 2, 4]
        );
    }
}

#[test]
fn cuda_stdint64_standard_aliases_ignore_global_and_local_name_shadows() {
    let module = wide(
        r#"
        #include <cstdint>
        namespace standard=std;
        __device__ int kind(long value) { return 1; }
        __device__ int kind(unsigned long value) { return 3; }
        __global__ void kernel(int *out) {
            using int64_t=unsigned long;
            int64_t local=1UL; std::int64_t signed_value=-1L;
            ::std::uint64_t unsigned_value=1UL;
            standard::int64_t other=-2L;
            { int uint64_t=7; std::uint64_t copy=std::uint64_t(uint64_t); out[0]=kind(copy); }
            out[1]=kind(local); out[2]=kind(signed_value);
            out[3]=kind(unsigned_value); out[4]=kind(other);
        }
    "#,
    );
    assert_eq!(
        call_tags(&module, &module.entry_points[0].function.body),
        [3, 3, 1, 3, 1]
    );
}

#[test]
fn cuda_stdint64_aliases_preserve_template_body_source_identity() {
    let module = wide(
        r#"
        #include <cstdint>
        __device__ int kind(long value) { return 1; }
        __device__ int kind(long long value) { return 2; }
        __device__ int kind(unsigned long value) { return 3; }
        __device__ int kind(unsigned long long value) { return 4; }
        template<class T> __device__ int selected(T value) { T copy=value; return kind(copy); }
        __global__ void kernel(int *out) {
            out[0]=selected<std::int64_t>(1L); out[1]=selected<long>(1L);
            out[2]=selected<long long>(1LL); out[3]=selected<std::uint64_t>(1UL);
        }
    "#,
    );
    let selected: Vec<_> = module
        .functions
        .iter()
        .filter(|(_, f)| {
            f.name
                .as_deref()
                .is_some_and(|name| name.starts_with("selected<"))
        })
        .collect();
    assert_eq!(
        selected.len(),
        3,
        "alias and long must share specialization"
    );
    let mut tags: Vec<_> = selected
        .iter()
        .flat_map(|(_, f)| call_tags(&module, &f.body))
        .collect();
    tags.sort_unstable();
    assert_eq!(tags, [1, 2, 3]);
}

#[test]
fn cuda_stdint64_headers_share_content_guard_and_typedef_ownership() {
    wide(
        r#"
        #include <stdint.h>
        #include <cstdint>
        #include <stdint.h>
        #include <cstdint>
        #ifdef int64_t
        #error alias must not be a macro
        #endif
        #ifdef uint64_t
        #error alias must not be a macro
        #endif
        #undef int64_t
        #undef uint64_t
        __global__ void kernel(uint64_t *out) {
            int64_t value=-1L; out[0]=uint64_t(value);
            std::uint64_t copy=out[0]; out[1]=copy;
        }
    "#,
    );
}

#[test]
fn cuda_stdint64_inclusion_without_wide_uses_stays_strict32() {
    let (module, _) = validate("#include <stdint.h>\n#include <cstdint>\n__global__ void kernel(unsigned *out) { uint32_t value=7u; out[0]=value; }");
    assert!(!module.types.iter().any(|(_, ty)| matches!(
        ty.inner,
        naga::TypeInner::Scalar(naga::Scalar { width: 8, .. })
            | naga::TypeInner::Vector {
                scalar: naga::Scalar { width: 8, .. },
                ..
            }
    )));
}

#[test]
fn cuda_stdint64_used_buffers_require_existing_capability_and_keep_stride_eight() {
    let source="#include <cstdint>\n__global__ void kernel(const std::int64_t *input, std::uint64_t *output) { output[0]=std::uint64_t(input[0]); }";
    let module = wide(source);
    assert!(naga::valid::Validator::new(
        naga::valid::ValidationFlags::all(),
        Capabilities::empty()
    )
    .validate(&module)
    .is_err());
    for (index, scalar) in [(0, naga::Scalar::I64), (1, naga::Scalar::U64)] {
        let (_, global) = module
            .global_variables
            .iter()
            .find(|(_, global)| {
                global.binding
                    == Some(naga::ResourceBinding {
                        group: 0,
                        binding: index,
                    })
            })
            .unwrap();
        let naga::TypeInner::Array {
            base,
            size: naga::ArraySize::Dynamic,
            stride,
        } = module.types[global.ty].inner
        else {
            panic!("expected runtime buffer");
        };
        assert_eq!(stride, 8);
        assert_eq!(module.types[base].inner, naga::TypeInner::Scalar(scalar));
    }
}

#[test]
fn cuda_stdint64_names_obey_header_visibility_and_existing_user_names() {
    for source in [
        "__global__ void kernel() { int64_t value=1L; }",
        "#include <stdint.h>\n__global__ void kernel() { std::int64_t value=1L; }",
        "#if 0\n#include <cstdint>\n#endif\n__global__ void kernel() { uint64_t value=1UL; }",
        "template<class T> __device__ int earlier(T v) { std::int64_t copy=1L; return int(copy); }\n#include <cstdint>\n__global__ void kernel(int *out) { out[0]=earlier(1); }",
    ] { reject(source); }
    validate("using int64_t=int; using uint64_t=unsigned; __global__ void kernel(uint64_t *out) { int64_t value=7; out[0]=unsigned(value); }");
}
