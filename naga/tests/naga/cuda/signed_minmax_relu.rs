use super::helpers::validate_with_options_and_capabilities;
use naga::front::cuda::{parse_str, Options};
use naga::valid::Capabilities;

const BUILTINS: [&str; 2] = ["__vimax_s32_relu", "__vimin_s32_relu"];

fn validate(source: &str) -> (naga::Module, naga::valid::ModuleInfo) {
    validate_with_options_and_capabilities(source, &Options::default(), Capabilities::empty())
}

fn reject(source: &str) {
    let error = parse_str(source, &Options::default())
        .err()
        .unwrap_or_else(|| panic!("accepted invalid CUDA: {source}"));
    let range = error.span.to_range().unwrap();
    assert!(!range.is_empty() && source.get(range).is_some(), "{error}");
}

#[test]
fn cuda_signed_minmax_relu_preserves_canonical_prototypes_and_i32_result() {
    for name in BUILTINS {
        let (module, _) = validate(&format!(
            "__host__ __device__ int {name}(const int, const int);
            __device__ unsigned kind(int value) {{ return 1u; }}
            __device__ unsigned kind(unsigned value) {{ return 2u; }}
            __global__ void kernel(unsigned *output, int a, int b) {{
                output[0] = kind({name}(a,b));
            }}"
        ));
        let mut calls = 0;
        naga::proc::any_statement(&module.entry_points[0].function.body, &mut |statement| {
            if let naga::Statement::Call { function, .. } = statement {
                assert_eq!(module.functions[*function].name.as_deref(), Some("kind"));
                assert_eq!(
                    module.types[module.functions[*function].arguments[0].ty].inner,
                    naga::TypeInner::Scalar(naga::Scalar::I32)
                );
                calls += 1;
            }
            false
        });
        assert_eq!(calls, 1);
    }
}

#[test]
fn cuda_signed_minmax_relu_handles_literal_boundaries_without_wide_or_float_types() {
    let (module, info) = validate(
        "__global__ void kernel(int *output) {
            output[0] = __vimax_s32_relu(-2147483647-1,2147483647);
            output[1] = __vimin_s32_relu(-2147483647-1,2147483647);
            output[2] = __vimax_s32_relu(-1,7);
            output[3] = __vimin_s32_relu(-1,7);
            output[4] = __vimax_s32_relu(-7,-3);
            output[5] = __vimin_s32_relu(-7,-3);
            output[6] = __vimax_s32_relu(16777217,16777216);
            output[7] = __vimin_s32_relu(16777217,16777216);
        }",
    );
    assert!(!module.types.iter().any(|(_, ty)| matches!(
        ty.inner,
        naga::TypeInner::Scalar(naga::Scalar { width: 8, .. })
            | naga::TypeInner::Scalar(naga::Scalar {
                kind: naga::ScalarKind::Float,
                ..
            })
            | naga::TypeInner::Vector { .. }
    )));
    #[cfg(all(feature = "wgsl-in", feature = "wgsl-out"))]
    super::helpers::wgsl_roundtrip(
        &module,
        &info,
        naga::back::wgsl::WriterFlags::EXPLICIT_TYPES,
    );
    let _ = info;
}

#[test]
fn cuda_signed_minmax_relu_converts_source_scalars_and_forwarded_references() {
    validate_with_options_and_capabilities(
        "__device__ int forward(const int &a, const int &b) {
            return __vimax_s32_relu(a,b) + __vimin_s32_relu(a,b);
        }
        __global__ void kernel(int *output, int a, int b) {
            output[0] = forward(a,b);
            output[1] = __vimax_s32_relu(0xffffffffu,1u);
            output[2] = __vimin_s32_relu(0x80000000u,1u);
            output[3] = __vimax_s32_relu(true,(short)-1);
            output[4] = __vimin_s32_relu((unsigned short)65535,1);
            output[5] = __vimax_s32_relu(3.75f,-2.75f);
            output[6] = __vimin_s32_relu(3.75f,-2.75f);
            output[7] = __vimax_s32_relu(0x100000001ULL,-1LL);
            output[8] = __vimin_s32_relu(0x100000001UL,2);
        }",
        &Options::default(),
        Capabilities::all(),
    );
}

