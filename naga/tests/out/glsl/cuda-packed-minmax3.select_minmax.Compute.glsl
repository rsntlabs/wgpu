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


uint maximum(uint a, uint b, uint c) {
    return (((max(max(((a & 65535u) ^ 32768u), ((b & 65535u) ^ 32768u)), ((c & 65535u) ^ 32768u)) ^ 32768u) & 65535u) | (((max(max((((a >> 16u) & 65535u) ^ 32768u), (((b >> 16u) & 65535u) ^ 32768u)), (((c >> 16u) & 65535u) ^ 32768u)) ^ 32768u) & 65535u) << 16u));
}

uint minimum(uint a_1, uint b_1, uint c_1) {
    return (((min(min(((a_1 & 65535u) ^ 32768u), ((b_1 & 65535u) ^ 32768u)), ((c_1 & 65535u) ^ 32768u)) ^ 32768u) & 65535u) | (((min(min((((a_1 >> 16u) & 65535u) ^ 32768u), (((b_1 >> 16u) & 65535u) ^ 32768u)), (((c_1 >> 16u) & 65535u) ^ 32768u)) ^ 32768u) & 65535u) << 16u));
}

uint repeat_lane(int value) {
    uint local_1 = 0u;
    uint lane = (uint(value) & 65535u);
    local_1 = 16u;
    uint _e6 = local_1;
    return ((lane << _e6) | lane);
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
    _group_0_binding_1_cs[base] = (((max(max(((a_2 & 65535u) ^ 32768u), ((b_2 & 65535u) ^ 32768u)), ((c_2 & 65535u) ^ 32768u)) ^ 32768u) & 65535u) | (((max(max((((a_2 >> 16u) & 65535u) ^ 32768u), (((b_2 >> 16u) & 65535u) ^ 32768u)), (((c_2 >> 16u) & 65535u) ^ 32768u)) ^ 32768u) & 65535u) << 16u));
    _group_0_binding_1_cs[uint((base + 1u))] = (((min(min(((a_2 & 65535u) ^ 32768u), ((b_2 & 65535u) ^ 32768u)), ((c_2 & 65535u) ^ 32768u)) ^ 32768u) & 65535u) | (((min(min((((a_2 >> 16u) & 65535u) ^ 32768u), (((b_2 >> 16u) & 65535u) ^ 32768u)), (((c_2 >> 16u) & 65535u) ^ 32768u)) ^ 32768u) & 65535u) << 16u));
    uint _e97 = maximum(a_2, b_2, c_2);
    _group_0_binding_1_cs[uint((base + 2u))] = _e97;
    uint _e102 = minimum(a_2, b_2, c_2);
    _group_0_binding_1_cs[uint((base + 3u))] = _e102;
    counter = 0u;
    uint _e109 = counter;
    counter = (_e109 + uint(1));
    uint _e118 = repeat_lane(((int(_e109) * 3) - 11));
    uint _e121 = counter;
    counter = (_e121 + uint(1));
    uint _e129 = repeat_lane((-(2) - (int(_e121) * 2)));
    uint _e130 = counter;
    counter = (_e130 + uint(1));
    uint _e139 = repeat_lane(((int(_e130) * 5) - 12));
    _group_0_binding_1_cs[uint((base + 4u))] = (((max(max(((_e118 & 65535u) ^ 32768u), ((_e129 & 65535u) ^ 32768u)), ((_e139 & 65535u) ^ 32768u)) ^ 32768u) & 65535u) | (((max(max((((_e118 >> 16u) & 65535u) ^ 32768u), (((_e129 >> 16u) & 65535u) ^ 32768u)), (((_e139 >> 16u) & 65535u) ^ 32768u)) ^ 32768u) & 65535u) << 16u));
    uint _e172 = counter;
    _group_0_binding_1_cs[uint((base + 6u))] = _e172;
    counter = 0u;
    uint _e178 = counter;
    counter = (_e178 + uint(1));
    uint _e187 = repeat_lane(((int(_e178) * 3) - 11));
    uint _e190 = counter;
    counter = (_e190 + uint(1));
    uint _e198 = repeat_lane((-(2) - (int(_e190) * 2)));
    uint _e199 = counter;
    counter = (_e199 + uint(1));
    uint _e208 = repeat_lane(((int(_e199) * 5) - 12));
    _group_0_binding_1_cs[uint((base + 5u))] = (((min(min(((_e187 & 65535u) ^ 32768u), ((_e198 & 65535u) ^ 32768u)), ((_e208 & 65535u) ^ 32768u)) ^ 32768u) & 65535u) | (((min(min((((_e187 >> 16u) & 65535u) ^ 32768u), (((_e198 >> 16u) & 65535u) ^ 32768u)), (((_e208 >> 16u) & 65535u) ^ 32768u)) ^ 32768u) & 65535u) << 16u));
    uint _e241 = counter;
    _group_0_binding_1_cs[uint((base + 7u))] = _e241;
    cursor = (index * 3u);
    uint _e249 = cursor;
    cursor = (_e249 + uint(1));
    uint _e254 = _group_0_binding_0_cs[_e249];
    uint _e255 = cursor;
    cursor = (_e255 + uint(1));
    uint _e260 = _group_0_binding_0_cs[_e255];
    uint _e261 = cursor;
    cursor = (_e261 + uint(1));
    uint _e266 = _group_0_binding_0_cs[_e261];
    _group_0_binding_1_cs[uint((base + 8u))] = (((max(max(((_e254 & 65535u) ^ 32768u), ((_e260 & 65535u) ^ 32768u)), ((_e266 & 65535u) ^ 32768u)) ^ 32768u) & 65535u) | (((max(max((((_e254 >> 16u) & 65535u) ^ 32768u), (((_e260 >> 16u) & 65535u) ^ 32768u)), (((_e266 >> 16u) & 65535u) ^ 32768u)) ^ 32768u) & 65535u) << 16u));
    cursor = (index * 3u);
    uint _e301 = cursor;
    cursor = (_e301 + uint(1));
    uint _e306 = _group_0_binding_0_cs[_e301];
    uint _e307 = cursor;
    cursor = (_e307 + uint(1));
    uint _e312 = _group_0_binding_0_cs[_e307];
    uint _e313 = cursor;
    cursor = (_e313 + uint(1));
    uint _e318 = _group_0_binding_0_cs[_e313];
    _group_0_binding_1_cs[uint((base + 9u))] = (((min(min(((_e306 & 65535u) ^ 32768u), ((_e312 & 65535u) ^ 32768u)), ((_e318 & 65535u) ^ 32768u)) ^ 32768u) & 65535u) | (((min(min((((_e306 >> 16u) & 65535u) ^ 32768u), (((_e312 >> 16u) & 65535u) ^ 32768u)), (((_e318 >> 16u) & 65535u) ^ 32768u)) ^ 32768u) & 65535u) << 16u));
    uint _e351 = cursor;
    _group_0_binding_1_cs[uint((base + 10u))] = _e351;
    bool _e388 = ((((min(min(((4294967295u & 65535u) ^ 32768u), ((196611u & 65535u) ^ 32768u)), ((458759u & 65535u) ^ 32768u)) ^ 32768u) & 65535u) | (((min(min((((4294967295u >> 16u) & 65535u) ^ 32768u), (((196611u >> 16u) & 65535u) ^ 32768u)), (((458759u >> 16u) & 65535u) ^ 32768u)) ^ 32768u) & 65535u) << 16u)) == 4294967295u);
    local = _e388;
    if (_e388) {
        local = ((((max(max(((4294967295u & 65535u) ^ 32768u), ((196611u & 65535u) ^ 32768u)), ((458759u & 65535u) ^ 32768u)) ^ 32768u) & 65535u) | (((max(max((((4294967295u >> 16u) & 65535u) ^ 32768u), (((196611u >> 16u) & 65535u) ^ 32768u)), (((458759u >> 16u) & 65535u) ^ 32768u)) ^ 32768u) & 65535u) << 16u)) == 458759u);
    }
    bool _e423 = local;
    _group_0_binding_1_cs[uint((base + 11u))] = uint(_e423);
}

