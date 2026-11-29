use super::helpers::validate;
use naga::front::cuda::{parse_str, Options};

#[test]
fn cuda_dim3_braced_returns_use_constructor_defaults_not_vector_zero_fill() {
    let (module, _) = validate(
        r#"
        using Dimensions=dim3;
        __device__ Dimensions empty(){return {};}
        __device__ dim3 one(){return {7};}
        __device__ dim3 two(){return {11u,13u,};}
        __device__ dim3 three(){return {17u,19u,23u};}
        __global__ void kernel(dim3*out){out[0]=empty();out[1]=one();out[2]=two();out[3]=three();}
    "#,
    );
    for name in ["empty", "one", "two", "three"] {
        let (_, function) = module
            .functions
            .iter()
            .find(|(_, f)| f.name.as_deref() == Some(name))
            .unwrap();
        let naga::TypeInner::Struct {
            ref members,
            span: 12,
        } = module.types[function.result.as_ref().unwrap().ty].inner
        else {
            panic!("expected dim3 result");
        };
        assert_eq!(
            members.iter().map(|m| m.offset).collect::<Vec<_>>(),
            [0, 4, 8]
        );
        for member in members {
            assert_eq!(
                module.types[member.ty].inner,
                naga::TypeInner::Scalar(naga::Scalar::U32)
            );
        }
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
    assert!(matches!(
        module.types[out.ty].inner,
        naga::TypeInner::Array { stride: 12, .. }
    ));
}

#[test]
fn cuda_dim3_braced_returns_copy_dim3_convert_uint3_and_replay_templates() {
    validate(
        r#"
        __device__ dim3 copy(dim3 value){return {value};}
        __device__ dim3 convert(uint3 value){return {value};}
        template<class T> __device__ T copied(T value){return {value};}
        __global__ void kernel(unsigned*out){dim3 a=copy(dim3(3u,5u,7u));dim3 b=convert(make_uint3(11u,13u,17u));dim3 c=copied(dim3(19u,23u,29u));out[0]=a.z;out[1]=b.y;out[2]=c.x;}
    "#,
    );
}

#[test]
fn cuda_dim3_braced_returns_order_expanded_reference_clauses_once() {
    validate(
        r#"
        __device__ unsigned next(unsigned&counter){return ++counter;}
        __device__ dim3 dimensions(unsigned&counter,bool early);
        __device__ dim3 dimensions(unsigned&counter,bool early){if(early)return {next(counter),next(counter)};counter+=3u;return {next(counter),next(counter),next(counter)};}
        __global__ void kernel(unsigned*out,unsigned flag){unsigned counter=0u;dim3 a=dimensions(counter,flag!=0);out[0]=a.x;out[1]=a.y;out[2]=a.z;out[3]=counter;}
    "#,
    );
}

#[test]
fn cuda_dim3_braced_returns_keep_list_narrowing_arity_and_record_exclusions() {
    for helper in [
        "__device__ dim3 f(){return {-1};}",
        "__device__ dim3 f(){return {1.0f};}",
        "__device__ dim3 f(int value){return {value};}",
        "__device__ dim3 f(){return {1u,2u,3u,4u};}",
        "struct Fake{unsigned x;unsigned y;unsigned z;};__device__ Fake f(){return {1u,2u,3u};}",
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
