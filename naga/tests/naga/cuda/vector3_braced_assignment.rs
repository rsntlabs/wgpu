use super::helpers::validate;
use naga::front::cuda::{parse_str, Options};

fn reject(body: &str) {
    let source = format!("__global__ void kernel() {{{body}}}");
    let error = parse_str(&source, &Options::default()).unwrap_err();
    let range = error.span.to_range().unwrap();
    assert!(
        !range.is_empty() && source.get(range).is_some(),
        "{source}: {error}"
    );
}

#[test]
fn cuda_vector3_braced_assignment_preserves_source_stride_and_alignment() {
    let (module, _) = validate(
        r#"
        struct Wrapped {unsigned before;int3 value;unsigned after;};
        __global__ void kernel(const int3 *input,int3 *output,Wrapped *records) {
            output[0]={input[0].z,input[0].x,input[0].y};
            output[1]={11,13,17};
            records[0].value={19,23,29};
            records[0].after=31u;
        }
    "#,
    );
    for binding in [0, 1] {
        let (_, global) = module
            .global_variables
            .iter()
            .find(|(_, global)| global.binding == Some(naga::ResourceBinding { group: 0, binding }))
            .unwrap();
        let naga::TypeInner::Array {
            base,
            stride: 12,
            size: naga::ArraySize::Dynamic,
        } = module.types[global.ty].inner
        else {
            panic!("expected a 12-byte stride for the runtime vector3 array");
        };
        let naga::TypeInner::Struct {
            ref members,
            span: 12,
        } = module.types[base].inner
        else {
            panic!("expected CUDA vector3 struct representation");
        };
        assert_eq!(
            members.iter().map(|field| field.offset).collect::<Vec<_>>(),
            [0, 4, 8]
        );
    }
    let (_, global) = module
        .global_variables
        .iter()
        .find(|(_, global)| {
            global.binding
                == Some(naga::ResourceBinding {
                    group: 0,
                    binding: 2,
                })
        })
        .unwrap();
    let naga::TypeInner::Array {
        base, stride: 20, ..
    } = module.types[global.ty].inner
    else {
        panic!("expected a 20-byte stride for the runtime record array");
    };
    let naga::TypeInner::Struct {
        ref members,
        span: 20,
    } = module.types[base].inner
    else {
        panic!("expected a 20-byte record containing the vector3");
    };
    assert_eq!(
        members.iter().map(|field| field.offset).collect::<Vec<_>>(),
        [0, 4, 16]
    );
}

#[test]
fn cuda_vector3_braced_assignment_cycles_and_zero_fills_without_splat() {
    validate(
        r#"
        using Triple=int3;
        __global__ void kernel(unsigned *out) {
            Triple value=make_int3(3,5,7);value={value.z,value.x,value.y};
            out[0]=unsigned(value.x);out[1]=unsigned(value.y);out[2]=unsigned(value.z);
            value={11};out[3]=unsigned(value.x);out[4]=unsigned(value.y);out[5]=unsigned(value.z);
            value={};out[6]=unsigned(value.x+value.y+value.z);
            uint3 words=make_uint3(1u,2u,3u);words={{13u},{17u},};
            float3 reals=make_float3(1.0f,2.0f,3.0f);reals={19.0f,23.0f};
            decltype(words) copy=make_uint3(0u,0u,0u);copy={words};
            out[7]=copy.x;out[8]=copy.y;out[9]=copy.z;
            out[10]=unsigned(reals.x);out[11]=unsigned(reals.y);out[12]=unsigned(reals.z);
        }
    "#,
    );
}

#[test]
fn cuda_vector3_braced_assignment_orders_clauses_before_destination_and_returns_lvalue() {
    validate(
        r#"
        __device__ int next(unsigned &counter){unsigned saved=counter++;return int(saved*10u+1u);}
        __global__ void kernel(int *out,unsigned flag) {
            int3 values[4]={{10,11,12},{20,21,22},{30,31,32},{40,41,42}};
            unsigned cursor=0u,counter=0u;
            values[cursor++]={(cursor=2u,next(counter)),next(counter),next(counter)};
            out[0]=int(cursor);out[1]=int(counter);
            out[2]=values[0].x;out[3]=values[0].y;out[4]=values[0].z;
            out[5]=values[2].x;out[6]=values[2].y;out[7]=values[2].z;
            int3 left=make_int3(1,2,3),right=make_int3(4,5,6);
            int3 &result=(left=right={7,11,13});result.z=17;
            (flag?left:right)={19,23,29};
            out[8]=left.x;out[9]=left.z;out[10]=right.x;out[11]=right.z;
        }
    "#,
    );
}

#[test]
fn cuda_vector3_braced_assignment_rejects_user_shapes_and_outside_scope() {
    for body in [
        "struct Fake{int x;int y;int z;};Fake value{1,2,3};value={4,5,6};",
        "dim3 value;value={1u,2u,3u};",
        "int1 value{};value={1};",
        "short3 value{};value={1,2,3};",
        "int3 value{};value={1,2,3,4};",
        "int3 value{};value+={1,2,3};",
        "const int3 value{1,2,3};value={4,5,6};",
        "int3 value{};value={1.0f,2,3};",
        "uint3 value{};value={-1,2u,3u};",
    ] {
        reject(body);
    }
    let source = "__global__ void kernel(int input){float3 value{};value={input,2.0f,3.0f};}";
    assert!(parse_str(source, &Options::default()).is_err());
}
