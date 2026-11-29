enable wgpu_int16;

struct type_5 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input: array<u32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u32>;
@group(0) @binding(2)
var<uniform> count: type_5;

fn return16_min() -> i16 {
    return i16(-(32768i));
}

fn return16_max() -> i16 {
    return i16(32767i);
}

fn return16_zero() -> i16 {
    return i16(0);
}

fn return16_umax() -> u16 {
    return u16(65535i);
}

fn return16_uzero() -> u16 {
    return u16(0);
}

fn return16_copy_short(value: i16) -> i16 {
    return value;
}

fn return16_copy_unsigned_u0020_short(value_1: u16) -> u16 {
    return value_1;
}

@compute @workgroup_size(4, 1, 1)
fn scalar16_braced_return(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var local: u32;
    var local_1: u32;
    var local_2: u32;
    var local_3: u32;
    var counter: u32;
    var local_4: u32;
    var local_5: i16;
    var local_6: u32;
    var local_7: u32;
    var local_8: i16;
    var local_9: u32;
    var local_10: u32;
    var local_11: u32;
    var take: bool;
    var local_12: i16;
    var local_13: u32;
    var local_14: u32;
    var local_15: bool;
    var local_16: u32;
    var local_17: u32;
    var take_1: bool;
    var local_18: i16;
    var local_19: u32;
    var local_20: u32;
    var local_21: bool;
    var local_22: u32;
    var local_23: u32;

    let count_1 = count.value;
    let lane = ((blockIdx.x * 4u) + threadIdx.x);
    if (lane >= count_1) {
        return;
    }
    let _e13 = input[lane];
    let take_2 = ((_e13 & 1u) != 0u);
    let base = (4u + (lane * 12u));
    let _e22 = return16_min();
    output[base] = u32(i32(_e22));
    let _e27 = return16_max();
    local = u32((base + 1u));
    let _e34 = local;
    output[_e34] = u32(i32(_e27));
    let _e36 = return16_zero();
    local_1 = u32((base + 2u));
    let _e43 = local_1;
    output[_e43] = u32(i32(_e36));
    let _e45 = return16_umax();
    local_2 = u32((base + 3u));
    let _e51 = local_2;
    output[_e51] = u32(_e45);
    let _e53 = return16_uzero();
    local_3 = u32((base + 4u));
    let _e59 = local_3;
    output[_e59] = u32(_e53);
    counter = 0u;
    take = bool();
    local_12 = i16();
    local_13 = u32();
    local_14 = u32();
    local_15 = false;
    loop {
        take = take_2;
        let _e74 = take;
        if _e74 {
            let _e75 = counter;
            local_16 = _e75;
            let _e77 = local_16;
            local_13 = _e77;
            let _e79 = local_13;
            counter = (_e79 + u32(1i));
            let _e83 = counter;
            local_17 = _e83;
            let _e85 = local_17;
            local_14 = _e85;
            let _e87 = local_14;
            local_12 = i16(_e87);
            let _e90 = local_12;
            local_5 = _e90;
            local_15 = true;
            break;
        }
        local_5 = i16(0);
        local_15 = true;
        break;
        break;
    }
    let _e97 = local_5;
    local_4 = u32((base + 5u));
    let _e104 = local_4;
    output[_e104] = u32(i32(_e97));
    let _e106 = counter;
    local_6 = u32((base + 6u));
    let _e111 = local_6;
    output[_e111] = _e106;
    take_1 = bool();
    local_18 = i16();
    local_19 = u32();
    local_20 = u32();
    local_21 = false;
    loop {
        take_1 = true;
        let _e125 = take_1;
        if _e125 {
            let _e126 = counter;
            local_22 = _e126;
            let _e128 = local_22;
            local_19 = _e128;
            let _e130 = local_19;
            counter = (_e130 + u32(1i));
            let _e134 = counter;
            local_23 = _e134;
            let _e136 = local_23;
            local_20 = _e136;
            let _e138 = local_20;
            local_18 = i16(_e138);
            let _e141 = local_18;
            local_8 = _e141;
            local_21 = true;
            break;
        }
        local_8 = i16(0);
        local_21 = true;
        break;
        break;
    }
    let _e148 = local_8;
    local_7 = u32((base + 7u));
    let _e155 = local_7;
    output[_e155] = u32(i32(_e148));
    let _e157 = counter;
    local_9 = u32((base + 8u));
    let _e162 = local_9;
    output[_e162] = _e157;
    let _e167 = return16_copy_short(i16(-(7i)));
    local_10 = u32((base + 9u));
    let _e174 = local_10;
    output[_e174] = u32(i32(_e167));
    let _e178 = return16_copy_unsigned_u0020_short(u16(65535i));
    local_11 = u32((base + 10u));
    let _e184 = local_11;
    output[_e184] = u32(_e178);
}
