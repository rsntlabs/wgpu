use super::helpers::validate;
use naga::front::cuda::{parse_str, Options};

#[test]
fn cuda_record_braced_returns_initialize_exact_nominal_aggregate_results() {
    let (module, _) = validate(
        r#"
        struct Pair{int x;unsigned y;};using Alias=Pair;
        __device__ Alias value(){return {-7,11u};}
        __device__ Pair copy(Pair input){return {input};}
        __global__ void kernel(Pair*out){out[0]=value();out[1]=copy(Pair{13,17u});}
    "#,
    );
    let (_, function) = module
        .functions
        .iter()
        .find(|(_, f)| f.name.as_deref() == Some("value"))
        .unwrap();
    let result = function.result.as_ref().unwrap().ty;
    let naga::TypeInner::Struct {
        ref members,
        span: 8,
    } = module.types[result].inner
    else {
        panic!("expected record result");
    };
    assert_eq!(members.iter().map(|m| m.offset).collect::<Vec<_>>(), [0, 4]);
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
        base, stride: 8, ..
    } = module.types[out.ty].inner
    else {
        panic!("expected record storage");
    };
    assert_eq!(base, result);
}

#[test]
fn cuda_record_braced_returns_reuse_nested_lists_zero_fill_and_dim3_defaults() {
    validate(
        r#"
        struct Inner{int x;unsigned y;};
        struct Record{Inner pair;int values[2];dim3 dimensions;};
        __device__ Record empty(){return {};}
        __device__ Record partial(){return {{7,11u},{13}};}
        __device__ Record full(){return {{17,19u},{23,29},dim3(31u,37u)};}
        __global__ void kernel(unsigned*out){Record a=empty(),b=partial(),c=full();
            out[0]=unsigned(a.pair.x+a.values[0]+a.values[1]);out[1]=a.dimensions.x;out[2]=a.dimensions.y;out[3]=a.dimensions.z;
            out[4]=unsigned(b.pair.x);out[5]=b.pair.y;out[6]=unsigned(b.values[0]);out[7]=unsigned(b.values[1]);out[8]=b.dimensions.z;
            out[9]=unsigned(c.values[1]);out[10]=c.dimensions.x;out[11]=c.dimensions.y;out[12]=c.dimensions.z;}
    "#,
    );
}

#[test]
fn cuda_record_braced_returns_order_expanded_clauses_and_replay_templates() {
    validate(
        r#"
        struct Pair{int x;int y;};
        __device__ int next(unsigned&counter){unsigned saved=counter++;return int(saved*10u+1u);}
        __device__ Pair pair(unsigned&counter,bool early);
        __device__ Pair pair(unsigned&counter,bool early){if(early)return {next(counter),next(counter)};counter+=3u;return {next(counter),next(counter)};}
        template<class T> __device__ T copied(T value){return {value};}
        __device__ Pair choose(bool flag,Pair a,Pair b){return {flag?a:b};}
        __global__ void kernel(unsigned*out,unsigned flag){unsigned counter=0u;Pair a=pair(counter,flag!=0);Pair b=copied(Pair{71,73});Pair c=choose(flag!=0,Pair{79,83},Pair{89,97});out[0]=unsigned(a.x);out[1]=unsigned(a.y);out[2]=counter;out[3]=unsigned(b.y);out[4]=unsigned(c.x);out[5]=unsigned(c.y);}
    "#,
    );
}

#[test]
fn cuda_record_braced_returns_keep_narrowing_counts_and_nominal_mismatch_errors() {
    for helper in [
        "struct R{int x;};__device__ R f(){return {1.0f};}",
        "struct R{unsigned x;};__device__ R f(){return {-1};}",
        "struct R{float x;};__device__ R f(int input){return {input};}",
        "struct R{int x;};__device__ R f(){return {1,2};}",
        "struct A{int x;};struct B{int x;};__device__ A f(B value){return {value};}",
        "struct R{int values[2];};__device__ R f(){return {{1,2,3}};}",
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
