use super::helpers::validate;
use naga::front::cuda::{parse_str, Options};

#[test]
fn cuda_record_braced_assignment_snapshots_self_reads_and_returns_target_lvalue() {
    validate(
        r#"
        struct Pair{int x;int y;};using Alias=Pair;
        __global__ void kernel(int*out,unsigned flag){
            Alias a{3,7},b{11,13};a={a.y,a.x};out[0]=a.x;out[1]=a.y;
            Pair& result=(a=b={17,19});result.x=23;out[2]=a.x;out[3]=a.y;out[4]=b.x;out[5]=b.y;
            (flag?a:b)={29,31};out[6]=a.x;out[7]=b.x;
            Pair snapshot=(a={a.y,a.x});out[8]=snapshot.x;out[9]=snapshot.y;out[10]=a.x;out[11]=a.y;
        }
    "#,
    );
}

#[test]
fn cuda_record_braced_assignment_reuses_nested_omission_defaults_and_copy() {
    validate(
        r#"
        struct Inner{int x;unsigned y;};struct Record{Inner pair;int values[2];dim3 dimensions;};
        __global__ void kernel(unsigned*out){
            Record value{{3,5u},{7,11},dim3(13u,17u,19u)};
            value={};out[0]=unsigned(value.pair.x+value.values[0]+value.values[1]);out[1]=value.dimensions.x;out[2]=value.dimensions.y;out[3]=value.dimensions.z;
            value={{23,29u},{31}};out[4]=unsigned(value.pair.x);out[5]=value.pair.y;out[6]=unsigned(value.values[0]);out[7]=unsigned(value.values[1]);out[8]=value.dimensions.z;
            Record copy{};copy={value};out[9]=unsigned(copy.values[0]);
        }
    "#,
    );
}

#[test]
fn cuda_record_braced_assignment_orders_rhs_before_destination_and_expands_references() {
    validate(
        r#"
        struct Pair{int x;int y;};
        __device__ int next(unsigned&counter){unsigned saved=counter++;return int(saved*10u+1u);}
        __device__ void replace(Pair&target,unsigned&counter){target={next(counter),next(counter)};}
        template<class T> __device__ void copied(T&target,T value){target={value};}
        __global__ void kernel(int*out){
            Pair values[3]={{31,37},{41,43},{47,53}};unsigned cursor=0u,counter=0u;
            values[cursor++]={(cursor=1u,next(counter)),next(counter)};
            out[0]=int(cursor);out[1]=int(counter);out[2]=values[0].x;out[3]=values[1].x;out[4]=values[1].y;
            replace(values[2],counter);out[5]=values[2].x;out[6]=values[2].y;out[7]=int(counter);
            copied(values[0],Pair{59,61});out[8]=values[0].x;out[9]=values[0].y;
        }
    "#,
    );
}

#[test]
fn cuda_record_braced_assignment_keeps_cv_narrowing_arity_and_nominal_checks() {
    for body in [
        "struct R{int x;};const R a{1};a={2};",
        "struct R{int x;};R a{1};a={1.0f};",
        "struct R{unsigned x;};R a{1u};a={-1};",
        "struct R{float x;};R a{1.0f};a={input};",
        "struct R{int x;};R a{1};a={2,3};",
        "struct A{int x;};struct B{int x;};A a{1};B b{2};a={b};",
        "struct R{int values[2];};R a{{1,2}};a={{3,4,5}};",
        "int values[2]={1,2};values={3,4};",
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
