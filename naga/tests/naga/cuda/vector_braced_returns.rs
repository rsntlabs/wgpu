use super::helpers::validate;
use naga::front::cuda::{parse_str, Options};

#[test]
fn cuda_vector_braced_returns_keep_native_two_and_four_result_types() {
    let (module, _) = validate(
        r#"
        using Pair=int2;
        __device__ Pair signed_pair(){return {-3,7};}
        __device__ uint2 unsigned_pair(){return {11u,13u};}
        __device__ float2 real_pair(){return {17,19};}
        __device__ int4 signed_four(){return {-1,2,-3,4};}
        __device__ uint4 unsigned_four(){return {5u,7u,11u,13u};}
        __device__ float4 real_four(){return {17.0f,19.0f,23.0f,29.0f};}
        __global__ void kernel(unsigned*out){
            out[0]=unsigned(signed_pair().y);out[1]=unsigned_pair().x;out[2]=unsigned(real_pair().y);
            out[3]=unsigned(signed_four().w);out[4]=unsigned_four().z;out[5]=unsigned(real_four().w);
        }
    "#,
    );
    for (name, size, scalar) in [
        ("signed_pair", naga::VectorSize::Bi, naga::Scalar::I32),
        ("unsigned_pair", naga::VectorSize::Bi, naga::Scalar::U32),
        ("real_pair", naga::VectorSize::Bi, naga::Scalar::F32),
        ("signed_four", naga::VectorSize::Quad, naga::Scalar::I32),
        ("unsigned_four", naga::VectorSize::Quad, naga::Scalar::U32),
        ("real_four", naga::VectorSize::Quad, naga::Scalar::F32),
    ] {
        let (_, function) = module
            .functions
            .iter()
            .find(|(_, function)| function.name.as_deref() == Some(name))
            .unwrap();
        assert_eq!(
            module.types[function.result.as_ref().unwrap().ty].inner,
            naga::TypeInner::Vector { size, scalar }
        );
    }
}

#[test]
fn cuda_vector_braced_returns_zero_fill_without_splat_and_copy_existing_value() {
    validate(
        r#"
        __device__ int2 zero(){return {};}
        __device__ int4 partial(){return {7};}
        __device__ uint2 nested(){return {{11u},{13u},};}
        __device__ float4 real_partial(){return {17,19};}
        __device__ int2 copy(int2 value){return {value};}
        __global__ void kernel(unsigned*out){
            int2 a=zero();int4 b=partial();uint2 c=nested();float4 d=real_partial();int2 e=copy(make_int2(23,29));
            out[0]=unsigned(a.x+a.y);out[1]=unsigned(b.x);out[2]=unsigned(b.y+b.z+b.w);
            out[3]=c.x;out[4]=c.y;out[5]=unsigned(d.x);out[6]=unsigned(d.y);out[7]=unsigned(d.z+d.w);
            out[8]=unsigned(e.x);out[9]=unsigned(e.y);
        }
    "#,
    );
}

#[test]
fn cuda_vector_braced_returns_order_clauses_in_expanded_and_template_helpers() {
    validate(
        r#"
        __device__ int next(unsigned&counter){unsigned saved=counter++;return int(saved*10u+1u);}
        __device__ int2 pair(unsigned&counter,bool early);
        __device__ int2 pair(unsigned&counter,bool early){if(early)return {next(counter),next(counter)};counter+=3u;return {next(counter),next(counter)};}
        __device__ int4 four(unsigned&counter){return {next(counter),next(counter),next(counter),next(counter)};}
        template<class T> __device__ T copied(T value){return {value};}
        __global__ void kernel(unsigned*out,unsigned flag){
            unsigned counter=0u;int2 a=pair(counter,flag!=0);int4 b=four(counter);
            out[0]=unsigned(a.x);out[1]=unsigned(a.y);out[2]=unsigned(b.x);out[3]=unsigned(b.y);out[4]=unsigned(b.z);out[5]=unsigned(b.w);out[6]=counter;
            uint2 c=copied(make_uint2(71u,73u));float4 d=copied(make_float4(79.0f,83.0f,89.0f,97.0f));out[7]=c.y;out[8]=unsigned(d.w);
        }
    "#,
    );
}

#[test]
fn cuda_vector_braced_returns_keep_narrowing_arity_and_source_scope() {
    for helper in [
        "__device__ int2 f(){return {1.0f,2};}",
        "__device__ uint2 f(){return {-1,2u};}",
        "__device__ float2 f(int input){return {input,2.0f};}",
        "__device__ int2 f(){return {1,2,3};}",
        "__device__ int4 f(){return {1,2,3,4,5};}",
        "__device__ int1 f(){return {1,2};}",
        "__device__ int3 f(){return {1,2,3,4};}",
        "__device__ short2 f(){return {1,2,3};}",
        "struct Fake{int x;int y;};__device__ Fake f(){return {1,2};}",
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
