#![cfg(feature = "cuda-in")]

use super::helpers::validate;

const SAXPY: &str = "__global__ void saxpy(float a, float *x, float *y, int n) {
    int i = blockIdx.x * blockDim.x + threadIdx.x;
    if (i < n) {
        float sum = 0.0f;
        for (int j = 0; j < n; j++) {
            sum += x[j] * y[j];
            if (sum > 100.0f) {
                sum = 100.0f;
            }
        }
        y[i] = a * x[i] + sum;
    }
}";

/// Unnamed scratch locals used to lower lvalue captures must be promoted to
/// the stored expressions, so backend output has no copy chains.
#[test]
fn cuda_scratch_copy_temporaries_are_promoted() {
    let (module, _) = validate(SAXPY);
    let function = &module.entry_points[0].function;
    assert!(
        function
            .local_variables
            .iter()
            .all(|(_, local)| local.name.is_some()),
        "unnamed scratch local remains: {:?}",
        function
            .local_variables
            .iter()
            .filter(|(_, local)| local.name.is_none())
            .map(|(handle, _)| handle)
            .collect::<Vec<_>>()
    );
    let names: Vec<_> = function
        .local_variables
        .iter()
        .filter_map(|(_, local)| local.name.as_deref())
        .collect();
    assert!(names.contains(&"sum") && names.contains(&"j"));
}

/// Named locals keep their storage when they are mutated more than once.
#[test]
fn cuda_mutated_named_locals_keep_storage() {
    let (module, _) = validate(
        "__global__ void kernel(int *out) { int value = 1; value = value + 2; out[0] = value; }",
    );
    let function = &module.entry_points[0].function;
    let local = function
        .local_variables
        .iter()
        .find(|(_, local)| local.name.as_deref() == Some("value"))
        .map(|(handle, _)| handle)
        .unwrap();
    let stores = naga::proc::any_statement(&function.body, &mut |statement| {
        matches!(*statement, naga::Statement::Store { pointer, .. }
            if matches!(function.expressions[pointer], naga::Expression::LocalVariable(l) if l == local))
    });
    assert!(stores);
}

/// A constant stored in a scratch local keeps its storage, so a constant
/// out-of-bounds index is not exposed at the use site.
#[test]
fn cuda_constant_scratch_values_keep_storage() {
    let (module, _) = validate(
        "__global__ void kernel(int *output) { int &saved = output[-1]; output[0] = saved; }",
    );
    let function = &module.entry_points[0].function;
    assert!(
        function
            .local_variables
            .iter()
            .any(|(_, local)| local.name.is_none()),
        "constant scratch value should keep storage"
    );
    #[cfg(all(feature = "wgsl-in", feature = "wgsl-out"))]
    {
        let info = naga::valid::Validator::new(
            naga::valid::ValidationFlags::all(),
            naga::valid::Capabilities::empty(),
        )
        .validate(&module)
        .unwrap();
        super::helpers::wgsl_roundtrip(
            &module,
            &info,
            naga::back::wgsl::WriterFlags::EXPLICIT_TYPES,
        );
    }
}
