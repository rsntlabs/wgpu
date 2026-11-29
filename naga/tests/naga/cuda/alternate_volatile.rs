use naga::front::cuda::{parse_str, Options};
use naga::valid::Capabilities;

use super::helpers::validate_with_options_and_capabilities;

fn validate(source: &str) -> (naga::Module, naga::valid::ModuleInfo) {
    validate_with_options_and_capabilities(
        source,
        &Options::default(),
        Capabilities::MEMORY_DECORATION_VOLATILE,
    )
}

#[test]
fn cuda_alternate_volatile_preserves_canonical_storage_access_and_qualifier_routes() {
    let source = r#"
        using View=const QUAL unsigned*;
        __device__ unsigned read(const QUAL unsigned*);
        __device__ unsigned read(QUAL const unsigned*values){return values[0];}
        __global__ void kernel(View input,QUAL unsigned*out){
            const QUAL unsigned&reference=input[0];
            unsigned value=read(input);out[0]=value;out[1]=reference;
        }
    "#;
    let (control, control_info) = validate(&source.replace("QUAL", "volatile"));
    for spelling in ["__volatile__", "__volatile"] {
        let (module, info) = validate(&source.replace("QUAL", spelling));
        assert_eq!(
            module.global_variables.len(),
            control.global_variables.len()
        );
        for (_, global) in module
            .global_variables
            .iter()
            .filter(|(_, g)| g.binding.is_some())
        {
            assert!(global
                .memory_decorations
                .contains(naga::MemoryDecorations::VOLATILE));
        }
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
        let _ = (&control_info, info);
    }
}

#[test]
fn cuda_alternate_volatile_reaches_template_cv_cast_and_unevaluated_paths() {
    for spelling in ["volatile", "__volatile__", "__volatile"] {
        validate(&format!(
            r#"
            #define QUAL {spelling}
            template<class T,class U=QUAL T> __device__ unsigned selected(T value){{return unsigned(value);}}
            __device__ unsigned read(const QUAL unsigned&value){{return value;}}
            __global__ void kernel(QUAL unsigned*input,unsigned*out){{
                using View=QUAL unsigned*;View pointer=input;
                auto&reference=*pointer;
                out[0]=read(reference);out[1]=selected<unsigned>(7u);
                (void)static_cast<QUAL void>(0);
                out[2]=unsigned(static_cast<bool>(reference));
            }}
        "#
        ));
    }
}

#[test]
fn cuda_alternate_volatile_keeps_canonical_restrictions_and_asm_unsupported() {
    for spelling in ["volatile", "__volatile__", "__volatile"] {
        for source in [
            format!("__global__ void kernel(){{{spelling} unsigned value=3u;}}"),
            format!(
                "__global__ void kernel(unsigned*values){{unsigned*{spelling} pointer=values;}}"
            ),
            format!("__global__ void kernel(const {spelling} unsigned*values){{values[0]=1u;}}"),
            format!("__global__ void kernel({spelling} unsigned*values){{unsigned*plain=values;}}"),
            format!("__global__ void kernel(){{asm {spelling}(\"\");}}"),
        ] {
            let error = parse_str(&source, &Options::default()).unwrap_err();
            let range = error.span.to_range().unwrap();
            assert!(
                !range.is_empty() && source.get(range).is_some(),
                "{source}: {error}"
            );
        }
    }
    for spelling in ["__volatile__", "__volatile"] {
        let source = format!("__global__ void kernel(){{unsigned {spelling}=1u;}}");
        assert!(parse_str(&source, &Options::default()).is_err());
    }
}
