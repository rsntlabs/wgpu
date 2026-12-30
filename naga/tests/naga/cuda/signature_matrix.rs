#![cfg(feature = "cuda-in")]

use naga::front::cuda::{parse_str, Options};

use super::helpers::validate;

/// The broad matrix of device-helper signatures the frontend accepts.
#[test]
fn cuda_device_helper_accepts_the_supported_signature_matrix() {
    let cases = [
        // Scalar, vector, record, and dim3 by value and by reference.
        "__device__ int f(int v) { return v; } __global__ void k(int *o) { o[0] = f(1); }",
        "__device__ float2 f(float2 v) { return v; } __global__ void k(float *o) { float2 v; v.x = 1.0f; v.y = 2.0f; o[0] = f(v).x; }",
        "struct P { int x; }; __device__ P f(P p) { return p; } __global__ void k(int *o) { P p; p.x = 1; o[0] = f(p).x; }",
        "__device__ dim3 f(dim3 d) { return d; } __global__ void k(int *o) { o[0] = f(dim3(1, 2, 3)).x; }",
        "__device__ int f(int &r) { return ++r; } __global__ void k(int *o) { int v = 1; o[0] = f(v); }",
        "__device__ int f(const int &r) { return r; } __global__ void k(int *o) { int v = 1; o[0] = f(v); }",
        // Pointer parameters, including grouped pointer-to-array.
        "__device__ int f(const int *p) { return *p; } __global__ void k(int *o) { o[0] = f(o); }",
        "__device__ int f(int a[]) { return a[0]; } __global__ void k(int *o) { o[0] = f(o); }",
        "__device__ void f(int (*a)[4]) { (*a)[0] = 1; } __global__ void k(int *o) { int x[4]; f(&x); o[0] = x[0]; }",
        // Overloads by type, and value/reference qualification rules.
        "__device__ int f(int x) { return x; } __device__ int f(float x) { return int(x); } __global__ void k(int *o) { o[0] = f(1); o[1] = f(1.5f); }",
        // Default arguments, noexcept, templates.
        "__device__ int f(int a, int b = 5) { return a + b; } __global__ void k(int *o) { o[0] = f(1); o[1] = f(1, 2); }",
        "__device__ int f(int x) noexcept { return x; } __global__ void k(int *o) { o[0] = f(1); }",
        "template<class T> __device__ T f(T v) { return v; } __global__ void k(int *o) { o[0] = f(3); }",
        // Nested calls and multidimensional array parameters.
        "__device__ int f(int x) { return x; } __global__ void k(int *o) { o[0] = f(f(2)); }",
        "__device__ int f(int a[4][4]) { return a[0][0]; } __global__ void k(int *o) { int x[4][4]; o[0] = f(x); }",
    ];
    for source in cases {
        validate(source);
    }
}

/// Signatures that need indirect calls or pointer-returning functions have no
/// portable Naga IR representation and are rejected with clear diagnostics.
#[test]
fn cuda_device_helper_rejects_unrepresentable_signatures_cleanly() {
    let cases = [
        (
            "__device__ int *f(int *p) { return p; } __global__ void k(int *o) { o[0] = *f(o); }",
            "expected an identifier",
        ),
        (
            "__device__ int &f(int &x) { return x; } __global__ void k(int *o) { int v = 1; o[0] = f(v); }",
            "expected an identifier",
        ),
        (
            "__device__ int f(int (&a)[4]) { return a[0]; } __global__ void k(int *o) { int x[4]; o[0] = f(x); }",
            "grouped pointer-to-array",
        ),
        (
            "__device__ int f(int **p) { return 0; } __global__ void k(int *o) { f(&o); }",
            "nested pointer",
        ),
        (
            "__device__ int call(int (*f)(int), int v) { return f(v); } __global__ void k(int *o) { o[0] = 1; }",
            "grouped pointer-to-array",
        ),
        (
            "__device__ void f(int *p, ...) {} __global__ void k(int *o) { f(o); }",
            "expected a scalar type",
        ),
    ];
    for (source, message) in cases {
        let error = parse_str(source, &Options::default()).unwrap_err();
        assert!(
            error.message.contains(message),
            "{source}: expected `{message}` in `{error}`"
        );
        let range = error.span.to_range().unwrap();
        assert!(!range.is_empty(), "{source}: {error}");
        assert!(source.get(range).is_some(), "{source}: {error}");
    }
}
