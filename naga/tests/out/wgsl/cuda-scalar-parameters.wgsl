struct type_1 {
    value: f32,
}

@group(0) @binding(0)
var<uniform> factor_1: type_1;
@group(0) @binding(1)
var<storage> input: array<f32>;
@group(0) @binding(2)
var<storage, read_write> output: array<f32>;

@compute @workgroup_size(1, 1, 1)
fn scale(@builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var factor: f32;

    let _e3 = factor_1.value;
    factor = _e3;
    let _e5 = factor;
    factor = (_e5 * 2f);
    let _e12 = input[u32(threadIdx.x)];
    let _e13 = factor;
    output[u32(threadIdx.x)] = (_e12 * _e13);
}
