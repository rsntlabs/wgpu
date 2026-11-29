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
fn cuda_inline_hint_accepts_hint_and_ordinary_inline_in_either_header_order() {
    for header in [
        "__inline_hint__ __device__ int",
        "__device__ int __inline_hint__",
        "inline __inline_hint__ __device__ int",
        "__inline_hint__ inline __device__ int",
        "__inline__ __device__ __inline_hint__ int",
        "__device__ __inline_hint__ int __inline",
        "static __host__ __device__ __inline_hint__ int",
    ] {
        let (module,_)=validate(&format!("{header} helper(int value){{return value+7;}}__global__ void inline_hint_runtime(int*out){{out[0]=helper(3);}}"));
        let (_, helper) = module
            .functions
            .iter()
            .find(|(_, f)| f.name.as_deref() == Some("helper"))
            .unwrap();
        assert_eq!(
            module.types[helper.result.as_ref().unwrap().ty].inner,
            naga::TypeInner::Scalar(naga::Scalar::I32)
        );
    }
}

#[test]
fn cuda_inline_hint_merges_split_annotations_and_replays_templates_and_indirect_helpers() {
    validate(
        r#"
        inline __device__ int first(int value);
        __inline_hint__ __device__ int first(int value);
        __device__ int first(int value){return value+7;}
        __inline_hint__ __device__ int second(int value);
        __inline __device__ int second(int value);
        __device__ int second(int value){return value+11;}
        template<class T> __inline_hint__ __device__ T copied(T value);
        template<class U> inline __device__ U copied(U value){return value;}
        __inline_hint__ __device__ int step(unsigned&counter);
        __device__ __inline__ int step(unsigned&counter){return int(++counter);}
        __device__ __inline_hint__ float fabsf(float value);
        __global__ void inline_hint_runtime(unsigned*out){unsigned counter=0u;out[0]=unsigned(first(3));out[1]=unsigned(second(5));out[2]=copied(17u);out[3]=unsigned(step(counter));out[4]=counter;out[5]=unsigned(fabsf(-19.0f));}
    "#,
    );
}

#[test]
fn cuda_inline_hint_is_advisory_and_preserves_normal_call_and_binding_shape() {
    let mut control = None;
    for annotation in ["", "__inline_hint__", "inline __inline_hint__"] {
        let source=format!("__device__ {annotation} int helper(int value){{return value+7;}}__global__ void inline_hint_runtime(const int*input,int*out){{out[0]=helper(input[0]);}}");
        let (module, _) = validate(&source);
        let mut calls = 0;
        naga::proc::any_statement(&module.entry_points[0].function.body, &mut |statement| {
            calls += usize::from(matches!(statement, naga::Statement::Call { .. }));
            false
        });
        let shape = (
            module.functions.len(),
            calls,
            module
                .global_variables
                .iter()
                .map(|(_, g)| (g.binding, g.space))
                .collect::<Vec<_>>(),
        );
        if let Some(ref expected) = control {
            assert_eq!(&shape, expected);
        } else {
            control = Some(shape);
        }
        assert_eq!(calls, 1, "hint must not force substitution");
    }
}

#[test]
fn cuda_inline_hint_conflicts_with_force_and_noinline_even_across_redeclarations() {
    for mode in ["__forceinline__", "__noinline__"] {
        for header in [
            format!("__inline_hint__ {mode}"),
            format!("{mode} __inline_hint__"),
            format!("inline __inline_hint__ {mode}"),
        ] {
            reject(&format!(
                "__device__ {header} int helper(){{return 1;}}__global__ void kernel(){{}}"
            ));
        }
        for declarations in [
            format!("__device__ __inline_hint__ int helper();__device__ {mode} int helper(){{return 1;}}"),
            format!("__device__ {mode} int helper();__device__ __inline_hint__ int helper(){{return 1;}}"),
            format!("__device__ inline int helper();__device__ __inline_hint__ int helper();__device__ {mode} int helper(){{return 1;}}"),
            format!("template<class T> __device__ __inline_hint__ T helper(T value);template<class U> __device__ {mode} U helper(U value){{return value;}}"),
        ] {reject(&format!("{declarations} __global__ void kernel(){{}}"));}
    }
}

#[test]
fn cuda_inline_hint_is_reserved_and_rejected_outside_supported_helper_scope() {
    for source in [
        "__device__ __inline_hint__ __inline_hint__ int helper(){return 1;}__global__ void kernel(){}",
        "__inline_hint__ __global__ void kernel(){}",
        "inline __inline_hint__ __global__ void kernel(){}",
        "__global__ void kernel(){__inline_hint__ int value=1;}",
        "__device__ int helper(__inline_hint__ int value){return value;}__global__ void kernel(){}",
        "__device__ int helper(int value)__inline_hint__{return value;}__global__ void kernel(){}",
        "__global__ void kernel(){int __inline_hint__=1;}",
        "using Alias=__inline_hint__ int;__global__ void kernel(){}",
    ] {reject(source);}
}
