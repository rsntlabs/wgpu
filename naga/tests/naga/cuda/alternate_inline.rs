use super::helpers::validate;
use naga::front::cuda::{parse_str, Options};

fn reject(source: &str) -> naga::front::cuda::ParseError {
    let error = parse_str(source, &Options::default()).unwrap_err();
    let range = error.span.to_range().unwrap();
    assert!(
        !range.is_empty() && source.get(range).is_some(),
        "{source}: {error}"
    );
    error
}

#[test]
fn cuda_alternate_inline_accepts_both_spellings_in_each_function_header_position() {
    for spelling in ["__inline__", "__inline"] {
        for header in [
            format!("{spelling} __device__ int"),
            format!("{spelling} int __device__"),
            format!("__device__ {spelling} int"),
            format!("__device__ int {spelling}"),
            format!("int {spelling} __device__"),
            format!("int __device__ {spelling}"),
        ] {
            let (module,_)=validate(&format!("{header} helper(int value){{return value+1;}}__global__ void kernel(int*out){{out[0]=helper(3);}}"));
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
}

#[test]
fn cuda_alternate_inline_redeclarations_templates_and_macro_expansion_share_inline_policy() {
    validate(
        r#"
        #define INLINE __inline__
        static __host__ __device__ INLINE int plus(int value);
        static __device__ __host__ __inline int plus(int value){return value+7;}
        inline __device__ int same(int value);
        __device__ int __inline__ same(int value){return value+11;}
        template<class T> __inline __device__ T copied(T value){return value;}
        __device__ __inline__ int step(unsigned&counter){return int(++counter);}
        __inline __global__ void inline_compatibility(int*out){unsigned counter=0u;out[0]=plus(3);out[1]=same(5);out[2]=copied(17);out[3]=step(counter);out[4]=int(counter);}
    "#,
    );
}

#[test]
fn cuda_alternate_inline_keeps_canonical_duplicate_and_cuda_conflict_diagnostics() {
    for (header, expected) in [
        (
            "inline __inline__ __device__ int",
            "duplicate inline specifier",
        ),
        (
            "__inline __inline__ __device__ int",
            "duplicate inline specifier",
        ),
        (
            "__inline__ __inline__ __device__ int",
            "duplicate inline specifier",
        ),
        (
            "__inline__ __forceinline__ __device__ int",
            "duplicate or incompatible inlining specifiers",
        ),
        (
            "__noinline__ __inline __device__ int",
            "incompatible inlining specifiers",
        ),
    ] {
        let error = reject(&format!(
            "{header} helper(){{return 1;}}__global__ void kernel(){{}}"
        ));
        assert_eq!(error.message, expected, "{header}: {error}");
    }
    for source in [
        "__device__ __inline__ int helper();__device__ __noinline__ int helper(){return 1;}__global__ void kernel(){}",
        "__device__ __forceinline__ int helper();__device__ __inline int helper(){return 1;}__global__ void kernel(){}",
    ] {
        let error = reject(source);
        assert_eq!(error.message, "incompatible inlining specifiers in helper redeclaration", "{source}: {error}");
    }
}

#[test]
fn cuda_alternate_inline_is_reserved_and_not_a_local_or_trailing_specifier() {
    for spelling in ["__inline__", "__inline"] {
        for source in [
            format!("__global__ void kernel(){{{spelling} int value=1;}}"),
            format!("__device__ int helper({spelling} int value){{return value;}}__global__ void kernel(){{}}"),
            format!("__device__ int helper(int value){spelling}{{return value;}}__global__ void kernel(){{}}"),
            format!("using Alias={spelling} int;__global__ void kernel(){{}}"),
            format!("__global__ void kernel(){{int {spelling}=1;}}"),
        ] {reject(&source);}
    }
}
