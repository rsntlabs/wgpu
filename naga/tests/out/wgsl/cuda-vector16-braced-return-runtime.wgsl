enable wgpu_int16;

struct short1_ {
    x: i16,
}

struct ushort1_ {
    x: u16,
}

struct ushort3_ {
    x: u16,
    y: u16,
    z: u16,
}

struct short3_ {
    x: i16,
    y: i16,
    z: i16,
}

struct type_10 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input: array<short3_>;
@group(0) @binding(1)
var<storage, read_write> output: array<short3_>;
@group(0) @binding(2)
var<storage, read_write> observations: array<u32>;
@group(0) @binding(3)
var<uniform> count: type_10;

fn vreturn16_one() -> short1_ {
    var local_51: short1_;

    local_51.x = i16(-(7i));
    let _e5 = local_51;
    return _e5;
}

fn vreturn16_pair() -> vec2<i16> {
    var local_52: vec2<i16>;

    local_52.x = i16(-(32768i));
    local_52.y = i16(32767i);
    let _e8 = local_52;
    return _e8;
}

fn vreturn16_four() -> vec4<i16> {
    var local_53: vec4<i16>;

    local_53.x = i16(-(9i));
    local_53.y = i16();
    local_53.z = i16();
    local_53.w = i16();
    let _e11 = local_53;
    return _e11;
}

fn vreturn16_uone() -> ushort1_ {
    var local_54: ushort1_;

    local_54.x = u16(65535i);
    let _e4 = local_54;
    return _e4;
}

fn vreturn16_upair() -> vec2<u16> {
    var local_55: vec2<u16>;

    local_55.x = u16(65535i);
    local_55.y = u16(32768i);
    let _e7 = local_55;
    return _e7;
}

fn vreturn16_empty() -> ushort3_ {
    var local_56: ushort3_;

    local_56 = ushort3_();
    let _e2 = local_56;
    return _e2;
}

fn vreturn16_ufour() -> vec4<u16> {
    var local_57: vec4<u16>;

    local_57.x = u16(65535i);
    local_57.y = u16(32768i);
    local_57.z = u16();
    local_57.w = u16();
    let _e11 = local_57;
    return _e11;
}

fn vreturn16_copy_short3_(value: short3_) -> short3_ {
    var value_1: short3_;
    var local_58: short3_;

    value_1 = value;
    let _e3 = value_1;
    local_58 = _e3;
    let _e4 = local_58;
    return _e4;
}

