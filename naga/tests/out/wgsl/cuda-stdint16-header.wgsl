enable wgpu_int16;

struct type_5 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input: array<i16>;
@group(0) @binding(1)
var<storage, read_write> output: array<u16>;
@group(0) @binding(2)
var<uniform> count: type_5;

@compute @workgroup_size(4, 1, 1)
fn copy_halfwords(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var local: u32;

    let count_1 = count.value;
    let index = ((blockIdx.x * 4u) + threadIdx.x);
    if (index >= count_1) {
        return;
    }
    let _e13 = input[index];
    local = u32((2u + index));
    let _e19 = local;
    output[_e19] = u16(_e13);
}
