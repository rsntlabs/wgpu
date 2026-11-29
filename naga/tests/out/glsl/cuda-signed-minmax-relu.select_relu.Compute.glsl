#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct type_4 {
    uint value;
};
layout(std430) readonly buffer type_2_block_0Compute { int _group_0_binding_0_cs[]; };

layout(std430) buffer type_3_block_1Compute { uint _group_0_binding_1_cs[]; };

layout(std140) uniform type_4_block_2Compute { type_4 _group_0_binding_2_cs; };


int maximum(int a, int b) {
    return max(max(a, b), 0);
}

int minimum(int a_1, int b_1) {
    return max(min(a_1, b_1), 0);
}

void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    uvec3 blockIdx = gl_WorkGroupID;
    uint local = 0u;
    uint local_1 = 0u;
    uint local_2 = 0u;
    uint local_3 = 0u;
    uint local_4 = 0u;
    uint counter = 0u;
    uint local_5 = 0u;
    int local_6 = 0;
    int local_7 = 0;
    uint local_8 = 0u;
    uint local_9 = 0u;
    int local_10 = 0;
    int local_11 = 0;
    uint local_12 = 0u;
    uint cursor = 0u;
    uint local_13 = 0u;
    uint local_14 = 0u;
    uint local_15 = 0u;
    uint local_16 = 0u;
    bool local_17 = false;
    uint count_1 = _group_0_binding_2_cs.value;
    uint index = (threadIdx.x + (blockIdx.x * 4u));
    if ((index >= count_1)) {
        return;
    }
    uint base = (4u + (index * 12u));
    local = uint((index * 2u));
    uint _e19 = local;
    int a_2 = _group_0_binding_0_cs[_e19];
    local_1 = uint(((index * 2u) + 1u));
    uint _e29 = local_1;
    int b_2 = _group_0_binding_0_cs[_e29];
    _group_0_binding_1_cs[base] = uint(max(max(a_2, b_2), 0));
    local_2 = uint((base + 1u));
    uint _e46 = local_2;
    _group_0_binding_1_cs[_e46] = uint(max(min(a_2, b_2), 0));
    int _e48 = maximum(a_2, b_2);
    local_3 = uint((base + 2u));
    uint _e54 = local_3;
    _group_0_binding_1_cs[_e54] = uint(_e48);
    int _e56 = minimum(a_2, b_2);
    local_4 = uint((base + 3u));
    uint _e62 = local_4;
    _group_0_binding_1_cs[_e62] = uint(_e56);
    counter = 0u;
    uint _e66 = counter;
    counter = (_e66 + uint(1));
    local_6 = ((int(_e66) * 3) + 1);
    int _e76 = local_6;
    uint _e77 = counter;
    counter = (_e77 + uint(1));
    local_7 = (10 - (int(_e77) * 2));
    int _e87 = local_7;
    local_5 = uint((base + 4u));
    uint _e96 = local_5;
    _group_0_binding_1_cs[_e96] = uint(max(max(_e76, _e87), 0));
    uint _e98 = counter;
    local_8 = uint((base + 6u));
    uint _e103 = local_8;
    _group_0_binding_1_cs[_e103] = _e98;
    counter = 0u;
    uint _e106 = counter;
    counter = (_e106 + uint(1));
    local_10 = ((int(_e106) * 3) + 1);
    int _e116 = local_10;
    uint _e117 = counter;
    counter = (_e117 + uint(1));
    local_11 = (10 - (int(_e117) * 2));
    int _e127 = local_11;
    local_9 = uint((base + 5u));
    uint _e136 = local_9;
    _group_0_binding_1_cs[_e136] = uint(max(min(_e116, _e127), 0));
    uint _e138 = counter;
    local_12 = uint((base + 7u));
    uint _e143 = local_12;
    _group_0_binding_1_cs[_e143] = _e138;
    cursor = (index * 2u);
    uint _e148 = cursor;
    cursor = (_e148 + uint(1));
    int _e153 = _group_0_binding_0_cs[_e148];
    uint _e154 = cursor;
    cursor = (_e154 + uint(1));
    int _e159 = _group_0_binding_0_cs[_e154];
    local_13 = uint((base + 8u));
    uint _e168 = local_13;
    _group_0_binding_1_cs[_e168] = uint(max(max(_e153, _e159), 0));
    cursor = (index * 2u);
    uint _e172 = cursor;
    cursor = (_e172 + uint(1));
    int _e177 = _group_0_binding_0_cs[_e172];
    uint _e178 = cursor;
    cursor = (_e178 + uint(1));
    int _e183 = _group_0_binding_0_cs[_e178];
    local_14 = uint((base + 9u));
    uint _e192 = local_14;
    _group_0_binding_1_cs[_e192] = uint(max(min(_e177, _e183), 0));
    uint _e194 = cursor;
    local_15 = uint((base + 10u));
    uint _e199 = local_15;
    _group_0_binding_1_cs[_e199] = _e194;
    bool _e208 = (max(min(-(1), 7), 0) == 0);
    local_17 = _e208;
    if (_e208) {
        local_17 = (max(max(-(1), 7), 0) == 7);
    }
    bool _e218 = local_17;
    local_16 = uint((base + 11u));
    uint _e224 = local_16;
    _group_0_binding_1_cs[_e224] = uint(_e218);
}

