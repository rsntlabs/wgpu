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


uint maximum(uint a, uint b, uint c) {
    return (((max(max(max(((a & 65535u) ^ 32768u), ((b & 65535u) ^ 32768u)), ((c & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(max(max((((a >> 16u) & 65535u) ^ 32768u), (((b >> 16u) & 65535u) ^ 32768u)), (((c >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
}

uint minimum(uint a_1, uint b_1, uint c_1) {
    return (((max(min(min(((a_1 & 65535u) ^ 32768u), ((b_1 & 65535u) ^ 32768u)), ((c_1 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(min(min((((a_1 >> 16u) & 65535u) ^ 32768u), (((b_1 >> 16u) & 65535u) ^ 32768u)), (((c_1 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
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
    uint local_7 = 0u;
    uint local_8 = 0u;
    uint local_9 = 0u;
    uint local_10 = 0u;
    uint local_11 = 0u;
    uint local_12 = 0u;
    uint local_13 = 0u;
    uint local_14 = 0u;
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
    uint a_2 = _group_0_binding_0_cs[_e19];
    local_1 = uint(((index * 3u) + 1u));
    uint _e29 = local_1;
    uint b_2 = _group_0_binding_0_cs[_e29];
    local_2 = uint(((index * 3u) + 2u));
    uint _e38 = local_2;
    uint c_2 = _group_0_binding_0_cs[_e38];
    _group_0_binding_1_cs[base] = (((max(max(max(((a_2 & 65535u) ^ 32768u), ((b_2 & 65535u) ^ 32768u)), ((c_2 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(max(max((((a_2 >> 16u) & 65535u) ^ 32768u), (((b_2 >> 16u) & 65535u) ^ 32768u)), (((c_2 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
    local_3 = uint((base + 1u));
    uint _e107 = local_3;
    _group_0_binding_1_cs[_e107] = (((max(min(min(((a_2 & 65535u) ^ 32768u), ((b_2 & 65535u) ^ 32768u)), ((c_2 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(min(min((((a_2 >> 16u) & 65535u) ^ 32768u), (((b_2 >> 16u) & 65535u) ^ 32768u)), (((c_2 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
    uint _e109 = maximum(a_2, b_2, c_2);
    local_4 = uint((base + 2u));
    uint _e114 = local_4;
    _group_0_binding_1_cs[_e114] = _e109;
    uint _e116 = minimum(a_2, b_2, c_2);
    local_5 = uint((base + 3u));
    uint _e121 = local_5;
    _group_0_binding_1_cs[_e121] = _e116;
    counter = 0u;
    uint _e125 = counter;
    counter = (_e125 + uint(1));
    local_7 = (((_e125 * 3u) + 1u) * 65537u);
    uint _e136 = local_7;
    uint _e137 = counter;
    counter = (_e137 + uint(1));
    local_8 = ((10u - (_e137 * 2u)) * 65537u);
    uint _e148 = local_8;
    uint _e149 = counter;
    counter = (_e149 + uint(1));
    local_9 = (((_e149 * 5u) + 2u) * 65537u);
    uint _e160 = local_9;
    local_6 = uint((base + 4u));
    uint _e195 = local_6;
    _group_0_binding_1_cs[_e195] = (((max(max(max(((_e136 & 65535u) ^ 32768u), ((_e148 & 65535u) ^ 32768u)), ((_e160 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(max(max((((_e136 >> 16u) & 65535u) ^ 32768u), (((_e148 >> 16u) & 65535u) ^ 32768u)), (((_e160 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
    uint _e197 = counter;
    local_10 = uint((base + 6u));
    uint _e202 = local_10;
    _group_0_binding_1_cs[_e202] = _e197;
    counter = 0u;
    uint _e205 = counter;
    counter = (_e205 + uint(1));
    local_12 = (((_e205 * 3u) + 1u) * 65537u);
    uint _e216 = local_12;
    uint _e217 = counter;
    counter = (_e217 + uint(1));
    local_13 = ((10u - (_e217 * 2u)) * 65537u);
    uint _e228 = local_13;
    uint _e229 = counter;
    counter = (_e229 + uint(1));
    local_14 = (((_e229 * 5u) + 2u) * 65537u);
    uint _e240 = local_14;
    local_11 = uint((base + 5u));
    uint _e275 = local_11;
    _group_0_binding_1_cs[_e275] = (((max(min(min(((_e216 & 65535u) ^ 32768u), ((_e228 & 65535u) ^ 32768u)), ((_e240 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(min(min((((_e216 >> 16u) & 65535u) ^ 32768u), (((_e228 >> 16u) & 65535u) ^ 32768u)), (((_e240 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
    uint _e277 = counter;
    local_15 = uint((base + 7u));
    uint _e282 = local_15;
    _group_0_binding_1_cs[_e282] = _e277;
    cursor = (index * 3u);
    uint _e287 = cursor;
    cursor = (_e287 + uint(1));
    uint _e292 = _group_0_binding_0_cs[_e287];
    uint _e293 = cursor;
    cursor = (_e293 + uint(1));
    uint _e298 = _group_0_binding_0_cs[_e293];
    uint _e299 = cursor;
    cursor = (_e299 + uint(1));
    uint _e304 = _group_0_binding_0_cs[_e299];
    local_16 = uint((base + 8u));
    uint _e339 = local_16;
    _group_0_binding_1_cs[_e339] = (((max(max(max(((_e292 & 65535u) ^ 32768u), ((_e298 & 65535u) ^ 32768u)), ((_e304 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(max(max((((_e292 >> 16u) & 65535u) ^ 32768u), (((_e298 >> 16u) & 65535u) ^ 32768u)), (((_e304 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
    cursor = (index * 3u);
    uint _e343 = cursor;
    cursor = (_e343 + uint(1));
    uint _e348 = _group_0_binding_0_cs[_e343];
    uint _e349 = cursor;
    cursor = (_e349 + uint(1));
    uint _e354 = _group_0_binding_0_cs[_e349];
    uint _e355 = cursor;
    cursor = (_e355 + uint(1));
    uint _e360 = _group_0_binding_0_cs[_e355];
    local_17 = uint((base + 9u));
    uint _e395 = local_17;
    _group_0_binding_1_cs[_e395] = (((max(min(min(((_e348 & 65535u) ^ 32768u), ((_e354 & 65535u) ^ 32768u)), ((_e360 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(min(min((((_e348 >> 16u) & 65535u) ^ 32768u), (((_e354 >> 16u) & 65535u) ^ 32768u)), (((_e360 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
    uint _e397 = cursor;
    local_18 = uint((base + 10u));
    uint _e402 = local_18;
    _group_0_binding_1_cs[_e402] = _e397;
    bool _e438 = ((((max(min(min(((4294967295u & 65535u) ^ 32768u), ((196611u & 65535u) ^ 32768u)), ((458759u & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(min(min((((4294967295u >> 16u) & 65535u) ^ 32768u), (((196611u >> 16u) & 65535u) ^ 32768u)), (((458759u >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u)) == 0u);
    local_20 = _e438;
    if (_e438) {
        local_20 = ((((max(max(max(((4294967295u & 65535u) ^ 32768u), ((196611u & 65535u) ^ 32768u)), ((458759u & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(max(max((((4294967295u >> 16u) & 65535u) ^ 32768u), (((196611u >> 16u) & 65535u) ^ 32768u)), (((458759u >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u)) == 458759u);
    }
    bool _e475 = local_20;
    local_19 = uint((base + 11u));
    uint _e481 = local_19;
    _group_0_binding_1_cs[_e481] = uint(_e475);
}

