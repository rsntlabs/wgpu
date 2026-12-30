enable wgpu_int16;

struct int1_ {
    x: i32,
}

struct float1_ {
    x: f32,
}

struct uint1_ {
    x: u32,
}

struct short1_ {
    x: i16,
}

struct ushort1_ {
    x: u16,
}

struct type_7 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input: array<int1_>;
@group(0) @binding(1)
var<storage, read_write> output: array<int1_>;
@group(0) @binding(2)
var<storage, read_write> observations: array<u32>;
@group(0) @binding(3)
var<uniform> count: type_7;

fn kind(value: float1_) -> u32 {
    var value_1: float1_;

    value_1 = value;
    return 11u;
}

fn kind_1(value_2: int1_) -> u32 {
    var value_3: int1_;

    value_3 = value_2;
    return 13u;
}

fn kind_2(value_4: uint1_) -> u32 {
    var value_5: uint1_;

    value_5 = value_4;
    return 17u;
}

fn kind_3(value_6: short1_) -> u32 {
    var value_7: short1_;

    value_7 = value_6;
    return 19u;
}

fn kind_4(value_8: ushort1_) -> u32 {
    var value_9: ushort1_;

    value_9 = value_8;
    return 23u;
}

fn kind_5(value_10: f32) -> u32 {
    return 31u;
}

fn kind_6(value_11: i32) -> u32 {
    return 37u;
}

fn kind_7(value_12: u32) -> u32 {
    return 41u;
}

fn kind_8(value_13: i16) -> u32 {
    return 43u;
}

fn kind_9(value_14: u16) -> u32 {
    return 47u;
}

fn identity_int1_(value_15: int1_) -> int1_ {
    var value_16: int1_;

    value_16 = value_15;
    let _e2 = value_16;
    return _e2;
}

fn identity_uint1_(value_17: uint1_) -> uint1_ {
    var value_18: uint1_;

    value_18 = value_17;
    let _e2 = value_18;
    return _e2;
}

@compute @workgroup_size(4, 1, 1)
fn single_component_vectors(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var signed_value: int1_;
    var unsigned_value: uint1_;
    var floating: float1_;
    var signed_half: short1_;
    var unsigned_half: ushort1_;
    var changed: int1_;
    var result: int1_;

    let count_1 = count.value;
    let index = ((blockIdx.x * 4u) + threadIdx.x);
    if (index >= count_1) {
        return;
    }
    let _e14 = input[index].x;
    let _e16 = identity_int1_(int1_(_e14));
    signed_value = _e16;
    let _e19 = signed_value.x;
    let _e22 = identity_uint1_(uint1_(u32(_e19)));
    unsigned_value = _e22;
    let _e25 = signed_value.x;
    floating = float1_((f32((_e25 & 7i)) + 0.5f));
    let _e34 = signed_value.x;
    signed_half = short1_(i16(_e34));
    let _e39 = signed_value.x;
    unsigned_half = ushort1_(u16(_e39));
    let _e44 = signed_half.x;
    signed_half.x = i16((i32(_e44) + 1i));
    let _e50 = unsigned_half.x;
    unsigned_half.x = u16((i32(_e50) + 1i));
    result = int1_();
    let _e57 = signed_value;
    result = _e57;
    let _e60 = result.x;
    result.x = (_e60 ^ 324508639i);
    let _e63 = result;
    changed = _e63;
    let _e65 = changed;
    output[index] = _e65;
    let base = (index * 16u);
    let _e71 = signed_value.x;
    observations[base] = u32(_e71);
    let _e76 = changed.x;
    observations[u32((base + 1u))] = u32(_e76);
    let _e83 = unsigned_value.x;
    observations[u32((base + 2u))] = _e83;
    let _e89 = floating.x;
    observations[u32((base + 3u))] = bitcast<u32>(_e89);
    let _e96 = signed_half.x;
    observations[u32((base + 4u))] = u32(_e96);
    let _e103 = unsigned_half.x;
    observations[u32((base + 5u))] = u32(_e103);
    let _e109 = floating;
    let _e110 = kind(_e109);
    observations[u32((base + 6u))] = _e110;
    let _e115 = signed_value;
    let _e116 = kind_1(_e115);
    observations[u32((base + 7u))] = _e116;
    let _e121 = unsigned_value;
    let _e122 = kind_2(_e121);
    observations[u32((base + 8u))] = _e122;
    let _e127 = signed_half;
    let _e128 = kind_3(_e127);
    observations[u32((base + 9u))] = _e128;
    let _e133 = unsigned_half;
    let _e134 = kind_4(_e133);
    observations[u32((base + 10u))] = _e134;
    let _e140 = floating.x;
    let _e141 = kind_5(_e140);
    observations[u32((base + 11u))] = _e141;
    let _e147 = signed_value.x;
    let _e148 = kind_6(_e147);
    observations[u32((base + 12u))] = _e148;
    let _e154 = unsigned_value.x;
    let _e155 = kind_7(_e154);
    observations[u32((base + 13u))] = _e155;
    let _e161 = signed_half.x;
    let _e162 = kind_8(_e161);
    observations[u32((base + 14u))] = _e162;
    let _e168 = unsigned_half.x;
    let _e169 = kind_9(_e168);
    observations[u32((base + 15u))] = _e169;
}
