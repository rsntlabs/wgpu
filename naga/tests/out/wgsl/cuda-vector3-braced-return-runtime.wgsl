struct int3_ {
    x: i32,
    y: i32,
    z: i32,
}

struct uint3_ {
    x: u32,
    y: u32,
    z: u32,
}

struct float3_ {
    x: f32,
    y: f32,
    z: f32,
}

struct type_5 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input: array<int3_>;
@group(0) @binding(1)
var<storage, read_write> output: array<int3_>;
@group(0) @binding(2)
var<uniform> count: type_5;

fn return3_partial() -> int3_ {
    var local_22: int3_;

    local_22.x = 7i;
    local_22.y = i32();
    local_22.z = i32();
    let _e7 = local_22;
    return _e7;
}

fn return3_empty() -> uint3_ {
    var local_23: uint3_;

    local_23 = uint3_();
    let _e2 = local_23;
    return _e2;
}

fn return3_reals() -> float3_ {
    var local_24: float3_;

    local_24.x = 1f;
    local_24.y = 2f;
    local_24.z = f32();
    let _e7 = local_24;
    return _e7;
}

fn return3_cycle(value: int3_) -> int3_ {
    var value_1: int3_;
    var local_25: int3_;

    value_1 = value;
    let _e4 = value_1.z;
    local_25.x = _e4;
    let _e7 = value_1.x;
    local_25.y = _e7;
    let _e10 = value_1.y;
    local_25.z = _e10;
    let _e12 = local_25;
    return _e12;
}

fn return3_copy_int3_(value_2: int3_) -> int3_ {
    var value_3: int3_;
    var local_26: int3_;

    value_3 = value_2;
    let _e3 = value_3;
    local_26 = _e3;
    let _e4 = local_26;
    return _e4;
}

@compute @workgroup_size(4, 1, 1)
fn vector3_braced_return(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var counter: u32;
    var local: int3_;
    var empty: uint3_;
    var reals: float3_;
    var early: bool;
    var local_1: int3_;
    var local_2: i32;
    var local_3: i32;
    var local_4: i32;
    var local_5: int3_;
    var local_6: i32;
    var local_7: i32;
    var local_8: i32;
    var local_9: u32;
    var local_10: u32;
    var local_11: u32;
    var local_12: u32;
    var local_13: u32;
    var local_14: u32;
    var local_15: u32;
    var local_16: u32;
    var local_17: u32;
    var local_18: u32;
    var local_19: u32;
    var local_20: u32;
    var local_21: bool;

    let count_1 = count.value;
    let lane = ((blockIdx.x * 4u) + threadIdx.x);
    if (lane >= count_1) {
        return;
    }
    counter = 0u;
    let base = (1u + (lane * 8u));
    early = bool();
    local_1 = int3_();
    local_2 = i32();
    local_3 = i32();
    local_4 = i32();
    local_5 = int3_();
    local_6 = i32();
    local_7 = i32();
    local_8 = i32();
    local_9 = u32();
    local_10 = u32();
    local_11 = u32();
    local_12 = u32();
    local_13 = u32();
    local_14 = u32();
    local_15 = u32();
    local_16 = u32();
    local_17 = u32();
    local_18 = u32();
    local_19 = u32();
    local_20 = u32();
    local_21 = false;
    loop {
        early = ((lane & 1u) != 0u);
        let _e66 = early;
        if _e66 {
            let _e67 = counter;
            local_9 = _e67;
            let _e69 = local_9;
            counter = (_e69 + u32(1i));
            let _e73 = counter;
            local_10 = _e73;
            let _e75 = local_10;
            local_2 = i32(_e75);
            let _e78 = local_2;
            local_1.x = _e78;
            let _e81 = counter;
            local_11 = _e81;
            let _e83 = local_11;
            counter = (_e83 + u32(1i));
            let _e87 = counter;
            local_12 = _e87;
            let _e89 = local_12;
            local_3 = i32(_e89);
            let _e92 = local_3;
            local_1.y = _e92;
            let _e94 = counter;
            local_13 = _e94;
            let _e96 = local_13;
            counter = (_e96 + u32(1i));
            let _e100 = counter;
            local_14 = _e100;
            let _e102 = local_14;
            local_4 = i32(_e102);
            let _e105 = local_4;
            local_1.z = _e105;
            let _e107 = local_1;
            local = _e107;
            local_21 = true;
            break;
        }
        let _e110 = counter;
        counter = (_e110 + 3u);
        let _e113 = counter;
        local_15 = _e113;
        let _e115 = local_15;
        counter = (_e115 + u32(1i));
        let _e119 = counter;
        local_16 = _e119;
        let _e121 = local_16;
        local_6 = i32(_e121);
        let _e124 = local_6;
        local_5.x = _e124;
        let _e127 = counter;
        local_17 = _e127;
        let _e129 = local_17;
        counter = (_e129 + u32(1i));
        let _e133 = counter;
        local_18 = _e133;
        let _e135 = local_18;
        local_7 = i32(_e135);
        let _e138 = local_7;
        local_5.y = _e138;
        let _e140 = counter;
        local_19 = _e140;
        let _e142 = local_19;
        counter = (_e142 + u32(1i));
        let _e146 = counter;
        local_20 = _e146;
        let _e148 = local_20;
        local_8 = i32(_e148);
        let _e151 = local_8;
        local_5.z = _e151;
        let _e153 = local_5;
        local = _e153;
        local_21 = true;
        break;
        break;
    }
    let _e157 = local;
    output[base] = _e157;
    let _e160 = return3_partial();
    output[u32((base + 1u))] = _e160;
    let _e165 = return3_empty();
    empty = _e165;
    let _e168 = empty.x;
    let _e171 = empty.y;
    let _e174 = empty.z;
    output[u32((base + 3u))] = int3_(i32(_e168), i32(_e171), i32(_e174));
    let _e181 = return3_reals();
    reals = _e181;
    let _e184 = reals.x;
    let _e187 = reals.y;
    let _e190 = reals.z;
    output[u32((base + 4u))] = int3_(i32(_e184), i32(_e187), i32(_e190));
    let _e199 = input[lane];
    let _e200 = return3_cycle(_e199);
    let _e201 = return3_copy_int3_(_e200);
    output[u32((base + 5u))] = _e201;
    let _e206 = counter;
    output[u32((base + 6u))] = int3_(i32(_e206), 17i, 19i);
}
