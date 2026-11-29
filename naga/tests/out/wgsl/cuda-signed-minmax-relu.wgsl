struct type_4 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input: array<i32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u32>;
@group(0) @binding(2)
var<uniform> count: type_4;

fn maximum(a: i32, b: i32) -> i32 {
    return max(max(a, b), 0i);
}

fn minimum(a_1: i32, b_1: i32) -> i32 {
    return max(min(a_1, b_1), 0i);
}

@compute @workgroup_size(4, 1, 1)
fn select_relu(@builtin(local_invocation_id) threadIdx: vec3<u32>, @builtin(workgroup_id) blockIdx: vec3<u32>) {
    var local: u32;
    var local_1: u32;
    var local_2: u32;
    var local_3: u32;
    var local_4: u32;
    var counter: u32;
    var local_5: u32;
    var local_6: i32;
    var local_7: i32;
    var local_8: u32;
    var local_9: u32;
    var local_10: i32;
    var local_11: i32;
    var local_12: u32;
    var cursor: u32;
    var local_13: u32;
    var local_14: u32;
    var local_15: u32;
    var local_16: u32;
    var local_17: bool;

    let count_1 = count.value;
    let index = (threadIdx.x + (blockIdx.x * 4u));
    if (index >= count_1) {
        return;
    }
    let base = (4u + (index * 12u));
    local = u32((index * 2u));
    let _e19 = local;
    let a_2 = input[_e19];
    local_1 = u32(((index * 2u) + 1u));
    let _e29 = local_1;
    let b_2 = input[_e29];
    output[base] = u32(max(max(a_2, b_2), 0i));
    local_2 = u32((base + 1u));
    let _e46 = local_2;
    output[_e46] = u32(max(min(a_2, b_2), 0i));
    let _e48 = maximum(a_2, b_2);
    local_3 = u32((base + 2u));
    let _e54 = local_3;
    output[_e54] = u32(_e48);
    let _e56 = minimum(a_2, b_2);
    local_4 = u32((base + 3u));
    let _e62 = local_4;
    output[_e62] = u32(_e56);
    counter = 0u;
    let _e66 = counter;
    counter = (_e66 + u32(1i));
    local_6 = ((i32(_e66) * 3i) + 1i);
    let _e76 = local_6;
    let _e77 = counter;
    counter = (_e77 + u32(1i));
    local_7 = (10i - (i32(_e77) * 2i));
    let _e87 = local_7;
    local_5 = u32((base + 4u));
    let _e96 = local_5;
    output[_e96] = u32(max(max(_e76, _e87), 0i));
    let _e98 = counter;
    local_8 = u32((base + 6u));
    let _e103 = local_8;
    output[_e103] = _e98;
    counter = 0u;
    let _e106 = counter;
    counter = (_e106 + u32(1i));
    local_10 = ((i32(_e106) * 3i) + 1i);
    let _e116 = local_10;
    let _e117 = counter;
    counter = (_e117 + u32(1i));
    local_11 = (10i - (i32(_e117) * 2i));
    let _e127 = local_11;
    local_9 = u32((base + 5u));
    let _e136 = local_9;
    output[_e136] = u32(max(min(_e116, _e127), 0i));
    let _e138 = counter;
    local_12 = u32((base + 7u));
    let _e143 = local_12;
    output[_e143] = _e138;
    cursor = (index * 2u);
    let _e148 = cursor;
    cursor = (_e148 + u32(1i));
    let _e153 = input[_e148];
    let _e154 = cursor;
    cursor = (_e154 + u32(1i));
    let _e159 = input[_e154];
    local_13 = u32((base + 8u));
    let _e168 = local_13;
    output[_e168] = u32(max(max(_e153, _e159), 0i));
    cursor = (index * 2u);
    let _e172 = cursor;
    cursor = (_e172 + u32(1i));
    let _e177 = input[_e172];
    let _e178 = cursor;
    cursor = (_e178 + u32(1i));
    let _e183 = input[_e178];
    local_14 = u32((base + 9u));
    let _e192 = local_14;
    output[_e192] = u32(max(min(_e177, _e183), 0i));
    let _e194 = cursor;
    local_15 = u32((base + 10u));
    let _e199 = local_15;
    output[_e199] = _e194;
    let _e208 = (max(min(-(1i), 7i), 0i) == 0i);
    local_17 = _e208;
    if _e208 {
        local_17 = (max(max(-(1i), 7i), 0i) == 7i);
    }
    let _e218 = local_17;
    local_16 = u32((base + 11u));
    let _e224 = local_16;
    output[_e224] = u32(_e218);
}
