struct int1_ {
    x: i32,
}

struct uint1_ {
    x: u32,
}

struct float1_ {
    x: f32,
}

struct type_5 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input: array<int1_>;
@group(0) @binding(1)
var<storage, read_write> output: array<int1_>;
@group(0) @binding(2)
var<uniform> count: type_5;

fn return1_zero() -> int1_ {
    var local_26: int1_;

    local_26 = int1_();
    let _e2 = local_26;
    return _e2;
}

fn return1_uzero() -> uint1_ {
    var local_27: uint1_;

    local_27 = uint1_();
    let _e2 = local_27;
    return _e2;
}

fn return1_fzero() -> float1_ {
    var local_28: float1_;

    local_28 = float1_();
    let _e2 = local_28;
    return _e2;
}

fn return1_word(value: u32) -> uint1_ {
    var local_29: uint1_;

    local_29.x = value;
    let _e3 = local_29;
    return _e3;
}

fn return1_real() -> float1_ {
    var local_30: float1_;

    local_30.x = f32(3i);
    let _e4 = local_30;
    return _e4;
}

fn return1_real_copy(value_1: float1_) -> float1_ {
    var value_2: float1_;
    var local_31: float1_;

    value_2 = value_1;
    let _e3 = value_2;
    local_31 = _e3;
    let _e4 = local_31;
    return _e4;
}

fn return1_copy_int1_(value_3: int1_) -> int1_ {
    var value_4: int1_;
    var local_32: int1_;

    value_4 = value_3;
    let _e3 = value_4;
    local_32 = _e3;
    let _e4 = local_32;
    return _e4;
}

fn return1_copy_uint1_(value_5: uint1_) -> uint1_ {
    var value_6: uint1_;
    var local_33: uint1_;

    value_6 = value_5;
    let _e3 = value_6;
    local_33 = _e3;
    let _e4 = local_33;
    return _e4;
}

@compute @workgroup_size(4, 1, 1)
fn vector1_braced_return(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var empty_word: uint1_;
    var local: u32;
    var empty_real: float1_;
    var local_1: u32;
    var word: uint1_;
    var local_2: u32;
    var real: float1_;
    var local_3: u32;
    var counter: u32;
    var local_4: u32;
    var local_5: int1_;
    var local_6: u32;
    var local_7: u32;
    var copied: uint1_;
    var local_8: u32;
    var copied_real: float1_;
    var local_9: u32;
    var early: bool;
    var local_10: int1_;
    var local_11: i32;
    var local_12: int1_;
    var local_13: i32;
    var local_14: u32;
    var local_15: u32;
    var local_16: u32;
    var local_17: u32;
    var local_18: bool;
    var local_19: u32;
    var local_20: u32;
    var local_21: u32;
    var local_22: u32;
    var local_23: u32;
    var local_24: int1_;
    var local_25: int1_;

    let count_1 = count.value;
    let lane = ((blockIdx.x * 4u) + threadIdx.x);
    if (lane >= count_1) {
        return;
    }
    let base = (1u + (lane * 12u));
    let _e15 = return1_zero();
    output[base] = _e15;
    let _e18 = return1_uzero();
    empty_word = _e18;
    let _e21 = empty_word.x;
    local = u32((base + 1u));
    let _e28 = local;
    output[_e28] = int1_(i32(_e21));
    let _e30 = return1_fzero();
    empty_real = _e30;
    let _e33 = empty_real.x;
    local_1 = u32((base + 2u));
    let _e40 = local_1;
    output[_e40] = int1_(i32(_e33));
    let _e45 = input[lane].x;
    let _e47 = return1_word(u32(_e45));
    word = _e47;
    let _e50 = word.x;
    local_2 = u32((base + 3u));
    let _e57 = local_2;
    output[_e57] = int1_(i32(_e50));
    let _e59 = return1_real();
    real = _e59;
    let _e62 = real.x;
    local_3 = u32((base + 4u));
    let _e69 = local_3;
    output[_e69] = int1_(i32(_e62));
    counter = 0u;
    early = bool();
    local_10 = int1_();
    local_11 = i32();
    local_12 = int1_();
    local_13 = i32();
    local_14 = u32();
    local_15 = u32();
    local_16 = u32();
    local_17 = u32();
    local_18 = false;
    loop {
        early = ((lane & 1u) != 0u);
        let _e98 = early;
        if _e98 {
            let _e99 = counter;
            local_19 = _e99;
            let _e101 = local_19;
            local_14 = _e101;
            let _e103 = local_14;
            counter = (_e103 + u32(1i));
            let _e107 = counter;
            local_20 = _e107;
            let _e109 = local_20;
            local_15 = _e109;
            let _e111 = local_15;
            local_11 = i32(_e111);
            let _e114 = local_11;
            local_10.x = _e114;
            let _e117 = local_10;
            local_5 = _e117;
            local_18 = true;
            break;
        }
        let _e120 = counter;
        local_21 = _e120;
        let _e122 = local_21;
        counter = (_e122 + 3u);
        let _e125 = counter;
        local_22 = _e125;
        let _e127 = local_22;
        local_16 = _e127;
        let _e129 = local_16;
        counter = (_e129 + u32(1i));
        let _e133 = counter;
        local_23 = _e133;
        let _e135 = local_23;
        local_17 = _e135;
        let _e137 = local_17;
        local_13 = i32(_e137);
        let _e140 = local_13;
        local_12.x = _e140;
        let _e143 = local_12;
        local_5 = _e143;
        local_18 = true;
        break;
        break;
    }
    let _e147 = local_5;
    local_4 = u32((base + 5u));
    let _e152 = local_4;
    output[_e152] = _e147;
    let _e154 = counter;
    local_6 = u32((base + 6u));
    let _e161 = local_6;
    output[_e161] = int1_(i32(_e154));
    let _e164 = input[lane];
    local_25 = _e164;
    let _e166 = local_25;
    local_24 = _e166;
    let _e168 = local_24;
    let _e169 = return1_copy_int1_(_e168);
    local_7 = u32((base + 7u));
    let _e174 = local_7;
    output[_e174] = _e169;
    let _e178 = input[lane].x;
    let _e182 = return1_word((u32(_e178) + 1u));
    let _e183 = return1_copy_uint1_(_e182);
    copied = _e183;
    let _e186 = copied.x;
    local_8 = u32((base + 8u));
    let _e193 = local_8;
    output[_e193] = int1_(i32(_e186));
    let _e195 = real;
    let _e196 = return1_real_copy(_e195);
    copied_real = _e196;
    let _e199 = copied_real.x;
    local_9 = u32((base + 9u));
    let _e206 = local_9;
    output[_e206] = int1_(i32(_e199));
}
