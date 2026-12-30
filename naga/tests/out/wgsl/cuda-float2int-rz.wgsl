struct type_5 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input: array<u32>;
@group(0) @binding(1)
var<storage, read_write> output: array<i32>;
@group(0) @binding(2)
var<uniform> count: type_5;

fn forward(value: f32) -> f32 {
    return value;
}

@compute @workgroup_size(4, 1, 1)
fn convert_values(@builtin(local_invocation_id) threadIdx: vec3<u32>, @builtin(workgroup_id) blockIdx: vec3<u32>) {
    var counter: u32;
    var local: i32;
    var local_1: i32;
    var extra: i32;

    let count_1 = count.value;
    let index = (threadIdx.x + (blockIdx.x * 4u));
    if (index >= count_1) {
        return;
    }
    let base = (4u + (index * 8u));
    let _e17 = input[index];
    let value_1 = bitcast<f32>(_e17);
    counter = 0u;
    output[base] = i32(value_1);
    let _e24 = forward(value_1);
    output[u32((base + 1u))] = i32(_e24);
    let _e30 = counter;
    counter = (_e30 + u32(1i));
    output[u32((base + 2u))] = i32(value_1);
    let _e39 = counter;
    output[u32((base + 3u))] = i32(_e39);
    if ((index & 1u) != 0u) {
        let _e49 = counter;
        counter = (_e49 + u32(1i));
        local = i32(value_1);
    } else {
        let _e55 = counter;
        counter = (_e55 + u32(1i));
        local = i32(value_1);
    }
    let _e62 = local;
    output[u32((base + 4u))] = _e62;
    let _e67 = counter;
    output[u32((base + 5u))] = i32(_e67);
    output[u32((base + 6u))] = i32(f32(16777217i));
    local_1 = 7i;
    extra = i32();
    extra = 3i;
    let _e86 = local_1;
    let _e87 = extra;
    output[u32((base + 7u))] = (_e86 + _e87);
}
