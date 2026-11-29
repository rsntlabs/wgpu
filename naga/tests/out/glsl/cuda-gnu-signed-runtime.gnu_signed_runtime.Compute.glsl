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
    uint local = 0u;
    uint local_1 = 0u;
    uint local_2 = 0u;
    uint local_3 = 0u;
    int local_4 = 0;
    uint local_5 = 0u;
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
    local = uint((base + 1u));
    uint _e29 = local;
    _group_0_binding_1_cs[_e29] = _e24;
    uint _e31 = signed_kind(_e14);
    local_1 = uint((base + 2u));
    uint _e37 = local_1;
    _group_0_binding_1_cs[_e37] = int(_e31);
    local_2 = uint((base + 3u));
    uint _e46 = local_2;
    _group_0_binding_1_cs[_e46] = int(-(3.75));
    value = 0;
    value = seed;
    uint _e51 = counter;
    counter = (_e51 + uint(1));
    uint _e55 = counter;
    int _e57 = value;
    local_4 = (_e57 + int(_e55));
    int _e60 = local_4;
    local_3 = uint((base + 4u));
    uint _e65 = local_3;
    _group_0_binding_1_cs[_e65] = _e60;
    uint _e67 = counter;
    local_5 = uint((base + 5u));
    uint _e73 = local_5;
    _group_0_binding_1_cs[_e73] = int(_e67);
}

