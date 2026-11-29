use super::helpers::validate;
use naga::front::cuda::{parse_str, Options};

const ALIASES: [(&str, &str, &str); 2] = [
    ("__nv_frexpf", "frexpf", "int"),
    ("__nv_modff", "modff", "float"),
];

#[test]
fn cuda_libdevice_float_parts_match_cuda_spellings() {
    for (alias, original, pointee) in ALIASES {
        let source = |name: &str| {
            format!(
                "__host__ __device__ float {name}(float,{pointee}*);
            __device__ float forwarded(float value,{pointee} *part) {{ return {name}(value,part); }}
            __device__ float next(float value) {{ return value; }}
            __global__ void kernel(unsigned *output,{pointee} *parts,float value,bool choose) {{
                {pointee} local;
                output[0]=__float_as_uint({name}(value,&local));
                output[1]=__float_as_uint(forwarded(value,parts));
                output[2]=__float_as_uint({name}(3,choose ? parts : parts+1));
                unsigned cursor=2u;
                output[3]=__float_as_uint({name}(next(value++),parts+cursor++));
                output[4]=cursor; output[5]=__float_as_uint(value);
            }}"
            )
        };
        let (aliased, aliased_info) = validate(&source(alias));
        let (control, control_info) = validate(&source(original));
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
        #[cfg(feature = "wgsl-out")]
        {
            use naga::back::wgsl::{write_string, WriterFlags};
            let flags = WriterFlags::EXPLICIT_TYPES;
            assert_eq!(
                write_string(&aliased, &aliased_info, flags).unwrap(),
                write_string(&control, &control_info, flags).unwrap(),
                "{alias}",
            );
        }
        let _ = (aliased_info, control_info);
    }
}

#[test]
fn cuda_libdevice_float_parts_reject_invalid_signatures_and_calls() {
    for (alias, _, pointee) in ALIASES {
        let wrong_pointee = if pointee == "int" { "float" } else { "int" };
        let sources=[
            format!("__device__ int {alias}(float,{pointee}*); __global__ void kernel() {{}}"),
            format!("using {alias} = float; __global__ void kernel() {{}}"),
            format!("__device__ float {alias}(float value,{pointee} *part) {{ return value; }} __global__ void kernel() {{}}"),
            format!("__global__ void kernel() {{ {alias}(1.0f); }}"),
            format!("__global__ void kernel({pointee} *p) {{ {alias}(1.0f,p,p); }}"),
            format!("__global__ void kernel({wrong_pointee} *p) {{ {alias}(1.0f,p); }}"),
            format!("__global__ void kernel(const {pointee} *p) {{ {alias}(1.0f,p); }}"),
            format!("__global__ void kernel() {{ {alias}(1.0f,nullptr); }}"),
            format!("__global__ void kernel({pointee} *p) {{ float2 v{{1,2}}; {alias}(v,p); }}"),
            format!("__global__ void kernel() {{ {pointee} part; constexpr float value={alias}(1.0f,&part); }}"),
        ];
        for source in sources {
            let error = parse_str(&source, &Options::default())
                .err()
                .unwrap_or_else(|| panic!("accepted invalid CUDA: {source}"));
            let range = error.span.to_range().unwrap();
            assert!(
                !range.is_empty() && source.get(range).is_some(),
                "{source}: {error}"
            );
        }
    }
}
