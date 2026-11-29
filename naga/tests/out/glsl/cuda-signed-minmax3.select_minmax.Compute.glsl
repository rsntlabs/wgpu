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


int maximum(int a, int b, int c) {
    return max(max(a, b), c);
}

int minimum(int a_1, int b_1, int c_1) {
    return min(min(a_1, b_1), c_1);
}

void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    uvec3 blockIdx = gl_WorkGroupID;
    uint local = 0u;
    uint local_1 = 0u;
    uint local_2 = 0u;
    uint local_3 = 0u;
    uint local_4 = 0u;
    uint local_5 = 0u;
    uint counter = 0u;
    uint local_6 = 0u;
    int local_7 = 0;
    int local_8 = 0;
    int local_9 = 0;
    uint local_10 = 0u;
    uint local_11 = 0u;
    int local_12 = 0;
    int local_13 = 0;
    int local_14 = 0;
    uint local_15 = 0u;
    uint cursor = 0u;
    uint local_16 = 0u;
    uint local_17 = 0u;
    uint local_18 = 0u;
    uint local_19 = 0u;
    bool local_20 = false;
    uint count_1 = _group_0_binding_2_cs.value;
    uint index = (threadIdx.x + (blockIdx.x * 4u));
    if ((index >= count_1)) {
        return;
    }
    uint base = (4u + (index * 12u));
    local = uint((index * 3u));
    uint _e19 = local;
    int a_2 = _group_0_binding_0_cs[_e19];
    local_1 = uint(((index * 3u) + 1u));
    uint _e29 = local_1;
    int b_2 = _group_0_binding_0_cs[_e29];
    local_2 = uint(((index * 3u) + 2u));
    uint _e38 = local_2;
    int c_2 = _group_0_binding_0_cs[_e38];
    _group_0_binding_1_cs[base] = uint(max(max(a_2, b_2), c_2));
    local_3 = uint((base + 1u));
    uint _e53 = local_3;
    _group_0_binding_1_cs[_e53] = uint(min(min(a_2, b_2), c_2));
    int _e55 = maximum(a_2, b_2, c_2);
    local_4 = uint((base + 2u));
    uint _e61 = local_4;
    _group_0_binding_1_cs[_e61] = uint(_e55);
    int _e63 = minimum(a_2, b_2, c_2);
    local_5 = uint((base + 3u));
    uint _e69 = local_5;
    _group_0_binding_1_cs[_e69] = uint(_e63);
    counter = 0u;
    uint _e73 = counter;
    counter = (_e73 + uint(1));
    local_7 = ((int(_e73) * 3) - 11);
    int _e83 = local_7;
    uint _e86 = counter;
    counter = (_e86 + uint(1));
    local_8 = (-(2) - (int(_e86) * 2));
    int _e95 = local_8;
    uint _e96 = counter;
    counter = (_e96 + uint(1));
    local_9 = ((int(_e96) * 5) - 12);
    int _e106 = local_9;
    local_6 = uint((base + 4u));
    uint _e114 = local_6;
    _group_0_binding_1_cs[_e114] = uint(max(max(_e83, _e95), _e106));
    uint _e116 = counter;
    local_10 = uint((base + 6u));
    uint _e121 = local_10;
    _group_0_binding_1_cs[_e121] = _e116;
    counter = 0u;
    uint _e124 = counter;
    counter = (_e124 + uint(1));
    local_12 = ((int(_e124) * 3) - 11);
    int _e134 = local_12;
    uint _e137 = counter;
    counter = (_e137 + uint(1));
    local_13 = (-(2) - (int(_e137) * 2));
    int _e146 = local_13;
    uint _e147 = counter;
    counter = (_e147 + uint(1));
    local_14 = ((int(_e147) * 5) - 12);
    int _e157 = local_14;
    local_11 = uint((base + 5u));
    uint _e165 = local_11;
    _group_0_binding_1_cs[_e165] = uint(min(min(_e134, _e146), _e157));
    uint _e167 = counter;
    local_15 = uint((base + 7u));
    uint _e172 = local_15;
    _group_0_binding_1_cs[_e172] = _e167;
    cursor = (index * 3u);
    uint _e177 = cursor;
    cursor = (_e177 + uint(1));
    int _e182 = _group_0_binding_0_cs[_e177];
    uint _e183 = cursor;
    cursor = (_e183 + uint(1));
    int _e188 = _group_0_binding_0_cs[_e183];
    uint _e189 = cursor;
    cursor = (_e189 + uint(1));
    int _e194 = _group_0_binding_0_cs[_e189];
    local_16 = uint((base + 8u));
    uint _e202 = local_16;
    _group_0_binding_1_cs[_e202] = uint(max(max(_e182, _e188), _e194));
    cursor = (index * 3u);
    uint _e206 = cursor;
    cursor = (_e206 + uint(1));
    int _e211 = _group_0_binding_0_cs[_e206];
    uint _e212 = cursor;
    cursor = (_e212 + uint(1));
    int _e217 = _group_0_binding_0_cs[_e212];
    uint _e218 = cursor;
    cursor = (_e218 + uint(1));
    int _e223 = _group_0_binding_0_cs[_e218];
    local_17 = uint((base + 9u));
    uint _e231 = local_17;
    _group_0_binding_1_cs[_e231] = uint(min(min(_e211, _e217), _e223));
    uint _e233 = cursor;
    local_18 = uint((base + 10u));
    uint _e238 = local_18;
    _group_0_binding_1_cs[_e238] = _e233;
    bool _e248 = (min(min(-(1), 3), 7) == -(1));
    local_20 = _e248;
    if (_e248) {
        local_20 = (max(max(-(1), 3), 7) == 7);
    }
    bool _e258 = local_20;
    local_19 = uint((base + 11u));
    uint _e264 = local_19;
    _group_0_binding_1_cs[_e264] = uint(_e258);
}

