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
    uint local = 0u;
    int local_1 = 0;
    uint local_2 = 0u;
    uint local_3 = 0u;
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
    local_1 = int(_e29);
    int _e32 = local_1;
    local = uint((base + 1u));
    uint _e38 = local;
    _group_0_binding_1_cs[_e38] = uint(_e32);
    uint _e40 = counter;
    local_2 = uint((base + 2u));
    uint _e45 = local_2;
    _group_0_binding_1_cs[_e45] = _e40;
    uint _e47 = inline_copy_unsigned(seed);
    local_3 = uint((base + 3u));
    uint _e52 = local_3;
    _group_0_binding_1_cs[_e52] = _e47;
}

