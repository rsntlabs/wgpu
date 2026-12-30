#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct type_4 {
    uint value;
};
layout(std430) readonly buffer type_3_block_0Compute { uint _group_0_binding_0_cs[]; };

layout(std430) buffer type_3_block_1Compute { uint _group_0_binding_1_cs[]; };

layout(std140) uniform type_4_block_2Compute { type_4 _group_0_binding_2_cs; };


uint float_limit_kind(int value) {
    return 1u;
}

uint float_limit_kind_1(float value_1) {
    return 2u;
}

void main() {
    uvec3 blockIdx = gl_WorkGroupID;
    uvec3 threadIdx = gl_LocalInvocationID;
    uint count_1 = _group_0_binding_2_cs.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    uint base = (4u + (lane * 16u));
    _group_0_binding_1_cs[base] = floatBitsToUint(3.4028235e38);
    _group_0_binding_1_cs[uint((base + 1u))] = floatBitsToUint(1.1754944e-38);
    _group_0_binding_1_cs[uint((base + 2u))] = floatBitsToUint(1.1920929e-7);
    _group_0_binding_1_cs[uint((base + 3u))] = uint(2);
    _group_0_binding_1_cs[uint((base + 4u))] = uint(24);
    _group_0_binding_1_cs[uint((base + 5u))] = uint(6);
    _group_0_binding_1_cs[uint((base + 6u))] = uint(9);
    _group_0_binding_1_cs[uint((base + 7u))] = uint(-(125));
    _group_0_binding_1_cs[uint((base + 8u))] = uint(128);
    uint _e70 = float_limit_kind(-(125));
    _group_0_binding_1_cs[uint((base + 9u))] = _e70;
    uint _e76 = float_limit_kind_1(1e-45);
    _group_0_binding_1_cs[uint((base + 10u))] = _e76;
    uint _e83 = _group_0_binding_0_cs[lane];
    _group_0_binding_1_cs[uint((base + 11u))] = uint((uintBitsToFloat(_e83) >= 1.1754944e-38));
}

