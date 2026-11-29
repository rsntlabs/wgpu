use super::helpers::validate;
use naga::front::cuda::{parse_str, Options};

#[test]
fn cuda_grouped_row_pointers_preserve_alias_equivalence_and_rank_order() {
    validate(
        r#"
        using Row=int[3];using Plane=int[2][3];
        __device__ int kind(Row*value){return 1;}
        __device__ int kind(int*value){return 2;}
        constexpr int extent=3;
        __device__ int bound_name(int values[][3]){int(*extent)[extent]=values;return extent[0][2];}
        __global__ void kernel(int*out){
            int values[2][3]={{3,5,7},{11,13,17}};
            int(*row)[3]=values;Row*control=values;
            (*row)[1]=19;out[0]=(*control)[1];out[1]=kind(row);
            int cube[2][2][3]{};int(*plane)[2][3]=cube;Plane*alias=cube;
            plane[1][1][2]=23;out[2]=alias[1][1][2];out[3]=bound_name(values);
        }
    "#,
    );
}

#[test]
fn cuda_grouped_row_pointers_capture_initializers_and_retarget_only_local_formals() {
    validate(
        r#"
        using Row=int[3];
        __device__ void change(Row*source){int(*local)[3]=source;local={source+1};(*local)[2]=29;}
        __global__ void kernel(int*out){
            int values[3][3]={{3,5,7},{11,13,17},{19,23,31}};unsigned cursor=1u;
            int(*row)[3]=values+cursor++;cursor=0u;(*row)[0]=37;
            int(*copy)[3]{row};row={values};out[0]=int(cursor);out[1]=(*copy)[0];out[2]=(*row)[0];
            int(*empty)[3]{};out[3]=int(empty==nullptr);empty={0u};empty={copy};out[4]=(*empty)[2];
            change(row);out[5]=values[1][2];out[6]=(*row)[2];
        }
    "#,
    );
}

#[test]
fn cuda_grouped_row_pointers_keep_const_pointee_and_nominal_row_types() {
    let (module, _) = validate(
        r#"
        struct Item{int value;};
        __global__ void kernel(const int input[][3],unsigned*out){
            const int(*read)[3]=input;out[0]=unsigned((*read)[2]);
            int values[2][3]{};int(*const fixed)[3]=values;(*fixed)[1]=7;
            const int(*copy)[3]=fixed;out[1]=unsigned((*copy)[1]);
            Item items[2][3]{};Item(*objects)[3]=items;objects[1][2].value=11;out[2]=unsigned(items[1][2].value);
            int3 vectors[2][3]{};int3(*triples)[3]=vectors;triples[1][2].z=13;out[3]=unsigned(vectors[1][2].z);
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
fn cuda_grouped_row_pointers_reuse_comma_initializers_and_init_statement_scopes() {
    validate(
        r#"
        __global__ void kernel(int*out){
            int values[2][3]={{3,5,7},{11,13,17}};
            int pairs[1][2]={{23,29}};
            int(*first)[3](values),(*second)[3]=values+1,(*third)[2]=pairs;
            int(*later)[3];later=second;out[0]=(*first)[0];out[1]=(*later)[2];
            if(int(*row)[3]=values;(*row)[0]==3){out[2]=(*row)[1];}
            switch(int(*row)[3]=values+1;(*row)[0]){case 11:out[3]=(*row)[1];break;default:out[3]=-1;}
            unsigned i=0u;int total=0;
            for(int(*row)[3]=values;i<2u;++i,++row){total+=(*row)[2];}
            out[4]=total;
            using ScalarPointer=int*;
            ScalarPointer(*third)[0]++;
            out[5]=(*third)[0];
        }
    "#,
    );
}

#[test]
fn cuda_grouped_row_pointers_reject_malformed_incomplete_and_unsupported_declarators() {
    for body in [
        "int values[2][3]{};int(*const row)[3]=values;row=nullptr;",
        "const int values[2][3]{};const int(*row)[3]=values;(*row)[0]=1;",
        "const int values[2][3]{};int(*row)[3]=values;",
        "int values[2][4]{};int(*row)[3]=values;",
        "int(*row)[]=nullptr;",
        "int(*row)[0]=nullptr;",
        "int(*row)[input]=nullptr;",
        "int(**row)[3]=nullptr;",
        "int(*row)(int)=nullptr;",
        "int values[3]{};int(&row)[3]=values;",
        "int((*row))[3]=nullptr;",
        "int(*volatile row)[3]=nullptr;",
        "int(*const row)[3];",
        "using Pointer=int*;Pointer(*row)[3]=nullptr;",
        "int values[2][3]{};int(*row)[3]=row;",
        "int values[2][3]{};if(int(*row)[3]=values){}",
        "int values[2][3]{};if(int(*row)[3]=values;true){int(*row)[3]=values;}",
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
