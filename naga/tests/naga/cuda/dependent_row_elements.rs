use super::helpers::{validate, validate_with_options_and_capabilities};
use super::stdint64_header::call_tags;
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
fn cuda_dependent_row_elements_deduce_elements_and_merge_raw_grouped_declarations() {
    validate(
        r#"
        template<class T> __device__ T first(const T[][3]);
        template<class U> __device__ U first(const U(*rows)[3]){U value=rows[0][2];return value;}
        template<class T=int> __device__ T defaulted(T rows[][3]){return rows[0][0];}
        __global__ void kernel(unsigned*out){int a[2][3]={{3,5,7},{11,13,17}};unsigned b[2][3]={{19u,23u,29u},{31u,37u,41u}};out[0]=unsigned(first(a));out[1]=first(b);out[2]=defaulted(b);out[3]=unsigned(first<int>(a));}
    "#,
    );
}

#[test]
fn cuda_dependent_row_elements_partially_order_rows_generic_pointers_and_concrete_rows() {
    let (module, _) = validate(
        r#"
        template<int Value> __device__ int tag(){return Value;}
        template<class T> __device__ int selected(T*value){return tag<1>();}
        template<class T> __device__ int selected(T(*rows)[3]){return tag<2>();}
        template<class T> __device__ int fixed(T(*rows)[3]){return tag<3>();}
        template<int Tag=0> __device__ int fixed(int(*rows)[3]){return tag<4>();}
        template<class T> __device__ int cv(T(*rows)[3]){return tag<5>();}
        template<class T> __device__ int cv(const T(*rows)[3]){return tag<6>();}
        __global__ void kernel(int*out){int a[2][3]{};const int b[2][3]{};unsigned c[2][3]{};out[0]=selected(a);out[1]=selected(b);out[2]=fixed(a);out[3]=fixed(c);out[4]=cv(a);out[5]=cv(b);}
    "#,
    );
    assert_eq!(
        call_tags(&module, &module.entry_points[0].function.body),
        [2, 2, 4, 3, 5, 6]
    );
}

#[test]
fn cuda_dependent_row_elements_repeat_constraints_and_object_const_replay() {
    validate(
        r#"
        template<class T> __device__ int repeated(const T(*rows)[3],T value){return int(rows[0][2])+int(value);}
        template<class T> __device__ int fixed(T(*const rows)[3]){rows[0][1]=T(43);return int(rows[0][1]);}
        template<class T> __device__ int captured(T(*rows)[3],unsigned&counter){++counter;return int(rows[0][2]);}
        template<class T> __device__ bool is_null(T(*rows)[3]){return rows==nullptr;}
        __global__ void kernel(int*out){int a[3][3]={{3,5,7},{11,13,17},{19,23,29}};const int b[2][3]={{31,37,41},{43,47,53}};unsigned cursor=1u,counter=0u;out[0]=repeated(b,1);out[1]=fixed(a);out[2]=captured(a+cursor++,counter);out[3]=int(cursor);out[4]=int(counter);out[5]=int(is_null<int>(nullptr));}
    "#,
    );
    let (wide, _) = validate_with_options_and_capabilities(
        r#"
        __device__ int kind(long value){return 1;}
        __device__ int kind(long long value){return 2;}
        template<class T> __device__ int read(T(*rows)[3]){return kind(rows[0][0]);}
        __global__ void kernel(int*out){long a[1][3]{};long long b[1][3]{};out[0]=read(a);out[1]=read<long long>(b);}
        "#,
        &Options::default(),
        naga::valid::Capabilities::SHADER_INT64,
    );
    assert_eq!(
        call_tags(&wide, &wide.entry_points[0].function.body),
        [1, 2]
    );
}

#[test]
fn cuda_dependent_row_elements_keep_kernel_specialization_names_and_row_abi() {
    let (module, _) = validate(
        r#"
        template<class T> __global__ void dependent_rows(const T input[][3],int output[][2]);
        template<class U> __global__ void dependent_rows(const U(*input)[3],int(*output)[2]){unsigned lane=threadIdx.x;U value=input[lane][2];output[lane][0]=int(value);output[lane][1]=int(input[lane][0]);}
        template __global__ void dependent_rows<int>(const int[][3],int[][2]);
        template __global__ void dependent_rows<float>(const float(*)[3],int(*)[2]);
    "#,
    );
    assert_eq!(
        module
            .entry_points
            .iter()
            .map(|entry| entry.name.as_str())
            .collect::<Vec<_>>(),
        ["dependent_rows<int>", "dependent_rows<float>"]
    );
    for (_, global) in module
        .global_variables
        .iter()
        .filter(|(_, global)| global.binding.is_some())
    {
        let binding = global.binding.as_ref().unwrap().binding;
        assert!(binding < 2);
        let access = if binding == 0 {
            naga::StorageAccess::LOAD
        } else {
            naga::StorageAccess::LOAD | naga::StorageAccess::STORE
        };
        assert_eq!(global.space, naga::AddressSpace::Storage { access });
        let expected = if binding == 0 { 12 } else { 8 };
        let naga::TypeInner::Array {
            stride,
            size: naga::ArraySize::Dynamic,
            ..
        } = module.types[global.ty].inner
        else {
            panic!("expected dynamic outer rows");
        };
        assert_eq!(stride, expected);
    }
}

#[test]
fn cuda_dependent_row_elements_reject_conflicting_deduction_and_unsupported_shapes() {
    for source in [
        "template<class T> __device__ int f(T(*)[3],T){return 1;}template<class U> __device__ int f(int(*)[3],U){return 2;}__global__ void kernel(){int a[2][3]{};f(a,1);}",
        "template<class T> __device__ void f(T(*)[3],T){}__global__ void kernel(){const int a[2][3]{};f(a,1);}",
        "template<class T> __device__ void f(T(*)[3],T(*)[3]){}__global__ void kernel(){int a[2][3]{};unsigned b[2][3]{};f(a,b);}",
        "template<class T> __device__ void f(T(*)[3]){}__global__ void kernel(){int a[2][4]{};f(a);}",
        "template<class T> __device__ void f(T(*)[3]){}__global__ void kernel(){long a[1][3]{};f<long long>(a);}",
        "template<class T> __device__ void f(T(*)[3]){}__global__ void kernel(){const int a[2][3]{};f<int>(a);}",
        "template<class T> __device__ void f(T(*const rows)[3]){rows=nullptr;}__global__ void kernel(){int a[2][3]{};f(a);}",
        "template<class T,int N,int M> __device__ void f(T(*)[N][M+0]){}__global__ void kernel(){}",
        "template<class T,int N> __device__ void f(T(*)[N+1]){}__global__ void kernel(){}",
        "template<class T> __device__ void f(T(*)[sizeof(T)]){}__global__ void kernel(){}",
    ] {reject(source);}
}

#[test]
fn cuda_dependent_row_elements_keep_selected_array_type_error_instead_of_fallback() {
    let source="__device__ int choose(bool value){return 2;}template<class T> __device__ int choose(T(*rows)[3]){return 1;}__global__ void kernel(int*out){int values[2][3][3]{};out[0]=choose(values);}";
    let error = parse_str(source, &Options::default()).unwrap_err();
    assert_eq!(
        error.message,
        "template array types and array reference parameters are unsupported"
    );
}
