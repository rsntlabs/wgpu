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
    uint counter = 0u;
    uint cursor = 0u;
    bool local = false;
    uint count_1 = _group_0_binding_2_cs.value;
    uint index = (threadIdx.x + (blockIdx.x * 4u));
    if ((index >= count_1)) {
        return;
    }
    uint base = (4u + (index * 12u));
    uint a_2 = _group_0_binding_0_cs[uint((index * 3u))];
    uint b_2 = _group_0_binding_0_cs[uint(((index * 3u) + 1u))];
    uint c_2 = _group_0_binding_0_cs[uint(((index * 3u) + 2u))];
    _group_0_binding_1_cs[base] = (((max(max(max(((a_2 & 65535u) ^ 32768u), ((b_2 & 65535u) ^ 32768u)), ((c_2 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(max(max((((a_2 >> 16u) & 65535u) ^ 32768u), (((b_2 >> 16u) & 65535u) ^ 32768u)), (((c_2 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
    _group_0_binding_1_cs[uint((base + 1u))] = (((max(min(min(((a_2 & 65535u) ^ 32768u), ((b_2 & 65535u) ^ 32768u)), ((c_2 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(min(min((((a_2 >> 16u) & 65535u) ^ 32768u), (((b_2 >> 16u) & 65535u) ^ 32768u)), (((c_2 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
    uint _e101 = maximum(a_2, b_2, c_2);
    _group_0_binding_1_cs[uint((base + 2u))] = _e101;
    uint _e106 = minimum(a_2, b_2, c_2);
    _group_0_binding_1_cs[uint((base + 3u))] = _e106;
    counter = 0u;
    uint _e113 = counter;
    counter = (_e113 + uint(1));
    uint _e122 = (((_e113 * 3u) + 1u) * 65537u);
    uint _e123 = counter;
    counter = (_e123 + uint(1));
    uint _e132 = ((10u - (_e123 * 2u)) * 65537u);
    uint _e133 = counter;
    counter = (_e133 + uint(1));
    uint _e142 = (((_e133 * 5u) + 2u) * 65537u);
    _group_0_binding_1_cs[uint((base + 4u))] = (((max(max(max(((_e122 & 65535u) ^ 32768u), ((_e132 & 65535u) ^ 32768u)), ((_e142 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(max(max((((_e122 >> 16u) & 65535u) ^ 32768u), (((_e132 >> 16u) & 65535u) ^ 32768u)), (((_e142 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
    uint _e177 = counter;
    _group_0_binding_1_cs[uint((base + 6u))] = _e177;
    counter = 0u;
    uint _e183 = counter;
    counter = (_e183 + uint(1));
    uint _e192 = (((_e183 * 3u) + 1u) * 65537u);
    uint _e193 = counter;
    counter = (_e193 + uint(1));
    uint _e202 = ((10u - (_e193 * 2u)) * 65537u);
    uint _e203 = counter;
    counter = (_e203 + uint(1));
    uint _e212 = (((_e203 * 5u) + 2u) * 65537u);
    _group_0_binding_1_cs[uint((base + 5u))] = (((max(min(min(((_e192 & 65535u) ^ 32768u), ((_e202 & 65535u) ^ 32768u)), ((_e212 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(min(min((((_e192 >> 16u) & 65535u) ^ 32768u), (((_e202 >> 16u) & 65535u) ^ 32768u)), (((_e212 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
    uint _e247 = counter;
    _group_0_binding_1_cs[uint((base + 7u))] = _e247;
    cursor = (index * 3u);
    uint _e255 = cursor;
    cursor = (_e255 + uint(1));
    uint _e260 = _group_0_binding_0_cs[_e255];
    uint _e261 = cursor;
    cursor = (_e261 + uint(1));
    uint _e266 = _group_0_binding_0_cs[_e261];
    uint _e267 = cursor;
    cursor = (_e267 + uint(1));
    uint _e272 = _group_0_binding_0_cs[_e267];
    _group_0_binding_1_cs[uint((base + 8u))] = (((max(max(max(((_e260 & 65535u) ^ 32768u), ((_e266 & 65535u) ^ 32768u)), ((_e272 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(max(max((((_e260 >> 16u) & 65535u) ^ 32768u), (((_e266 >> 16u) & 65535u) ^ 32768u)), (((_e272 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
    cursor = (index * 3u);
    uint _e309 = cursor;
    cursor = (_e309 + uint(1));
    uint _e314 = _group_0_binding_0_cs[_e309];
    uint _e315 = cursor;
    cursor = (_e315 + uint(1));
    uint _e320 = _group_0_binding_0_cs[_e315];
    uint _e321 = cursor;
    cursor = (_e321 + uint(1));
    uint _e326 = _group_0_binding_0_cs[_e321];
    _group_0_binding_1_cs[uint((base + 9u))] = (((max(min(min(((_e314 & 65535u) ^ 32768u), ((_e320 & 65535u) ^ 32768u)), ((_e326 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(min(min((((_e314 >> 16u) & 65535u) ^ 32768u), (((_e320 >> 16u) & 65535u) ^ 32768u)), (((_e326 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
    uint _e361 = cursor;
    _group_0_binding_1_cs[uint((base + 10u))] = _e361;
    bool _e400 = ((((max(min(min(((4294967295u & 65535u) ^ 32768u), ((196611u & 65535u) ^ 32768u)), ((458759u & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(min(min((((4294967295u >> 16u) & 65535u) ^ 32768u), (((196611u >> 16u) & 65535u) ^ 32768u)), (((458759u >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u)) == 0u);
    local = _e400;
    if (_e400) {
        local = ((((max(max(max(((4294967295u & 65535u) ^ 32768u), ((196611u & 65535u) ^ 32768u)), ((458759u & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(max(max((((4294967295u >> 16u) & 65535u) ^ 32768u), (((196611u >> 16u) & 65535u) ^ 32768u)), (((458759u >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u)) == 458759u);
    }
    bool _e437 = local;
    _group_0_binding_1_cs[uint((base + 11u))] = uint(_e437);
}

