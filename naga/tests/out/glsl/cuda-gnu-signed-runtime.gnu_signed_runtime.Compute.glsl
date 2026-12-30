#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct type_3 {
    uint value;
};
layout(std430) readonly buffer type_2_block_0Compute { int _group_0_binding_0_cs[]; };

layout(std430) buffer type_2_block_1Compute { int _group_0_binding_1_cs[]; };

layout(std140) uniform type_3_block_2Compute { type_3 _group_0_binding_2_cs; };


uint signed_kind(int value_1) {
    return 1u;
}

int canonical_add(int value_2) {
    return (value_2 + 3);
}

int alternate_add(int value_3) {
    return (value_3 + 3);
}

int signed_copy_int(int value_4) {
    return value_4;
}

void main() {
    uvec3 blockIdx = gl_WorkGroupID;
    uvec3 threadIdx = gl_LocalInvocationID;
    uint counter = 0u;
    int value = 0;
    uint count_1 = _group_0_binding_2_cs.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    int seed = _group_0_binding_0_cs[lane];
    int _e14 = signed_copy_int(seed);
    counter = 0u;
    uint base = (4u + (lane * 8u));
    int _e21 = alternate_add(seed);
    _group_0_binding_1_cs[base] = _e21;
    int _e24 = canonical_add(seed);
    _group_0_binding_1_cs[uint((base + 1u))] = _e24;
    uint _e29 = signed_kind(_e14);
    _group_0_binding_1_cs[uint((base + 2u))] = int(_e29);
    _group_0_binding_1_cs[uint((base + 3u))] = int(-(3.75));
    value = 0;
    value = seed;
    uint _e45 = counter;
    counter = (_e45 + uint(1));
    uint _e49 = counter;
    int _e51 = value;
    _group_0_binding_1_cs[uint((base + 4u))] = (_e51 + int(_e49));
    uint _e57 = counter;
    _group_0_binding_1_cs[uint((base + 5u))] = int(_e57);
}

