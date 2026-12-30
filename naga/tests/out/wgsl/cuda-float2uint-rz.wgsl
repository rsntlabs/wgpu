struct type_4 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input: array<u32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u32>;
@group(0) @binding(2)
var<uniform> count: type_4;

fn forward(value: f32) -> f32 {
    return value;
}

@compute @workgroup_size(4, 1, 1)
fn convert_values(@builtin(local_invocation_id) threadIdx: vec3<u32>, @builtin(workgroup_id) blockIdx: vec3<u32>) {
    var counter: u32;
    var local: u32;
    var local_1: i32;
    var extra: i32;

    let count_1 = count.value;
    let index = (threadIdx.x + (blockIdx.x * 4u));
    if (index >= count_1) {
        return;
    }
    let base = (4u + (index * 10u));
    let _e17 = input[index];
    let value_1 = bitcast<f32>(_e17);
    counter = 0u;
    output[base] = u32(value_1);
    let _e24 = forward(value_1);
    output[u32((base + 1u))] = u32(_e24);
    let _e30 = counter;
    counter = (_e30 + u32(1i));
    output[u32((base + 2u))] = u32(value_1);
    let _e39 = counter;
    output[u32((base + 3u))] = _e39;
    if ((index & 1u) != 0u) {
        let _e48 = counter;
        counter = (_e48 + u32(1i));
        local = u32(value_1);
    } else {
        let _e54 = counter;
        counter = (_e54 + u32(1i));
        local = u32(value_1);
    }
    let _e61 = local;
    output[u32((base + 4u))] = _e61;
    let _e66 = counter;
    output[u32((base + 5u))] = _e66;
    output[u32((base + 6u))] = u32(f32(16777217u));
    output[u32((base + 7u))] = u32(f32(2147483649u));
    output[u32((base + 8u))] = u32(f32(true));
    local_1 = 7i;
    extra = i32();
    extra = 3i;
    let _e98 = local_1;
    let _e99 = extra;
    output[u32((base + 9u))] = u32((_e98 + _e99));
}
