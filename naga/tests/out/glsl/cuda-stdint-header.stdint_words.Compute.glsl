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


uint kind(int value) {
    return 1u;
}

uint kind_1(uint value_1) {
    return 2u;
}

int signed_word(uint value_2) {
    return int(value_2);
}

void main() {
    uvec3 blockIdx = gl_WorkGroupID;
    uvec3 threadIdx = gl_LocalInvocationID;
    uint cursor = 0u;
    uint complement_mask = 0u;
    uint count_1 = _group_0_binding_2_cs.value;
    uint index = ((blockIdx.x * 4u) + threadIdx.x);
    if ((index >= count_1)) {
        return;
    }
    cursor = index;
    uint _e12 = cursor;
    cursor = (_e12 + uint(1));
    uint bits = _group_0_binding_0_cs[_e12];
    int _e19 = signed_word(bits);
    uint base = (4u + (index * 8u));
    _group_0_binding_1_cs[base] = (uint(_e19) & 4294967295u);
    _group_0_binding_1_cs[uint((base + 1u))] = ((bits & uint(2147483647)) | (bits & uint((-(2147483647) - 1))));
    uint _e43 = kind(_e19);
    _group_0_binding_1_cs[uint((base + 2u))] = _e43;
    uint _e48 = kind_1(bits);
    _group_0_binding_1_cs[uint((base + 3u))] = _e48;
    _group_0_binding_1_cs[uint((base + 4u))] = uint((_e19 >> uint(31)));
    _group_0_binding_1_cs[uint((base + 5u))] = (bits >> 31u);
    complement_mask = 4294967295u;
    uint _e69 = complement_mask;
    _group_0_binding_1_cs[uint((base + 6u))] = (bits ^ _e69);
    uint _e75 = cursor;
    _group_0_binding_1_cs[uint((base + 7u))] = _e75;
}

