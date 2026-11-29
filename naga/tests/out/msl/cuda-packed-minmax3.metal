// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef uint type_2[1];
struct type_3 {
    uint value;
    char _pad1[12];
};

uint maximum(
    uint a,
    uint b,
    uint c
) {
    return ((metal::max(metal::max((a & 65535u) ^ 32768u, (b & 65535u) ^ 32768u), (c & 65535u) ^ 32768u) ^ 32768u) & 65535u) | (((metal::max(metal::max(((a >> 16u) & 65535u) ^ 32768u, ((b >> 16u) & 65535u) ^ 32768u), ((c >> 16u) & 65535u) ^ 32768u) ^ 32768u) & 65535u) << 16u);
}

uint minimum(
    uint a_1,
    uint b_1,
    uint c_1
) {
    return ((metal::min(metal::min((a_1 & 65535u) ^ 32768u, (b_1 & 65535u) ^ 32768u), (c_1 & 65535u) ^ 32768u) ^ 32768u) & 65535u) | (((metal::min(metal::min(((a_1 >> 16u) & 65535u) ^ 32768u, ((b_1 >> 16u) & 65535u) ^ 32768u), ((c_1 >> 16u) & 65535u) ^ 32768u) ^ 32768u) & 65535u) << 16u);
}

uint repeat_lane(
    int value
) {
    uint local_15 = {};
    uint lane = static_cast<uint>(value) & 65535u;
    local_15 = 16u;
    uint _e6 = local_15;
    return (lane << _e6) | lane;
}
int naga_neg(int val) {
    return as_type<int>(-as_type<uint>(val));
}


