struct type_3 {
    value: u32,
}

@group(0) @binding(0)
var<storage> a: array<f32>;
@group(0) @binding(1)
var<storage> b: array<f32>;
@group(0) @binding(2)
var<storage, read_write> out: array<f32>;
@group(0) @binding(3)
var<uniform> n: type_3;

@compute @workgroup_size(1, 1, 1)
fn add(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    let n_1 = n.value;
    let i = ((blockIdx.x * 1u) + threadIdx.x);
    if (i < n_1) {
        let _e13 = a[i];
        let _e16 = b[i];
        out[i] = (_e13 + _e16);
    }
}
