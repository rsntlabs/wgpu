use super::helpers::validate;
use naga::front::cuda::{parse_str, Options};

#[test]
fn cuda_modff_returns_float_and_writes_writable_local_or_storage_integral_parts() {
    let (module,info)=validate(
        "__host__ __device__ float modff(float,float*);
        __device__ float forward(float value,float *whole) { return modff(value,whole); }
        __device__ unsigned kind(float value) { return 1u; } __device__ unsigned kind(int value) { return 2u; }
        __global__ void kernel(float *output,float value,bool choose) {
            float whole;
            output[0]=float(kind(modff(value,&whole))); output[1]=whole;
            output[2]=forward(3,choose ? output+3 : output+4);
            float alias=value; output[5]=modff(alias,&alias); output[6]=alias;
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
fn cuda_modff_captured_arguments_run_once_and_calls_remain_nonconstant() {
    let (module, _) = validate(
        "__device__ float next(float value) { return value; }
        __global__ void kernel(float *output,float value) {
            unsigned cursor=1u; output[0]=modff(next(value++),output+cursor++);
            output[2]=float(cursor); output[3]=value;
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
    for source in [
        "__device__ int modff(float,float*); __global__ void kernel() {}",
        "__device__ float modff(float value,float *out) { return value; } __global__ void kernel() {}",
        "__global__ void kernel() { modff(1.0f); }",
        "__global__ void kernel(float *p) { modff(1.0f,p,p); }",
        "__global__ void kernel(int *p) { modff(1.0f,p); }",
        "__global__ void kernel(const float *p) { modff(1.0f,p); }",
        "__global__ void kernel() { modff(1.0f,nullptr); }",
        "__global__ void kernel(float *p) { float2 v{1,2}; modff(v,p); }",
        "__global__ void kernel() { float whole; constexpr float f=modff(1.0f,&whole); }",
    ] { assert!(parse_str(source,&Options::default()).is_err(),"{source}"); }
}

#[cfg(all(feature = "wgsl-in", feature = "wgsl-out"))]
#[test]
fn cuda_modff_literal_nonfinite_outputs_roundtrip_wgsl() {
    let (module, info) = validate(
        "__global__ void kernel(unsigned *output) {
            float whole;
            output[0] = __float_as_uint(modff(__uint_as_float(0xff800000u), &whole));
            output[1] = __float_as_uint(whole);
            output[2] = __float_as_uint(modff(__uint_as_float(0x7f800001u), &whole));
            output[3] = __float_as_uint(whole);
        }",
    );
    super::helpers::wgsl_roundtrip(
        &module,
        &info,
        naga::back::wgsl::WriterFlags::EXPLICIT_TYPES,
    );
}
