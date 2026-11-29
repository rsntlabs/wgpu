use super::helpers::validate;
use naga::front::cuda::{parse_str, Options};

fn reject(source: &str) -> naga::front::cuda::ParseError {
    let error = parse_str(source, &Options::default()).unwrap_err();
    let range = error.span.to_range().unwrap();
    assert!(
        !range.is_empty() && source.get(range).is_some(),
        "{source}: {error}"
    );
    error
}

#[test]
fn cuda_alternate_const_matches_canonical_qualifiers_and_readonly_resources() {
    let source = r#"
        using Read = QUAL int;
        __device__ int kind(int&value){return 1;}
        __device__ int kind(QUAL int&value){return 2;}
        __device__ QUAL int copied(QUAL int value){return value;}
        __global__ void kernel(QUAL int*input,int*out,QUAL int count){
            int value=3;QUAL int fixed=5;
            int*QUAL pointer=&value;*pointer=7;
            Read*read=input;
            out[0]=kind(value);out[1]=kind(fixed);out[2]=copied(read[0]);
            out[3]=*pointer;out[4]=count;
        }
    "#;
    let (control, control_info) = validate(&source.replace("QUAL", "const"));
    for spelling in ["__const__", "__const"] {
        let (module, info) = validate(&source.replace("QUAL", spelling));
        let (_, input) = module
            .global_variables
            .iter()
            .find(|(_, global)| {
                global.binding
                    == Some(naga::ResourceBinding {
                        group: 0,
                        binding: 0,
                    })
            })
            .unwrap();
        assert_eq!(
            input.space,
            naga::AddressSpace::Storage {
                access: naga::StorageAccess::LOAD
            }
        );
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
            .unwrap(),
        );
        let _ = (&control, &control_info, info);
    }
}

#[test]
fn cuda_alternate_const_preserves_global_selection_and_template_type_contexts() {
    let source = r#"
        constexpr QUAL int Global=3;
        extern QUAL __constant__ int weights[2];
        typedef QUAL struct {int value;} FrozenRecord;
        template<class T,class U=QUAL T> __device__ int copied(T value){U copy=value;return copy;}
        __global__ void kernel(int*out){
            QUAL int local=Global;using Local=decltype(local);
            Local other=5;
            if(QUAL int selected=other;selected){out[0]=selected;}
            if(QUAL int condition=local){out[1]=condition;}
            switch(QUAL int selected=local;selected){case 3:out[2]=weights[0];break;default:break;}
            for(QUAL int limit=2;out[3]<limit;++out[3]){}
            constexpr unsigned width=sizeof(Local);out[4]=copied(7);out[5]=int(width);
        }
    "#;
    validate(&source.replace("QUAL", "const"));
    for spelling in ["__const__", "__const"] {
        validate(&source.replace("QUAL", spelling));
    }
}

#[test]
fn cuda_alternate_const_macro_expansion_and_undef_follow_normal_preprocessing() {
    for spelling in ["__const__", "__const"] {
        validate(&format!(
            r#"
            #define READ {spelling}
            __device__ int read(READ int&value){{return value;}}
            #undef READ
            __global__ void kernel(int*out){{int READ=3;out[0]=read(READ);}}
        "#
        ));
    }
}

#[test]
fn cuda_alternate_const_rejects_mutation_duplicates_and_unsupported_storage_like_const() {
    for spelling in ["__const__", "__const"] {
        for body in [
            "QUAL int value=3;value=4;",
            "int value=3;int*QUAL pointer=&value;pointer=nullptr;",
            "QUAL int value=3;int*pointer=&value;",
            "QUAL const int value=3;",
            "__shared__ QUAL int values[2];",
            "__shared__ QUAL extern int values[];",
            "int QUAL=3;",
            "using QUAL=int;",
        ] {
            reject(&format!(
                "__global__ void kernel(){{{}}}",
                body.replace("QUAL", spelling)
            ));
        }
        reject(&format!("template<class {spelling}> __device__ int helper(){{return 1;}}__global__ void kernel(){{}}"));
    }
}
