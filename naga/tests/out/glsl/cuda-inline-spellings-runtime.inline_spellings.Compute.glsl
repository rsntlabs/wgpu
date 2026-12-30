#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct type_3 {
    uint value;
};
layout(std430) readonly buffer type_2_block_0Compute { uint _group_0_binding_0_cs[]; };

layout(std430) buffer type_2_block_1Compute { uint _group_0_binding_1_cs[]; };

layout(std140) uniform type_3_block_2Compute { type_3 _group_0_binding_2_cs; };


int inline_add(int value) {
    return (value + 7);
}

uint inline_copy_unsigned(uint value_1) {
    return value_1;
}

void main() {
    uvec3 blockIdx = gl_WorkGroupID;
    uvec3 threadIdx = gl_LocalInvocationID;
    uint counter = 0u;
    uint count_1 = _group_0_binding_2_cs.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    uint seed = _group_0_binding_0_cs[lane];
    counter = 0u;
    uint base = (4u + (lane * 8u));
    int _e21 = inline_add(int(seed));
    _group_0_binding_1_cs[base] = uint(_e21);
    uint _e25 = counter;
    counter = (_e25 + uint(1));
    uint _e29 = counter;
    _group_0_binding_1_cs[uint((base + 1u))] = uint(int(_e29));
    uint _e36 = counter;
    _group_0_binding_1_cs[uint((base + 2u))] = _e36;
    uint _e41 = inline_copy_unsigned(seed);
    _group_0_binding_1_cs[uint((base + 3u))] = _e41;
}

