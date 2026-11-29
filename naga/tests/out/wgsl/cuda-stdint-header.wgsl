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
    var local: u32;
    var local_1: u32;
    var local_2: u32;
    var local_3: u32;
    var local_4: u32;
    var local_5: u32;
    var local_6: u32;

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
    output[base] = u32(signed_value);
    local = u32((base + 1u));
    let _e31 = local;
    output[_e31] = bits;
    let _e33 = kind(signed_value);
    local_1 = u32((base + 2u));
    let _e38 = local_1;
    output[_e38] = _e33;
    let _e40 = kind_1(bits);
    local_2 = u32((base + 3u));
    let _e45 = local_2;
    output[_e45] = _e40;
    local_3 = u32((base + 4u));
    let _e55 = local_3;
    output[_e55] = u32((signed_value >> u32(31i)));
    local_4 = u32((base + 5u));
    let _e63 = local_4;
    output[_e63] = (bits >> 31u);
    local_5 = u32((base + 6u));
    let _e70 = local_5;
    output[_e70] = ~(bits);
    let _e72 = cursor;
    local_6 = u32((base + 7u));
    let _e77 = local_6;
    output[_e77] = _e72;
}
