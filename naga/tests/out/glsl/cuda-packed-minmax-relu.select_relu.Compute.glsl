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
    uint local = 0u;
    uint local_1 = 0u;
    uint local_2 = 0u;
    uint local_3 = 0u;
    uint local_4 = 0u;
    uint counter = 0u;
    uint local_5 = 0u;
    uint local_6 = 0u;
    uint local_7 = 0u;
    uint local_8 = 0u;
    uint local_9 = 0u;
    uint local_10 = 0u;
    uint local_11 = 0u;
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
    uint a_2 = _group_0_binding_0_cs[_e19];
    local_1 = uint(((index * 2u) + 1u));
    uint _e29 = local_1;
    uint b_2 = _group_0_binding_0_cs[_e29];
    _group_0_binding_1_cs[base] = (((max(max(((a_2 & 65535u) ^ 32768u), ((b_2 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(max((((a_2 >> 16u) & 65535u) ^ 32768u), (((b_2 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
    local_2 = uint((base + 1u));
    uint _e84 = local_2;
    _group_0_binding_1_cs[_e84] = (((max(min(((a_2 & 65535u) ^ 32768u), ((b_2 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(min((((a_2 >> 16u) & 65535u) ^ 32768u), (((b_2 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
    uint _e86 = maximum(a_2, b_2);
    local_3 = uint((base + 2u));
    uint _e91 = local_3;
    _group_0_binding_1_cs[_e91] = _e86;
    uint _e93 = minimum(a_2, b_2);
    local_4 = uint((base + 3u));
    uint _e98 = local_4;
    _group_0_binding_1_cs[_e98] = _e93;
    counter = 0u;
    uint _e102 = counter;
    counter = (_e102 + uint(1));
    local_6 = (((_e102 * 3u) + 1u) * 65537u);
    uint _e113 = local_6;
    uint _e114 = counter;
    counter = (_e114 + uint(1));
    local_7 = ((10u - (_e114 * 2u)) * 65537u);
    uint _e125 = local_7;
    local_5 = uint((base + 4u));
    uint _e153 = local_5;
    _group_0_binding_1_cs[_e153] = (((max(max(((_e113 & 65535u) ^ 32768u), ((_e125 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(max((((_e113 >> 16u) & 65535u) ^ 32768u), (((_e125 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
    uint _e155 = counter;
    local_8 = uint((base + 6u));
    uint _e160 = local_8;
    _group_0_binding_1_cs[_e160] = _e155;
    counter = 0u;
    uint _e163 = counter;
    counter = (_e163 + uint(1));
    local_10 = (((_e163 * 3u) + 1u) * 65537u);
    uint _e174 = local_10;
    uint _e175 = counter;
    counter = (_e175 + uint(1));
    local_11 = ((10u - (_e175 * 2u)) * 65537u);
    uint _e186 = local_11;
    local_9 = uint((base + 5u));
    uint _e214 = local_9;
    _group_0_binding_1_cs[_e214] = (((max(min(((_e174 & 65535u) ^ 32768u), ((_e186 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(min((((_e174 >> 16u) & 65535u) ^ 32768u), (((_e186 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
    uint _e216 = counter;
    local_12 = uint((base + 7u));
    uint _e221 = local_12;
    _group_0_binding_1_cs[_e221] = _e216;
    cursor = (index * 2u);
    uint _e226 = cursor;
    cursor = (_e226 + uint(1));
    uint _e231 = _group_0_binding_0_cs[_e226];
    uint _e232 = cursor;
    cursor = (_e232 + uint(1));
    uint _e237 = _group_0_binding_0_cs[_e232];
    local_13 = uint((base + 8u));
    uint _e265 = local_13;
    _group_0_binding_1_cs[_e265] = (((max(max(((_e231 & 65535u) ^ 32768u), ((_e237 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(max((((_e231 >> 16u) & 65535u) ^ 32768u), (((_e237 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
    cursor = (index * 2u);
    uint _e269 = cursor;
    cursor = (_e269 + uint(1));
    uint _e274 = _group_0_binding_0_cs[_e269];
    uint _e275 = cursor;
    cursor = (_e275 + uint(1));
    uint _e280 = _group_0_binding_0_cs[_e275];
    local_14 = uint((base + 9u));
    uint _e308 = local_14;
    _group_0_binding_1_cs[_e308] = (((max(min(((_e274 & 65535u) ^ 32768u), ((_e280 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(min((((_e274 >> 16u) & 65535u) ^ 32768u), (((_e280 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
    uint _e310 = cursor;
    local_15 = uint((base + 10u));
    uint _e315 = local_15;
    _group_0_binding_1_cs[_e315] = _e310;
    bool _e343 = ((((max(min(((4294967295u & 65535u) ^ 32768u), ((458759u & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(min((((4294967295u >> 16u) & 65535u) ^ 32768u), (((458759u >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u)) == 0u);
    local_17 = _e343;
    if (_e343) {
        local_17 = ((((max(max(((4294967295u & 65535u) ^ 32768u), ((458759u & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(max((((4294967295u >> 16u) & 65535u) ^ 32768u), (((458759u >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u)) == 458759u);
    }
    bool _e372 = local_17;
    local_16 = uint((base + 11u));
    uint _e378 = local_16;
    _group_0_binding_1_cs[_e378] = uint(_e372);
}

