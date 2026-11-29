use super::helpers::validate;
use naga::front::cuda::{parse_str, Options};

#[test]
fn cuda_remquof_canonical_prototype_returns_float_and_stores_local_and_storage_quotients() {
    let (module, info) = validate(
        "__host__ __device__ float remquof(float, float, int*);
        __device__ unsigned kind(float value) { return 1u; }
        __device__ unsigned kind(int value) { return 2u; }
        __global__ void kernel(unsigned *output, int *quotients, float x, float y) {
            int quotient;
            output[0] = kind(remquof(x, y, &quotient));
            output[1] = unsigned(quotient);
            output[2] = __float_as_uint(remquof(x, y, quotients));
            output[3] = unsigned(quotients[0]);
        }",
    );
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
    fn storage_root(
        expressions: &naga::Arena<naga::Expression>,
        mut pointer: naga::Handle<naga::Expression>,
    ) -> Option<naga::Handle<naga::GlobalVariable>> {
        loop {
            match expressions[pointer] {
                naga::Expression::GlobalVariable(global) => return Some(global),
                naga::Expression::Access { base, .. }
                | naga::Expression::AccessIndex { base, .. } => pointer = base,
                _ => return None,
            }
        }
    }
    assert!(naga::proc::any_statement(&entry.body, &mut |statement| {
        if let naga::Statement::Store { pointer, .. } = statement {
            return storage_root(&entry.expressions, *pointer).is_some_and(|global| {
                module.global_variables[global].name.as_deref() == Some("quotients")
            });
        }
        false
    }));
    #[cfg(all(feature = "wgsl-in", feature = "wgsl-out"))]
    super::helpers::wgsl_roundtrip(
        &module,
        &info,
        naga::back::wgsl::WriterFlags::EXPLICIT_TYPES,
    );
}

#[test]
fn cuda_remquof_forwards_mutable_and_conditional_output_pointers() {
    let (module, info) = validate(
        "__device__ float forward(float x, float y, int *quotient) {
            return remquof(x, y, quotient);
        }
        template<class T> __device__ float selected(T x, float y, int *quotient) {
            return forward(float(x), y, quotient);
        }
        __global__ void kernel(float *output, int *quotients, float x, float y, bool choose) {
            int local;
            int *alias = &local;
            output[0] = forward(x, y, alias); output[1] = float(local);
            alias = quotients;
            output[2] = selected(3, y, alias);
            alias = choose ? quotients + 1 : quotients + 2;
            output[3] = forward(x, y, alias);
            output[4] = remquof(x, y, choose ? quotients + 3 : quotients + 4);
        }",
    );
    #[cfg(all(feature = "wgsl-in", feature = "wgsl-out"))]
    super::helpers::wgsl_roundtrip(
        &module,
        &info,
        naga::back::wgsl::WriterFlags::EXPLICIT_TYPES,
    );
    let _ = (module, info);
}

#[test]
fn cuda_remquof_captures_three_argument_effects_once_in_order() {
    let (module, _) = validate(
        "__device__ float next_x(float value) { return value; }
        __device__ float next_y(float value) { return value; }
        __device__ unsigned output_index(unsigned value) { return value; }
        __global__ void kernel(float *output, int *quotients, float x, float y) {
            unsigned cursor = 0u;
            output[0] = remquof(next_x(x++), next_y(y++), quotients + output_index(cursor++));
            output[1] = x; output[2] = y; output[3] = float(cursor);
            remquof(x, y, quotients + 1);
        }",
    );
    let mut calls = Vec::new();
    naga::proc::any_statement(&module.entry_points[0].function.body, &mut |statement| {
        if let naga::Statement::Call { function, .. } = statement {
            if let Some(name @ ("next_x" | "next_y" | "output_index")) =
                module.functions[*function].name.as_deref()
            {
                calls.push(name);
            }
        }
        false
    });
    assert_eq!(calls, ["next_x", "next_y", "output_index"]);
}

#[test]
fn cuda_remquof_second_value_argument_does_not_accept_thread_block() {
    let source = "__global__ void kernel(int *quotient) {
        remquof(1.0f, cooperative_groups::this_thread_block(), quotient);
    }";
    assert!(parse_str(source, &Options::default()).is_err());
}

#[test]
fn cuda_remquof_rejects_invalid_signatures_arguments_and_constant_contexts() {
    for source in [
        "__device__ int remquof(float,float,int*); __global__ void kernel() {}",
        "__device__ float remquof(float x,float y,int *q) { return x; } __global__ void kernel() {}",
        "__global__ void kernel(int *q) { remquof(1.0f,q); }",
        "__global__ void kernel(int *q) { remquof(1.0f,2.0f,q,q); }",
        "__global__ void kernel(float *q) { remquof(1.0f,2.0f,q); }",
        "__global__ void kernel(unsigned *q) { remquof(1.0f,2.0f,q); }",
        "__global__ void kernel(const int *q) { remquof(1.0f,2.0f,q); }",
        "__global__ void kernel(volatile int *q) { remquof(1.0f,2.0f,q); }",
        "__global__ void kernel() { remquof(1.0f,2.0f,nullptr); }",
        "__global__ void kernel(int *q) { float2 v{1,2}; remquof(v,2.0f,q); }",
        "__global__ void kernel(int *q) { float2 v{1,2}; remquof(1.0f,v,q); }",
        "__global__ void kernel(int *q) { remquof(1.0f,2.0f,cooperative_groups::this_thread_block()); }",
        "__global__ void kernel() { int q; constexpr float value=remquof(1.0f,2.0f,&q); }",
    ] {
        let error = parse_str(source, &Options::default())
            .err()
            .unwrap_or_else(|| panic!("accepted invalid CUDA: {source}"));
        let range = error.span.to_range().unwrap();
        assert!(!range.is_empty() && source.get(range).is_some(), "{error}");
    }
}
