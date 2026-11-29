struct int1_ {
    x: i32,
}

struct type_3 {
    value: u32,
}

struct uint1_ {
    x: u32,
}

struct float1_ {
    x: f32,
}

@group(0) @binding(0)
var<storage> input: array<int1_>;
@group(0) @binding(1)
var<storage, read_write> output: array<int1_>;
@group(0) @binding(2)
var<uniform> count: type_3;

@compute @workgroup_size(4, 1, 1)
fn braced_vector1_assignment(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var value: int1_;
    var local: int1_;
    var local_1: int1_;
    var local_2: u32;
    var cursor: u32;
    var local_3: u32;
    var local_4: int1_;
    var words: uint1_;
    var local_5: uint1_;
    var empty_word: uint1_;
    var local_6: uint1_;
    var copy: uint1_;
    var local_7: uint1_;
    var real: float1_;
    var local_8: float1_;
    var empty_real: float1_;
    var local_9: float1_;
    var copied_real: float1_;
    var local_10: float1_;
    var local_11: u32;
    var local_12: int1_;
    var local_13: u32;
    var local_14: int1_;
    var local_15: u32;
    var local_16: int1_;
    var local_17: u32;
    var local_18: int1_;
    var local_19: int1_;
    var local_20: int1_;

    let count_1 = count.value;
    let lane = ((blockIdx.x * 4u) + threadIdx.x);
    if (lane >= count_1) {
        return;
    }
    let _e13 = input[lane];
    local_20 = _e13;
    let _e15 = local_20;
    local_19 = _e15;
    let _e17 = local_19;
    value = _e17;
    let _e20 = value.x;
    local.x = (_e20 + 10i);
    let _e25 = local;
    value = _e25;
    let base = (1u + (lane * 8u));
    let _e30 = value;
    output[base] = _e30;
    local_1 = int1_();
    let _e35 = local_1;
    value = _e35;
    let _e36 = value;
    local_2 = u32((base + 6u));
    let _e41 = local_2;
    output[_e41] = _e36;
    cursor = 0u;
    let _e45 = cursor;
    cursor = (_e45 + u32(1i));
    let _e49 = cursor;
    local_4.x = i32(_e49);
    let _e53 = local_4;
    let _e54 = cursor;
    cursor = (_e54 + u32(1i));
    local_3 = u32((base + _e54));
    let _e61 = local_3;
    output[_e61] = _e53;
    words.x = 7u;
    local_5 = uint1_();
    let _e68 = local_5;
    words = _e68;
    let _e69 = words;
    empty_word = _e69;
    let _e73 = input[lane].x;
    local_6.x = u32(_e73);
    let _e77 = local_6;
    words = _e77;
    copy.x = 0u;
    let _e81 = words;
    local_7 = _e81;
    let _e83 = local_7;
    copy = _e83;
    real.x = 9f;
    local_8 = float1_();
    let _e89 = local_8;
    real = _e89;
    let _e90 = real;
    empty_real = _e90;
    local_9.x = 2f;
    let _e95 = local_9;
    real = _e95;
    copied_real.x = 0f;
    let _e99 = real;
    local_10 = _e99;
    let _e101 = local_10;
    copied_real = _e101;
    let _e102 = cursor;
    local_12.x = i32(_e102);
    let _e106 = local_12;
    local_11 = u32((base + 2u));
    let _e111 = local_11;
    output[_e111] = _e106;
    let _e114 = empty_word.x;
    let _e117 = empty_real.x;
    local_14.x = (i32(_e114) + i32(_e117));
    let _e122 = local_14;
    local_13 = u32((base + 3u));
    let _e127 = local_13;
    output[_e127] = _e122;
    let _e130 = copy.x;
    local_16.x = i32(_e130);
    let _e134 = local_16;
    local_15 = u32((base + 4u));
    let _e139 = local_15;
    output[_e139] = _e134;
    let _e142 = copied_real.x;
    local_18.x = i32(_e142);
    let _e146 = local_18;
    local_17 = u32((base + 5u));
    let _e151 = local_17;
    output[_e151] = _e146;
}
