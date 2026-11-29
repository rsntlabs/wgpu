use super::helpers::validate_with_options_and_capabilities;
use naga::front::cuda::{parse_str, Options};
use naga::valid::Capabilities;

const NAMES: [&str; 2] = ["__viaddmax_s32_relu", "__viaddmin_s32_relu"];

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
fn cuda_signed_add_minmax_relu_preserves_three_argument_prototypes_and_i32_result() {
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
fn cuda_signed_add_minmax_relu_accepts_wrap_before_signed_compare_literal_boundaries() {
    let (module, info) = validate(
        "__global__ void kernel(int *output) {
            output[0]=__viaddmax_s32_relu(1,2,7);
            output[1]=__viaddmin_s32_relu(7,9,3);
            output[2]=__viaddmax_s32_relu(-7,-9,-3);
            output[3]=__viaddmin_s32_relu(-7,-9,-3);
            output[4]=__viaddmax_s32_relu(-2147483647-1,-1,0);
            output[5]=__viaddmin_s32_relu(2147483647,1,-1);
            output[6]=__viaddmax_s32_relu(2147483647,2147483647,-7);
            output[7]=__viaddmin_s32_relu(-2147483647-1,-2147483647-1,1);
            output[8]=__viaddmax_s32_relu(16777217,1,16777217);
            output[9]=__viaddmin_s32_relu(16777217,1,16777217);
            output[10]=__viaddmin_s32_relu(2147483647,1,7);
            output[11]=__viaddmax_s32_relu(-7,9,-1);
            output[12]=__viaddmin_s32_relu(-7,9,3);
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
fn cuda_signed_add_minmax_relu_runtime_clamp_follows_signed_selection() {
    for (name, expected) in [
        ("__viaddmax_s32_relu", naga::MathFunction::Max),
        ("__viaddmin_s32_relu", naga::MathFunction::Min),
    ] {
        let (module, info) = validate(&format!(
            "__global__ void kernel(int *output,int a,int b,int c) {{ output[0]={name}(a,b,c); }}"
        ));
        let entry = &module.entry_points[0].function;
        let selections: Vec<_> = entry
            .expressions
            .iter()
            .filter_map(|(handle, expression)| {
                if let &naga::Expression::Math {
                    fun,
                    arg,
                    arg1: Some(other),
                    ..
                } = expression
                {
                    if matches!(fun, naga::MathFunction::Min | naga::MathFunction::Max) {
                        return Some((handle, fun, arg, other));
                    }
                }
                None
            })
            .collect();
        assert_eq!(selections.len(), 2);
        let (selected, function, left, right) = selections[0];
        assert_eq!(function, expected);
        for operand in [left, right] {
            assert_eq!(
                info.get_entry_point(0)[operand]
                    .ty
                    .inner_with(&module.types),
                &naga::TypeInner::Scalar(naga::Scalar::I32)
            );
        }
        let (_, clamp, value, zero) = selections[1];
        assert_eq!(clamp, naga::MathFunction::Max);
        assert_eq!(value, selected);
        assert!(matches!(
            entry.expressions[zero],
            naga::Expression::Literal(naga::Literal::I32(0))
        ));
        assert!(!entry.expressions.iter().any(|(_, expression)| {
            if let &naga::Expression::Binary {
                op: naga::BinaryOperator::Add,
                left,
                ..
            } = expression
            {
                return info.get_entry_point(0)[left].ty.inner_with(&module.types)
                    == &naga::TypeInner::Scalar(naga::Scalar::I32);
            }
            false
        }));
    }
}

#[test]
fn cuda_signed_add_minmax_relu_converts_all_inputs_and_forwards_references() {
    validate_with_options_and_capabilities(
        "__device__ int forward(const int &a,const int &b,const int &c) {
            return __viaddmax_s32_relu(a,b,c)+__viaddmin_s32_relu(a,b,c);
        }
        __global__ void kernel(int *output,int a,int b,int c) {
            output[0]=forward(a,b,c);
            output[1]=__viaddmax_s32_relu(0xffffffffu,true,(short)-1);
            output[2]=__viaddmin_s32_relu((unsigned short)65535,2,0x80000000u);
            output[3]=__viaddmax_s32_relu(3.75f,-2.75f,7.5f);
            output[4]=__viaddmin_s32_relu(3.75f,2.75f,-1.5f);
            output[5]=__viaddmax_s32_relu(0x100000001ULL,-1LL,0x100000003UL);
            output[6]=__viaddmin_s32_relu(0x100000001UL,0x100000002ULL,-1LL);
        }",
        &Options::default(),
        Capabilities::all(),
    );
}

#[test]
fn cuda_signed_add_minmax_relu_evaluates_three_arguments_once_in_order() {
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
fn cuda_signed_add_minmax_relu_keeps_exact_user_bool_overloads() {
    for name in NAMES {
        validate(&format!(
            "__device__ int {name}(bool a,bool b,bool c) {{ return 7; }}
            __global__ void kernel(int *output) {{ output[0]={name}(true,false,true); }}"
        ));
    }
}

#[test]
fn cuda_signed_add_minmax_relu_selects_builtin_and_exact_overloads_in_templates() {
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
        naga::proc::any_statement(&module.entry_points[0].function.body, &mut |statement| {
            if let naga::Statement::Call { function, .. } = statement {
                if let Some(name @ ("first" | "second" | "third")) =
                    module.functions[*function].name.as_deref()
                {
                    effects.push(name);
                }
            }
            false
        });
        assert_eq!(effects, ["first", "second", "third"]);
        let mut user_calls = 0;
        naga::proc::any_statement(&module.entry_points[0].function.body, &mut |statement| {
            if let naga::Statement::Call { function, .. } = statement {
                if module.functions[*function].name.as_deref() == Some(name) {
                    assert_eq!(
                        module.types[module.functions[*function].arguments[0].ty].inner,
                        naga::TypeInner::Scalar(naga::Scalar::U32)
                    );
                    user_calls += 1;
                }
            }
            false
        });
        assert_eq!(user_calls, 1);
    }
}

#[test]
fn cuda_signed_add_minmax_relu_rejects_invalid_signatures_calls_and_constant_contexts() {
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
