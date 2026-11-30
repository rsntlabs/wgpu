use super::helpers::validate;
use naga::front::cuda::{parse_str, Options};

#[test]
fn cuda_template_fixed_rows_existing_alias_pointer_is_a_positive_control() {
    validate(
        r#"
        using Row=int[3];
        template<int Tag> __device__ int alias_sample(const Row* values,unsigned row,unsigned col){return values[row][col]+Tag;}
        __global__ void kernel(const Row*input,int*out){out[0]=alias_sample<7>(input,0u,2u);}
    "#,
    );
}

#[test]
fn cuda_template_fixed_rows_adjust_outer_extent_and_merge_alias_signature() {
    let (module, _) = validate(
        r#"
        using Row=int[3];
        template<int Tag> __device__ int sample(const int values[][3],unsigned row,unsigned col);
        template<int Tag> __device__ int sample(const int renamed[999][3],unsigned r,unsigned c){
            constexpr unsigned row_bytes=sizeof(*renamed);static_assert(row_bytes==12u);
            return renamed[r][c]+Tag;
        }
        template<int Tag> __device__ int sample(const Row* values,unsigned row,unsigned col);
        __global__ void kernel(const Row*input,int*out){out[0]=sample<7>(input,0u,2u);}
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
    let naga::TypeInner::Array {
        base,
        stride: 12,
        size: naga::ArraySize::Dynamic,
    } = module.types[input.ty].inner
    else {
        panic!("expected runtime rows with stride12");
    };
    let naga::TypeInner::Array {
        base: scalar,
        stride: 4,
        size: naga::ArraySize::Constant(count),
    } = module.types[base].inner
    else {
        panic!("expected fixed inner row");
    };
    assert_eq!(count.get(), 3);
    assert_eq!(
        module.types[scalar].inner,
        naga::TypeInner::Scalar(naga::Scalar::I32)
    );
}

#[test]
fn cuda_template_fixed_rows_use_inner_extent_for_overloads_and_keep_pointee_const() {
    validate(
        r#"
        using Row=int[3];
        template<int Tag> __device__ int pick(const int values[][2]){return values[0][1]+Tag;}
        template<int Tag> __device__ int pick(const int values[123][3]){return values[0][2]+Tag;}
        template<int Tag> __device__ void change(int values[][3]){values[0][1]=Tag;}
        __global__ void kernel(const Row*input,int*out){
            int pairs[1][2]={{5,7}};int rows[1][3]={{11,13,17}};
            out[0]=pick<19>(input);out[1]=pick<23>(pairs);
            change<29>(rows);out[2]=rows[0][1];
        }
    "#,
    );
}

#[test]
fn cuda_template_fixed_rows_reject_mismatched_rows_at_call_selection() {
    for parameter in ["const int values[][3]", "int values[][3]"] {
        let source=format!("template<int Tag> __device__ int take({parameter}){{return values[0][0]+Tag;}}__global__ void kernel(int*out){{int rows[1][2]={{{{3,5}}}};out[0]=take<7>(rows);}}");
        let error = parse_str(&source, &Options::default()).unwrap_err();
        assert!(
            error.message.contains("no matching function template"),
            "{source}: {error}"
        );
        let range = error.span.to_range().unwrap();
        assert!(!range.is_empty() && source.get(range).is_some(), "{error}");
    }
    let source="template<int Tag> __device__ void write(int values[][3]){values[0][0]=Tag;}using Row=int[3];__global__ void kernel(const Row*input){write<7>(input);}";
    let error = parse_str(source, &Options::default()).unwrap_err();
    assert!(
        error.message.contains("no matching function template"),
        "{error}"
    );
}

#[test]
fn cuda_template_fixed_rows_keep_dependent_and_incomplete_inner_shapes_unsupported() {
    for source in [
        "template<int N> __device__ int f(const int values[][N+1]){return values[0][0];}using Row=int[3];__global__ void kernel(const Row*input,int*out){out[0]=f<2>(input);}",
        "template<int N> __device__ int f(const int values[][false ? N : 3]){return values[0][0];}__global__ void kernel(){}",
        "template<class T> __device__ int f(const int values[][sizeof(T)]){return values[0][0];}__global__ void kernel(){}",
        "template<class T,int N,int M> __device__ int f(T values[][N][M+0]){return int(values[0][0][0]);}using Row=int[2][3];__global__ void kernel(const Row*input,int*out){out[0]=f<const int,2,3>(input);}",
        "template<int Tag> __device__ int f(const int values[][]){return values[0][0];}__global__ void kernel(){}",
        "template<int Tag> __device__ int f(const int values[][0]){return values[0][0];}__global__ void kernel(){}",
        "template<int Tag> __device__ int f(const int values[][-1]){return values[0][0];}__global__ void kernel(){}",
    ] {
        let error=parse_str(source,&Options::default()).unwrap_err();
        let range=error.span.to_range().unwrap();
        assert!(!range.is_empty()&&source.get(range).is_some(),"{source}: {error}");
    }
}

#[test]
fn cuda_template_fixed_rows_replay_retained_bounds_after_forward_declaration() {
    validate(
        r#"
        constexpr unsigned width = 3u;
        using Row = int[width];
        template<int N> __device__ int read(const int values[N][2][width]);
        __global__ void kernel(int *out) {
            Row values[1][2] = {{ {1, 2, 3}, {4, 5, 6} }};
            out[0] = read<999>(values);
        }
        template<int Ignored> __device__ int read(const Row renamed[][2]) {
            static_assert(sizeof(*renamed) == 24);
            return renamed[0][1][2];
        }
    "#,
    );
}
