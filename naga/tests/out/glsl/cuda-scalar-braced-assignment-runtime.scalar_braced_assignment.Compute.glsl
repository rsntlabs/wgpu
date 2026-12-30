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


void main() {
    uvec3 blockIdx = gl_WorkGroupID;
    uvec3 threadIdx = gl_LocalInvocationID;
    bool flag = false;
    int value = 0;
    uint word = 0u;
    float real = 0.0;
    int values[4] = int[4](0, 0, 0, 0);
    uint cursor = 0u;
    int left = 0;
    int right = 0;
    uint counter = 0u;
    uint count_1 = _group_0_binding_2_cs.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    uint seed = _group_0_binding_0_cs[lane];
    uint base = (4u + (lane * 24u));
    flag = true;
    flag = false;
    bool _e21 = flag;
    _group_0_binding_1_cs[base] = uint(_e21);
    flag = (1 != 0);
    bool _e28 = flag;
    _group_0_binding_1_cs[uint((base + 1u))] = uint(_e28);
    value = 9;
    value = 0;
    int _e37 = value;
    _group_0_binding_1_cs[uint((base + 2u))] = uint(_e37);
    int _e43 = value;
    value = (_e43 + 7);
    int _e46 = value;
    _group_0_binding_1_cs[uint((base + 3u))] = uint(_e46);
    word = 99u;
    word = 0u;
    uint _e55 = word;
    _group_0_binding_1_cs[uint((base + 4u))] = _e55;
    word = (seed + 3u);
    uint _e62 = word;
    _group_0_binding_1_cs[uint((base + 5u))] = _e62;
    real = 9.0;
    real = 0.0;
    float _e70 = real;
    _group_0_binding_1_cs[uint((base + 6u))] = uint(_e70);
    real = float(3);
    float _e78 = real;
    _group_0_binding_1_cs[uint((base + 7u))] = uint(_e78);
    values[0] = 91;
    values[1] = 92;
    values[2] = 93;
    values[3] = 94;
    cursor = 0u;
    uint _e95 = cursor;
    cursor = (_e95 + uint(1));
    uint _e99 = cursor;
    uint _e101 = cursor;
    cursor = (_e101 + uint(1));
    values[_e101] = int(_e99);
    uint _e106 = cursor;
    _group_0_binding_1_cs[uint((base + 8u))] = _e106;
    int _e113 = values[0];
    _group_0_binding_1_cs[uint((base + 9u))] = uint(_e113);
    int _e121 = values[1];
    _group_0_binding_1_cs[uint((base + 10u))] = uint(_e121);
    int _e129 = values[2];
    _group_0_binding_1_cs[uint((base + 11u))] = uint(_e129);
    int _e137 = values[3];
    _group_0_binding_1_cs[uint((base + 12u))] = uint(_e137);
    left = 2;
    right = 3;
    right = 7;
    int _e148 = right;
    left = _e148;
    left = 11;
    int _e150 = left;
    _group_0_binding_1_cs[uint((base + 13u))] = uint(_e150);
    int _e156 = right;
    _group_0_binding_1_cs[uint((base + 14u))] = uint(_e156);
    flag = ((seed & 1u) != 0u);
    bool _e166 = flag;
    if (_e166) {
        left = 19;
    } else {
        right = 19;
    }
    int _e169 = left;
    _group_0_binding_1_cs[uint((base + 15u))] = uint(_e169);
    int _e175 = right;
    _group_0_binding_1_cs[uint((base + 16u))] = uint(_e175);
    bool _e181 = flag;
    _group_0_binding_1_cs[uint((base + 17u))] = uint(_e181);
    counter = 0u;
    uint _e189 = counter;
    counter = (_e189 + uint(1));
    uint _e193 = counter;
    value = int(_e193);
    int _e195 = value;
    _group_0_binding_1_cs[uint((base + 18u))] = uint(_e195);
    uint _e201 = counter;
    _group_0_binding_1_cs[uint((base + 19u))] = _e201;
}