struct select_minmaxInput {
};
kernel void select_minmax(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, device type_2 const& input [[buffer(0)]]
, device type_2& output [[buffer(1)]]
, constant type_3& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    uint local = {};
    uint local_1 = {};
    uint local_2 = {};
    uint local_3 = {};
    uint local_4 = {};
    uint local_5 = {};
    uint counter = {};
    uint local_6 = {};
    uint local_7 = {};
    uint local_8 = {};
    uint local_9 = {};
    uint cursor = {};
    uint local_10 = {};
    uint local_11 = {};
    uint local_12 = {};
    uint local_13 = {};
    bool local_14 = {};
    uint count_1 = count.value;
    uint index = threadIdx.x + (blockIdx.x * 4u);
    if (index >= count_1) {
        return;
    }
    uint base = 4u + (index * 12u);
    local = static_cast<uint>(index * 3u);
    uint _e19 = local;
    uint a_2 = input[_e19];
    local_1 = static_cast<uint>((index * 3u) + 1u);
    uint _e29 = local_1;
    uint b_2 = input[_e29];
    local_2 = static_cast<uint>((index * 3u) + 2u);
    uint _e38 = local_2;
    uint c_2 = input[_e38];
    output[base] = ((metal::max(metal::max((a_2 & 65535u) ^ 32768u, (b_2 & 65535u) ^ 32768u), (c_2 & 65535u) ^ 32768u) ^ 32768u) & 65535u) | (((metal::max(metal::max(((a_2 >> 16u) & 65535u) ^ 32768u, ((b_2 >> 16u) & 65535u) ^ 32768u), ((c_2 >> 16u) & 65535u) ^ 32768u) ^ 32768u) & 65535u) << 16u);
    local_3 = static_cast<uint>(base + 1u);
    uint _e103 = local_3;
    output[_e103] = ((metal::min(metal::min((a_2 & 65535u) ^ 32768u, (b_2 & 65535u) ^ 32768u), (c_2 & 65535u) ^ 32768u) ^ 32768u) & 65535u) | (((metal::min(metal::min(((a_2 >> 16u) & 65535u) ^ 32768u, ((b_2 >> 16u) & 65535u) ^ 32768u), ((c_2 >> 16u) & 65535u) ^ 32768u) ^ 32768u) & 65535u) << 16u);
    uint _e105 = maximum(a_2, b_2, c_2);
    local_4 = static_cast<uint>(base + 2u);
    uint _e110 = local_4;
    output[_e110] = _e105;
    uint _e112 = minimum(a_2, b_2, c_2);
    local_5 = static_cast<uint>(base + 3u);
    uint _e117 = local_5;
    output[_e117] = _e112;
    counter = 0u;
    uint _e121 = counter;
    counter = _e121 + static_cast<uint>(1);
    uint _e130 = repeat_lane(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e121)) * as_type<uint>(3))) - as_type<uint>(11)));
    uint _e133 = counter;
    counter = _e133 + static_cast<uint>(1);
    uint _e141 = repeat_lane(as_type<int>(as_type<uint>(naga_neg(2)) - as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e133)) * as_type<uint>(2)))));
    uint _e142 = counter;
    counter = _e142 + static_cast<uint>(1);
    uint _e151 = repeat_lane(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e142)) * as_type<uint>(5))) - as_type<uint>(12)));
    local_6 = static_cast<uint>(base + 4u);
    uint _e184 = local_6;
    output[_e184] = ((metal::max(metal::max((_e130 & 65535u) ^ 32768u, (_e141 & 65535u) ^ 32768u), (_e151 & 65535u) ^ 32768u) ^ 32768u) & 65535u) | (((metal::max(metal::max(((_e130 >> 16u) & 65535u) ^ 32768u, ((_e141 >> 16u) & 65535u) ^ 32768u), ((_e151 >> 16u) & 65535u) ^ 32768u) ^ 32768u) & 65535u) << 16u);
    uint _e186 = counter;
    local_7 = static_cast<uint>(base + 6u);
    uint _e191 = local_7;
    output[_e191] = _e186;
    counter = 0u;
    uint _e194 = counter;
    counter = _e194 + static_cast<uint>(1);
    uint _e203 = repeat_lane(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e194)) * as_type<uint>(3))) - as_type<uint>(11)));
    uint _e206 = counter;
    counter = _e206 + static_cast<uint>(1);
    uint _e214 = repeat_lane(as_type<int>(as_type<uint>(naga_neg(2)) - as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e206)) * as_type<uint>(2)))));
    uint _e215 = counter;
    counter = _e215 + static_cast<uint>(1);
    uint _e224 = repeat_lane(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e215)) * as_type<uint>(5))) - as_type<uint>(12)));
    local_8 = static_cast<uint>(base + 5u);
    uint _e257 = local_8;
    output[_e257] = ((metal::min(metal::min((_e203 & 65535u) ^ 32768u, (_e214 & 65535u) ^ 32768u), (_e224 & 65535u) ^ 32768u) ^ 32768u) & 65535u) | (((metal::min(metal::min(((_e203 >> 16u) & 65535u) ^ 32768u, ((_e214 >> 16u) & 65535u) ^ 32768u), ((_e224 >> 16u) & 65535u) ^ 32768u) ^ 32768u) & 65535u) << 16u);
    uint _e259 = counter;
    local_9 = static_cast<uint>(base + 7u);
    uint _e264 = local_9;
    output[_e264] = _e259;
    cursor = index * 3u;
    uint _e269 = cursor;
    cursor = _e269 + static_cast<uint>(1);
    uint _e274 = input[_e269];
    uint _e275 = cursor;
    cursor = _e275 + static_cast<uint>(1);
    uint _e280 = input[_e275];
    uint _e281 = cursor;
    cursor = _e281 + static_cast<uint>(1);
    uint _e286 = input[_e281];
    local_10 = static_cast<uint>(base + 8u);
    uint _e319 = local_10;
    output[_e319] = ((metal::max(metal::max((_e274 & 65535u) ^ 32768u, (_e280 & 65535u) ^ 32768u), (_e286 & 65535u) ^ 32768u) ^ 32768u) & 65535u) | (((metal::max(metal::max(((_e274 >> 16u) & 65535u) ^ 32768u, ((_e280 >> 16u) & 65535u) ^ 32768u), ((_e286 >> 16u) & 65535u) ^ 32768u) ^ 32768u) & 65535u) << 16u);
    cursor = index * 3u;
    uint _e323 = cursor;
    cursor = _e323 + static_cast<uint>(1);
    uint _e328 = input[_e323];
    uint _e329 = cursor;
    cursor = _e329 + static_cast<uint>(1);
    uint _e334 = input[_e329];
    uint _e335 = cursor;
    cursor = _e335 + static_cast<uint>(1);
    uint _e340 = input[_e335];
    local_11 = static_cast<uint>(base + 9u);
    uint _e373 = local_11;
    output[_e373] = ((metal::min(metal::min((_e328 & 65535u) ^ 32768u, (_e334 & 65535u) ^ 32768u), (_e340 & 65535u) ^ 32768u) ^ 32768u) & 65535u) | (((metal::min(metal::min(((_e328 >> 16u) & 65535u) ^ 32768u, ((_e334 >> 16u) & 65535u) ^ 32768u), ((_e340 >> 16u) & 65535u) ^ 32768u) ^ 32768u) & 65535u) << 16u);
    uint _e375 = cursor;
    local_12 = static_cast<uint>(base + 10u);
    uint _e380 = local_12;
    output[_e380] = _e375;
    bool _e414 = (((metal::min(metal::min((4294967295u & 65535u) ^ 32768u, (196611u & 65535u) ^ 32768u), (458759u & 65535u) ^ 32768u) ^ 32768u) & 65535u) | (((metal::min(metal::min(((4294967295u >> 16u) & 65535u) ^ 32768u, ((196611u >> 16u) & 65535u) ^ 32768u), ((458759u >> 16u) & 65535u) ^ 32768u) ^ 32768u) & 65535u) << 16u)) == 4294967295u;
    local_14 = _e414;
    if (_e414) {
        local_14 = (((metal::max(metal::max((4294967295u & 65535u) ^ 32768u, (196611u & 65535u) ^ 32768u), (458759u & 65535u) ^ 32768u) ^ 32768u) & 65535u) | (((metal::max(metal::max(((4294967295u >> 16u) & 65535u) ^ 32768u, ((196611u >> 16u) & 65535u) ^ 32768u), ((458759u >> 16u) & 65535u) ^ 32768u) ^ 32768u) & 65535u) << 16u)) == 458759u;
    }
    bool _e449 = local_14;
    local_13 = static_cast<uint>(base + 11u);
    uint _e455 = local_13;
    output[_e455] = static_cast<uint>(_e449);
}
