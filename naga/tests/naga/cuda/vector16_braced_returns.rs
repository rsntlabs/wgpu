use super::helpers::validate_with_options_and_capabilities;
use naga::front::cuda::{parse_str, Options};
use naga::valid::Capabilities;

fn validate(source: &str) -> naga::Module {
    validate_with_options_and_capabilities(source, &Options::default(), Capabilities::SHADER_INT16)
        .0
}

#[test]
fn cuda_vector16_braced_returns_cover_all_eight_source_result_types() {
    for (name, count, scalar) in [
        ("short1", 1, naga::Scalar::I16),
        ("short2", 2, naga::Scalar::I16),
        ("short3", 3, naga::Scalar::I16),
        ("short4", 4, naga::Scalar::I16),
        ("ushort1", 1, naga::Scalar::U16),
        ("ushort2", 2, naga::Scalar::U16),
        ("ushort3", 3, naga::Scalar::U16),
        ("ushort4", 4, naga::Scalar::U16),
    ] {
        let clauses = (0..count)
            .map(|i| (i + 3).to_string())
            .collect::<Vec<_>>()
            .join(",");
        let source=format!("using Alias={name};__device__ Alias value(){{return {{{clauses},}};}}__global__ void kernel({name}*out){{out[0]=value();}}");
        let module = validate(&source);
        let (_, function) = module
            .functions
            .iter()
            .find(|(_, f)| f.name.as_deref() == Some("value"))
            .unwrap();
        let result = function.result.as_ref().unwrap().ty;
        match count {
            1 | 3 => {
                let naga::TypeInner::Struct { ref members, span } = module.types[result].inner
                else {
                    panic!("expected packed source struct");
                };
                assert_eq!(span, count * 2);
                assert_eq!(
                    members.iter().map(|m| m.offset).collect::<Vec<_>>(),
                    (0..count).map(|i| i * 2).collect::<Vec<_>>()
                );
                for member in members {
                    assert_eq!(
                        module.types[member.ty].inner,
                        naga::TypeInner::Scalar(scalar)
                    );
                }
            }
            2 | 4 => assert_eq!(
                module.types[result].inner,
                naga::TypeInner::Vector {
                    size: if count == 2 {
                        naga::VectorSize::Bi
                    } else {
                        naga::VectorSize::Quad
                    },
                    scalar
                }
            ),
            _ => unreachable!(),
        }
        let (_, out) = module
            .global_variables
            .iter()
            .find(|(_, g)| {
                g.binding
                    == Some(naga::ResourceBinding {
                        group: 0,
                        binding: 0,
                    })
            })
            .unwrap();
        let naga::TypeInner::Array {
            stride,
            size: naga::ArraySize::Dynamic,
            ..
        } = module.types[out.ty].inner
        else {
            panic!("expected runtime output");
        };
        assert_eq!(stride, count * 2);
        let error =
            naga::valid::Validator::new(naga::valid::ValidationFlags::all(), Capabilities::empty())
                .validate(&module)
                .unwrap_err();
        assert!(format!("{error:?}").contains("SHADER_INT16"), "{error:?}");
    }
}

#[test]
fn cuda_vector16_braced_returns_preserve_ranges_zero_fill_and_copy() {
    validate(
        r#"
        __device__ short1 minimum(){return {-32768};}
        __device__ ushort4 maximum(){return {65535,32768,1,0};}
        __device__ short3 partial(){return {-7};}
        __device__ ushort2 zero(){return {};}
        __device__ short2 nested(){return {{-11},{13},};}
        __device__ short3 copy(short3 value){return {value};}
        __global__ void kernel(int*out){short1 a=minimum();ushort4 b=maximum();short3 c=copy(partial());ushort2 d=zero();short2 e=nested();out[0]=int(a.x);out[1]=int(b.x);out[2]=int(b.y);out[3]=int(c.x);out[4]=int(c.y+c.z);out[5]=int(d.x+d.y);out[6]=int(e.x);out[7]=int(e.y);}
    "#,
    );
}

#[test]
fn cuda_vector16_braced_returns_replay_ordered_reference_and_template_helpers() {
    validate(
        r#"
        __device__ short next(unsigned&counter){unsigned saved=counter++;return short(saved*10u+1u);}
        __device__ short3 triple(unsigned&counter,bool early);
        __device__ short3 triple(unsigned&counter,bool early){if(early)return {next(counter),next(counter),next(counter)};counter+=3u;return {next(counter),next(counter),next(counter)};}
        template<class T> __device__ T copied(T value){return {value};}
        __global__ void kernel(unsigned*out,unsigned flag){unsigned counter=0u;short3 a=triple(counter,flag!=0);ushort4 b=copied(make_ushort4(71,73,79,83));short1 c=copied(make_short1(-7));out[0]=unsigned(a.x);out[1]=unsigned(a.y);out[2]=unsigned(a.z);out[3]=counter;out[4]=unsigned(b.w);out[5]=unsigned(int(c.x));}
    "#,
    );
}

#[test]
fn cuda_vector16_braced_returns_keep_narrowing_counts_and_non_vector_boundaries() {
    for helper in [
        "__device__ short1 f(){return {32768};}",
        "__device__ short2 f(){return {-32769,0};}",
        "__device__ ushort2 f(){return {-1,0};}",
        "__device__ ushort4 f(){return {65536,0,0,0};}",
        "__device__ short3 f(){return {1.0f,2,3};}",
        "__device__ short1 f(int x){return {x};}",
        "__device__ short1 f(short x){return {x+1};}",
        "__device__ short2 f(unsigned short x){return {x,0};}",
        "__device__ short1 f(){return {1,2};}",
        "__device__ short3 f(){return {1,2,3,4};}",
        "struct Fake{short x;short y;short z;};__device__ Fake f(){return {1,2,3};}",
        "__device__ dim3 f(){return {1u,2u,3u};}",
    ] {
        let source = format!("{helper} __global__ void kernel(){{}}");
        let error = parse_str(&source, &Options::default()).unwrap_err();
        let range = error.span.to_range().unwrap();
        assert!(
            !range.is_empty() && source.get(range).is_some(),
            "{source}: {error}"
        );
    }
}
