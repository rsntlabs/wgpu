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
    var local_22: short1_;

    local_22.x = i16(-(7i));
    let _e5 = local_22;
    return _e5;
}

fn vreturn16_pair() -> vec2<i16> {
    var local_23: vec2<i16>;

    local_23.x = i16(-(32768i));
    local_23.y = i16(32767i);
    let _e8 = local_23;
    return _e8;
}

fn vreturn16_four() -> vec4<i16> {
    var local_24: vec4<i16>;

    local_24.x = i16(-(9i));
    local_24.y = i16();
    local_24.z = i16();
    local_24.w = i16();
    let _e11 = local_24;
    return _e11;
}

fn vreturn16_uone() -> ushort1_ {
    var local_25: ushort1_;

    local_25.x = u16(65535i);
    let _e4 = local_25;
    return _e4;
}

fn vreturn16_upair() -> vec2<u16> {
    var local_26: vec2<u16>;

    local_26.x = u16(65535i);
    local_26.y = u16(32768i);
    let _e7 = local_26;
    return _e7;
}

fn vreturn16_empty() -> ushort3_ {
    var local_27: ushort3_;

    local_27 = ushort3_();
    let _e2 = local_27;
    return _e2;
}

fn vreturn16_ufour() -> vec4<u16> {
    var local_28: vec4<u16>;

    local_28.x = u16(65535i);
    local_28.y = u16(32768i);
    local_28.z = u16();
    local_28.w = u16();
    let _e11 = local_28;
    return _e11;
}

fn vreturn16_copy_short3_(value: short3_) -> short3_ {
    var value_1: short3_;
    var local_29: short3_;

    value_1 = value;
    let _e3 = value_1;
    local_29 = _e3;
    let _e4 = local_29;
    return _e4;
}

@compute @workgroup_size(4, 1, 1)
fn vector16_braced_return(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var counter: u32;
    var local: short3_;
    var one: short1_;
    var pair: vec2<i16>;
    var four: vec4<i16>;
    var empty: ushort3_;
    var uone: ushort1_;
    var upair: vec2<u16>;
    var ufour: vec4<u16>;
    var early: bool;
    var local_1: short3_;
    var local_2: i16;
    var local_3: i16;
    var local_4: i16;
    var local_5: short3_;
    var local_6: i16;
    var local_7: i16;
    var local_8: i16;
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
    let base = (1u + (lane * 8u));
    counter = 0u;
    early = bool();
    local_1 = short3_();
    local_2 = i16();
    local_3 = i16();
    local_4 = i16();
    local_5 = short3_();
    local_6 = i16();
    local_7 = i16();
    local_8 = i16();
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
            local_2 = i16(_e75);
            let _e78 = local_2;
            local_1.x = _e78;
            let _e81 = counter;
            local_11 = _e81;
            let _e83 = local_11;
            counter = (_e83 + u32(1i));
            let _e87 = counter;
            local_12 = _e87;
            let _e89 = local_12;
            local_3 = i16(_e89);
            let _e92 = local_3;
            local_1.y = _e92;
            let _e94 = counter;
            local_13 = _e94;
            let _e96 = local_13;
            counter = (_e96 + u32(1i));
            let _e100 = counter;
            local_14 = _e100;
            let _e102 = local_14;
            local_4 = i16(_e102);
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
        local_6 = i16(_e121);
        let _e124 = local_6;
        local_5.x = _e124;
        let _e127 = counter;
        local_17 = _e127;
        let _e129 = local_17;
        counter = (_e129 + u32(1i));
        let _e133 = counter;
        local_18 = _e133;
        let _e135 = local_18;
        local_7 = i16(_e135);
        let _e138 = local_7;
        local_5.y = _e138;
        let _e140 = counter;
        local_19 = _e140;
        let _e142 = local_19;
        counter = (_e142 + u32(1i));
        let _e146 = counter;
        local_20 = _e146;
        let _e148 = local_20;
        local_8 = i16(_e148);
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
    let _e162 = input[lane];
    let _e163 = vreturn16_copy_short3_(_e162);
    output[u32((base + 1u))] = _e163;
    let _e168 = vreturn16_one();
    one = _e168;
    let _e170 = vreturn16_pair();
    pair = _e170;
    let _e172 = vreturn16_four();
    four = _e172;
    let _e174 = vreturn16_empty();
    empty = _e174;
    let _e177 = one.x;
    let _e179 = pair.x;
    let _e181 = pair.y;
    output[u32((base + 3u))] = short3_(_e177, _e179, _e181);
    let _e188 = four.x;
    let _e190 = four.y;
    let _e192 = four.z;
    output[u32((base + 4u))] = short3_(_e188, _e190, _e192);
    let _e199 = four.w;
    let _e200 = counter;
    output[u32((base + 5u))] = short3_(_e199, i16(_e200), i16(0i));
    let _e210 = empty.x;
    let _e213 = empty.y;
    let _e216 = empty.z;
    output[u32((base + 6u))] = short3_(i16(_e210), i16(_e213), i16(_e216));
    let _e223 = vreturn16_uone();
    uone = _e223;
    let _e225 = vreturn16_upair();
    upair = _e225;
    let _e227 = vreturn16_ufour();
    ufour = _e227;
    let offset = (4u + (lane * 12u));
    let _e234 = uone.x;
    observations[offset] = u32(_e234);
    let _e239 = upair.x;
    observations[u32((offset + 1u))] = u32(_e239);
    let _e246 = upair.y;
    observations[u32((offset + 2u))] = u32(_e246);
    let _e253 = ufour.x;
    observations[u32((offset + 3u))] = u32(_e253);
    let _e260 = ufour.y;
    observations[u32((offset + 4u))] = u32(_e260);
    let _e267 = ufour.z;
    observations[u32((offset + 5u))] = u32(_e267);
    let _e274 = ufour.w;
    observations[u32((offset + 6u))] = u32(_e274);
    let _e281 = one.x;
    observations[u32((offset + 7u))] = u32(i32(_e281));
    let _e289 = pair.x;
    observations[u32((offset + 8u))] = u32(i32(_e289));
    let _e296 = counter;
    observations[u32((offset + 9u))] = _e296;
}
