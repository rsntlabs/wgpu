use super::helpers::{validate, validate_with_options_and_capabilities};
use super::stdint64_header::call_tags;
use naga::front::cuda::{parse_str, Options};
use naga::valid::Capabilities;

#[test]
fn cuda_alternate_signed_matches_canonical_scalar_and_row_pointer_paths() {
    let source = r#"
        using Value=SIGNED;
        __device__ SIGNED int step(SIGNED value){return value+7;}
        __device__ int row(const SIGNED int(*values)[3]){return values[0][2];}
        __global__ void kernel(const SIGNED int input[][3],SIGNED int*out){
            Value value=-11;SIGNED int copy{value};out[0]=step(copy);out[1]=row(input);
            out[2]=static_cast<SIGNED int>(input[0][0]);
        }
    "#;
    let (control, control_info) = validate(&source.replace("SIGNED", "signed"));
    for spelling in ["__signed__", "__signed"] {
        let (module, info) = validate(&source.replace("SIGNED", spelling));
        #[cfg(feature = "wgsl-out")]
        assert_eq!(
            naga::back::wgsl::write_string(
                &module,
                &info,
                naga::back::wgsl::WriterFlags::EXPLICIT_TYPES
            )
            .unwrap(),
            naga::back::wgsl::write_string(
                &control,
                &control_info,
                naga::back::wgsl::WriterFlags::EXPLICIT_TYPES
            )
            .unwrap()
        );
        assert_eq!(
            module.global_variables.len(),
            control.global_variables.len()
        );
        let _ = (&control_info, info);
    }
}

#[test]
fn cuda_alternate_signed_preserves_short_long_and_long_long_type_identity() {
    for spelling in ["signed", "__signed__", "__signed"] {
        let source = format!(
            r#"
            __device__ int kind(short value){{return 1;}}
            __device__ int kind(long value){{return 2;}}
            __device__ int kind(long long value){{return 3;}}
            __global__ void kernel(int*out){{
                {spelling} short a=-3;long {spelling} int b=-7L;long long int {spelling} c=-11LL;
                out[0]=kind(a);out[1]=kind(b);out[2]=kind(c);
            }}
        "#
        );
        let (module, _) = validate_with_options_and_capabilities(
            &source,
            &Options::default(),
            Capabilities::SHADER_INT16 | Capabilities::SHADER_INT64,
        );
        assert_eq!(
            call_tags(&module, &module.entry_points[0].function.body),
            [1, 2, 3]
        );
    }
}

#[test]
fn cuda_alternate_signed_replays_macros_templates_and_keeps_type_errors() {
    for spelling in ["signed", "__signed__", "__signed"] {
        validate(&format!(
            r#"
            #define SIGNED {spelling}
            template<class T=SIGNED int> __device__ T copied(T value){{return value;}}
            template<SIGNED int N> __device__ int offset(int value){{return value+N;}}
            __global__ void kernel(int*out){{out[0]=copied(-7);out[1]=offset<-3>(11);}}
        "#
        ));
        for body in [
            format!("{spelling} unsigned int value=1;"),
            format!("signed {spelling} int value=1;"),
            format!("{spelling} float value=1.0f;"),
            format!("int {spelling}=1;"),
        ] {
            let source = format!("__global__ void kernel(){{{body}}}");
            let error = parse_str(&source, &Options::default()).unwrap_err();
            let range = error.span.to_range().unwrap();
            assert!(
                !range.is_empty() && source.get(range).is_some(),
                "{source}: {error}"
            );
        }
    }
}
