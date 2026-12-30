#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct One_cuda_record_0_ {
    int x;
};
struct Two_cuda_record_1_ {
    uint x;
    float y;
};
struct Trio_cuda_record_2_ {
    int x;
    uint y;
    float z;
};
struct Four_cuda_record_3_ {
    int x;
    uint y;
    float z;
    uint w;
};
struct Twin_cuda_record_4_ {
    int x;
    uint y;
    float z;
};
struct type_4 {
    One_cuda_record_0_ value;
};
struct type_5 {
    Two_cuda_record_1_ value;
};
struct type_6 {
    Trio_cuda_record_2_ value;
};
struct type_7 {
    Four_cuda_record_3_ value;
};
layout(std430) buffer type_3_block_0Compute { uint _group_0_binding_0_cs[]; };

layout(std140) uniform type_4_block_1Compute { type_4 _group_0_binding_1_cs; };

layout(std140) uniform type_5_block_2Compute { type_5 _group_0_binding_2_cs; };

layout(std140) uniform type_6_block_3Compute { type_6 _group_0_binding_3_cs; };

layout(std140) uniform type_7_block_4Compute { type_7 _group_0_binding_4_cs; };

layout(std430) readonly buffer type_8_block_5Compute { Trio_cuda_record_2_ _group_0_binding_5_cs[]; };


uint kind(Trio_cuda_record_2_ param) {
    return 11u;
}

uint kind_1(Twin_cuda_record_4_ param_1) {
    return 22u;
}

void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    uvec3 blockIdx = gl_WorkGroupID;
    One_cuda_record_0_ one = One_cuda_record_0_(0);
    Two_cuda_record_1_ two = Two_cuda_record_1_(0u, 0.0);
    Trio_cuda_record_2_ three = Trio_cuda_record_2_(0, 0u, 0.0);
    Four_cuda_record_3_ four = Four_cuda_record_3_(0, 0u, 0.0, 0u);
    Trio_cuda_record_2_ original = Trio_cuda_record_2_(0, 0u, 0.0);
    Four_cuda_record_3_ changed = Four_cuda_record_3_(0, 0u, 0.0, 0u);
    Twin_cuda_record_4_ other = Twin_cuda_record_4_(0, 0u, 0.0);
    Trio_cuda_record_2_ stored = Trio_cuda_record_2_(0, 0u, 0.0);
    uint lane = 0u;
    One_cuda_record_0_ _e4 = _group_0_binding_1_cs.value;
    one = _e4;
    Two_cuda_record_1_ _e8 = _group_0_binding_2_cs.value;
    two = _e8;
    Trio_cuda_record_2_ _e12 = _group_0_binding_3_cs.value;
    three = _e12;
    Four_cuda_record_3_ _e16 = _group_0_binding_4_cs.value;
    four = _e16;
    uint lane_1 = (threadIdx.x + (blockIdx.x * 4u));
    if ((lane_1 >= 4u)) {
        return;
    }
    uint base = (4u + (lane_1 * 12u));
    Trio_cuda_record_2_ _e29 = three;
    original = _e29;
    int _e33 = one.x;
    one.x = (_e33 + int(lane_1));
    lane = 0u;
    lane = lane_1;
    uint _e38 = lane;
    uint _e40 = three.y;
    three.y = (_e40 + _e38);
    int _e45 = three.x;
    three.x = (_e45 - int(lane_1));
    Four_cuda_record_3_ _e47 = four;
    changed = _e47;
    int _e51 = changed.x;
    changed.x = (_e51 + int(lane_1));
    uint _e54 = changed.y;
    changed.y = (_e54 + 1u);
    float _e58 = changed.z;
    changed.z = (_e58 * 2.0);
    Four_cuda_record_3_ _e61 = changed;
    four = _e61;
    int _e63 = original.x;
    other.x = _e63;
    uint _e67 = original.y;
    other.y = _e67;
    float _e70 = original.z;
    other.z = _e70;
    Trio_cuda_record_2_ _e74 = _group_0_binding_5_cs[lane_1];
    stored = _e74;
    int _e77 = one.x;
    _group_0_binding_0_cs[base] = uint((_e77 + 10));
    uint _e84 = two.x;
    _group_0_binding_0_cs[uint((base + 1u))] = _e84;
    float _e90 = two.y;
    _group_0_binding_0_cs[uint((base + 2u))] = floatBitsToUint(_e90);
    int _e97 = three.x;
    _group_0_binding_0_cs[uint((base + 3u))] = uint((_e97 + 20));
    uint _e106 = three.y;
    _group_0_binding_0_cs[uint((base + 4u))] = _e106;
    float _e112 = three.z;
    _group_0_binding_0_cs[uint((base + 5u))] = floatBitsToUint(_e112);
    int _e119 = four.x;
    _group_0_binding_0_cs[uint((base + 6u))] = uint((_e119 + 20));
    uint _e128 = four.y;
    _group_0_binding_0_cs[uint((base + 7u))] = _e128;
    float _e134 = four.z;
    _group_0_binding_0_cs[uint((base + 8u))] = floatBitsToUint(_e134);
    uint _e141 = four.w;
    _group_0_binding_0_cs[uint((base + 9u))] = _e141;
    uint _e147 = original.y;
    _group_0_binding_0_cs[uint((base + 10u))] = _e147;
    Trio_cuda_record_2_ _e152 = three;
    uint _e153 = kind(_e152);
    Twin_cuda_record_4_ _e154 = other;
    uint _e155 = kind_1(_e154);
    int _e158 = stored.x;
    uint _e162 = stored.y;
    float _e165 = stored.z;
    _group_0_binding_0_cs[uint((base + 11u))] = ((((_e153 + _e155) + uint(_e158)) + _e162) + uint(_e165));
}

