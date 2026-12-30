#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct type_5 {
    ivec2 value;
};
struct type_7 {
    uvec2 value;
};
struct type_9 {
    vec2 value;
};
struct type_10 {
    ivec4 value;
};
struct type_12 {
    uvec4 value;
};
struct type_14 {
    vec4 value;
};
layout(std430) buffer type_3_block_0Compute { uint _group_0_binding_0_cs[]; };

layout(std140) uniform type_5_block_1Compute { type_5 _group_0_binding_1_cs; };

layout(std140) uniform type_7_block_2Compute { type_7 _group_0_binding_2_cs; };

layout(std140) uniform type_9_block_3Compute { type_9 _group_0_binding_3_cs; };

layout(std140) uniform type_10_block_4Compute { type_10 _group_0_binding_4_cs; };

layout(std140) uniform type_12_block_5Compute { type_12 _group_0_binding_5_cs; };

layout(std140) uniform type_14_block_6Compute { type_14 _group_0_binding_6_cs; };


int sum_pair(ivec4 value) {
    ivec4 value_1 = ivec4(0);
    value_1 = value;
    int _e4 = value_1.x;
    int _e5 = value_1.y;
    return (_e4 + _e5);
}

void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    uvec3 blockIdx = gl_WorkGroupID;
    ivec2 signed2_ = ivec2(0);
    uvec2 unsigned2_ = uvec2(0u);
    vec2 real2_ = vec2(0.0);
    ivec4 signed4_ = ivec4(0);
    uvec4 unsigned4_ = uvec4(0u);
    vec4 real4_ = vec4(0.0);
    ivec2 original_signed = ivec2(0);
    vec2 original_real = vec2(0.0);
    uvec4 original_unsigned = uvec4(0u);
    ivec2 _e4 = _group_0_binding_1_cs.value;
    signed2_ = _e4;
    uvec2 _e8 = _group_0_binding_2_cs.value;
    unsigned2_ = _e8;
    vec2 _e12 = _group_0_binding_3_cs.value;
    real2_ = _e12;
    ivec4 _e16 = _group_0_binding_4_cs.value;
    signed4_ = _e16;
    uvec4 _e20 = _group_0_binding_5_cs.value;
    unsigned4_ = _e20;
    vec4 _e24 = _group_0_binding_6_cs.value;
    real4_ = _e24;
    uint lane = (threadIdx.x + (blockIdx.x * 4u));
    if ((lane >= 4u)) {
        return;
    }
    uint base = (4u + (lane * 12u));
    ivec2 _e37 = signed2_;
    original_signed = _e37;
    vec2 _e39 = real2_;
    original_real = _e39;
    uvec4 _e41 = unsigned4_;
    original_unsigned = _e41;
    int _e45 = signed2_.x;
    signed2_.x = (_e45 + int(lane));
    int _e49 = signed2_.y;
    signed2_.y = (_e49 - int(lane));
    uint _e52 = unsigned2_.x;
    unsigned2_.x = (_e52 + lane);
    uint _e55 = unsigned2_.y;
    unsigned2_.y = (_e55 + 2u);
    float _e60 = real2_.x;
    real2_.x = (_e60 + float(lane));
    float _e63 = real2_.y;
    real2_.y = (_e63 * 2.0);
    int _e67 = signed4_.x;
    int _e69 = signed4_.y;
    int _e72 = signed4_.z;
    ivec4 _e74 = signed4_;
    int _e75 = sum_pair(_e74);
    signed4_ = ivec4(_e67, _e69, (_e72 + int(lane)), _e75);
    uint _e78 = unsigned4_.y;
    unsigned4_.x = (_e78 + 1u);
    uint _e83 = unsigned4_.w;
    unsigned4_.w = (_e83 + lane);
    int _e86 = signed2_.x;
    _group_0_binding_0_cs[base] = uint((_e86 + 10));
    int _e93 = signed2_.y;
    _group_0_binding_0_cs[uint((base + 1u))] = uint(_e93);
    uint _e101 = unsigned2_.x;
    uint _e102 = unsigned2_.y;
    _group_0_binding_0_cs[uint((base + 2u))] = (_e101 + _e102);
    float _e109 = real2_.x;
    _group_0_binding_0_cs[uint((base + 3u))] = floatBitsToUint(_e109);
    float _e116 = real2_.y;
    _group_0_binding_0_cs[uint((base + 4u))] = floatBitsToUint(_e116);
    int _e123 = signed4_.z;
    _group_0_binding_0_cs[uint((base + 5u))] = uint((_e123 + 10));
    int _e132 = signed4_.w;
    _group_0_binding_0_cs[uint((base + 6u))] = uint(_e132);
    uint _e140 = unsigned4_.x;
    uint _e141 = unsigned4_.w;
    _group_0_binding_0_cs[uint((base + 7u))] = (_e140 + _e141);
    float _e149 = real4_.x;
    float _e150 = real4_.y;
    float _e153 = real4_.z;
    float _e156 = real4_.w;
    _group_0_binding_0_cs[uint((base + 8u))] = floatBitsToUint((((_e149 + _e150) + _e153) + _e156));
    int _e164 = original_signed.x;
    _group_0_binding_0_cs[uint((base + 9u))] = uint((_e164 + 10));
    float _e173 = original_real.x;
    _group_0_binding_0_cs[uint((base + 10u))] = floatBitsToUint(_e173);
    uint _e181 = original_unsigned.x;
    uint _e182 = original_unsigned.w;
    _group_0_binding_0_cs[uint((base + 11u))] = (_e181 + _e182);
}

