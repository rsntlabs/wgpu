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
    uint counter = 0u;
    uint cursor = 0u;
    bool local = false;
    uint count_1 = _group_0_binding_2_cs.value;
    uint index = (threadIdx.x + (blockIdx.x * 4u));
    if ((index >= count_1)) {
        return;
    }
    uint base = (4u + (index * 12u));
    int a_2 = _group_0_binding_0_cs[uint((index * 2u))];
    int b_2 = _group_0_binding_0_cs[uint(((index * 2u) + 1u))];
    _group_0_binding_1_cs[base] = uint(max(max(a_2, b_2), 0));
    _group_0_binding_1_cs[uint((base + 1u))] = uint(max(min(a_2, b_2), 0));
    int _e42 = maximum(a_2, b_2);
    _group_0_binding_1_cs[uint((base + 2u))] = uint(_e42);
    int _e48 = minimum(a_2, b_2);
    _group_0_binding_1_cs[uint((base + 3u))] = uint(_e48);
    counter = 0u;
    uint _e56 = counter;
    counter = (_e56 + uint(1));
    uint _e65 = counter;
    counter = (_e65 + uint(1));
    _group_0_binding_1_cs[uint((base + 4u))] = uint(max(max(((int(_e56) * 3) + 1), (10 - (int(_e65) * 2))), 0));
    uint _e82 = counter;
    _group_0_binding_1_cs[uint((base + 6u))] = _e82;
    counter = 0u;
    uint _e88 = counter;
    counter = (_e88 + uint(1));
    uint _e97 = counter;
    counter = (_e97 + uint(1));
    _group_0_binding_1_cs[uint((base + 5u))] = uint(max(min(((int(_e88) * 3) + 1), (10 - (int(_e97) * 2))), 0));
    uint _e114 = counter;
    _group_0_binding_1_cs[uint((base + 7u))] = _e114;
    cursor = (index * 2u);
    uint _e122 = cursor;
    cursor = (_e122 + uint(1));
    int _e127 = _group_0_binding_0_cs[_e122];
    uint _e128 = cursor;
    cursor = (_e128 + uint(1));
    int _e133 = _group_0_binding_0_cs[_e128];
    _group_0_binding_1_cs[uint((base + 8u))] = uint(max(max(_e127, _e133), 0));
    cursor = (index * 2u);
    uint _e144 = cursor;
    cursor = (_e144 + uint(1));
    int _e149 = _group_0_binding_0_cs[_e144];
    uint _e150 = cursor;
    cursor = (_e150 + uint(1));
    int _e155 = _group_0_binding_0_cs[_e150];
    _group_0_binding_1_cs[uint((base + 9u))] = uint(max(min(_e149, _e155), 0));
    uint _e164 = cursor;
    _group_0_binding_1_cs[uint((base + 10u))] = _e164;
    bool _e176 = (max(min(-(1), 7), 0) == 0);
    local = _e176;
    if (_e176) {
        local = (max(max(-(1), 7), 0) == 7);
    }
    bool _e186 = local;
    _group_0_binding_1_cs[uint((base + 11u))] = uint(_e186);
}

