#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct int3_ {
    int x;
    int y;
    int z;
};
struct int1_ {
    int x;
};
struct type_3 {
    int1_ value;
};
struct uint1_ {
    uint x;
};
struct type_4 {
    uint1_ value;
};
struct float1_ {
    float x;
};
struct type_6 {
    float1_ value;
};
struct type_7 {
    int3_ value;
};
struct uint3_ {
    uint x;
    uint y;
    uint z;
};
struct type_8 {
    uint3_ value;
};
struct float3_ {
    float x;
    float y;
    float z;
};
struct type_9 {
    float3_ value;
};
layout(std430) buffer type_2_block_0Compute { uint _group_0_binding_0_cs[]; };

layout(std140) uniform type_3_block_1Compute { type_3 _group_0_binding_1_cs; };

layout(std140) uniform type_4_block_2Compute { type_4 _group_0_binding_2_cs; };

layout(std140) uniform type_6_block_3Compute { type_6 _group_0_binding_3_cs; };

layout(std140) uniform type_7_block_4Compute { type_7 _group_0_binding_4_cs; };

layout(std140) uniform type_8_block_5Compute { type_8 _group_0_binding_5_cs; };

layout(std140) uniform type_9_block_6Compute { type_9 _group_0_binding_6_cs; };

layout(std430) readonly buffer type_10_block_7Compute { float3_ _group_0_binding_7_cs[]; };


int sum_pair(int3_ value) {
    int3_ value_1 = int3_(0, 0, 0);
    value_1 = value;
    int _e4 = value_1.x;
    int _e5 = value_1.y;
    return (_e4 + _e5);
}

void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    uvec3 blockIdx = gl_WorkGroupID;
    int1_ signed1_ = int1_(0);
    uint1_ unsigned1_ = uint1_(0u);
    float1_ real1_ = float1_(0.0);
    int3_ signed3_ = int3_(0, 0, 0);
    uint3_ unsigned3_ = uint3_(0u, 0u, 0u);
    float3_ real3_ = float3_(0.0, 0.0, 0.0);
    int1_ original_signed = int1_(0);
    float1_ original_real = float1_(0.0);
    uint3_ original_unsigned = uint3_(0u, 0u, 0u);
    float3_ stored = float3_(0.0, 0.0, 0.0);
    int1_ _e4 = _group_0_binding_1_cs.value;
    signed1_ = _e4;
    uint1_ _e8 = _group_0_binding_2_cs.value;
    unsigned1_ = _e8;
    float1_ _e12 = _group_0_binding_3_cs.value;
    real1_ = _e12;
    int3_ _e16 = _group_0_binding_4_cs.value;
    signed3_ = _e16;
    uint3_ _e20 = _group_0_binding_5_cs.value;
    unsigned3_ = _e20;
    float3_ _e24 = _group_0_binding_6_cs.value;
    real3_ = _e24;
    uint lane = (threadIdx.x + (blockIdx.x * 4u));
    if ((lane >= 4u)) {
        return;
    }
    uint base = (4u + (lane * 12u));
    int1_ _e37 = signed1_;
    original_signed = _e37;
    float1_ _e39 = real1_;
    original_real = _e39;
    uint3_ _e41 = unsigned3_;
    original_unsigned = _e41;
    int _e45 = signed1_.x;
    signed1_.x = (_e45 + int(lane));
    uint _e48 = unsigned1_.x;
    unsigned1_.x = (_e48 + lane);
    float _e52 = real1_.x;
    real1_.x = (_e52 + float(lane));
    int _e55 = signed3_.x;
    int _e57 = signed3_.y;
    int _e60 = signed3_.z;
    signed3_ = int3_(_e55, _e57, (_e60 + int(lane)));
    uint _e64 = unsigned3_.y;
    unsigned3_.x = (_e64 + 1u);
    uint _e69 = unsigned3_.z;
    unsigned3_.z = (_e69 + lane);
    float3_ _e73 = _group_0_binding_7_cs[lane];
    stored = _e73;
    int _e76 = signed1_.x;
    _group_0_binding_0_cs[base] = uint((_e76 + 10));
    uint _e83 = unsigned1_.x;
    _group_0_binding_0_cs[uint((base + 1u))] = _e83;
    float _e89 = real1_.x;
    _group_0_binding_0_cs[uint((base + 2u))] = floatBitsToUint(_e89);
    int _e96 = signed3_.z;
    _group_0_binding_0_cs[uint((base + 3u))] = uint((_e96 + 10));
    int3_ _e104 = signed3_;
    int _e105 = sum_pair(_e104);
    _group_0_binding_0_cs[uint((base + 4u))] = uint(_e105);
    uint _e113 = unsigned3_.x;
    uint _e114 = unsigned3_.z;
    _group_0_binding_0_cs[uint((base + 5u))] = (_e113 + _e114);
    float _e122 = real3_.x;
    float _e123 = real3_.y;
    float _e126 = real3_.z;
    _group_0_binding_0_cs[uint((base + 6u))] = floatBitsToUint(((_e122 + _e123) + _e126));
    int _e134 = original_signed.x;
    _group_0_binding_0_cs[uint((base + 7u))] = uint((_e134 + 10));
    uint _e144 = original_unsigned.x;
    uint _e145 = original_unsigned.z;
    _group_0_binding_0_cs[uint((base + 8u))] = (_e144 + _e145);
    float _e152 = original_real.x;
    _group_0_binding_0_cs[uint((base + 9u))] = floatBitsToUint(_e152);
    float _e159 = stored.z;
    _group_0_binding_0_cs[uint((base + 10u))] = floatBitsToUint(_e159);
    float _e167 = stored.x;
    float _e168 = real3_.x;
    _group_0_binding_0_cs[uint((base + 11u))] = floatBitsToUint((_e167 + _e168));
}

