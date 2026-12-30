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


int hinted_add(int value) {
    return (value + 7);
}

int plain_add(int value_1) {
    return (value_1 + 7);
}

uint hinted_copy_unsigned(uint value_2) {
    return value_2;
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
    int _e21 = hinted_add(int(seed));
    _group_0_binding_1_cs[base] = uint(_e21);
    int _e26 = plain_add(int(seed));
    _group_0_binding_1_cs[uint((base + 1u))] = uint(_e26);
    uint _e32 = counter;
    counter = (_e32 + uint(1));
    uint _e36 = counter;
    _group_0_binding_1_cs[uint((base + 2u))] = uint(int(_e36));
    uint _e43 = counter;
    _group_0_binding_1_cs[uint((base + 3u))] = _e43;
    uint _e48 = hinted_copy_unsigned(seed);
    _group_0_binding_1_cs[uint((base + 4u))] = _e48;
    _group_0_binding_1_cs[uint((base + 5u))] = seed;
}

