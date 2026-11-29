use naga::front::cuda::{parse_str, Options};

use super::helpers::validate;

fn reject(body: &str) {
    let source = format!("__global__ void kernel(int input) {{{body}}}");
    let error = parse_str(&source, &Options::default()).unwrap_err();
    let range = error.span.to_range().unwrap();
    assert!(
        !range.is_empty() && source.get(range).is_some(),
        "{source}: {error}"
    );
}

#[test]
fn cuda_scalar_braced_assignment_initializes_portable_types_and_empty_lists() {
    validate(
        r#"
        using Signed=int;
        __global__ void kernel(unsigned *out) {
            Signed a=9;a={3,};out[0]=unsigned(a);a={};out[1]=unsigned(a);
            unsigned word=9u;word={7};out[2]=word;word={};out[3]=word;
            float real=9.0f;real={11};out[4]=unsigned(real);real={};out[5]=unsigned(real);
            bool bit=false;bit={1};out[6]=unsigned(bit);bit={0};out[7]=unsigned(bit);
            bit={true,};out[8]=unsigned(bit);bit={};out[9]=unsigned(bit);
            decltype(a) copy=0;copy={13};out[10]=unsigned(copy);
        }
    "#,
    );
}

#[test]
fn cuda_scalar_braced_assignment_orders_rhs_once_and_returns_destination_lvalue() {
    validate(
        r#"
        __device__ int next(unsigned& counter){return int(++counter*3u);}
        __global__ void kernel(int *out,unsigned flag) {
            int values[3]={31,37,41};unsigned cursor=0u,counter=0u;
            values[cursor++]={(cursor=1u,next(counter))};
            out[0]=int(cursor);out[1]=int(counter);out[2]=values[0];out[3]=values[1];
            int a=1,b=2;int& result=(a=b={7});result=11;
            out[4]=a;out[5]=b;
            (flag?a:b)={13};out[6]=a;out[7]=b;
            (void)(a={next(counter)});out[8]=a;out[9]=int(counter);
            a={a+1};out[10]=a;
        }
    "#,
    );
}

#[test]
fn cuda_scalar_braced_assignment_keeps_copy_list_bool_nullptr_restriction() {
    validate(
        r#"
        __global__ void kernel(unsigned *out) {
            bool direct{nullptr};out[0]=unsigned(direct);
            bool bit=false;bit={false};out[1]=unsigned(bit);
        }
    "#,
    );
    reject("bool bit=false;bit={nullptr};");
    reject("bool bit=false;bit={2};");
    reject("bool bit=false;bit={-1};");
    reject("bool bit=false;bit={input};");
}

#[test]
fn cuda_scalar_braced_assignment_keeps_arity_narrowing_and_scope_errors() {
    for body in [
        "int a=0;a={1,2};",
        "int a=0;a={{1}};",
        "int a=0;a={1.0f};",
        "unsigned a=0u;a={-1};",
        "float a=0.0f;a={input};",
        "float a=0.0f;a={16777217};",
        "const int a=1;a={2};",
        "int a=0;a+={1};",
        "int values[2]={1,2};values={3,4};",
        "struct Fake{int x;};Fake a{1};a={2};",
    ] {
        reject(body);
    }
    validate("__global__ void kernel(unsigned*out){float value=0.0f;value={16777216};out[0]=unsigned(value);}");
}
