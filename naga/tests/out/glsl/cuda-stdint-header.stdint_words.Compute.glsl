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
    uint local = 0u;
    uint local_1 = 0u;
    uint local_2 = 0u;
    uint local_3 = 0u;
    uint local_4 = 0u;
    uint complement_mask = 0u;
    uint local_5 = 0u;
    uint local_6 = 0u;
    uint local_7 = 0u;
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
    local = uint((base + 1u));
    uint _e43 = local;
    _group_0_binding_1_cs[_e43] = ((bits & uint(2147483647)) | (bits & uint((-(2147483647) - 1))));
    uint _e45 = kind(_e19);
    local_1 = uint((base + 2u));
    uint _e50 = local_1;
    _group_0_binding_1_cs[_e50] = _e45;
    uint _e52 = kind_1(bits);
    local_2 = uint((base + 3u));
    uint _e57 = local_2;
    _group_0_binding_1_cs[_e57] = _e52;
    local_3 = uint((base + 4u));
    uint _e67 = local_3;
    _group_0_binding_1_cs[_e67] = uint((_e19 >> uint(31)));
    local_4 = uint((base + 5u));
    uint _e75 = local_4;
    _group_0_binding_1_cs[_e75] = (bits >> 31u);
    complement_mask = 4294967295u;
    uint _e79 = complement_mask;
    local_6 = uint((base + 6u));
    uint _e85 = local_6;
    _group_0_binding_1_cs[_e85] = (bits ^ _e79);
    uint _e87 = cursor;
    local_7 = uint((base + 7u));
    uint _e92 = local_7;
    _group_0_binding_1_cs[_e92] = _e87;
}

