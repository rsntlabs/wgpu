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
    return max(max(max(a, b), c), 0i);
}

fn minimum(a_1: i32, b_1: i32, c_1: i32) -> i32 {
    return max(min(min(a_1, b_1), c_1), 0i);
}

@compute @workgroup_size(4, 1, 1)
fn select_relu(@builtin(local_invocation_id) threadIdx: vec3<u32>, @builtin(workgroup_id) blockIdx: vec3<u32>) {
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
    output[base] = u32(max(max(max(a_2, b_2), c_2), 0i));
    local_3 = u32((base + 1u));
    let _e57 = local_3;
    output[_e57] = u32(max(min(min(a_2, b_2), c_2), 0i));
    let _e59 = maximum(a_2, b_2, c_2);
    local_4 = u32((base + 2u));
    let _e65 = local_4;
    output[_e65] = u32(_e59);
    let _e67 = minimum(a_2, b_2, c_2);
    local_5 = u32((base + 3u));
    let _e73 = local_5;
    output[_e73] = u32(_e67);
    counter = 0u;
    let _e77 = counter;
    counter = (_e77 + u32(1i));
    local_7 = ((i32(_e77) * 3i) + 1i);
    let _e87 = local_7;
    let _e88 = counter;
    counter = (_e88 + u32(1i));
    local_8 = (10i - (i32(_e88) * 2i));
    let _e98 = local_8;
    let _e99 = counter;
    counter = (_e99 + u32(1i));
    local_9 = ((i32(_e99) * 5i) + 2i);
    let _e109 = local_9;
    local_6 = u32((base + 4u));
    let _e119 = local_6;
    output[_e119] = u32(max(max(max(_e87, _e98), _e109), 0i));
    let _e121 = counter;
    local_10 = u32((base + 6u));
    let _e126 = local_10;
    output[_e126] = _e121;
    counter = 0u;
    let _e129 = counter;
    counter = (_e129 + u32(1i));
    local_12 = ((i32(_e129) * 3i) + 1i);
    let _e139 = local_12;
    let _e140 = counter;
    counter = (_e140 + u32(1i));
    local_13 = (10i - (i32(_e140) * 2i));
    let _e150 = local_13;
    let _e151 = counter;
    counter = (_e151 + u32(1i));
    local_14 = ((i32(_e151) * 5i) + 2i);
    let _e161 = local_14;
    local_11 = u32((base + 5u));
    let _e171 = local_11;
    output[_e171] = u32(max(min(min(_e139, _e150), _e161), 0i));
    let _e173 = counter;
    local_15 = u32((base + 7u));
    let _e178 = local_15;
    output[_e178] = _e173;
    cursor = (index * 3u);
    let _e183 = cursor;
    cursor = (_e183 + u32(1i));
    let _e188 = input[_e183];
    let _e189 = cursor;
    cursor = (_e189 + u32(1i));
    let _e194 = input[_e189];
    let _e195 = cursor;
    cursor = (_e195 + u32(1i));
    let _e200 = input[_e195];
    local_16 = u32((base + 8u));
    let _e210 = local_16;
    output[_e210] = u32(max(max(max(_e188, _e194), _e200), 0i));
    cursor = (index * 3u);
    let _e214 = cursor;
    cursor = (_e214 + u32(1i));
    let _e219 = input[_e214];
    let _e220 = cursor;
    cursor = (_e220 + u32(1i));
    let _e225 = input[_e220];
    let _e226 = cursor;
    cursor = (_e226 + u32(1i));
    let _e231 = input[_e226];
    local_17 = u32((base + 9u));
    let _e241 = local_17;
    output[_e241] = u32(max(min(min(_e219, _e225), _e231), 0i));
    let _e243 = cursor;
    local_18 = u32((base + 10u));
    let _e248 = local_18;
    output[_e248] = _e243;
    let _e259 = (max(min(min(-(1i), 3i), 7i), 0i) == 0i);
    local_20 = _e259;
    if _e259 {
        local_20 = (max(max(max(-(1i), 3i), 7i), 0i) == 7i);
    }
    let _e271 = local_20;
    local_19 = u32((base + 11u));
    let _e277 = local_19;
    output[_e277] = u32(_e271);
}
