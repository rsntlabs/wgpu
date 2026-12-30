struct type_3 {
    value: u32,
}

@group(0) @binding(0)
var<storage, read_write> output: array<u32>;
@group(0) @binding(1)
var<storage> input: array<u32>;
@group(0) @binding(2)
var<uniform> count: type_3;
@group(0) @binding(0)
var<storage, read_write> output_1: array<f32>;
@group(0) @binding(1)
var<storage> input_1: array<f32>;
@group(0) @binding(2)
var<uniform> count_1: type_3;

fn copied_unsigned(value: u32) -> u32 {
    return value;
}

fn copied_float(value_1: f32) -> f32 {
    return value_1;
}

@compute @workgroup_size(4, 1, 1)
fn copy_typed_unsigned(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    let count_2 = count.value;
    let index = ((blockIdx.x * 4u) + threadIdx.x);
    if (index < count_2) {
        let _e13 = input[index];
        let _e14 = copied_unsigned(_e13);
        output[index] = _e14;
    }
}

@compute @workgroup_size(4, 1, 1)
fn copy_typed_float(@builtin(workgroup_id) blockIdx_1: vec3<u32>, @builtin(local_invocation_id) threadIdx_1: vec3<u32>) {
    let count_3 = count_1.value;
    let index_1 = ((blockIdx_1.x * 4u) + threadIdx_1.x);
    if (index_1 < count_3) {
        let _e13 = input_1[index_1];
        let _e14 = copied_float(_e13);
        output_1[index_1] = _e14;
    }
}
