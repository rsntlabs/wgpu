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
    var local_10: int1_;

    local_10 = int1_();
    let _e2 = local_10;
    return _e2;
}

fn return1_uzero() -> uint1_ {
    var local_11: uint1_;

    local_11 = uint1_();
    let _e2 = local_11;
    return _e2;
}

fn return1_fzero() -> float1_ {
    var local_12: float1_;

    local_12 = float1_();
    let _e2 = local_12;
    return _e2;
}

fn return1_word(value: u32) -> uint1_ {
    var local_13: uint1_;

    local_13.x = value;
    let _e3 = local_13;
    return _e3;
}

fn return1_real() -> float1_ {
    var local_14: float1_;

    local_14.x = f32(3i);
    let _e4 = local_14;
    return _e4;
}

fn return1_real_copy(value_1: float1_) -> float1_ {
    var value_2: float1_;
    var local_15: float1_;

    value_2 = value_1;
    let _e3 = value_2;
    local_15 = _e3;
    let _e4 = local_15;
    return _e4;
}

fn return1_copy_int1_(value_3: int1_) -> int1_ {
    var value_4: int1_;
    var local_16: int1_;

    value_4 = value_3;
    let _e3 = value_4;
    local_16 = _e3;
    let _e4 = local_16;
    return _e4;
}

fn return1_copy_uint1_(value_5: uint1_) -> uint1_ {
    var value_6: uint1_;
    var local_17: uint1_;

    value_6 = value_5;
    let _e3 = value_6;
    local_17 = _e3;
    let _e4 = local_17;
    return _e4;
}

@compute @workgroup_size(4, 1, 1)
fn vector1_braced_return(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var empty_word: uint1_;
    var empty_real: float1_;
    var word: uint1_;
    var real: float1_;
    var counter: u32;
    var local: int1_;
    var copied: uint1_;
    var copied_real: float1_;
    var early: bool;
    var local_1: int1_;
    var local_2: i32;
    var local_3: int1_;
    var local_4: i32;
    var local_5: u32;
    var local_6: u32;
    var local_7: u32;
    var local_8: u32;
    var local_9: bool;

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
    output[u32((base + 1u))] = int1_(i32(_e21));
    let _e28 = return1_fzero();
    empty_real = _e28;
    let _e31 = empty_real.x;
    output[u32((base + 2u))] = int1_(i32(_e31));
    let _e41 = input[lane].x;
    let _e43 = return1_word(u32(_e41));
    word = _e43;
    let _e46 = word.x;
    output[u32((base + 3u))] = int1_(i32(_e46));
    let _e53 = return1_real();
    real = _e53;
    let _e56 = real.x;
    output[u32((base + 4u))] = int1_(i32(_e56));
    counter = 0u;
    early = bool();
    local_1 = int1_();
    local_2 = i32();
    local_3 = int1_();
    local_4 = i32();
    local_5 = u32();
    local_6 = u32();
    local_7 = u32();
    local_8 = u32();
    local_9 = false;
    loop {
        early = ((lane & 1u) != 0u);
        let _e90 = early;
        if _e90 {
            let _e91 = counter;
            local_5 = _e91;
            let _e93 = local_5;
            counter = (_e93 + u32(1i));
            let _e97 = counter;
            local_6 = _e97;
            let _e99 = local_6;
            local_2 = i32(_e99);
            let _e102 = local_2;
            local_1.x = _e102;
            let _e105 = local_1;
            local = _e105;
            local_9 = true;
            break;
        }
        let _e108 = counter;
        counter = (_e108 + 3u);
        let _e111 = counter;
        local_7 = _e111;
        let _e113 = local_7;
        counter = (_e113 + u32(1i));
        let _e117 = counter;
        local_8 = _e117;
        let _e119 = local_8;
        local_4 = i32(_e119);
        let _e122 = local_4;
        local_3.x = _e122;
        let _e125 = local_3;
        local = _e125;
        local_9 = true;
        break;
        break;
    }
    let _e129 = local;
    output[u32((base + 5u))] = _e129;
    let _e134 = counter;
    output[u32((base + 6u))] = int1_(i32(_e134));
    let _e142 = input[lane];
    let _e143 = return1_copy_int1_(_e142);
    output[u32((base + 7u))] = _e143;
    let _e150 = input[lane].x;
    let _e154 = return1_word((u32(_e150) + 1u));
    let _e155 = return1_copy_uint1_(_e154);
    copied = _e155;
    let _e158 = copied.x;
    output[u32((base + 8u))] = int1_(i32(_e158));
    let _e165 = real;
    let _e166 = return1_real_copy(_e165);
    copied_real = _e166;
    let _e169 = copied_real.x;
    output[u32((base + 9u))] = int1_(i32(_e169));
}
