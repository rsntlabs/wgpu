use super::helpers::validate_with_options_and_capabilities;
use naga::front::cuda::{parse_str, Options};
use naga::valid::Capabilities;

fn roundtrip(source: &str) {
    let (module, info) = validate_with_options_and_capabilities(
        source,
        &Options {
            workgroup_size: [4, 1, 1],
            ..Options::default()
        },
        Capabilities::empty(),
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
fn cuda_uniform_return_guards_allow_later_direct_barriers() {
    for source in [
        "__global__ void kernel(unsigned enabled) { if (!enabled) return; __syncthreads(); }",
        "__global__ void kernel(unsigned tiles) { if (blockIdx.x >= tiles) return; __syncthreads(); }",
        "__global__ void kernel(unsigned enabled, unsigned tiles) { if (enabled) { if (blockIdx.x >= tiles) return; } __syncthreads(); }",
        "__global__ void kernel(unsigned enabled, unsigned tiles) {
            unsigned limit = enabled;
            if (!enabled) return;
            limit += tiles;
            if (limit) __syncthreads();
        }",
    ] { roundtrip(source); }
}

#[test]
fn cuda_uniform_return_guards_propagate_through_synchronizing_helpers() {
    for source in [
        "__device__ void sync() { __syncthreads(); } __global__ void kernel(unsigned enabled) { if (!enabled) return; sync(); }",
        "__device__ void sync(unsigned enabled) { if (!enabled) return; __syncthreads(); } __global__ void kernel(unsigned enabled) { sync(enabled); }",
        "__device__ void sync(unsigned enabled); __global__ void kernel(unsigned enabled) { sync(enabled); __syncthreads(); } __device__ void sync(unsigned renamed) { if (!renamed) return; __syncthreads(); }",
        "__device__ void visit(unsigned lane) { __syncthreads(); if (lane) return; } __global__ void kernel() { visit(threadIdx.x); __syncthreads(); }",
        "__device__ unsigned visit(unsigned lane) { if (lane) return 7u; return 3u; } __device__ void sync() { __syncthreads(); } __global__ void kernel(unsigned *out) { out[threadIdx.x]=visit(threadIdx.x); sync(); }",
    ] { roundtrip(source); }
}

#[test]
fn cuda_uniform_return_guards_keep_nested_and_interprocedural_divergence_rejected() {
    for source in [
        "__global__ void kernel(unsigned enabled) { if (enabled) { if (threadIdx.x == 0u) return; } __syncthreads(); }",
        "__global__ void kernel(unsigned enabled) { if (enabled || threadIdx.x == 0u) return; __syncthreads(); }",
        "__global__ void kernel(unsigned enabled) {
            unsigned limit = enabled;
            if (!enabled) return;
            limit += threadIdx.x;
            if (limit == 1u) return;
            __syncthreads();
        }",
        "__global__ void kernel(unsigned enabled) { while (enabled) { return; } __syncthreads(); }",
        "__global__ void kernel(unsigned enabled) { switch (enabled) { case 0u: return; default: break; } __syncthreads(); }",
        "__device__ void sync() { __syncthreads(); } __global__ void kernel(unsigned enabled) { if (enabled) { if (threadIdx.x) return; } sync(); }",
        "__device__ void sync(unsigned enabled) { if (!enabled) return; __syncthreads(); } __global__ void kernel() { sync(threadIdx.x); }",
        "__device__ void sync(unsigned enabled) { if (!enabled) return; __syncthreads(); } __global__ void first(unsigned enabled) { sync(enabled); } __global__ void second() { sync(threadIdx.x); }",
        "__device__ unsigned gate(unsigned lane) { if (lane) return 1u; return 0u; } __global__ void kernel() { if (!gate(threadIdx.x)) return; __syncthreads(); }",
    ] {
        let error = parse_str(source, &Options::default()).unwrap_err();
        assert!(error.message.contains("CUDA barriers require"), "{source}: {error}");
        let range = error.span.to_range().unwrap();
        assert!(!range.is_empty() && source.get(range).is_some(), "{source}: {error}");
    }
}
