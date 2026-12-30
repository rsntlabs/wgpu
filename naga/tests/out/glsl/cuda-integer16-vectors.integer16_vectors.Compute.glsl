#version 450 core
#extension GL_ARB_compute_shader : require
#extension GL_ARB_shader_storage_buffer_object : require
#extension GL_EXT_shader_explicit_arithmetic_types_int16 : require
layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct short3_ {
    int16_t x;
    int16_t y;
    int16_t z;
};
struct type_6 {
    uint16_t value;
};
struct ushort3_ {
    uint16_t x;
    uint16_t y;
    uint16_t z;
};
layout(std430) readonly buffer type_4_block_0Compute { short3_ _group_0_binding_0_cs[]; };

layout(std430) buffer type_4_block_1Compute { short3_ _group_0_binding_1_cs[]; };

layout(std430) buffer type_5_block_2Compute { uint _group_0_binding_2_cs[]; };

layout(std140) uniform type_6_block_3Compute { type_6 _group_0_binding_3_cs; };


uint promoted(int value) {
    return 31u;
}

uint field_kind(uint16_t value_1) {
    return 43u;
}

short3_ identity_short3_(short3_ value_2) {
    short3_ value_3 = short3_(int16_t(0), int16_t(0), int16_t(0));
    value_3 = value_2;
    short3_ _e2 = value_3;
    return _e2;
}

u16vec4 identity_ushort4_(u16vec4 value_4) {
    u16vec4 value_5 = u16vec4(0u);
    value_5 = value_4;
    u16vec4 _e2 = value_5;
    return _e2;
}

void main() {
    uvec3 blockIdx = gl_WorkGroupID;
    uvec3 threadIdx = gl_LocalInvocationID;
    short3_ signed_triple = short3_(int16_t(0), int16_t(0), int16_t(0));
    i16vec2 signed_pair = i16vec2(0);
    i16vec4 signed_quad = i16vec4(0);
    i16vec4 copied_quad = i16vec4(0);
    u16vec2 unsigned_pair = u16vec2(0u);
    ushort3_ unsigned_triple = ushort3_(uint16_t(0), uint16_t(0), uint16_t(0));
    u16vec4 unsigned_quad = u16vec4(0u);
    short3_ result = short3_(int16_t(0), int16_t(0), int16_t(0));
    uint16_t count_1 = _group_0_binding_3_cs.value;
    uint index = ((blockIdx.x * 4u) + threadIdx.x);
    if ((index >= uint(count_1))) {
        return;
    }
    short3_ _e14 = _group_0_binding_0_cs[index];
    short3_ _e15 = identity_short3_(_e14);
    signed_triple = _e15;
    int16_t _e18 = signed_triple.x;
    int16_t _e20 = signed_triple.y;
    signed_pair = i16vec2(_e18, _e20);
    int16_t _e24 = signed_triple.x;
    int16_t _e26 = signed_triple.y;
    int16_t _e28 = signed_triple.z;
    signed_quad = i16vec4(_e24, _e26, _e28, int16_t(7));
    i16vec4 _e33 = signed_quad;
    copied_quad = _e33;
    int16_t _e36 = signed_triple.x;
    int16_t _e38 = copied_quad.w;
    copied_quad.w = int16_t((int(_e38) + int(_e36)));
    int16_t _e44 = signed_triple.x;
    int16_t _e46 = signed_triple.y;
    unsigned_pair = u16vec2(uint16_t(_e44), uint16_t(_e46));
    uint16_t _e52 = unsigned_pair.x;
    unsigned_pair.x = uint16_t((int(_e52) + 1));
    uint16_t _e58 = unsigned_pair.y;
    unsigned_pair.y = uint16_t((int(_e58) + 1));
    int16_t _e64 = signed_triple.x;
    int16_t _e66 = signed_triple.y;
    int16_t _e68 = signed_triple.z;
    unsigned_triple = ushort3_(uint16_t(_e64), uint16_t(_e66), uint16_t(_e68));
    int16_t _e75 = signed_triple.z;
    int16_t _e77 = signed_triple.y;
    int16_t _e79 = signed_triple.x;
    u16vec4 _e86 = identity_ushort4_(u16vec4(uint16_t(_e75), uint16_t(_e77), uint16_t(_e79), uint16_t(65535u)));
    unsigned_quad = _e86;
    uint16_t _e89 = unsigned_quad.w;
    unsigned_quad.w = uint16_t((int(_e89) + 2));
    result = short3_(int16_t(0), int16_t(0), int16_t(0));
    short3_ _e96 = signed_triple;
    result = _e96;
    int16_t _e99 = result.x;
    result.x = int16_t((int(_e99) + 3));
    int16_t _e105 = result.y;
    result.y = int16_t(-(int(_e105)));
    int16_t _e111 = result.z;
    result.z = int16_t((int(_e111) ^ 4951));
    short3_ _e116 = result;
    _group_0_binding_1_cs[index] = _e116;
    uint base = (index * 16u);
    int16_t _e122 = signed_pair.x;
    _group_0_binding_2_cs[base] = uint(_e122);
    int16_t _e127 = signed_pair.y;
    _group_0_binding_2_cs[uint((base + 1u))] = uint(_e127);
    int16_t _e134 = copied_quad.x;
    _group_0_binding_2_cs[uint((base + 2u))] = uint(_e134);
    int16_t _e141 = copied_quad.y;
    _group_0_binding_2_cs[uint((base + 3u))] = uint(_e141);
    int16_t _e148 = copied_quad.z;
    _group_0_binding_2_cs[uint((base + 4u))] = uint(_e148);
    int16_t _e155 = copied_quad.w;
    _group_0_binding_2_cs[uint((base + 5u))] = uint(_e155);
    uint16_t _e162 = unsigned_pair.x;
    _group_0_binding_2_cs[uint((base + 6u))] = uint(_e162);
    uint16_t _e169 = unsigned_pair.y;
    _group_0_binding_2_cs[uint((base + 7u))] = uint(_e169);
    uint16_t _e177 = unsigned_triple.y;
    uint16_t _e181 = unsigned_triple.x;
    _group_0_binding_2_cs[uint((base + 8u))] = uint((int(_e181) + (3 * int(_e177))));
    uint16_t _e190 = unsigned_triple.z;
    _group_0_binding_2_cs[uint((base + 9u))] = uint(_e190);
    uint16_t _e197 = unsigned_quad.x;
    _group_0_binding_2_cs[uint((base + 10u))] = uint(_e197);
    uint16_t _e204 = unsigned_quad.y;
    _group_0_binding_2_cs[uint((base + 11u))] = uint(_e204);
    uint16_t _e211 = unsigned_quad.z;
    _group_0_binding_2_cs[uint((base + 12u))] = uint(_e211);
    uint16_t _e218 = unsigned_quad.w;
    _group_0_binding_2_cs[uint((base + 13u))] = uint(_e218);
    uint16_t _e225 = unsigned_triple.x;
    uint _e227 = promoted(int(_e225));
    _group_0_binding_2_cs[uint((base + 14u))] = _e227;
    uint16_t _e233 = unsigned_triple.z;
    uint _e234 = field_kind(_e233);
    _group_0_binding_2_cs[uint((base + 15u))] = _e234;
}

