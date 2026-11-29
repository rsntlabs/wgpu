use super::helpers::validate_with_options_and_capabilities;
use naga::front::cuda::{parse_str, Options};
use naga::valid::Capabilities;

const NAMES: [&str; 2] = ["__vimax_s16x2_relu", "__vimin_s16x2_relu"];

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
fn cuda_packed_minmax_relu_matches_unsigned_prototypes_and_result() {
    for name in NAMES {
        let (module, _) = validate(&format!(
            "__host__ __device__ unsigned {name}(const unsigned,const unsigned);
            __device__ int consume(int value) {{ return 1; }}
            __device__ int consume(unsigned value) {{ return 2; }}
            __global__ void kernel(int *output,unsigned a,unsigned b) {{
                output[0]=consume({name}(a,b));
            }}"
        ));
        let mut calls = 0;
        naga::proc::any_statement(&module.entry_points[0].function.body, &mut |statement| {
            if let naga::Statement::Call { function, .. } = statement {
                assert_eq!(module.functions[*function].name.as_deref(), Some("consume"));
                assert_eq!(
                    module.types[module.functions[*function].arguments[0].ty].inner,
                    naga::TypeInner::Scalar(naga::Scalar::U32)
                );
                calls += 1;
            }
            false
        });
        assert_eq!(calls, 1);
    }
}

#[test]
fn cuda_packed_minmax_relu_accepts_independent_signed_lane_boundaries_without_int16() {
    let (module, info) = validate(
        "__global__ void kernel(unsigned *output,unsigned a,unsigned b) {
            output[0]=__vimax_s16x2_relu(a,b); output[1]=__vimin_s16x2_relu(a,b);
            output[2]=__vimax_s16x2_relu(0x80007fffu,0x7fff8000u);
            output[3]=__vimin_s16x2_relu(0x80007fffu,0x7fff8000u);
            output[4]=__vimax_s16x2_relu(0xffff0001u,0x0001ffffu);
            output[5]=__vimin_s16x2_relu(0xffff0001u,0x0001ffffu);
            output[6]=__vimax_s16x2_relu(0x8000ffffu,0xffff8000u);
            output[7]=__vimin_s16x2_relu(0x8000ffffu,0xffff8000u);
            output[8]=__vimax_s16x2_relu(0x7fff0000u,0x00007fffu);
            output[9]=__vimin_s16x2_relu(0x7fff0000u,0x00007fffu);
        }",
    );
    assert!(!module.types.iter().any(|(_, ty)| matches!(
        ty.inner,
        naga::TypeInner::Scalar(naga::Scalar { width: 2 | 8, .. })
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
fn cuda_packed_minmax_relu_converts_source_values_before_lane_interpretation() {
    for name in NAMES {
        validate_with_options_and_capabilities(
            &format!(
                "__device__ unsigned forward(const int &a,const int &b) {{ return {name}(a,b); }}
                __global__ void kernel(unsigned *output,int a,int b) {{
                    output[0]=forward(a,b);
                    output[1]={name}(-1,1);
                    output[2]={name}(true,(short)-1);
                    output[3]={name}((unsigned short)65535,0x80000000u);
                    output[4]={name}(3.75f,-2.75f);
                    output[5]={name}(0x100000001ULL,-1LL);
                    output[6]={name}(0x180007fffUL,0x17fff8000ULL);
                }}"
            ),
            &Options::default(),
            Capabilities::all(),
        );
    }
}

#[test]
fn cuda_packed_minmax_relu_captures_ordered_effects_and_preserves_discarded_calls() {
    for name in NAMES {
        let (module, _) = validate(&format!(
            "__device__ unsigned left(unsigned value) {{ return value; }}
            __device__ unsigned right(unsigned value) {{ return value; }}
            __global__ void kernel(unsigned *output,unsigned a,unsigned b) {{
                output[0]={name}(left(a++),right(b++));
                {name}(left(a++),right(b++)); output[1]=a; output[2]=b;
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
fn cuda_packed_minmax_relu_keeps_exact_user_bool_overloads() {
    for name in NAMES {
        validate(&format!(
            "__device__ unsigned {name}(bool a,bool b) {{ return 7u; }}
            __global__ void kernel(unsigned *output) {{ output[0]={name}(true,false); }}"
        ));
    }
}

#[test]
fn cuda_packed_minmax_relu_handles_runtime_captured_overloads_and_template_calls() {
    for name in NAMES {
        let (module, _) = validate(&format!(
            "__device__ unsigned {name}(bool a,bool b) {{ return 7u; }}
            template<class T> __device__ unsigned choose(T a,T b) {{ return {name}(a,b); }}
            __device__ unsigned left(unsigned value) {{ return value; }}
            __device__ unsigned right(unsigned value) {{ return value; }}
            __global__ void kernel(unsigned *output,unsigned a,unsigned b) {{
                output[0]={name}(left(a++),right(b++));
                output[1]=choose(a,b); output[2]={name}(true,false);
                output[3]=a; output[4]=b;
            }}"
        ));
        let mut effects = Vec::new();
        let mut bool_calls = 0;
        let bodies = module
            .functions
            .iter()
            .map(|(_, function)| &function.body)
            .chain(core::iter::once(&module.entry_points[0].function.body));
        for body in bodies {
            naga::proc::any_statement(body, &mut |statement| {
                if let naga::Statement::Call { function, .. } = statement {
                    match module.functions[*function].name.as_deref() {
                        Some(name @ ("left" | "right")) => effects.push(name),
                        Some(callee) if callee == name => bool_calls += 1,
                        _ => {}
                    }
                }
                false
            });
        }
        assert_eq!(effects, ["left", "right"]);
        assert_eq!(bool_calls, 1, "{name}");
    }
}

#[test]
fn cuda_packed_minmax_relu_rejects_invalid_signatures_calls_and_constants() {
    for name in NAMES {
        for source in [
            format!("__device__ int {name}(unsigned,unsigned); __global__ void kernel() {{}}"),
            format!("__device__ unsigned {name}(unsigned a,unsigned b) {{ return a; }} __global__ void kernel() {{}}"),
            format!("using {name}=unsigned; __global__ void kernel() {{}}"),
            format!("__global__ void kernel() {{ {name}(1u); }}"),
            format!("__global__ void kernel() {{ {name}(1u,2u,3u); }}"),
            format!("__global__ void kernel(unsigned *p) {{ {name}(p,1u); }}"),
            format!("__global__ void kernel(unsigned *p) {{ {name}(1u,p); }}"),
            format!("__global__ void kernel() {{ uint2 v{{1u,2u}}; {name}(v,1u); }}"),
            format!("__global__ void kernel() {{ {name}(1u,cooperative_groups::this_thread_block()); }}"),
            format!("__global__ void kernel() {{ constexpr unsigned value={name}(1u,2u); }}"),
            format!("__global__ void kernel() {{ unsigned {name}=0u; {name}(1u,2u); }}"),
        ] {
            reject(&source);
        }
    }
}
