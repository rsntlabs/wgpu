use super::helpers::validate;
use naga::front::cuda::{parse_str, Options};

#[test]
fn cuda_dim3_braced_assignment_preserves_defaults_copy_and_uint3_conversion() {
    validate(
        r#"
        using Dimensions=dim3;
        __global__ void kernel(unsigned*out){
            Dimensions value(9u,11u,13u);value={};out[0]=value.x;out[1]=value.y;out[2]=value.z;
            value={7u};out[3]=value.x;out[4]=value.y;out[5]=value.z;
            value={11u,13u,};out[6]=value.x;out[7]=value.y;out[8]=value.z;
            value={value.z,value.x,value.y};out[9]=value.x;out[10]=value.y;out[11]=value.z;
            Dimensions copy;copy={value};out[12]=copy.z;
            copy={make_uint3(17u,19u,23u)};out[13]=copy.x;out[14]=copy.y;out[15]=copy.z;
        }
    "#,
    );
}

#[test]
fn cuda_dim3_braced_assignment_orders_rhs_before_destination_and_returns_lvalue() {
    validate(
        r#"
        __device__ unsigned next(unsigned&counter){return ++counter;}
        __global__ void kernel(unsigned*out,unsigned flag){
            dim3 values[3]={dim3(31u,37u,41u),dim3(43u,47u,53u),dim3(59u,61u,67u)};
            unsigned cursor=0u,counter=0u;
            values[cursor++]={(cursor=1u,next(counter)),next(counter)};
            out[0]=cursor;out[1]=counter;out[2]=values[0].x;out[3]=values[1].x;out[4]=values[1].y;out[5]=values[1].z;
            dim3 a(3u,5u,7u),b(11u,13u,17u);dim3&result=(a=b={19u,23u});result.z=29u;
            out[6]=a.z;out[7]=b.z;(flag?a:b)={31u};out[8]=a.x;out[9]=a.z;out[10]=b.x;out[11]=b.z;
        }
    "#,
    );
}

#[test]
fn cuda_dim3_braced_assignment_keeps_narrowing_count_and_nominal_boundaries() {
    for body in [
        "dim3 a;a={-1};",
        "dim3 a;a={1.0f};",
        "dim3 a;a={input};",
        "dim3 a;a={1u,2u,3u,4u};",
        "const dim3 a(1u);a={2u};",
        "dim3 a;a+={1u};",
        "struct Fake{unsigned x;unsigned y;unsigned z;};Fake a{1u,2u,3u};a={4u,5u,6u};",
    ] {
        let source = format!("__global__ void kernel(int input){{{body}}}");
        let error = parse_str(&source, &Options::default()).unwrap_err();
        let range = error.span.to_range().unwrap();
        assert!(
            !range.is_empty() && source.get(range).is_some(),
            "{source}: {error}"
        );
    }
}
