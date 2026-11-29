use super::helpers::validate;
use naga::front::cuda::{parse_str, Options};

#[test]
fn cuda_vector3_braced_returns_keep_packed_result_types_and_buffer_stride() {
    let (module, _) = validate(
        r#"
        using Triple=int3;
        __device__ Triple signed_value(){return {-3,5,7};}
        __device__ uint3 unsigned_value(){return {11u,13u,17u};}
        __device__ float3 real_value(){return {19,23,29};}
        __global__ void kernel(int3*signed_out,uint3*unsigned_out,float3*real_out){signed_out[0]=signed_value();unsigned_out[0]=unsigned_value();real_out[0]=real_value();}
    "#,
    );
    for (name, scalar) in [
        ("signed_value", naga::Scalar::I32),
        ("unsigned_value", naga::Scalar::U32),
        ("real_value", naga::Scalar::F32),
    ] {
        let (_, function) = module
            .functions
            .iter()
            .find(|(_, function)| function.name.as_deref() == Some(name))
            .unwrap();
        let result = function.result.as_ref().unwrap().ty;
        let naga::TypeInner::Struct {
            ref members,
            span: 12,
        } = module.types[result].inner
        else {
            panic!("expected packed CUDA vector3 result");
        };
        assert_eq!(
            members
                .iter()
                .map(|member| member.offset)
                .collect::<Vec<_>>(),
            [0, 4, 8]
        );
        for member in members {
            assert_eq!(
                module.types[member.ty].inner,
                naga::TypeInner::Scalar(scalar)
            );
        }
    }
    for binding in 0..3 {
        let (_, global) = module
            .global_variables
            .iter()
            .find(|(_, global)| global.binding == Some(naga::ResourceBinding { group: 0, binding }))
            .unwrap();
        assert!(matches!(
            module.types[global.ty].inner,
            naga::TypeInner::Array {
                stride: 12,
                size: naga::ArraySize::Dynamic,
                ..
            }
        ));
    }
}

#[test]
fn cuda_vector3_braced_returns_zero_fill_and_copy_conditional_values() {
    validate(
        r#"
        __device__ int3 zero(){return {};}
        __device__ int3 partial(){return {7};}
        __device__ uint3 nested(){return {{11u},{13u},};}
        __device__ float3 real_partial(){return {17,19};}
        __device__ int3 choose(bool flag,int3 a,int3 b){return {flag?a:b};}
        __global__ void kernel(unsigned*out,unsigned flag){
            int3 a=zero(),b=partial();uint3 c=nested();float3 d=real_partial();
            int3 selected=choose(flag!=0,make_int3(23,29,31),make_int3(37,41,43));
            out[0]=unsigned(a.x+a.y+a.z);out[1]=unsigned(b.x);out[2]=unsigned(b.y+b.z);
            out[3]=c.x;out[4]=c.y;out[5]=c.z;out[6]=unsigned(d.x);out[7]=unsigned(d.y);out[8]=unsigned(d.z);
            out[9]=unsigned(selected.x);out[10]=unsigned(selected.y);out[11]=unsigned(selected.z);
        }
    "#,
    );
}

#[test]
fn cuda_vector3_braced_returns_replay_ordered_expanded_and_template_helpers() {
    validate(
        r#"
        __device__ int next(unsigned&counter){unsigned saved=counter++;return int(saved*10u+1u);}
        __device__ int3 triple(unsigned&counter,bool early);
        __device__ int3 triple(unsigned&counter,bool early){if(early)return {next(counter),next(counter),next(counter)};counter+=3u;return {next(counter),next(counter),next(counter)};}
        template<class T> __device__ T copied(T value){return {value};}
        __global__ void kernel(unsigned*out,unsigned flag){
            unsigned counter=0u;int3 a=triple(counter,flag!=0);
            out[0]=unsigned(a.x);out[1]=unsigned(a.y);out[2]=unsigned(a.z);out[3]=counter;
            uint3 b=copied(make_uint3(71u,73u,79u));float3 c=copied(make_float3(83.0f,89.0f,97.0f));
            out[4]=b.z;out[5]=unsigned(c.z);
        }
    "#,
    );
}

#[test]
fn cuda_vector3_braced_returns_keep_narrowing_count_and_identity_boundaries() {
    for helper in [
        "__device__ int3 f(){return {1.0f,2,3};}",
        "__device__ uint3 f(){return {-1,2u,3u};}",
        "__device__ float3 f(int input){return {input,2.0f,3.0f};}",
        "__device__ int3 f(){return {1,2,3,4};}",
        "__device__ int1 f(){return {1,2};}",
        "__device__ short3 f(){return {1,2,3,4};}",
        "struct Fake{int x;int y;int z;};__device__ Fake f(){return {1,2,3};}",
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
