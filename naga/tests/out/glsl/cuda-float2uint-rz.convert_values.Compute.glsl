#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct type_4 {
    uint value;
};
layout(std430) readonly buffer type_3_block_0Compute { uint _group_0_binding_0_cs[]; };

layout(std430) buffer type_3_block_1Compute { uint _group_0_binding_1_cs[]; };

layout(std140) uniform type_4_block_2Compute { type_4 _group_0_binding_2_cs; };


float forward(float value) {
    return value;
}

void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    uvec3 blockIdx = gl_WorkGroupID;
    uint counter = 0u;
    uint local = 0u;
    int local_1 = 0;
    int extra = 0;
    uint count_1 = _group_0_binding_2_cs.value;
    uint index = (threadIdx.x + (blockIdx.x * 4u));
    if ((index >= count_1)) {
        return;
    }
    uint base = (4u + (index * 10u));
    uint _e17 = _group_0_binding_0_cs[index];
    float value_1 = uintBitsToFloat(_e17);
    counter = 0u;
    _group_0_binding_1_cs[base] = uint(value_1);
    float _e24 = forward(value_1);
    _group_0_binding_1_cs[uint((base + 1u))] = uint(_e24);
    uint _e30 = counter;
    counter = (_e30 + uint(1));
    _group_0_binding_1_cs[uint((base + 2u))] = uint(value_1);
    uint _e39 = counter;
    _group_0_binding_1_cs[uint((base + 3u))] = _e39;
    if (((index & 1u) != 0u)) {
        uint _e48 = counter;
        counter = (_e48 + uint(1));
        local = uint(value_1);
    } else {
        uint _e54 = counter;
        counter = (_e54 + uint(1));
        local = uint(value_1);
    }
    uint _e61 = local;
    _group_0_binding_1_cs[uint((base + 4u))] = _e61;
    uint _e66 = counter;
    _group_0_binding_1_cs[uint((base + 5u))] = _e66;
    _group_0_binding_1_cs[uint((base + 6u))] = uint(float(16777217u));
    _group_0_binding_1_cs[uint((base + 7u))] = uint(float(2147483649u));
    _group_0_binding_1_cs[uint((base + 8u))] = uint(float(true));
    local_1 = 7;
    extra = 0;
    extra = 3;
    int _e98 = local_1;
    int _e99 = extra;
    _group_0_binding_1_cs[uint((base + 9u))] = uint((_e98 + _e99));
}