#[test]
fn cuda_signed_minmax_relu_preserves_ordered_argument_effects() {
    for name in BUILTINS {
        let (module, _) = validate(&format!(
            "__device__ int left(int value) {{ return value; }}
            __device__ int right(int value) {{ return value; }}
            __global__ void kernel(int *output, int a, int b) {{
                output[0] = {name}(left(a++),right(b++));
                {name}(left(a++),right(b++));
                output[1] = a; output[2] = b;
            }}"
        ));
        let mut calls = Vec::new();
        naga::proc::any_statement(&module.entry_points[0].function.body, &mut |statement| {
            if let naga::Statement::Call { function, .. } = statement {
                if let Some(name @ ("left" | "right")) = module.functions[*function].name.as_deref()
                {
                    calls.push(name);
                }
            }
            false
        });
        assert_eq!(calls, ["left", "right", "left", "right"]);
    }
}

#[test]
fn cuda_signed_minmax_relu_allows_exact_user_bool_overloads() {
    for name in BUILTINS {
        validate(&format!(
            "__device__ int {name}(bool a,bool b) {{ return 7; }}
            __global__ void kernel(int *output) {{ output[0] = {name}(true,false); }}"
        ));
    }
}

#[test]
fn cuda_signed_minmax_relu_selects_builtin_alongside_overloads_and_templates() {
    for name in BUILTINS {
        let (module, _) = validate(&format!(
            "__device__ unsigned {name}(unsigned a,unsigned b) {{ return a; }}
            template<class T> __device__ T choose(T a,T b) {{ return {name}(a,b); }}
            __global__ void kernel(int *output, int a, int b) {{
                output[0] = {name}(a,b); output[1] = int({name}(1u,2u));
                output[2] = choose(a,b);
            }}"
        ));
        let mut unsigned_calls = 0;
        let bodies = module
            .functions
            .iter()
            .map(|(_, function)| &function.body)
            .chain(core::iter::once(&module.entry_points[0].function.body));
        for body in bodies {
            naga::proc::any_statement(body, &mut |statement| {
                if let naga::Statement::Call { function, .. } = statement {
                    if module.functions[*function].name.as_deref() == Some(name) {
                        unsigned_calls += 1;
                    }
                }
                false
            });
        }
        assert_eq!(unsigned_calls, 1, "{name}");
    }
}

#[test]
fn cuda_signed_minmax_relu_rejects_invalid_signatures_calls_and_constant_contexts() {
    for name in BUILTINS {
        for source in [
            format!("__device__ unsigned {name}(int,int); __global__ void kernel() {{}}"),
            format!(
                "__device__ int {name}(int a,int b) {{ return a; }} __global__ void kernel() {{}}"
            ),
            format!("using {name} = int; __global__ void kernel() {{}}"),
            format!("__global__ void kernel() {{ {name}(1); }}"),
            format!("__global__ void kernel() {{ {name}(1,2,3); }}"),
            format!("__global__ void kernel(int *p) {{ {name}(p,1); }}"),
            format!("__global__ void kernel(int *p) {{ {name}(1,p); }}"),
            format!("__global__ void kernel() {{ int2 v{{1,2}}; {name}(v,1); }}"),
            format!(
                "__global__ void kernel() {{ {name}(1,cooperative_groups::this_thread_block()); }}"
            ),
            format!("__global__ void kernel() {{ constexpr int value={name}(1,2); }}"),
            format!("__global__ void kernel() {{ int {name}=0; {name}(1,2); }}"),
        ] {
            reject(&source);
        }
    }
}
