use super::helpers::validate_with_options_and_capabilities;
use naga::front::cuda::{parse_str, Options};
use naga::valid::{Capabilities, ValidationFlags, Validator};

fn validate(source: &str, caps: Capabilities) -> (naga::Module, naga::valid::ModuleInfo) {
    let (module, info) = validate_with_options_and_capabilities(source, &Options::default(), caps);
    #[cfg(all(feature = "wgsl-in", feature = "wgsl-out"))]
    super::helpers::wgsl_roundtrip_with_capabilities(
        &module,
        &info,
        naga::back::wgsl::WriterFlags::EXPLICIT_TYPES,
        caps,
    );
    (module, info)
}
fn reject(source: &str) {
    let error = parse_str(source, &Options::default()).unwrap_err();
    let range = error.span.to_range().unwrap();
    assert!(
        !range.is_empty() && source.get(range).is_some(),
        "{source}: {error}"
    );
}

#[test]
fn cuda_stdint16_aliases_preserve_short_identity_and_integral_promotions() {
    for header in ["stdint.h", "cstdint"] {
        let source = format!(
            "#include <{header}>\n
            __device__ unsigned kind(short value) {{return 1u;}}
            __device__ unsigned kind(unsigned short value) {{return 2u;}}
            __device__ unsigned kind(int value) {{return 3u;}}
            template<class T> __device__ T identity(T value) {{return value;}}
            template<uint16_t N> __device__ unsigned number() {{return unsigned(N);}}
            __global__ void kernel(unsigned *out,const int16_t *input,uint16_t *output) {{
                int16_t s=input[0]; uint16_t u=uint16_t(-1);
                out[0]=kind(s);out[1]=kind(u);out[2]=kind(+u);out[3]=kind(u+u);
                output[1]=identity<uint16_t>(u); out[4]=number<7>();
                constexpr uint16_t high=65535;
                static_assert(high+high==131070);
                static_assert(sizeof(int16_t)==2 && alignof(uint16_t)==2);
            }}"
        );
        let (module, _) = validate(&source, Capabilities::SHADER_INT16);
        let mut types = Vec::new();
        naga::proc::any_statement(&module.entry_points[0].function.body, &mut |statement| {
            let naga::Statement::Call { function, .. } = *statement else {
                return false;
            };
            let f = &module.functions[function];
            if f.name.as_deref() == Some("kind") {
                types.push(module.types[f.arguments[0].ty].inner.clone());
            }
            false
        });
        assert_eq!(
            types,
            vec![
                naga::TypeInner::Scalar(naga::Scalar::I16),
                naga::TypeInner::Scalar(naga::Scalar::U16),
                naga::TypeInner::Scalar(naga::Scalar::I32),
                naga::TypeInner::Scalar(naga::Scalar::I32)
            ]
        );
        let mut narrow_arrays = 0;
        for (_, global) in module.global_variables.iter() {
            if let naga::TypeInner::Array { base, stride, .. } = module.types[global.ty].inner {
                if matches!(
                    module.types[base].inner,
                    naga::TypeInner::Scalar(naga::Scalar { width: 2, .. })
                ) {
                    assert_eq!(stride, 2);
                    narrow_arrays += 1;
                }
            }
        }
        assert_eq!(narrow_arrays, 2);
    }
}

#[test]
fn cuda_stdint16_header_only_does_not_require_feature_but_real_storage_does() {
    validate("#include <stdint.h>\n#include <cstdint>\n__global__ void kernel(std::uint32_t *out) {out[0]=1u;}",Capabilities::empty());
    let module=parse_str("#include <cstdint>\n__global__ void kernel(std::uint16_t *out) {out[0]=std::uint16_t(65535);}",&Options::default()).unwrap();
    let error = Validator::new(ValidationFlags::all(), Capabilities::empty())
        .validate(&module)
        .unwrap_err();
    assert!(format!("{error:?}").contains("SHADER_INT16"), "{error:?}");
    Validator::new(ValidationFlags::all(), Capabilities::SHADER_INT16)
        .validate(&module)
        .unwrap();
}

#[test]
fn cuda_stdint16_standard_names_keep_visibility_and_ignore_local_alias_shadows() {
    let (module,_)=validate("#include <cstdint>\nnamespace exact=std;
        __device__ unsigned kind(short value) {return 1u;} __device__ unsigned kind(unsigned short value) {return 2u;} __device__ unsigned kind(unsigned value) {return 3u;}
        __global__ void kernel(unsigned *out) {
            {using int16_t=unsigned;int16_t local=7u;out[0]=kind(local);out[1]=kind(std::int16_t(-1));}
            ::std::uint16_t u=65535;out[2]=kind(u);
            exact::int16_t s=-32768;out[3]=kind(s);
            static_assert(sizeof(std::int16_t)==2 && alignof(exact::uint16_t)==2);
        }",Capabilities::SHADER_INT16);
    let mut types = Vec::new();
    naga::proc::any_statement(&module.entry_points[0].function.body, &mut |statement| {
        let naga::Statement::Call { function, .. } = *statement else {
            return false;
        };
        let f = &module.functions[function];
        if f.name.as_deref() == Some("kind") {
            types.push(module.types[f.arguments[0].ty].inner.clone());
        }
        false
    });
    assert_eq!(
        types,
        vec![
            naga::TypeInner::Scalar(naga::Scalar::U32),
            naga::TypeInner::Scalar(naga::Scalar::I16),
            naga::TypeInner::Scalar(naga::Scalar::U16),
            naga::TypeInner::Scalar(naga::Scalar::I16)
        ]
    );
    for source in [
        "__global__ void kernel() {int16_t value=0;}",
        "#include <stdint.h>\n__global__ void kernel() {std::uint16_t value=0;}",
        "#if 0\n#include <cstdint>\n#endif\n__global__ void kernel() {std::int16_t value=0;}",
        "template<class T> __device__ T early(T value) {std::uint16_t local=7;return T(local);}\n#include <cstdint>\n__global__ void kernel(unsigned *out) {out[0]=early<unsigned>(0u);}",
    ] {reject(source);}
}
