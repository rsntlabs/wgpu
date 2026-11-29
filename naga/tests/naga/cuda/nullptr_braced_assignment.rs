use super::helpers::validate;
use naga::front::cuda::{parse_str, Options};

#[test]
fn cuda_nullptr_braced_assignment_accepts_empty_literal_zero_and_source_copies() {
    let (module, _) = validate(
        r#"
        using Null=decltype(nullptr);
        __global__ void kernel(unsigned*out){
            Null a=nullptr,b=nullptr;a={};out[0]=unsigned(a==nullptr);
            a={nullptr,};a={0};a={0u};a={0LL};a={b};
            Null& reference=(a=b={nullptr});reference={};out[1]=unsigned(reference==nullptr);
            out[2]=unsigned(a==b);
        }
    "#,
    );
    assert_eq!(module.global_variables.len(), 1);
}

#[test]
fn cuda_nullptr_braced_assignment_sequences_rhs_before_conditional_destination() {
    validate(
        r#"
        using Null=decltype(nullptr);
        __device__ Null next(unsigned&counter){return (++counter,nullptr);}
        __global__ void kernel(unsigned*out,unsigned seed){
            Null a=nullptr,b=nullptr;unsigned order=0u,counter=0u;
            bool flag=seed!=0;
            (order=order*10u+1u,a)={(order=order*10u+2u,next(counter))};
            out[0]=order;out[1]=counter;
            (flag?a:b)={0u};
            (a)={(flag=!flag,next(counter))};out[2]=counter;out[3]=unsigned(flag);
            (void)(a={next(counter)});out[4]=counter;out[5]=unsigned(a==nullptr);
        }
    "#,
    );
}

#[test]
fn cuda_nullptr_braced_assignment_replays_erased_templates_and_reference_helpers() {
    validate(
        r#"
        using Null=decltype(nullptr);
        __device__ void reset(Null&value,unsigned&counter){value={(++counter,nullptr)};}
        template<class T> __device__ void copied(T&target,T value){target={value};}
        __global__ void kernel(unsigned*out){Null a=nullptr,b=nullptr;unsigned counter=0u;reset(a,counter);copied(a,b);out[0]=counter;out[1]=unsigned(a==nullptr);}
    "#,
    );
}

#[test]
fn cuda_nullptr_braced_assignment_keeps_computed_zero_cv_and_arity_rejections() {
    for body in [
        "Null a=nullptr;a={1-1};",
        "Null a=nullptr;a={+0};",
        "Null a=nullptr;a={false};",
        "Null a=nullptr;a={1};",
        "Null a=nullptr;a={input};",
        "Null a=nullptr;int*pointer=nullptr;a={pointer};",
        "Null a=nullptr;a={nullptr,nullptr};",
        "Null a=nullptr;a={{nullptr}};",
        "const Null a=nullptr;a={nullptr};",
        "Null a=nullptr;a+={nullptr};",
        "Null a=nullptr;constexpr bool value=((a={}),true);",
    ] {
        let source =
            format!("using Null=decltype(nullptr);__global__ void kernel(int input){{{body}}}");
        let error = parse_str(&source, &Options::default()).unwrap_err();
        let range = error.span.to_range().unwrap();
        assert!(
            !range.is_empty() && source.get(range).is_some(),
            "{source}: {error}"
        );
    }
}
