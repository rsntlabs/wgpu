struct type_3 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input: array<u32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u32>;
@group(0) @binding(2)
var<uniform> count: type_3;

fn kind(value: i32) -> u32 {
    return 1u;
}

fn kind_1(value_1: u32) -> u32 {
    return 2u;
}

fn signed_word(value_2: u32) -> i32 {
    return i32(value_2);
}

@compute @workgroup_size(4, 1, 1)
fn stdint_words(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var cursor: u32;
    var complement_mask: u32;

    let count_1 = count.value;
    let index = ((blockIdx.x * 4u) + threadIdx.x);
    if (index >= count_1) {
        return;
    }
    cursor = index;
    let _e12 = cursor;
    cursor = (_e12 + u32(1i));
    let bits = input[_e12];
    let signed_value = signed_word(bits);
    let base = (4u + (index * 8u));
    output[base] = (u32(signed_value) & 4294967295u);
    output[u32((base + 1u))] = ((bits & u32(2147483647i)) | (bits & u32((-(2147483647i) - 1i))));
    let _e43 = kind(signed_value);
    output[u32((base + 2u))] = _e43;
    let _e48 = kind_1(bits);
    output[u32((base + 3u))] = _e48;
    output[u32((base + 4u))] = u32((signed_value >> u32(31i)));
    output[u32((base + 5u))] = (bits >> 31u);
    complement_mask = 4294967295u;
    let _e69 = complement_mask;
    output[u32((base + 6u))] = (bits ^ _e69);
    let _e75 = cursor;
    output[u32((base + 7u))] = _e75;
}