@compute @workgroup_size(4, 1, 1)
fn vector16_braced_return(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var counter: u32;
    var local: short3_;
    var local_1: u32;
    var one: short1_;
    var pair: vec2<i16>;
    var four: vec4<i16>;
    var empty: ushort3_;
    var local_2: u32;
    var local_3: u32;
    var local_4: u32;
    var local_5: u32;
    var uone: ushort1_;
    var upair: vec2<u16>;
    var ufour: vec4<u16>;
    var local_6: u32;
    var local_7: u32;
    var local_8: u32;
    var local_9: u32;
    var local_10: u32;
    var local_11: u32;
    var local_12: u32;
    var local_13: u32;
    var local_14: u32;
    var early: bool;
    var local_15: short3_;
    var local_16: i16;
    var local_17: i16;
    var local_18: i16;
    var local_19: short3_;
    var local_20: i16;
    var local_21: i16;
    var local_22: i16;
    var local_23: u32;
    var local_24: u32;
    var local_25: u32;
    var local_26: u32;
    var local_27: u32;
    var local_28: u32;
    var local_29: u32;
    var local_30: u32;
    var local_31: u32;
    var local_32: u32;
    var local_33: u32;
    var local_34: u32;
    var local_35: bool;
    var local_36: u32;
    var local_37: u32;
    var local_38: u32;
    var local_39: u32;
    var local_40: u32;
    var local_41: u32;
    var local_42: u32;
    var local_43: u32;
    var local_44: u32;
    var local_45: u32;
    var local_46: u32;
    var local_47: u32;
    var local_48: u32;
    var local_49: short3_;
    var local_50: short3_;

    let count_1 = count.value;
    let lane = ((blockIdx.x * 4u) + threadIdx.x);
    if (lane >= count_1) {
        return;
    }
    let base = (1u + (lane * 8u));
    counter = 0u;
    early = bool();
    local_15 = short3_();
    local_16 = i16();
    local_17 = i16();
    local_18 = i16();
    local_19 = short3_();
    local_20 = i16();
    local_21 = i16();
    local_22 = i16();
    local_23 = u32();
    local_24 = u32();
    local_25 = u32();
    local_26 = u32();
    local_27 = u32();
    local_28 = u32();
    local_29 = u32();
    local_30 = u32();
    local_31 = u32();
    local_32 = u32();
    local_33 = u32();
    local_34 = u32();
    local_35 = false;
    loop {
        early = ((lane & 1u) != 0u);
        let _e66 = early;
        if _e66 {
            let _e67 = counter;
            local_36 = _e67;
            let _e69 = local_36;
            local_23 = _e69;
            let _e71 = local_23;
            counter = (_e71 + u32(1i));
            let _e75 = counter;
            local_37 = _e75;
            let _e77 = local_37;
            local_24 = _e77;
            let _e79 = local_24;
            local_16 = i16(_e79);
            let _e82 = local_16;
            local_15.x = _e82;
            let _e85 = counter;
            local_38 = _e85;
            let _e87 = local_38;
            local_25 = _e87;
            let _e89 = local_25;
            counter = (_e89 + u32(1i));
            let _e93 = counter;
            local_39 = _e93;
            let _e95 = local_39;
            local_26 = _e95;
            let _e97 = local_26;
            local_17 = i16(_e97);
            let _e100 = local_17;
            local_15.y = _e100;
            let _e102 = counter;
            local_40 = _e102;
            let _e104 = local_40;
            local_27 = _e104;
            let _e106 = local_27;
            counter = (_e106 + u32(1i));
            let _e110 = counter;
            local_41 = _e110;
            let _e112 = local_41;
            local_28 = _e112;
            let _e114 = local_28;
            local_18 = i16(_e114);
            let _e117 = local_18;
            local_15.z = _e117;
            let _e119 = local_15;
            local = _e119;
            local_35 = true;
            break;
        }
        let _e122 = counter;
        local_42 = _e122;
        let _e124 = local_42;
        counter = (_e124 + 3u);
        let _e127 = counter;
        local_43 = _e127;
        let _e129 = local_43;
        local_29 = _e129;
        let _e131 = local_29;
        counter = (_e131 + u32(1i));
        let _e135 = counter;
        local_44 = _e135;
        let _e137 = local_44;
        local_30 = _e137;
        let _e139 = local_30;
        local_20 = i16(_e139);
        let _e142 = local_20;
        local_19.x = _e142;
        let _e145 = counter;
        local_45 = _e145;
        let _e147 = local_45;
        local_31 = _e147;
        let _e149 = local_31;
        counter = (_e149 + u32(1i));
        let _e153 = counter;
        local_46 = _e153;
        let _e155 = local_46;
        local_32 = _e155;
        let _e157 = local_32;
        local_21 = i16(_e157);
        let _e160 = local_21;
        local_19.y = _e160;
        let _e162 = counter;
        local_47 = _e162;
        let _e164 = local_47;
        local_33 = _e164;
        let _e166 = local_33;
        counter = (_e166 + u32(1i));
        let _e170 = counter;
        local_48 = _e170;
        let _e172 = local_48;
        local_34 = _e172;
        let _e174 = local_34;
        local_22 = i16(_e174);
        let _e177 = local_22;
        local_19.z = _e177;
        let _e179 = local_19;
        local = _e179;
        local_35 = true;
        break;
        break;
    }
    let _e183 = local;
    output[base] = _e183;
    let _e188 = input[lane];
    local_50 = _e188;
    let _e190 = local_50;
    local_49 = _e190;
    let _e192 = local_49;
    let _e193 = vreturn16_copy_short3_(_e192);
    local_1 = u32((base + 1u));
    let _e198 = local_1;
    output[_e198] = _e193;
    let _e200 = vreturn16_one();
    one = _e200;
    let _e202 = vreturn16_pair();
    pair = _e202;
    let _e204 = vreturn16_four();
    four = _e204;
    let _e206 = vreturn16_empty();
    empty = _e206;
    let _e209 = one.x;
    let _e211 = pair.x;
    let _e213 = pair.y;
    local_2 = u32((base + 3u));
    let _e219 = local_2;
    output[_e219] = short3_(_e209, _e211, _e213);
    let _e222 = four.x;
    let _e224 = four.y;
    let _e226 = four.z;
    local_3 = u32((base + 4u));
    let _e232 = local_3;
    output[_e232] = short3_(_e222, _e224, _e226);
    let _e235 = four.w;
    let _e236 = counter;
    local_4 = u32((base + 5u));
    let _e245 = local_4;
    output[_e245] = short3_(_e235, i16(_e236), i16(0i));
    let _e248 = empty.x;
    let _e251 = empty.y;
    let _e254 = empty.z;
    local_5 = u32((base + 6u));
    let _e261 = local_5;
    output[_e261] = short3_(i16(_e248), i16(_e251), i16(_e254));
    let _e263 = vreturn16_uone();
    uone = _e263;
    let _e265 = vreturn16_upair();
    upair = _e265;
    let _e267 = vreturn16_ufour();
    ufour = _e267;
    let offset = (4u + (lane * 12u));
    let _e274 = uone.x;
    observations[offset] = u32(_e274);
    let _e279 = upair.x;
    local_6 = u32((offset + 1u));
    let _e285 = local_6;
    observations[_e285] = u32(_e279);
    let _e288 = upair.y;
    local_7 = u32((offset + 2u));
    let _e294 = local_7;
    observations[_e294] = u32(_e288);
    let _e297 = ufour.x;
    local_8 = u32((offset + 3u));
    let _e303 = local_8;
    observations[_e303] = u32(_e297);
    let _e306 = ufour.y;
    local_9 = u32((offset + 4u));
    let _e312 = local_9;
    observations[_e312] = u32(_e306);
    let _e315 = ufour.z;
    local_10 = u32((offset + 5u));
    let _e321 = local_10;
    observations[_e321] = u32(_e315);
    let _e324 = ufour.w;
    local_11 = u32((offset + 6u));
    let _e330 = local_11;
    observations[_e330] = u32(_e324);
    let _e333 = one.x;
    local_12 = u32((offset + 7u));
    let _e340 = local_12;
    observations[_e340] = u32(i32(_e333));
    let _e343 = pair.x;
    local_13 = u32((offset + 8u));
    let _e350 = local_13;
    observations[_e350] = u32(i32(_e343));
    let _e352 = counter;
    local_14 = u32((offset + 9u));
    let _e357 = local_14;
    observations[_e357] = _e352;
}
