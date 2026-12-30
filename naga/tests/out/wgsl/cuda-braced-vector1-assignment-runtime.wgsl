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
    var cursor: u32;
    var local_2: int1_;
    var words: uint1_;
    var local_3: uint1_;
    var empty_word: uint1_;
    var local_4: uint1_;
    var copy: uint1_;
    var real: float1_;
    var local_5: float1_;
    var empty_real: float1_;
    var local_6: float1_;
    var copied_real: float1_;
    var local_7: int1_;
    var local_8: int1_;
    var local_9: int1_;
    var local_10: int1_;

    let count_1 = count.value;
    let lane = ((blockIdx.x * 4u) + threadIdx.x);
    if (lane >= count_1) {
        return;
    }
    let _e13 = input[lane];
    value = _e13;
    let _e16 = value.x;
    local.x = (_e16 + 10i);
    let _e21 = local;
    value = _e21;
    let base = (1u + (lane * 8u));
    let _e26 = value;
    output[base] = _e26;
    local_1 = int1_();
    let _e31 = local_1;
    value = _e31;
    let _e32 = value;
    output[u32((base + 6u))] = _e32;
    cursor = 0u;
    let _e39 = cursor;
    cursor = (_e39 + u32(1i));
    let _e43 = cursor;
    local_2.x = i32(_e43);
    let _e47 = local_2;
    let _e48 = cursor;
    cursor = (_e48 + u32(1i));
    output[u32((base + _e48))] = _e47;
    words.x = 7u;
    local_3 = uint1_();
    let _e60 = local_3;
    words = _e60;
    let _e61 = words;
    empty_word = _e61;
    let _e65 = input[lane].x;
    local_4.x = u32(_e65);
    let _e69 = local_4;
    words = _e69;
    copy.x = 0u;
    let _e73 = words;
    copy = _e73;
    real.x = 9f;
    local_5 = float1_();
    let _e79 = local_5;
    real = _e79;
    let _e80 = real;
    empty_real = _e80;
    local_6.x = 2f;
    let _e85 = local_6;
    real = _e85;
    copied_real.x = 0f;
    let _e89 = real;
    copied_real = _e89;
    let _e90 = cursor;
    local_7.x = i32(_e90);
    let _e94 = local_7;
    output[u32((base + 2u))] = _e94;
    let _e100 = empty_word.x;
    let _e103 = empty_real.x;
    local_8.x = (i32(_e100) + i32(_e103));
    let _e108 = local_8;
    output[u32((base + 3u))] = _e108;
    let _e114 = copy.x;
    local_9.x = i32(_e114);
    let _e118 = local_9;
    output[u32((base + 4u))] = _e118;
    let _e124 = copied_real.x;
    local_10.x = i32(_e124);
    let _e128 = local_10;
    output[u32((base + 5u))] = _e128;
}
