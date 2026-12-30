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
    uint counter = 0u;
    uint cursor = 0u;
    bool local = false;
    uint count_1 = _group_0_binding_2_cs.value;
    uint index = (threadIdx.x + (blockIdx.x * 4u));
    if ((index >= count_1)) {
        return;
    }
    uint base = (4u + (index * 12u));
    int a_2 = _group_0_binding_0_cs[uint((index * 3u))];
    int b_2 = _group_0_binding_0_cs[uint(((index * 3u) + 1u))];
    int c_2 = _group_0_binding_0_cs[uint(((index * 3u) + 2u))];
    _group_0_binding_1_cs[base] = uint(max(max(a_2, b_2), c_2));
    _group_0_binding_1_cs[uint((base + 1u))] = uint(min(min(a_2, b_2), c_2));
    int _e47 = maximum(a_2, b_2, c_2);
    _group_0_binding_1_cs[uint((base + 2u))] = uint(_e47);
    int _e53 = minimum(a_2, b_2, c_2);
    _group_0_binding_1_cs[uint((base + 3u))] = uint(_e53);
    counter = 0u;
    uint _e61 = counter;
    counter = (_e61 + uint(1));
    uint _e72 = counter;
    counter = (_e72 + uint(1));
    uint _e80 = counter;
    counter = (_e80 + uint(1));
    _group_0_binding_1_cs[uint((base + 4u))] = uint(max(max(((int(_e61) * 3) - 11), (-(2) - (int(_e72) * 2))), ((int(_e80) * 5) - 12)));
    uint _e96 = counter;
    _group_0_binding_1_cs[uint((base + 6u))] = _e96;
    counter = 0u;
    uint _e102 = counter;
    counter = (_e102 + uint(1));
    uint _e113 = counter;
    counter = (_e113 + uint(1));
    uint _e121 = counter;
    counter = (_e121 + uint(1));
    _group_0_binding_1_cs[uint((base + 5u))] = uint(min(min(((int(_e102) * 3) - 11), (-(2) - (int(_e113) * 2))), ((int(_e121) * 5) - 12)));
    uint _e137 = counter;
    _group_0_binding_1_cs[uint((base + 7u))] = _e137;
    cursor = (index * 3u);
    uint _e145 = cursor;
    cursor = (_e145 + uint(1));
    int _e150 = _group_0_binding_0_cs[_e145];
    uint _e151 = cursor;
    cursor = (_e151 + uint(1));
    int _e156 = _group_0_binding_0_cs[_e151];
    uint _e157 = cursor;
    cursor = (_e157 + uint(1));
    int _e162 = _group_0_binding_0_cs[_e157];
    _group_0_binding_1_cs[uint((base + 8u))] = uint(max(max(_e150, _e156), _e162));
    cursor = (index * 3u);
    uint _e172 = cursor;
    cursor = (_e172 + uint(1));
    int _e177 = _group_0_binding_0_cs[_e172];
    uint _e178 = cursor;
    cursor = (_e178 + uint(1));
    int _e183 = _group_0_binding_0_cs[_e178];
    uint _e184 = cursor;
    cursor = (_e184 + uint(1));
    int _e189 = _group_0_binding_0_cs[_e184];
    _group_0_binding_1_cs[uint((base + 9u))] = uint(min(min(_e177, _e183), _e189));
    uint _e197 = cursor;
    _group_0_binding_1_cs[uint((base + 10u))] = _e197;
    bool _e210 = (min(min(-(1), 3), 7) == -(1));
    local = _e210;
    if (_e210) {
        local = (max(max(-(1), 3), 7) == 7);
    }
    bool _e220 = local;
    _group_0_binding_1_cs[uint((base + 11u))] = uint(_e220);
}

