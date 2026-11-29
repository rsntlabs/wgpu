struct type_3 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input: array<u32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u32>;
@group(0) @binding(2)
var<uniform> count: type_3;

@compute @workgroup_size(4, 1, 1)
fn scalar_braced_assignment(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var flag: bool;
    var local: u32;
    var value: i32;
    var local_1: u32;
    var local_2: u32;
    var word: u32;
    var local_3: u32;
    var local_4: u32;
    var real: f32;
    var local_5: u32;
    var local_6: u32;
    var values: array<i32, 4>;
    var cursor: u32;
    var local_7: u32;
    var local_8: u32;
    var local_9: u32;
    var local_10: u32;
    var local_11: u32;
    var left: i32;
    var right: i32;
    var local_12: u32;
    var local_13: u32;
    var local_14: u32;
    var local_15: u32;
    var local_16: u32;
    var counter: u32;
    var local_17: i32;
    var local_18: u32;
    var local_19: u32;

    let count_1 = count.value;
    let lane = ((blockIdx.x * 4u) + threadIdx.x);
    if (lane >= count_1) {
        return;
    }
    let seed = input[lane];
    let base = (4u + (lane * 24u));
    flag = true;
    flag = false;
    let _e21 = flag;
    output[base] = u32(_e21);
    flag = (1i != 0i);
    let _e28 = flag;
    local = u32((base + 1u));
    let _e34 = local;
    output[_e34] = u32(_e28);
    value = 9i;
    value = 0i;
    let _e39 = value;
    local_1 = u32((base + 2u));
    let _e45 = local_1;
    output[_e45] = u32(_e39);
    let _e47 = value;
    value = (_e47 + 7i);
    let _e50 = value;
    local_2 = u32((base + 3u));
    let _e56 = local_2;
    output[_e56] = u32(_e50);
    word = 99u;
    word = 0u;
    let _e61 = word;
    local_3 = u32((base + 4u));
    let _e66 = local_3;
    output[_e66] = _e61;
    word = (seed + 3u);
    let _e70 = word;
    local_4 = u32((base + 5u));
    let _e75 = local_4;
    output[_e75] = _e70;
    real = 9f;
    real = 0f;
    let _e80 = real;
    local_5 = u32((base + 6u));
    let _e86 = local_5;
    output[_e86] = u32(_e80);
    real = f32(3i);
    let _e90 = real;
    local_6 = u32((base + 7u));
    let _e96 = local_6;
    output[_e96] = u32(_e90);
    values[0] = 91i;
    values[1] = 92i;
    values[2] = 93i;
    values[3] = 94i;
    cursor = 0u;
    let _e109 = cursor;
    cursor = (_e109 + u32(1i));
    let _e113 = cursor;
    let _e115 = cursor;
    cursor = (_e115 + u32(1i));
    values[_e115] = i32(_e113);
    let _e120 = cursor;
    local_7 = u32((base + 8u));
    let _e125 = local_7;
    output[_e125] = _e120;
    let _e129 = values[0i];
    local_8 = u32((base + 9u));
    let _e135 = local_8;
    output[_e135] = u32(_e129);
    let _e139 = values[1i];
    local_9 = u32((base + 10u));
    let _e145 = local_9;
    output[_e145] = u32(_e139);
    let _e149 = values[2i];
    local_10 = u32((base + 11u));
    let _e155 = local_10;
    output[_e155] = u32(_e149);
    let _e159 = values[3i];
    local_11 = u32((base + 12u));
    let _e165 = local_11;
    output[_e165] = u32(_e159);
    left = 2i;
    right = 3i;
    right = 7i;
    let _e172 = right;
    left = _e172;
    left = 11i;
    let _e174 = left;
    local_12 = u32((base + 13u));
    let _e180 = local_12;
    output[_e180] = u32(_e174);
    let _e182 = right;
    local_13 = u32((base + 14u));
    let _e188 = local_13;
    output[_e188] = u32(_e182);
    flag = ((seed & 1u) != 0u);
    let _e194 = flag;
    if _e194 {
        left = 19i;
    } else {
        right = 19i;
    }
    let _e197 = left;
    local_14 = u32((base + 15u));
    let _e203 = local_14;
    output[_e203] = u32(_e197);
    let _e205 = right;
    local_15 = u32((base + 16u));
    let _e211 = local_15;
    output[_e211] = u32(_e205);
    let _e213 = flag;
    local_16 = u32((base + 17u));
    let _e219 = local_16;
    output[_e219] = u32(_e213);
    counter = 0u;
    let _e223 = counter;
    counter = (_e223 + u32(1i));
    let _e227 = counter;
    local_17 = i32(_e227);
    let _e230 = local_17;
    value = _e230;
    let _e231 = value;
    local_18 = u32((base + 18u));
    let _e237 = local_18;
    output[_e237] = u32(_e231);
    let _e239 = counter;
    local_19 = u32((base + 19u));
    let _e244 = local_19;
    output[_e244] = _e239;
}
