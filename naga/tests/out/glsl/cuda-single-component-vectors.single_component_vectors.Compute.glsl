#version 450 core
#extension GL_ARB_compute_shader : require
#extension GL_ARB_shader_storage_buffer_object : require
#extension GL_EXT_shader_explicit_arithmetic_types_int16 : require
layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct int1_ {
    int x;
};
struct float1_ {
    float x;
};
struct uint1_ {
    uint x;
};
struct short1_ {
    int16_t x;
};
struct ushort1_ {
    uint16_t x;
};
struct type_7 {
    uint value;
};
layout(std430) readonly buffer type_5_block_0Compute { int1_ _group_0_binding_0_cs[]; };

layout(std430) buffer type_5_block_1Compute { int1_ _group_0_binding_1_cs[]; };

layout(std430) buffer type_6_block_2Compute { uint _group_0_binding_2_cs[]; };

layout(std140) uniform type_7_block_3Compute { type_7 _group_0_binding_3_cs; };


uint kind(float1_ value) {
    float1_ value_1 = float1_(0.0);
    value_1 = value;
    return 11u;
}

uint kind_1(int1_ value_2) {
    int1_ value_3 = int1_(0);
    value_3 = value_2;
    return 13u;
}

uint kind_2(uint1_ value_4) {
    uint1_ value_5 = uint1_(0u);
    value_5 = value_4;
    return 17u;
}

uint kind_3(short1_ value_6) {
    short1_ value_7 = short1_(int16_t(0));
    value_7 = value_6;
    return 19u;
}

uint kind_4(ushort1_ value_8) {
    ushort1_ value_9 = ushort1_(uint16_t(0));
    value_9 = value_8;
    return 23u;
}

uint kind_5(float value_10) {
    return 31u;
}

uint kind_6(int value_11) {
    return 37u;
}

uint kind_7(uint value_12) {
    return 41u;
}

uint kind_8(int16_t value_13) {
    return 43u;
}

uint kind_9(uint16_t value_14) {
    return 47u;
}

int1_ identity_int1_(int1_ value_15) {
    int1_ value_16 = int1_(0);
    value_16 = value_15;
    int1_ _e2 = value_16;
    return _e2;
}

uint1_ identity_uint1_(uint1_ value_17) {
    uint1_ value_18 = uint1_(0u);
    value_18 = value_17;
    uint1_ _e2 = value_18;
    return _e2;
}

void main() {
    uvec3 blockIdx = gl_WorkGroupID;
    uvec3 threadIdx = gl_LocalInvocationID;
    int1_ signed_value = int1_(0);
    uint1_ unsigned_value = uint1_(0u);
    float1_ floating = float1_(0.0);
    short1_ signed_half = short1_(int16_t(0));
    ushort1_ unsigned_half = ushort1_(uint16_t(0));
    int1_ changed = int1_(0);
    int1_ result = int1_(0);
    uint count_1 = _group_0_binding_3_cs.value;
    uint index = ((blockIdx.x * 4u) + threadIdx.x);
    if ((index >= count_1)) {
        return;
    }
    int _e14 = _group_0_binding_0_cs[index].x;
    int1_ _e16 = identity_int1_(int1_(_e14));
    signed_value = _e16;
    int _e19 = signed_value.x;
    uint1_ _e22 = identity_uint1_(uint1_(uint(_e19)));
    unsigned_value = _e22;
    int _e25 = signed_value.x;
    floating = float1_((float((_e25 & 7)) + 0.5));
    int _e34 = signed_value.x;
    signed_half = short1_(int16_t(_e34));
    int _e39 = signed_value.x;
    unsigned_half = ushort1_(uint16_t(_e39));
    int16_t _e44 = signed_half.x;
    signed_half.x = int16_t((int(_e44) + 1));
    uint16_t _e50 = unsigned_half.x;
    unsigned_half.x = uint16_t((int(_e50) + 1));
    result = int1_(0);
    int1_ _e57 = signed_value;
    result = _e57;
    int _e60 = result.x;
    result.x = (_e60 ^ 324508639);
    int1_ _e63 = result;
    changed = _e63;
    int1_ _e65 = changed;
    _group_0_binding_1_cs[index] = _e65;
    uint base = (index * 16u);
    int _e71 = signed_value.x;
    _group_0_binding_2_cs[base] = uint(_e71);
    int _e76 = changed.x;
    _group_0_binding_2_cs[uint((base + 1u))] = uint(_e76);
    uint _e83 = unsigned_value.x;
    _group_0_binding_2_cs[uint((base + 2u))] = _e83;
    float _e89 = floating.x;
    _group_0_binding_2_cs[uint((base + 3u))] = floatBitsToUint(_e89);
    int16_t _e96 = signed_half.x;
    _group_0_binding_2_cs[uint((base + 4u))] = uint(_e96);
    uint16_t _e103 = unsigned_half.x;
    _group_0_binding_2_cs[uint((base + 5u))] = uint(_e103);
    float1_ _e109 = floating;
    uint _e110 = kind(_e109);
    _group_0_binding_2_cs[uint((base + 6u))] = _e110;
    int1_ _e115 = signed_value;
    uint _e116 = kind_1(_e115);
    _group_0_binding_2_cs[uint((base + 7u))] = _e116;
    uint1_ _e121 = unsigned_value;
    uint _e122 = kind_2(_e121);
    _group_0_binding_2_cs[uint((base + 8u))] = _e122;
    short1_ _e127 = signed_half;
    uint _e128 = kind_3(_e127);
    _group_0_binding_2_cs[uint((base + 9u))] = _e128;
    ushort1_ _e133 = unsigned_half;
    uint _e134 = kind_4(_e133);
    _group_0_binding_2_cs[uint((base + 10u))] = _e134;
    float _e140 = floating.x;
    uint _e141 = kind_5(_e140);
    _group_0_binding_2_cs[uint((base + 11u))] = _e141;
    int _e147 = signed_value.x;
    uint _e148 = kind_6(_e147);
    _group_0_binding_2_cs[uint((base + 12u))] = _e148;
    uint _e154 = unsigned_value.x;
    uint _e155 = kind_7(_e154);
    _group_0_binding_2_cs[uint((base + 13u))] = _e155;
    int16_t _e161 = signed_half.x;
    uint _e162 = kind_8(_e161);
    _group_0_binding_2_cs[uint((base + 14u))] = _e162;
    uint16_t _e168 = unsigned_half.x;
    uint _e169 = kind_9(_e168);
    _group_0_binding_2_cs[uint((base + 15u))] = _e169;
}

