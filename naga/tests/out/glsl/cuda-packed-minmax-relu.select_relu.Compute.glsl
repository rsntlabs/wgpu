#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct type_2 {
    uint value;
};
layout(std430) readonly buffer type_1_block_0Compute { uint _group_0_binding_0_cs[]; };

layout(std430) buffer type_1_block_1Compute { uint _group_0_binding_1_cs[]; };

layout(std140) uniform type_2_block_2Compute { type_2 _group_0_binding_2_cs; };


uint maximum(uint a, uint b) {
    return (((max(max(((a & 65535u) ^ 32768u), ((b & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(max((((a >> 16u) & 65535u) ^ 32768u), (((b >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
}

uint minimum(uint a_1, uint b_1) {
    return (((max(min(((a_1 & 65535u) ^ 32768u), ((b_1 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(min((((a_1 >> 16u) & 65535u) ^ 32768u), (((b_1 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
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
    uint a_2 = _group_0_binding_0_cs[uint((index * 2u))];
    uint b_2 = _group_0_binding_0_cs[uint(((index * 2u) + 1u))];
    _group_0_binding_1_cs[base] = (((max(max(((a_2 & 65535u) ^ 32768u), ((b_2 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(max((((a_2 >> 16u) & 65535u) ^ 32768u), (((b_2 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
    _group_0_binding_1_cs[uint((base + 1u))] = (((max(min(((a_2 & 65535u) ^ 32768u), ((b_2 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(min((((a_2 >> 16u) & 65535u) ^ 32768u), (((b_2 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
    uint _e80 = maximum(a_2, b_2);
    _group_0_binding_1_cs[uint((base + 2u))] = _e80;
    uint _e85 = minimum(a_2, b_2);
    _group_0_binding_1_cs[uint((base + 3u))] = _e85;
    counter = 0u;
    uint _e92 = counter;
    counter = (_e92 + uint(1));
    uint _e101 = (((_e92 * 3u) + 1u) * 65537u);
    uint _e102 = counter;
    counter = (_e102 + uint(1));
    uint _e111 = ((10u - (_e102 * 2u)) * 65537u);
    _group_0_binding_1_cs[uint((base + 4u))] = (((max(max(((_e101 & 65535u) ^ 32768u), ((_e111 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(max((((_e101 >> 16u) & 65535u) ^ 32768u), (((_e111 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
    uint _e139 = counter;
    _group_0_binding_1_cs[uint((base + 6u))] = _e139;
    counter = 0u;
    uint _e145 = counter;
    counter = (_e145 + uint(1));
    uint _e154 = (((_e145 * 3u) + 1u) * 65537u);
    uint _e155 = counter;
    counter = (_e155 + uint(1));
    uint _e164 = ((10u - (_e155 * 2u)) * 65537u);
    _group_0_binding_1_cs[uint((base + 5u))] = (((max(min(((_e154 & 65535u) ^ 32768u), ((_e164 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(min((((_e154 >> 16u) & 65535u) ^ 32768u), (((_e164 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
    uint _e192 = counter;
    _group_0_binding_1_cs[uint((base + 7u))] = _e192;
    cursor = (index * 2u);
    uint _e200 = cursor;
    cursor = (_e200 + uint(1));
    uint _e205 = _group_0_binding_0_cs[_e200];
    uint _e206 = cursor;
    cursor = (_e206 + uint(1));
    uint _e211 = _group_0_binding_0_cs[_e206];
    _group_0_binding_1_cs[uint((base + 8u))] = (((max(max(((_e205 & 65535u) ^ 32768u), ((_e211 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(max((((_e205 >> 16u) & 65535u) ^ 32768u), (((_e211 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
    cursor = (index * 2u);
    uint _e241 = cursor;
    cursor = (_e241 + uint(1));
    uint _e246 = _group_0_binding_0_cs[_e241];
    uint _e247 = cursor;
    cursor = (_e247 + uint(1));
    uint _e252 = _group_0_binding_0_cs[_e247];
    _group_0_binding_1_cs[uint((base + 9u))] = (((max(min(((_e246 & 65535u) ^ 32768u), ((_e252 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(min((((_e246 >> 16u) & 65535u) ^ 32768u), (((_e252 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
    uint _e280 = cursor;
    _group_0_binding_1_cs[uint((base + 10u))] = _e280;
    bool _e311 = ((((max(min(((4294967295u & 65535u) ^ 32768u), ((458759u & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(min((((4294967295u >> 16u) & 65535u) ^ 32768u), (((458759u >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u)) == 0u);
    local = _e311;
    if (_e311) {
        local = ((((max(max(((4294967295u & 65535u) ^ 32768u), ((458759u & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(max((((4294967295u >> 16u) & 65535u) ^ 32768u), (((458759u >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u)) == 458759u);
    }
    bool _e340 = local;
    _group_0_binding_1_cs[uint((base + 11u))] = uint(_e340);
}

