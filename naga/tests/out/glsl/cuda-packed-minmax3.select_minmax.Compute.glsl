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
    uint local_15 = 0u;
    uint lane = (uint(value) & 65535u);
    local_15 = 16u;
    uint _e6 = local_15;
    return ((lane << _e6) | lane);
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
    uint cursor = 0u;
    uint local_10 = 0u;
    uint local_11 = 0u;
    uint local_12 = 0u;
    uint local_13 = 0u;
    bool local_14 = false;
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
    _group_0_binding_1_cs[base] = (((max(max(((a_2 & 65535u) ^ 32768u), ((b_2 & 65535u) ^ 32768u)), ((c_2 & 65535u) ^ 32768u)) ^ 32768u) & 65535u) | (((max(max((((a_2 >> 16u) & 65535u) ^ 32768u), (((b_2 >> 16u) & 65535u) ^ 32768u)), (((c_2 >> 16u) & 65535u) ^ 32768u)) ^ 32768u) & 65535u) << 16u));
    local_3 = uint((base + 1u));
    uint _e103 = local_3;
    _group_0_binding_1_cs[_e103] = (((min(min(((a_2 & 65535u) ^ 32768u), ((b_2 & 65535u) ^ 32768u)), ((c_2 & 65535u) ^ 32768u)) ^ 32768u) & 65535u) | (((min(min((((a_2 >> 16u) & 65535u) ^ 32768u), (((b_2 >> 16u) & 65535u) ^ 32768u)), (((c_2 >> 16u) & 65535u) ^ 32768u)) ^ 32768u) & 65535u) << 16u));
    uint _e105 = maximum(a_2, b_2, c_2);
    local_4 = uint((base + 2u));
    uint _e110 = local_4;
    _group_0_binding_1_cs[_e110] = _e105;
    uint _e112 = minimum(a_2, b_2, c_2);
    local_5 = uint((base + 3u));
    uint _e117 = local_5;
    _group_0_binding_1_cs[_e117] = _e112;
    counter = 0u;
    uint _e121 = counter;
    counter = (_e121 + uint(1));
    uint _e130 = repeat_lane(((int(_e121) * 3) - 11));
    uint _e133 = counter;
    counter = (_e133 + uint(1));
    uint _e141 = repeat_lane((-(2) - (int(_e133) * 2)));
    uint _e142 = counter;
    counter = (_e142 + uint(1));
    uint _e151 = repeat_lane(((int(_e142) * 5) - 12));
    local_6 = uint((base + 4u));
    uint _e184 = local_6;
    _group_0_binding_1_cs[_e184] = (((max(max(((_e130 & 65535u) ^ 32768u), ((_e141 & 65535u) ^ 32768u)), ((_e151 & 65535u) ^ 32768u)) ^ 32768u) & 65535u) | (((max(max((((_e130 >> 16u) & 65535u) ^ 32768u), (((_e141 >> 16u) & 65535u) ^ 32768u)), (((_e151 >> 16u) & 65535u) ^ 32768u)) ^ 32768u) & 65535u) << 16u));
    uint _e186 = counter;
    local_7 = uint((base + 6u));
    uint _e191 = local_7;
    _group_0_binding_1_cs[_e191] = _e186;
    counter = 0u;
    uint _e194 = counter;
    counter = (_e194 + uint(1));
    uint _e203 = repeat_lane(((int(_e194) * 3) - 11));
    uint _e206 = counter;
    counter = (_e206 + uint(1));
    uint _e214 = repeat_lane((-(2) - (int(_e206) * 2)));
    uint _e215 = counter;
    counter = (_e215 + uint(1));
    uint _e224 = repeat_lane(((int(_e215) * 5) - 12));
    local_8 = uint((base + 5u));
    uint _e257 = local_8;
    _group_0_binding_1_cs[_e257] = (((min(min(((_e203 & 65535u) ^ 32768u), ((_e214 & 65535u) ^ 32768u)), ((_e224 & 65535u) ^ 32768u)) ^ 32768u) & 65535u) | (((min(min((((_e203 >> 16u) & 65535u) ^ 32768u), (((_e214 >> 16u) & 65535u) ^ 32768u)), (((_e224 >> 16u) & 65535u) ^ 32768u)) ^ 32768u) & 65535u) << 16u));
    uint _e259 = counter;
    local_9 = uint((base + 7u));
    uint _e264 = local_9;
    _group_0_binding_1_cs[_e264] = _e259;
    cursor = (index * 3u);
    uint _e269 = cursor;
    cursor = (_e269 + uint(1));
    uint _e274 = _group_0_binding_0_cs[_e269];
    uint _e275 = cursor;
    cursor = (_e275 + uint(1));
    uint _e280 = _group_0_binding_0_cs[_e275];
    uint _e281 = cursor;
    cursor = (_e281 + uint(1));
    uint _e286 = _group_0_binding_0_cs[_e281];
    local_10 = uint((base + 8u));
    uint _e319 = local_10;
    _group_0_binding_1_cs[_e319] = (((max(max(((_e274 & 65535u) ^ 32768u), ((_e280 & 65535u) ^ 32768u)), ((_e286 & 65535u) ^ 32768u)) ^ 32768u) & 65535u) | (((max(max((((_e274 >> 16u) & 65535u) ^ 32768u), (((_e280 >> 16u) & 65535u) ^ 32768u)), (((_e286 >> 16u) & 65535u) ^ 32768u)) ^ 32768u) & 65535u) << 16u));
    cursor = (index * 3u);
    uint _e323 = cursor;
    cursor = (_e323 + uint(1));
    uint _e328 = _group_0_binding_0_cs[_e323];
    uint _e329 = cursor;
    cursor = (_e329 + uint(1));
    uint _e334 = _group_0_binding_0_cs[_e329];
    uint _e335 = cursor;
    cursor = (_e335 + uint(1));
    uint _e340 = _group_0_binding_0_cs[_e335];
    local_11 = uint((base + 9u));
    uint _e373 = local_11;
    _group_0_binding_1_cs[_e373] = (((min(min(((_e328 & 65535u) ^ 32768u), ((_e334 & 65535u) ^ 32768u)), ((_e340 & 65535u) ^ 32768u)) ^ 32768u) & 65535u) | (((min(min((((_e328 >> 16u) & 65535u) ^ 32768u), (((_e334 >> 16u) & 65535u) ^ 32768u)), (((_e340 >> 16u) & 65535u) ^ 32768u)) ^ 32768u) & 65535u) << 16u));
    uint _e375 = cursor;
    local_12 = uint((base + 10u));
    uint _e380 = local_12;
    _group_0_binding_1_cs[_e380] = _e375;
    bool _e414 = ((((min(min(((4294967295u & 65535u) ^ 32768u), ((196611u & 65535u) ^ 32768u)), ((458759u & 65535u) ^ 32768u)) ^ 32768u) & 65535u) | (((min(min((((4294967295u >> 16u) & 65535u) ^ 32768u), (((196611u >> 16u) & 65535u) ^ 32768u)), (((458759u >> 16u) & 65535u) ^ 32768u)) ^ 32768u) & 65535u) << 16u)) == 4294967295u);
    local_14 = _e414;
    if (_e414) {
        local_14 = ((((max(max(((4294967295u & 65535u) ^ 32768u), ((196611u & 65535u) ^ 32768u)), ((458759u & 65535u) ^ 32768u)) ^ 32768u) & 65535u) | (((max(max((((4294967295u >> 16u) & 65535u) ^ 32768u), (((196611u >> 16u) & 65535u) ^ 32768u)), (((458759u >> 16u) & 65535u) ^ 32768u)) ^ 32768u) & 65535u) << 16u)) == 458759u);
    }
    bool _e449 = local_14;
    local_13 = uint((base + 11u));
    uint _e455 = local_13;
    _group_0_binding_1_cs[_e455] = uint(_e449);
}

