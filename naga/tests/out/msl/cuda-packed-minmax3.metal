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
    uint local_1 = {};
    uint lane = static_cast<uint>(value) & 65535u;
    local_1 = 16u;
    uint _e6 = local_1;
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
    uint counter = {};
    uint cursor = {};
    bool local = {};
    uint count_1 = count.value;
    uint index = threadIdx.x + (blockIdx.x * 4u);
    if (index >= count_1) {
        return;
    }
    uint base = 4u + (index * 12u);
    uint a_2 = input[static_cast<uint>(index * 3u)];
    uint b_2 = input[static_cast<uint>((index * 3u) + 1u)];
    uint c_2 = input[static_cast<uint>((index * 3u) + 2u)];
    output[base] = ((metal::max(metal::max((a_2 & 65535u) ^ 32768u, (b_2 & 65535u) ^ 32768u), (c_2 & 65535u) ^ 32768u) ^ 32768u) & 65535u) | (((metal::max(metal::max(((a_2 >> 16u) & 65535u) ^ 32768u, ((b_2 >> 16u) & 65535u) ^ 32768u), ((c_2 >> 16u) & 65535u) ^ 32768u) ^ 32768u) & 65535u) << 16u);
    output[static_cast<uint>(base + 1u)] = ((metal::min(metal::min((a_2 & 65535u) ^ 32768u, (b_2 & 65535u) ^ 32768u), (c_2 & 65535u) ^ 32768u) ^ 32768u) & 65535u) | (((metal::min(metal::min(((a_2 >> 16u) & 65535u) ^ 32768u, ((b_2 >> 16u) & 65535u) ^ 32768u), ((c_2 >> 16u) & 65535u) ^ 32768u) ^ 32768u) & 65535u) << 16u);
    uint _e97 = maximum(a_2, b_2, c_2);
    output[static_cast<uint>(base + 2u)] = _e97;
    uint _e102 = minimum(a_2, b_2, c_2);
    output[static_cast<uint>(base + 3u)] = _e102;
    counter = 0u;
    uint _e109 = counter;
    counter = _e109 + static_cast<uint>(1);
    uint _e118 = repeat_lane(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e109)) * as_type<uint>(3))) - as_type<uint>(11)));
    uint _e121 = counter;
    counter = _e121 + static_cast<uint>(1);
    uint _e129 = repeat_lane(as_type<int>(as_type<uint>(naga_neg(2)) - as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e121)) * as_type<uint>(2)))));
    uint _e130 = counter;
    counter = _e130 + static_cast<uint>(1);
    uint _e139 = repeat_lane(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e130)) * as_type<uint>(5))) - as_type<uint>(12)));
    output[static_cast<uint>(base + 4u)] = ((metal::max(metal::max((_e118 & 65535u) ^ 32768u, (_e129 & 65535u) ^ 32768u), (_e139 & 65535u) ^ 32768u) ^ 32768u) & 65535u) | (((metal::max(metal::max(((_e118 >> 16u) & 65535u) ^ 32768u, ((_e129 >> 16u) & 65535u) ^ 32768u), ((_e139 >> 16u) & 65535u) ^ 32768u) ^ 32768u) & 65535u) << 16u);
    uint _e172 = counter;
    output[static_cast<uint>(base + 6u)] = _e172;
    counter = 0u;
    uint _e178 = counter;
    counter = _e178 + static_cast<uint>(1);
    uint _e187 = repeat_lane(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e178)) * as_type<uint>(3))) - as_type<uint>(11)));
    uint _e190 = counter;
    counter = _e190 + static_cast<uint>(1);
    uint _e198 = repeat_lane(as_type<int>(as_type<uint>(naga_neg(2)) - as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e190)) * as_type<uint>(2)))));
    uint _e199 = counter;
    counter = _e199 + static_cast<uint>(1);
    uint _e208 = repeat_lane(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e199)) * as_type<uint>(5))) - as_type<uint>(12)));
    output[static_cast<uint>(base + 5u)] = ((metal::min(metal::min((_e187 & 65535u) ^ 32768u, (_e198 & 65535u) ^ 32768u), (_e208 & 65535u) ^ 32768u) ^ 32768u) & 65535u) | (((metal::min(metal::min(((_e187 >> 16u) & 65535u) ^ 32768u, ((_e198 >> 16u) & 65535u) ^ 32768u), ((_e208 >> 16u) & 65535u) ^ 32768u) ^ 32768u) & 65535u) << 16u);
    uint _e241 = counter;
    output[static_cast<uint>(base + 7u)] = _e241;
    cursor = index * 3u;
    uint _e249 = cursor;
    cursor = _e249 + static_cast<uint>(1);
    uint _e254 = input[_e249];
    uint _e255 = cursor;
    cursor = _e255 + static_cast<uint>(1);
    uint _e260 = input[_e255];
    uint _e261 = cursor;
    cursor = _e261 + static_cast<uint>(1);
    uint _e266 = input[_e261];
    output[static_cast<uint>(base + 8u)] = ((metal::max(metal::max((_e254 & 65535u) ^ 32768u, (_e260 & 65535u) ^ 32768u), (_e266 & 65535u) ^ 32768u) ^ 32768u) & 65535u) | (((metal::max(metal::max(((_e254 >> 16u) & 65535u) ^ 32768u, ((_e260 >> 16u) & 65535u) ^ 32768u), ((_e266 >> 16u) & 65535u) ^ 32768u) ^ 32768u) & 65535u) << 16u);
    cursor = index * 3u;
    uint _e301 = cursor;
    cursor = _e301 + static_cast<uint>(1);
    uint _e306 = input[_e301];
    uint _e307 = cursor;
    cursor = _e307 + static_cast<uint>(1);
    uint _e312 = input[_e307];
    uint _e313 = cursor;
    cursor = _e313 + static_cast<uint>(1);
    uint _e318 = input[_e313];
    output[static_cast<uint>(base + 9u)] = ((metal::min(metal::min((_e306 & 65535u) ^ 32768u, (_e312 & 65535u) ^ 32768u), (_e318 & 65535u) ^ 32768u) ^ 32768u) & 65535u) | (((metal::min(metal::min(((_e306 >> 16u) & 65535u) ^ 32768u, ((_e312 >> 16u) & 65535u) ^ 32768u), ((_e318 >> 16u) & 65535u) ^ 32768u) ^ 32768u) & 65535u) << 16u);
    uint _e351 = cursor;
    output[static_cast<uint>(base + 10u)] = _e351;
    bool _e388 = (((metal::min(metal::min((4294967295u & 65535u) ^ 32768u, (196611u & 65535u) ^ 32768u), (458759u & 65535u) ^ 32768u) ^ 32768u) & 65535u) | (((metal::min(metal::min(((4294967295u >> 16u) & 65535u) ^ 32768u, ((196611u >> 16u) & 65535u) ^ 32768u), ((458759u >> 16u) & 65535u) ^ 32768u) ^ 32768u) & 65535u) << 16u)) == 4294967295u;
    local = _e388;
    if (_e388) {
        local = (((metal::max(metal::max((4294967295u & 65535u) ^ 32768u, (196611u & 65535u) ^ 32768u), (458759u & 65535u) ^ 32768u) ^ 32768u) & 65535u) | (((metal::max(metal::max(((4294967295u >> 16u) & 65535u) ^ 32768u, ((196611u >> 16u) & 65535u) ^ 32768u), ((458759u >> 16u) & 65535u) ^ 32768u) ^ 32768u) & 65535u) << 16u)) == 458759u;
    }
    bool _e423 = local;
    output[static_cast<uint>(base + 11u)] = static_cast<uint>(_e423);
}
