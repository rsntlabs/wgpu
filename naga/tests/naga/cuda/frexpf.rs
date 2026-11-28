use super::helpers::validate;
use naga::front::cuda::{parse_str, Options};

#[test]
fn cuda_frexpf_returns_float_and_writes_local_and_storage_integer_exponents() {
    let (module,info)=validate(
        "__host__ __device__ float frexpf(float,int*);
        __device__ float forwarded(float value,int *exponent) { return frexpf(value,exponent); }
        __device__ unsigned kind(float value) { return 1u; } __device__ unsigned kind(int value) { return 2u; }
        __global__ void kernel(unsigned *output,int *exponents,float value,bool choose) {
            int exponent;
            output[0]=kind(frexpf(value,&exponent)); output[1]=unsigned(exponent);
            output[2]=__float_as_uint(forwarded(value,exponents));
            output[3]=__float_as_uint(frexpf(3,choose ? exponents : exponents+1));
        }");
    let entry = &module.entry_points[0].function;
    assert!(naga::proc::any_statement(&entry.body, &mut |statement| {
        if let naga::Statement::Call {
            function,
            arguments,
            ..
        } = statement
        {
            if module.functions[*function].name.as_deref() == Some("kind") {
                assert_eq!(
                    info.get_entry_point(0)[arguments[0]]
                        .ty
                        .inner_with(&module.types),
                    &naga::TypeInner::Scalar(naga::Scalar::F32)
                );
                return true;
            }
        }
        false
    }));
    #[cfg(all(feature = "wgsl-in", feature = "wgsl-out"))]
    super::helpers::wgsl_roundtrip(
        &module,
        &info,
        naga::back::wgsl::WriterFlags::EXPLICIT_TYPES,
    );
    let _ = info;
}

#[test]
fn cuda_frexpf_evaluates_value_and_pointer_arguments_once() {
    let (module, _) = validate(
        "__device__ float next(float value) { return value; }
        __global__ void kernel(float *output,int *exponents,float value) {
            unsigned cursor=0u;
            output[0]=frexpf(next(value++),exponents+cursor++);
            output[1]=float(cursor); output[2]=value;
        }",
    );
    let mut calls = 0;
    naga::proc::any_statement(&module.entry_points[0].function.body, &mut |statement| {
        if let naga::Statement::Call { function, .. } = statement {
            if module.functions[*function].name.as_deref() == Some("next") {
                calls += 1;
            }
        }
        false
    });
    assert_eq!(calls, 1);
}

#[test]
fn cuda_frexpf_rejects_invalid_signatures_results_and_output_pointers() {
    for source in [
        "__device__ int frexpf(float,int*); __global__ void kernel() {}",
        "__device__ float frexpf(float x,int *p) { return x; } __global__ void kernel() {}",
        "__global__ void kernel() { frexpf(1.0f); }",
        "__global__ void kernel(int *p) { frexpf(1.0f,p,p); }",
        "__global__ void kernel(float *p) { frexpf(1.0f,p); }",
        "__global__ void kernel(unsigned *p) { frexpf(1.0f,p); }",
        "__global__ void kernel(const int *p) { frexpf(1.0f,p); }",
        "__global__ void kernel() { frexpf(1.0f,nullptr); }",
        "__global__ void kernel(int *p) { float2 v{1,2}; frexpf(v,p); }",
        "__global__ void kernel() { int e; constexpr float value=frexpf(1.0f,&e); }",
    ] {
        let error = parse_str(source, &Options::default())
            .err()
            .unwrap_or_else(|| panic!("accepted invalid CUDA: {source}"));
        let range = error.span.to_range().unwrap();
        assert!(!range.is_empty() && source.get(range).is_some(), "{error}");
    }
}
