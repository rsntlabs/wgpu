use naga::front::cuda::{parse_str, Options};

use super::helpers::validate;

#[test]
fn cuda_vector1_braced_returns_keep_one_member_results_and_stride_four() {
    let (module, _) = validate(
        r#"
        using One=int1;
        __device__ One signed_value(){return {-7};}
        __device__ uint1 unsigned_value(){return {11u};}
        __device__ float1 real_value(){return {13};}
        __global__ void kernel(int1*a,uint1*b,float1*c){a[0]=signed_value();b[0]=unsigned_value();c[0]=real_value();}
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
            .find(|(_, f)| f.name.as_deref() == Some(name))
            .unwrap();
        let naga::TypeInner::Struct {
            ref members,
            span: 4,
        } = module.types[function.result.as_ref().unwrap().ty].inner
        else {
            panic!("expected source vector1 struct result");
        };
        assert_eq!(members.len(), 1);
        assert_eq!(members[0].offset, 0);
        assert_eq!(
            module.types[members[0].ty].inner,
            naga::TypeInner::Scalar(scalar)
        );
    }
    for binding in 0..3 {
        let (_, global) = module
            .global_variables
            .iter()
            .find(|(_, g)| g.binding == Some(naga::ResourceBinding { group: 0, binding }))
            .unwrap();
        let naga::TypeInner::Array {
            base,
            stride: 4,
            size: naga::ArraySize::Dynamic,
        } = module.types[global.ty].inner
        else {
            panic!("expected four-byte runtime stride");
        };
        assert!(matches!(
            module.types[base].inner,
            naga::TypeInner::Struct { span: 4, .. }
        ));
    }
}

#[test]
fn cuda_vector1_braced_returns_zero_copy_and_preserve_non_scalar_identity() {
    let (module, _) = validate(
        r#"
        __device__ int1 zero(){return {};}
        __device__ uint1 nested(){return {{17u},};}
        __device__ int1 copy(int1 value){return {value};}
        __device__ int kind(int1 value){return 1;}
        __device__ int kind(int value){return 2;}
        __global__ void kernel(unsigned*out){int1 a=zero();uint1 b=nested();int1 c=copy(make_int1(19));out[0]=unsigned(a.x);out[1]=b.x;out[2]=unsigned(c.x);out[3]=unsigned(kind(copy(make_int1(23))));}
    "#,
    );
    let mut tags = Vec::new();
    naga::proc::any_statement(&module.entry_points[0].function.body, &mut |statement| {
        if let naga::Statement::Call { function, .. } = statement {
            let callee = &module.functions[*function];
            if callee.name.as_deref() == Some("kind") {
                naga::proc::any_statement(&callee.body, &mut |statement| {
                    if let naga::Statement::Return { value: Some(value) } = statement {
                        let naga::Expression::Literal(naga::Literal::I32(tag)) =
                            callee.expressions[*value]
                        else {
                            panic!("expected kind tag");
                        };
                        tags.push(tag);
                    }
                    false
                });
            }
        }
        false
    });
    assert_eq!(tags, [1]);
}

#[test]
fn cuda_vector1_braced_returns_replay_reference_and_template_helpers_once() {
    validate(
        r#"
        __device__ int1 step(unsigned&counter,bool early);
        __device__ int1 step(unsigned&counter,bool early){if(early)return {int(++counter)};counter+=3u;return {int(++counter)};}
        template<class T> __device__ T copied(T value){return {value};}
        __global__ void kernel(unsigned*out,unsigned flag){unsigned counter=0u;int1 a=step(counter,flag!=0);int1 b=step(counter,false);uint1 c=copied(make_uint1(29u));float1 d=copied(make_float1(31.0f));out[0]=unsigned(a.x);out[1]=unsigned(b.x);out[2]=counter;out[3]=c.x;out[4]=unsigned(d.x);}
    "#,
    );
}

#[test]
fn cuda_vector1_braced_returns_keep_list_and_builtin_scope_restrictions() {
    for helper in [
        "__device__ int1 f(){return {1,2};}",
        "__device__ int1 f(){return {1.0f};}",
        "__device__ uint1 f(){return {-1};}",
        "__device__ float1 f(int input){return {input};}",
        "__device__ short1 f(){return {1,2};}",
        "struct Fake{int x;};__device__ Fake f(){return {1};}",
        "__device__ dim3 f(){return {1u};}",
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
