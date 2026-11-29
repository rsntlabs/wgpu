use super::helpers::validate;
use naga::front::cuda::{parse_str, Options};

#[test]
fn cuda_libdevice_remquof_matches_cuda_spelling_and_reuses_numeric_helper() {
    let source = |name: &str| {
        format!(
            "__host__ __device__ float {name}(float,float,int*);
            __device__ float forwarded(float x,float y,int *q) {{ return {name}(x,y,q); }}
            __device__ float next_x(float value) {{ return value; }}
            __device__ float next_y(float value) {{ return value; }}
            __global__ void kernel(unsigned *output,int *quotients,float x,float y,bool choose) {{
                int local;
                output[0]=__float_as_uint({name}(x,y,&local)); output[1]=unsigned(local);
                output[2]=__float_as_uint(forwarded(x,y,quotients));
                output[3]=__float_as_uint({name}(3,2,choose ? quotients+1 : quotients+2));
                unsigned cursor=3u;
                output[4]=__float_as_uint({name}(next_x(x++),next_y(y++),quotients+cursor++));
                output[5]=cursor; output[6]=__float_as_uint(x); output[7]=__float_as_uint(y);
                output[8]=__float_as_uint(remquof(x,y,quotients+4));
            }}"
        )
    };
    let (aliased, aliased_info) = validate(&source("__nv_remquof"));
    let (control, control_info) = validate(&source("remquof"));
    assert_eq!(
        aliased.entry_points[0]
            .function
            .expressions
            .iter()
            .collect::<Vec<_>>(),
        control.entry_points[0]
            .function
            .expressions
            .iter()
            .collect::<Vec<_>>()
    );
    assert_eq!(aliased.functions.len(), control.functions.len());
    for ((_, a), (_, b)) in aliased.functions.iter().zip(control.functions.iter()) {
        assert_eq!(
            a.expressions.iter().collect::<Vec<_>>(),
            b.expressions.iter().collect::<Vec<_>>()
        );
    }
    assert_eq!(
        aliased
            .functions
            .iter()
            .filter(|(_, function)| function.name.as_deref() == Some("_naga_remquof"))
            .count(),
        1
    );
    #[cfg(feature = "wgsl-out")]
    {
        use naga::back::wgsl::{write_string, WriterFlags};
        let flags = WriterFlags::EXPLICIT_TYPES;
        assert_eq!(
            write_string(&aliased, &aliased_info, flags).unwrap(),
            write_string(&control, &control_info, flags).unwrap(),
        );
    }
    let _ = (aliased_info, control_info);
}

#[test]
fn cuda_libdevice_remquof_rejects_reserved_signatures_and_invalid_output_index() {
    for source in [
        "__device__ int __nv_remquof(float,float,int*); __global__ void kernel() {}",
        "using __nv_remquof = float; __global__ void kernel() {}",
        "__device__ float __nv_remquof(float x,float y,int *q) { return x; } __global__ void kernel() {}",
        "__global__ void kernel(int *q) { __nv_remquof(1.0f,q); }",
        "__global__ void kernel(int *q) { __nv_remquof(1.0f,2.0f,q,q); }",
        "__global__ void kernel(float *q) { __nv_remquof(1.0f,2.0f,q); }",
        "__global__ void kernel(unsigned *q) { __nv_remquof(1.0f,2.0f,q); }",
        "__global__ void kernel(const int *q) { __nv_remquof(1.0f,2.0f,q); }",
        "__global__ void kernel(volatile int *q) { __nv_remquof(1.0f,2.0f,q); }",
        "__global__ void kernel() { __nv_remquof(1.0f,2.0f,nullptr); }",
        "__global__ void kernel(int *q) { float2 v{1,2}; __nv_remquof(v,2.0f,q); }",
        "__global__ void kernel(int *q) { float2 v{1,2}; __nv_remquof(1.0f,v,q); }",
        "__global__ void kernel(int *q) { __nv_remquof(1.0f,cooperative_groups::this_thread_block(),q); }",
        "__global__ void kernel() { __nv_remquof(1.0f,2.0f,cooperative_groups::this_thread_block()); }",
        "__global__ void kernel() { int q; constexpr float value=__nv_remquof(1.0f,2.0f,&q); }",
    ] {
        let error = parse_str(source, &Options::default())
            .err()
            .unwrap_or_else(|| panic!("accepted invalid CUDA: {source}"));
        let range = error.span.to_range().unwrap();
        assert!(!range.is_empty() && source.get(range).is_some(), "{error}");
    }
}
