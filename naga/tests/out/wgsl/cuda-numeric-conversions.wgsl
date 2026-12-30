struct type_3 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input: array<f32>;
@group(0) @binding(1)
var<storage, read_write> output: array<f32>;
@group(0) @binding(2)
var<uniform> n: type_3;

@compute @workgroup_size(1, 1, 1)
fn convert(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var offset: f32;

    let n_1 = n.value;
    let i = i32(((blockIdx.x * 1u) + threadIdx.x));
    if (u32(i) < n_1) {
        offset = f32(i);
        let _e18 = input[u32(i)];
        let _e19 = offset;
        output[u32(i)] = (_e18 + _e19);
    }
}
