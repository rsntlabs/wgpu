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
    var local_42: int3_;

    local_42.x = 7i;
    local_42.y = i32();
    local_42.z = i32();
    let _e7 = local_42;
    return _e7;
}

fn return3_empty() -> uint3_ {
    var local_43: uint3_;

    local_43 = uint3_();
    let _e2 = local_43;
    return _e2;
}

fn return3_reals() -> float3_ {
    var local_44: float3_;

    local_44.x = 1f;
    local_44.y = 2f;
    local_44.z = f32();
    let _e7 = local_44;
    return _e7;
}

fn return3_cycle(value: int3_) -> int3_ {
    var value_1: int3_;
    var local_45: int3_;

    value_1 = value;
    let _e4 = value_1.z;
    local_45.x = _e4;
    let _e7 = value_1.x;
    local_45.y = _e7;
    let _e10 = value_1.y;
    local_45.z = _e10;
    let _e12 = local_45;
    return _e12;
}

fn return3_copy_int3_(value_2: int3_) -> int3_ {
    var value_3: int3_;
    var local_46: int3_;

    value_3 = value_2;
    let _e3 = value_3;
    local_46 = _e3;
    let _e4 = local_46;
    return _e4;
}

@compute @workgroup_size(4, 1, 1)
fn vector3_braced_return(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var counter: u32;
    var local: int3_;
    var local_1: u32;
    var empty: uint3_;
    var local_2: u32;
    var reals: float3_;
    var local_3: u32;
    var local_4: u32;
    var local_5: u32;
    var early: bool;
    var local_6: int3_;
    var local_7: i32;
    var local_8: i32;
    var local_9: i32;
    var local_10: int3_;
    var local_11: i32;
    var local_12: i32;
    var local_13: i32;
    var local_14: u32;
    var local_15: u32;
    var local_16: u32;
    var local_17: u32;
    var local_18: u32;
    var local_19: u32;
    var local_20: u32;
    var local_21: u32;
    var local_22: u32;
    var local_23: u32;
    var local_24: u32;
    var local_25: u32;
    var local_26: bool;
    var local_27: u32;
    var local_28: u32;
    var local_29: u32;
    var local_30: u32;
    var local_31: u32;
    var local_32: u32;
    var local_33: u32;
    var local_34: u32;
    var local_35: u32;
    var local_36: u32;
    var local_37: u32;
    var local_38: u32;
    var local_39: u32;
    var local_40: int3_;
    var local_41: int3_;

    let count_1 = count.value;
    let lane = ((blockIdx.x * 4u) + threadIdx.x);
    if (lane >= count_1) {
        return;
    }
    counter = 0u;
    let base = (1u + (lane * 8u));
    early = bool();
    local_6 = int3_();
    local_7 = i32();
    local_8 = i32();
    local_9 = i32();
    local_10 = int3_();
    local_11 = i32();
    local_12 = i32();
    local_13 = i32();
    local_14 = u32();
    local_15 = u32();
    local_16 = u32();
    local_17 = u32();
    local_18 = u32();
    local_19 = u32();
    local_20 = u32();
    local_21 = u32();
    local_22 = u32();
    local_23 = u32();
    local_24 = u32();
    local_25 = u32();
    local_26 = false;
    loop {
        early = ((lane & 1u) != 0u);
        let _e66 = early;
        if _e66 {
            let _e67 = counter;
            local_27 = _e67;
            let _e69 = local_27;
            local_14 = _e69;
            let _e71 = local_14;
            counter = (_e71 + u32(1i));
            let _e75 = counter;
            local_28 = _e75;
            let _e77 = local_28;
            local_15 = _e77;
            let _e79 = local_15;
            local_7 = i32(_e79);
            let _e82 = local_7;
            local_6.x = _e82;
            let _e85 = counter;
            local_29 = _e85;
            let _e87 = local_29;
            local_16 = _e87;
            let _e89 = local_16;
            counter = (_e89 + u32(1i));
            let _e93 = counter;
            local_30 = _e93;
            let _e95 = local_30;
            local_17 = _e95;
            let _e97 = local_17;
            local_8 = i32(_e97);
            let _e100 = local_8;
            local_6.y = _e100;
            let _e102 = counter;
            local_31 = _e102;
            let _e104 = local_31;
            local_18 = _e104;
            let _e106 = local_18;
            counter = (_e106 + u32(1i));
            let _e110 = counter;
            local_32 = _e110;
            let _e112 = local_32;
            local_19 = _e112;
            let _e114 = local_19;
            local_9 = i32(_e114);
            let _e117 = local_9;
            local_6.z = _e117;
            let _e119 = local_6;
            local = _e119;
            local_26 = true;
            break;
        }
        let _e122 = counter;
        local_33 = _e122;
        let _e124 = local_33;
        counter = (_e124 + 3u);
        let _e127 = counter;
        local_34 = _e127;
        let _e129 = local_34;
        local_20 = _e129;
        let _e131 = local_20;
        counter = (_e131 + u32(1i));
        let _e135 = counter;
        local_35 = _e135;
        let _e137 = local_35;
        local_21 = _e137;
        let _e139 = local_21;
        local_11 = i32(_e139);
        let _e142 = local_11;
        local_10.x = _e142;
        let _e145 = counter;
        local_36 = _e145;
        let _e147 = local_36;
        local_22 = _e147;
        let _e149 = local_22;
        counter = (_e149 + u32(1i));
        let _e153 = counter;
        local_37 = _e153;
        let _e155 = local_37;
        local_23 = _e155;
        let _e157 = local_23;
        local_12 = i32(_e157);
        let _e160 = local_12;
        local_10.y = _e160;
        let _e162 = counter;
        local_38 = _e162;
        let _e164 = local_38;
        local_24 = _e164;
        let _e166 = local_24;
        counter = (_e166 + u32(1i));
        let _e170 = counter;
        local_39 = _e170;
        let _e172 = local_39;
        local_25 = _e172;
        let _e174 = local_25;
        local_13 = i32(_e174);
        let _e177 = local_13;
        local_10.z = _e177;
        let _e179 = local_10;
        local = _e179;
        local_26 = true;
        break;
        break;
    }
    let _e183 = local;
    output[base] = _e183;
    let _e186 = return3_partial();
    local_1 = u32((base + 1u));
    let _e191 = local_1;
    output[_e191] = _e186;
    let _e193 = return3_empty();
    empty = _e193;
    let _e196 = empty.x;
    let _e199 = empty.y;
    let _e202 = empty.z;
    local_2 = u32((base + 3u));
    let _e209 = local_2;
    output[_e209] = int3_(i32(_e196), i32(_e199), i32(_e202));
    let _e211 = return3_reals();
    reals = _e211;
    let _e214 = reals.x;
    let _e217 = reals.y;
    let _e220 = reals.z;
    local_3 = u32((base + 4u));
    let _e227 = local_3;
    output[_e227] = int3_(i32(_e214), i32(_e217), i32(_e220));
    let _e231 = input[lane];
    local_41 = _e231;
    let _e233 = local_41;
    local_40 = _e233;
    let _e235 = local_40;
    let _e236 = return3_cycle(_e235);
    let _e237 = return3_copy_int3_(_e236);
    local_4 = u32((base + 5u));
    let _e242 = local_4;
    output[_e242] = _e237;
    let _e244 = counter;
    local_5 = u32((base + 6u));
    let _e253 = local_5;
    output[_e253] = int3_(i32(_e244), 17i, 19i);
}
