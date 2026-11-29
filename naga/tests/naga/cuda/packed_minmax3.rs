use super::helpers::validate_with_options_and_capabilities;
use naga::front::cuda::{parse_str, Options};
use naga::valid::Capabilities;

const NAMES: [&str; 2] = ["__vimax3_s16x2", "__vimin3_s16x2"];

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
fn cuda_packed_minmax3_preserves_unsigned_triple_prototypes_and_result() {
    for name in NAMES {
        let (module, _) = validate(&format!(
            "__host__ __device__ unsigned {name}(const unsigned,const unsigned,const unsigned);
            __device__ int kind(int value) {{ return 1; }}
            __device__ int kind(unsigned value) {{ return 2; }}
            __global__ void kernel(int *output,unsigned a,unsigned b,unsigned c) {{
                output[0]=kind({name}(a,b,c));
            }}"
        ));
        let mut calls = 0;
        naga::proc::any_statement(&module.entry_points[0].function.body, &mut |statement| {
            if let naga::Statement::Call { function, .. } = statement {
                assert_eq!(module.functions[*function].name.as_deref(), Some("kind"));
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
fn cuda_packed_minmax3_accepts_third_lane_extrema_and_operand_permutations() {
    let (module, info) = validate(
        "__global__ void kernel(unsigned *output,unsigned a,unsigned b,unsigned c) {
            output[0]=__vimax3_s16x2(a,b,c); output[1]=__vimin3_s16x2(a,b,c);
            output[2]=__vimax3_s16x2(0x80000001u,0x00028000u,0x7fff0003u);
            output[3]=__vimin3_s16x2(0x7fff0001u,0x00027fffu,0x8000ffffu);
            output[4]=__vimax3_s16x2(0x7fff0003u,0x00028000u,0x80000001u);
            output[5]=__vimax3_s16x2(0x00028000u,0x80000001u,0x7fff0003u);
            output[6]=__vimax3_s16x2(0x80000001u,0x7fff0003u,0x00028000u);
            output[7]=__vimax3_s16x2(0x7fff0003u,0x80000001u,0x00028000u);
            output[8]=__vimax3_s16x2(0x00028000u,0x7fff0003u,0x80000001u);
            output[9]=__vimin3_s16x2(0x8000ffffu,0x00027fffu,0x7fff0001u);
            output[10]=__vimin3_s16x2(0x00027fffu,0x7fff0001u,0x8000ffffu);
            output[11]=__vimin3_s16x2(0x7fff0001u,0x8000ffffu,0x00027fffu);
            output[12]=__vimin3_s16x2(0x8000ffffu,0x7fff0001u,0x00027fffu);
            output[13]=__vimin3_s16x2(0x00027fffu,0x8000ffffu,0x7fff0001u);
            output[14]=__vimax3_s16x2(0xffffffffu,0xffffffffu,0xffffffffu);
            output[15]=__vimin3_s16x2(0xffffffffu,0xffffffffu,0xffffffffu);
            output[16]=__vimax3_s16x2(0x8000ffffu,0xffff8000u,0xfffefffdu);
            output[17]=__vimin3_s16x2(0x8000ffffu,0xffff8000u,0xfffefffdu);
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
fn cuda_packed_minmax3_runtime_selection_has_no_relu_clamps() {
    for (name, expected) in [
        ("__vimax3_s16x2", naga::MathFunction::Max),
        ("__vimin3_s16x2", naga::MathFunction::Min),
    ] {
        let (module, _) = validate(&format!(
            "__global__ void kernel(unsigned *output,unsigned a,unsigned b,unsigned c) {{
                output[0]={name}(a,b,c);
            }}"
        ));
        let entry = &module.entry_points[0].function;
        let reductions: Vec<_> = entry
            .expressions
            .iter()
            .filter_map(|(_, expression)| {
                if let &naga::Expression::Math {
                    fun,
                    arg,
                    arg1: Some(other),
                    ..
                } = expression
                {
                    if matches!(fun, naga::MathFunction::Min | naga::MathFunction::Max) {
                        return Some((fun, arg, other));
                    }
                }
                None
            })
            .collect();
        assert_eq!(reductions.len(), 4);
        assert!(reductions.iter().all(|&(fun, _, _)| fun == expected));
        for &(_, left, right) in &reductions {
            assert!(!matches!(
                entry.expressions[left],
                naga::Expression::Literal(naga::Literal::U32(0 | 0x8000))
            ));
            assert!(!matches!(
                entry.expressions[right],
                naga::Expression::Literal(naga::Literal::U32(0 | 0x8000))
            ));
        }
    }
}

#[test]
fn cuda_packed_minmax3_converts_all_source_values_and_reference_arguments() {
    for name in NAMES {
        validate_with_options_and_capabilities(
            &format!(
                "__device__ unsigned forward(const int &a,const int &b,const int &c) {{
                    return {name}(a,b,c);
                }}
                __global__ void kernel(unsigned *output,int a,int b,int c) {{
                    output[0]=forward(a,b,c);
                    output[1]={name}(-1,true,(short)-1);
                    output[2]={name}((unsigned short)65535,0x80000000u,-2147483647-1);
                    output[3]={name}(3.75f,2.75f,7.5f);
                    output[4]={name}(0x180007fffUL,0x17fff8000ULL,-1LL);
                }}"
            ),
            &Options::default(),
            Capabilities::all(),
        );
    }
}

#[test]
fn cuda_packed_minmax3_evaluates_three_argument_effects_once_and_in_order() {
    for name in NAMES {
        let (module, _) = validate(&format!(
            "__device__ unsigned first(unsigned value) {{ return value; }}
            __device__ unsigned second(unsigned value) {{ return value; }}
            __device__ unsigned third(unsigned value) {{ return value; }}
            __global__ void kernel(unsigned *output,unsigned a,unsigned b,unsigned c) {{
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
fn cuda_packed_minmax3_keeps_exact_user_bool_overloads() {
    for name in NAMES {
        validate(&format!(
            "__device__ unsigned {name}(bool a,bool b,bool c) {{ return 7u; }}
            __global__ void kernel(unsigned *output) {{ output[0]={name}(true,false,true); }}"
        ));
    }
}

#[test]
fn cuda_packed_minmax3_selects_unsigned_builtin_and_signed_user_overloads() {
    for name in NAMES {
        let (module, _) = validate(&format!(
            "__device__ unsigned {name}(int a,int b,int c) {{ return unsigned(c); }}
            template<class T> __device__ unsigned choose(T a,T b,T c) {{ return {name}(a,b,c); }}
            __global__ void kernel(unsigned *output,unsigned a,unsigned b,unsigned c) {{
                output[0]={name}(a,b,c); output[1]={name}(1,2,3); output[2]=choose(a,b,c);
            }}"
        ));
        let mut calls = 0;
        naga::proc::any_statement(&module.entry_points[0].function.body, &mut |statement| {
            if let naga::Statement::Call { function, .. } = statement {
                if module.functions[*function].name.as_deref() == Some(name) {
                    assert_eq!(
                        module.types[module.functions[*function].arguments[0].ty].inner,
                        naga::TypeInner::Scalar(naga::Scalar::I32)
                    );
                    calls += 1;
                }
            }
            false
        });
        assert_eq!(calls, 1);
    }
}

#[test]
fn cuda_packed_minmax3_rejects_invalid_signatures_arity_and_operands() {
    for name in NAMES {
        for source in [
            format!("__device__ int {name}(unsigned,unsigned,unsigned); __global__ void kernel() {{}}"),
            format!("__device__ unsigned {name}(unsigned a,unsigned b,unsigned c) {{ return c; }} __global__ void kernel() {{}}"),
            format!("using {name}=unsigned; __global__ void kernel() {{}}"),
            format!("__global__ void kernel() {{ {name}(1u,2u); }}"),
            format!("__global__ void kernel() {{ {name}(1u,2u,3u,4u); }}"),
            format!("__global__ void kernel(unsigned *p) {{ {name}(p,1u,2u); }}"),
            format!("__global__ void kernel(unsigned *p) {{ {name}(1u,p,2u); }}"),
            format!("__global__ void kernel(unsigned *p) {{ {name}(1u,2u,p); }}"),
            format!("__global__ void kernel() {{ uint2 v{{1u,2u}}; {name}(1u,2u,v); }}"),
            format!("__global__ void kernel() {{ {name}(1u,2u,cooperative_groups::this_thread_block()); }}"),
            format!("__global__ void kernel() {{ constexpr unsigned value={name}(1u,2u,3u); }}"),
            format!("__global__ void kernel() {{ unsigned {name}=0u; {name}(1u,2u,3u); }}"),
            format!("__global__ void kernel() {{ {name}(1u,,3u); }}"),
            format!("__global__ void kernel() {{ {name}(1u,2u,); }}"),
        ] {
            reject(&source);
        }
    }
}
