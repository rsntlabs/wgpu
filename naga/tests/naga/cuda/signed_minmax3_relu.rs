use super::helpers::validate_with_options_and_capabilities;
use naga::front::cuda::{parse_str, Options};
use naga::valid::Capabilities;

const NAMES: [&str; 2] = ["__vimax3_s32_relu", "__vimin3_s32_relu"];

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
fn cuda_signed_minmax3_relu_preserves_three_argument_prototypes_and_i32_result() {
    for name in NAMES {
        let (module, _) = validate(&format!(
            "__host__ __device__ int {name}(const int,const int,const int);
            __device__ unsigned kind(int value) {{ return 1u; }}
            __device__ unsigned kind(unsigned value) {{ return 2u; }}
            __global__ void kernel(unsigned *output,int a,int b,int c) {{
                output[0]=kind({name}(a,b,c));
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
fn cuda_signed_minmax3_relu_accepts_third_operand_extrema_and_exact_large_integers() {
    let (module, info) = validate(
        "__global__ void kernel(int *output) {
            output[0]=__vimax3_s32_relu(1,2,7);
            output[1]=__vimin3_s32_relu(7,9,3);
            output[2]=__vimin3_s32_relu(7,9,-1);
            output[3]=__vimax3_s32_relu(-7,-9,-3);
            output[4]=__vimax3_s32_relu(-1,0,2147483647);
            output[5]=__vimin3_s32_relu(1,2147483647,-2147483647-1);
            output[6]=__vimax3_s32_relu(16777216,16777217,16777218);
            output[7]=__vimin3_s32_relu(16777218,16777217,16777216);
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
fn cuda_signed_minmax3_relu_converts_all_inputs_and_forwards_references() {
    validate_with_options_and_capabilities(
        "__device__ int forward(const int &a,const int &b,const int &c) {
            return __vimax3_s32_relu(a,b,c)+__vimin3_s32_relu(a,b,c);
        }
        __global__ void kernel(int *output,int a,int b,int c) {
            output[0]=forward(a,b,c);
            output[1]=__vimax3_s32_relu(0xffffffffu,true,(short)-1);
            output[2]=__vimin3_s32_relu((unsigned short)65535,2,0x80000000u);
            output[3]=__vimax3_s32_relu(3.75f,-2.75f,7.5f);
            output[4]=__vimin3_s32_relu(3.75f,2.75f,-1.5f);
            output[5]=__vimax3_s32_relu(0x100000001ULL,-1LL,0x100000003UL);
            output[6]=__vimin3_s32_relu(0x100000001UL,0x100000002ULL,-1LL);
        }",
        &Options::default(),
        Capabilities::all(),
    );
}

#[test]
fn cuda_signed_minmax3_relu_evaluates_three_arguments_once_in_order() {
    for name in NAMES {
        let (module, _) = validate(&format!(
            "__device__ int first(int value) {{ return value; }}
            __device__ int second(int value) {{ return value; }}
            __device__ int third(int value) {{ return value; }}
            __global__ void kernel(int *output,int a,int b,int c) {{
                output[0]={name}(first(a++),second(b++),third(c++));
                {name}(first(a++),second(b++),third(c++));
                output[1]=a; output[2]=b; output[3]=c;
            }}"
        ));
        let mut calls = Vec::new();
        naga::proc::any_statement(&module.entry_points[0].function.body, &mut |statement| {
            if let naga::Statement::Call { function, .. } = statement {
                if let Some(name @ ("first" | "second" | "third")) =
                    module.functions[*function].name.as_deref()
                {
                    calls.push(name);
                }
            }
            false
        });
        assert_eq!(
            calls,
            ["first", "second", "third", "first", "second", "third"]
        );
    }
}

#[test]
fn cuda_signed_minmax3_relu_keeps_exact_user_bool_overloads() {
    for name in NAMES {
        validate(&format!(
            "__device__ int {name}(bool a,bool b,bool c) {{ return 7; }}
            __global__ void kernel(int *output) {{ output[0]={name}(true,false,true); }}"
        ));
    }
}

#[test]
fn cuda_signed_minmax3_relu_selects_builtin_and_exact_overloads_in_templates() {
    for name in NAMES {
        let (module, _) = validate(&format!(
            "__device__ unsigned {name}(unsigned a,unsigned b,unsigned c) {{ return c; }}
            template<class T> __device__ T choose(T a,T b,T c) {{ return {name}(a,b,c); }}
            __device__ int first(int value) {{ return value; }}
            __device__ int second(int value) {{ return value; }}
            __device__ int third(int value) {{ return value; }}
            __global__ void kernel(int *output,int a,int b,int c) {{
                output[0]={name}(first(a++),second(b++),third(c++));
                output[1]=int({name}(1u,2u,3u)); output[2]=choose(a,b,c);
            }}"
        ));
        let mut effects = Vec::new();
        let mut unsigned_calls = 0;
        let bodies = module
            .functions
            .iter()
            .map(|(_, function)| &function.body)
            .chain(core::iter::once(&module.entry_points[0].function.body));
        for body in bodies {
            naga::proc::any_statement(body, &mut |statement| {
                if let naga::Statement::Call { function, .. } = statement {
                    match module.functions[*function].name.as_deref() {
                        Some(name @ ("first" | "second" | "third")) => effects.push(name),
                        Some(callee) if callee == name => unsigned_calls += 1,
                        _ => {}
                    }
                }
                false
            });
        }
        assert_eq!(effects, ["first", "second", "third"]);
        assert_eq!(unsigned_calls, 1, "{name}");
    }
}

#[test]
fn cuda_signed_minmax3_relu_rejects_invalid_signatures_calls_and_constant_contexts() {
    for name in NAMES {
        for source in [
            format!("__device__ unsigned {name}(int,int,int); __global__ void kernel() {{}}"),
            format!("__device__ int {name}(int a,int b,int c) {{ return c; }} __global__ void kernel() {{}}"),
            format!("using {name}=int; __global__ void kernel() {{}}"),
            format!("__global__ void kernel() {{ {name}(1,2); }}"),
            format!("__global__ void kernel() {{ {name}(1,2,3,4); }}"),
            format!("__global__ void kernel(int *p) {{ {name}(p,1,2); }}"),
            format!("__global__ void kernel(int *p) {{ {name}(1,p,2); }}"),
            format!("__global__ void kernel(int *p) {{ {name}(1,2,p); }}"),
            format!("__global__ void kernel() {{ int2 v{{1,2}}; {name}(1,2,v); }}"),
            format!("__global__ void kernel() {{ {name}(1,2,cooperative_groups::this_thread_block()); }}"),
            format!("__global__ void kernel() {{ constexpr int value={name}(1,2,3); }}"),
            format!("__global__ void kernel() {{ int {name}=0; {name}(1,2,3); }}"),
        ] {
            reject(&source);
        }
    }
}
