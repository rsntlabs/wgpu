struct type_4 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input: array<i32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u32>;
@group(0) @binding(2)
var<uniform> count: type_4;

fn maximum(a: i32, b: i32, c: i32) -> i32 {
    return max(max(a, b), c);
}

fn minimum(a_1: i32, b_1: i32, c_1: i32) -> i32 {
    return min(min(a_1, b_1), c_1);
}

@compute @workgroup_size(4, 1, 1)
fn select_minmax(@builtin(local_invocation_id) threadIdx: vec3<u32>, @builtin(workgroup_id) blockIdx: vec3<u32>) {
    var local: u32;
    var local_1: u32;
    var local_2: u32;
    var local_3: u32;
    var local_4: u32;
    var local_5: u32;
    var counter: u32;
    var local_6: u32;
    var local_7: i32;
    var local_8: i32;
    var local_9: i32;
    var local_10: u32;
    var local_11: u32;
    var local_12: i32;
    var local_13: i32;
    var local_14: i32;
    var local_15: u32;
    var cursor: u32;
    var local_16: u32;
    var local_17: u32;
    var local_18: u32;
    var local_19: u32;
    var local_20: bool;

    let count_1 = count.value;
    let index = (threadIdx.x + (blockIdx.x * 4u));
    if (index >= count_1) {
        return;
    }
    let base = (4u + (index * 12u));
    local = u32((index * 3u));
    let _e19 = local;
    let a_2 = input[_e19];
    local_1 = u32(((index * 3u) + 1u));
    let _e29 = local_1;
    let b_2 = input[_e29];
    local_2 = u32(((index * 3u) + 2u));
    let _e38 = local_2;
    let c_2 = input[_e38];
    output[base] = u32(max(max(a_2, b_2), c_2));
    local_3 = u32((base + 1u));
    let _e53 = local_3;
    output[_e53] = u32(min(min(a_2, b_2), c_2));
    let _e55 = maximum(a_2, b_2, c_2);
    local_4 = u32((base + 2u));
    let _e61 = local_4;
    output[_e61] = u32(_e55);
    let _e63 = minimum(a_2, b_2, c_2);
    local_5 = u32((base + 3u));
    let _e69 = local_5;
    output[_e69] = u32(_e63);
    counter = 0u;
    let _e73 = counter;
    counter = (_e73 + u32(1i));
    local_7 = ((i32(_e73) * 3i) - 11i);
    let _e83 = local_7;
    let _e86 = counter;
    counter = (_e86 + u32(1i));
    local_8 = (-(2i) - (i32(_e86) * 2i));
    let _e95 = local_8;
    let _e96 = counter;
    counter = (_e96 + u32(1i));
    local_9 = ((i32(_e96) * 5i) - 12i);
    let _e106 = local_9;
    local_6 = u32((base + 4u));
    let _e114 = local_6;
    output[_e114] = u32(max(max(_e83, _e95), _e106));
    let _e116 = counter;
    local_10 = u32((base + 6u));
    let _e121 = local_10;
    output[_e121] = _e116;
    counter = 0u;
    let _e124 = counter;
    counter = (_e124 + u32(1i));
    local_12 = ((i32(_e124) * 3i) - 11i);
    let _e134 = local_12;
    let _e137 = counter;
    counter = (_e137 + u32(1i));
    local_13 = (-(2i) - (i32(_e137) * 2i));
    let _e146 = local_13;
    let _e147 = counter;
    counter = (_e147 + u32(1i));
    local_14 = ((i32(_e147) * 5i) - 12i);
    let _e157 = local_14;
    local_11 = u32((base + 5u));
    let _e165 = local_11;
    output[_e165] = u32(min(min(_e134, _e146), _e157));
    let _e167 = counter;
    local_15 = u32((base + 7u));
    let _e172 = local_15;
    output[_e172] = _e167;
    cursor = (index * 3u);
    let _e177 = cursor;
    cursor = (_e177 + u32(1i));
    let _e182 = input[_e177];
    let _e183 = cursor;
    cursor = (_e183 + u32(1i));
    let _e188 = input[_e183];
    let _e189 = cursor;
    cursor = (_e189 + u32(1i));
    let _e194 = input[_e189];
    local_16 = u32((base + 8u));
    let _e202 = local_16;
    output[_e202] = u32(max(max(_e182, _e188), _e194));
    cursor = (index * 3u);
    let _e206 = cursor;
    cursor = (_e206 + u32(1i));
    let _e211 = input[_e206];
    let _e212 = cursor;
    cursor = (_e212 + u32(1i));
    let _e217 = input[_e212];
    let _e218 = cursor;
    cursor = (_e218 + u32(1i));
    let _e223 = input[_e218];
    local_17 = u32((base + 9u));
    let _e231 = local_17;
    output[_e231] = u32(min(min(_e211, _e217), _e223));
    let _e233 = cursor;
    local_18 = u32((base + 10u));
    let _e238 = local_18;
    output[_e238] = _e233;
    let _e248 = (min(min(-(1i), 3i), 7i) == -(1i));
    local_20 = _e248;
    if _e248 {
        local_20 = (max(max(-(1i), 3i), 7i) == 7i);
    }
    let _e258 = local_20;
    local_19 = u32((base + 11u));
    let _e264 = local_19;
    output[_e264] = u32(_e258);
}
