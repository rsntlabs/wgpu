use super::helpers::validate;
use naga::front::cuda::{parse_str, Options};

fn reject(source: &str) {
    let error = parse_str(source, &Options::default()).unwrap_err();
    let range = error.span.to_range().unwrap();
    assert!(
        !range.is_empty() && source.get(range).is_some(),
        "{source}: {error}"
    );
}

#[test]
fn cuda_vector_braced_assignment_initializes_native_two_and_four_components() {
    validate(
        r#"
        using Pair=int2;
        __global__ void kernel(unsigned *out) {
            Pair pair=make_int2(9,11);
            pair={3}; out[0]=unsigned(pair.x); out[1]=unsigned(pair.y);
            pair={}; out[2]=unsigned(pair.x); out[3]=unsigned(pair.y);
            pair={{5},{7},};
            int4 signed_four=make_int4(1,2,3,4); signed_four={-1,2,-3,4};
            uint2 unsigned_pair=make_uint2(1u,2u); unsigned_pair={3u,4u};
            uint4 unsigned_four=make_uint4(1u,2u,3u,4u); unsigned_four={5u};
            float2 real_pair=make_float2(0.0f,0.0f); real_pair={1,2};
            float4 real_four=make_float4(0.0f,0.0f,0.0f,0.0f); real_four={1.0f,2.0f};
            decltype(pair) copy=make_int2(0,0); copy={pair};
            out[4]=unsigned(copy.x+copy.y+signed_four.w+int(unsigned_pair.y)+int(unsigned_four.y)+int(real_pair.y)+int(real_four.z));
        }
    "#,
    );
}

#[test]
fn cuda_vector_braced_assignment_preserves_rhs_before_lhs_and_clause_order() {
    validate(
        r#"
        __device__ int next(unsigned &counter) {unsigned saved=counter++;return int(saved*10u+1u);}
        __global__ void kernel(int *out) {
            int2 values[4]={{10,11},{20,21},{30,31},{40,41}};
            unsigned cursor=0u,counter=0u;
            values[cursor++]={(cursor=2u,next(counter)),next(counter)};
            out[0]=int(cursor);out[1]=int(counter);
            out[2]=values[0].x;out[3]=values[0].y;
            out[4]=values[2].x;out[5]=values[2].y;
            int2 controls[4]={{10,11},{20,21},{30,31},{40,41}};
            cursor=0u;counter=0u;
            controls[cursor++]=int2{(cursor=2u,next(counter)),next(counter)};
            out[6]=int(cursor);out[7]=int(counter);
            out[8]=controls[0].x;out[9]=controls[0].y;
            out[10]=controls[2].x;out[11]=controls[2].y;
        }
    "#,
    );
}

#[test]
fn cuda_vector_braced_assignment_snapshots_self_swap_and_returns_lvalue() {
    validate(
        r#"
        __global__ void kernel(int *out, unsigned flag) {
            int2 value=make_int2(3,7);value={value.y,value.x};
            out[0]=value.x;out[1]=value.y;
            int2 left=make_int2(1,2),right=make_int2(9,10);
            int2 &result=(left=right={11,13});result.x=17;
            out[2]=left.x;out[3]=left.y;out[4]=right.x;out[5]=right.y;
            (flag?left:right)={19,23};
            out[6]=left.x;out[7]=right.x;
        }
    "#,
    );
}

#[test]
fn cuda_vector_braced_assignment_reuses_list_narrowing_rules() {
    for (target, initializer) in [
        ("int2", "{1.0f,2}"),
        ("uint2", "{-1,2u}"),
        ("float2", "{runtime,2.0f}"),
        ("int2", "{word,2}"),
        ("float2", "{16777217,0}"),
    ] {
        reject(&format!("__global__ void kernel(int runtime,unsigned word){{{target} value{{}};value={initializer};}}"));
    }
    validate("__global__ void kernel(unsigned*out){float2 value{};value={16777216,0};uint2 word{};word={1,2};out[0]=unsigned(value.x)+word.x;}");
}

#[test]
fn cuda_vector_braced_assignment_keeps_scope_const_and_count_restrictions() {
    for body in [
        "int2 value{};value={1,2,3};",
        "const int2 value{1,2};value={3,4};",
        "int2 value{};value+={1,2};",
        "int1 value{};value={1};",
        "int3 value{};value={1,2,3};",
        "short2 value{};value={1,2};",
        "struct R{int x;};R value{1};value={2};",
        "int values[2]={1,2};values={3,4};",
    ] {
        reject(&format!("__global__ void kernel(){{{body}}}"));
    }
}
