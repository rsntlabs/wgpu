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
    var complement_mask: u32;
    var local_5: u32;
    var local_6: u32;
    var local_7: u32;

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
    local = u32((base + 1u));
    let _e43 = local;
    output[_e43] = ((bits & u32(2147483647i)) | (bits & u32((-(2147483647i) - 1i))));
    let _e45 = kind(signed_value);
    local_1 = u32((base + 2u));
    let _e50 = local_1;
    output[_e50] = _e45;
    let _e52 = kind_1(bits);
    local_2 = u32((base + 3u));
    let _e57 = local_2;
    output[_e57] = _e52;
    local_3 = u32((base + 4u));
    let _e67 = local_3;
    output[_e67] = u32((signed_value >> u32(31i)));
    local_4 = u32((base + 5u));
    let _e75 = local_4;
    output[_e75] = (bits >> 31u);
    complement_mask = 4294967295u;
    let _e79 = complement_mask;
    local_6 = u32((base + 6u));
    let _e85 = local_6;
    output[_e85] = (bits ^ _e79);
    let _e87 = cursor;
    local_7 = u32((base + 7u));
    let _e92 = local_7;
    output[_e92] = _e87;
}
