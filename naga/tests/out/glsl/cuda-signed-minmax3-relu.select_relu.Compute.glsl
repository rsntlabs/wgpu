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
    return max(max(max(a, b), c), 0);
}

int minimum(int a_1, int b_1, int c_1) {
    return max(min(min(a_1, b_1), c_1), 0);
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
    _group_0_binding_1_cs[base] = uint(max(max(max(a_2, b_2), c_2), 0));
    _group_0_binding_1_cs[uint((base + 1u))] = uint(max(min(min(a_2, b_2), c_2), 0));
    int _e51 = maximum(a_2, b_2, c_2);
    _group_0_binding_1_cs[uint((base + 2u))] = uint(_e51);
    int _e57 = minimum(a_2, b_2, c_2);
    _group_0_binding_1_cs[uint((base + 3u))] = uint(_e57);
    counter = 0u;
    uint _e65 = counter;
    counter = (_e65 + uint(1));
    uint _e74 = counter;
    counter = (_e74 + uint(1));
    uint _e83 = counter;
    counter = (_e83 + uint(1));
    _group_0_binding_1_cs[uint((base + 4u))] = uint(max(max(max(((int(_e65) * 3) + 1), (10 - (int(_e74) * 2))), ((int(_e83) * 5) + 2)), 0));
    uint _e101 = counter;
    _group_0_binding_1_cs[uint((base + 6u))] = _e101;
    counter = 0u;
    uint _e107 = counter;
    counter = (_e107 + uint(1));
    uint _e116 = counter;
    counter = (_e116 + uint(1));
    uint _e125 = counter;
    counter = (_e125 + uint(1));
    _group_0_binding_1_cs[uint((base + 5u))] = uint(max(min(min(((int(_e107) * 3) + 1), (10 - (int(_e116) * 2))), ((int(_e125) * 5) + 2)), 0));
    uint _e143 = counter;
    _group_0_binding_1_cs[uint((base + 7u))] = _e143;
    cursor = (index * 3u);
    uint _e151 = cursor;
    cursor = (_e151 + uint(1));
    int _e156 = _group_0_binding_0_cs[_e151];
    uint _e157 = cursor;
    cursor = (_e157 + uint(1));
    int _e162 = _group_0_binding_0_cs[_e157];
    uint _e163 = cursor;
    cursor = (_e163 + uint(1));
    int _e168 = _group_0_binding_0_cs[_e163];
    _group_0_binding_1_cs[uint((base + 8u))] = uint(max(max(max(_e156, _e162), _e168), 0));
    cursor = (index * 3u);
    uint _e180 = cursor;
    cursor = (_e180 + uint(1));
    int _e185 = _group_0_binding_0_cs[_e180];
    uint _e186 = cursor;
    cursor = (_e186 + uint(1));
    int _e191 = _group_0_binding_0_cs[_e186];
    uint _e192 = cursor;
    cursor = (_e192 + uint(1));
    int _e197 = _group_0_binding_0_cs[_e192];
    _group_0_binding_1_cs[uint((base + 9u))] = uint(max(min(min(_e185, _e191), _e197), 0));
    uint _e207 = cursor;
    _group_0_binding_1_cs[uint((base + 10u))] = _e207;
    bool _e221 = (max(min(min(-(1), 3), 7), 0) == 0);
    local = _e221;
    if (_e221) {
        local = (max(max(max(-(1), 3), 7), 0) == 7);
    }
    bool _e233 = local;
    _group_0_binding_1_cs[uint((base + 11u))] = uint(_e233);
}

