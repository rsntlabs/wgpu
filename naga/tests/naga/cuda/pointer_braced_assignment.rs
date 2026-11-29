use super::helpers::validate;
use naga::front::cuda::{parse_str, Options};

#[test]
fn cuda_pointer_braced_assignment_reuses_empty_null_copy_and_array_decay() {
    validate(
        r#"
        using Pointer=int*;
        __global__ void kernel(unsigned*out){
            int values[3]={7,11,13};Pointer p=values,q=values+1;
            p={};out[0]=unsigned(p==nullptr);p={nullptr,};p={0u};
            p={values};out[1]=unsigned(*p);p={q};out[2]=unsigned(*p);
            *(p={values+2})=17;out[3]=unsigned(values[2]);
            const int* read=values;read={p};out[4]=unsigned(*read);
        }
    "#,
    );
}

#[test]
fn cuda_pointer_braced_assignment_sequences_rhs_before_lvalue_and_freezes_sources() {
    validate(
        r#"
        __device__ void copied(int*source,unsigned&counter,int*out){int*p=nullptr;p={(++counter,source)};out[0]=*p;}
        __global__ void kernel(int*out,unsigned seed){
            int values[3]={31,37,41};int*p=values,*q=values+1;
            unsigned order=0u,counter=0u;bool flag=seed!=0;
            (order=order*10u+1u,p)={(order=order*10u+2u,values+1)};
            out[0]=int(order);out[1]=*p;
            (flag?p:q)={values+2};out[2]=*p;out[3]=*q;
            int*saved=nullptr;saved={p};p={values};out[4]=*saved;
            copied(q,counter,out+5);out[6]=int(counter);
        }
    "#,
    );
}

#[test]
fn cuda_pointer_braced_assignment_preserves_row_shape_and_pointee_const() {
    let (module, _) = validate(
        r#"
        using Row=int[3];
        __global__ void kernel(const Row*input,unsigned*out){
            const Row*p=nullptr;p={input};out[0]=unsigned((*p)[2]);
            Row rows[2]={{3,5,7},{11,13,17}};Row*q=rows;q={rows+1};(*q)[1]=19;
            const Row*read=nullptr;read={q};out[1]=unsigned((*read)[1]);
        }
    "#,
    );
    let (_, input) = module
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
        module.types[input.ty].inner,
        naga::TypeInner::Array {
            stride: 12,
            size: naga::ArraySize::Dynamic,
            ..
        }
    ));
}

#[test]
fn cuda_pointer_braced_assignment_keeps_cv_type_null_and_arity_checks() {
    for body in [
        "int x=1;int*const p=&x;p={nullptr};",
        "const int x=1;const int*q=&x;int*p=nullptr;p={q};",
        "float x=1.0f;int*p=nullptr;p={&x};",
        "int*p=nullptr;p={1-1};",
        "int*p=nullptr;p={false};",
        "int*p=nullptr;p={1};",
        "int*p=nullptr;p={nullptr,nullptr};",
        "int*p=nullptr;p={{nullptr}};",
        "int*p=nullptr;p+={1};",
    ] {
        let source = format!("__global__ void kernel(){{{body}}}");
        let error = parse_str(&source, &Options::default()).unwrap_err();
        let range = error.span.to_range().unwrap();
        assert!(
            !range.is_empty() && source.get(range).is_some(),
            "{source}: {error}"
        );
    }
}
