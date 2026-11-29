// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef uint type_1[1];
struct type_2 {
    uint value;
    char _pad1[12];
};

uint maximum(
    uint a,
    uint b,
    uint c
) {
    return ((metal::max(metal::max(metal::max((a & 65535u) ^ 32768u, (b & 65535u) ^ 32768u), (c & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) | (((metal::max(metal::max(metal::max(((a >> 16u) & 65535u) ^ 32768u, ((b >> 16u) & 65535u) ^ 32768u), ((c >> 16u) & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) << 16u);
}

uint minimum(
    uint a_1,
    uint b_1,
    uint c_1
) {
    return ((metal::max(metal::min(metal::min((a_1 & 65535u) ^ 32768u, (b_1 & 65535u) ^ 32768u), (c_1 & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) | (((metal::max(metal::min(metal::min(((a_1 >> 16u) & 65535u) ^ 32768u, ((b_1 >> 16u) & 65535u) ^ 32768u), ((c_1 >> 16u) & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) << 16u);
}

struct select_reluInput {
};
kernel void select_relu(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, device type_1 const& input [[buffer(0)]]
, device type_1& output [[buffer(1)]]
, constant type_2& count [[buffer(2)]]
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
    uint local_10 = {};
    uint local_11 = {};
    uint local_12 = {};
    uint local_13 = {};
    uint local_14 = {};
    uint local_15 = {};
    uint cursor = {};
    uint local_16 = {};
    uint local_17 = {};
    uint local_18 = {};
    uint local_19 = {};
    bool local_20 = {};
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
    output[base] = ((metal::max(metal::max(metal::max((a_2 & 65535u) ^ 32768u, (b_2 & 65535u) ^ 32768u), (c_2 & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) | (((metal::max(metal::max(metal::max(((a_2 >> 16u) & 65535u) ^ 32768u, ((b_2 >> 16u) & 65535u) ^ 32768u), ((c_2 >> 16u) & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) << 16u);
    local_3 = static_cast<uint>(base + 1u);
    uint _e107 = local_3;
    output[_e107] = ((metal::max(metal::min(metal::min((a_2 & 65535u) ^ 32768u, (b_2 & 65535u) ^ 32768u), (c_2 & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) | (((metal::max(metal::min(metal::min(((a_2 >> 16u) & 65535u) ^ 32768u, ((b_2 >> 16u) & 65535u) ^ 32768u), ((c_2 >> 16u) & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) << 16u);
    uint _e109 = maximum(a_2, b_2, c_2);
    local_4 = static_cast<uint>(base + 2u);
    uint _e114 = local_4;
    output[_e114] = _e109;
    uint _e116 = minimum(a_2, b_2, c_2);
    local_5 = static_cast<uint>(base + 3u);
    uint _e121 = local_5;
    output[_e121] = _e116;
    counter = 0u;
    uint _e125 = counter;
    counter = _e125 + static_cast<uint>(1);
    local_7 = ((_e125 * 3u) + 1u) * 65537u;
    uint _e136 = local_7;
    uint _e137 = counter;
    counter = _e137 + static_cast<uint>(1);
    local_8 = (10u - (_e137 * 2u)) * 65537u;
    uint _e148 = local_8;
    uint _e149 = counter;
    counter = _e149 + static_cast<uint>(1);
    local_9 = ((_e149 * 5u) + 2u) * 65537u;
    uint _e160 = local_9;
    local_6 = static_cast<uint>(base + 4u);
    uint _e195 = local_6;
    output[_e195] = ((metal::max(metal::max(metal::max((_e136 & 65535u) ^ 32768u, (_e148 & 65535u) ^ 32768u), (_e160 & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) | (((metal::max(metal::max(metal::max(((_e136 >> 16u) & 65535u) ^ 32768u, ((_e148 >> 16u) & 65535u) ^ 32768u), ((_e160 >> 16u) & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) << 16u);
    uint _e197 = counter;
    local_10 = static_cast<uint>(base + 6u);
    uint _e202 = local_10;
    output[_e202] = _e197;
    counter = 0u;
    uint _e205 = counter;
    counter = _e205 + static_cast<uint>(1);
    local_12 = ((_e205 * 3u) + 1u) * 65537u;
    uint _e216 = local_12;
    uint _e217 = counter;
    counter = _e217 + static_cast<uint>(1);
    local_13 = (10u - (_e217 * 2u)) * 65537u;
    uint _e228 = local_13;
    uint _e229 = counter;
    counter = _e229 + static_cast<uint>(1);
    local_14 = ((_e229 * 5u) + 2u) * 65537u;
    uint _e240 = local_14;
    local_11 = static_cast<uint>(base + 5u);
    uint _e275 = local_11;
    output[_e275] = ((metal::max(metal::min(metal::min((_e216 & 65535u) ^ 32768u, (_e228 & 65535u) ^ 32768u), (_e240 & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) | (((metal::max(metal::min(metal::min(((_e216 >> 16u) & 65535u) ^ 32768u, ((_e228 >> 16u) & 65535u) ^ 32768u), ((_e240 >> 16u) & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) << 16u);
    uint _e277 = counter;
    local_15 = static_cast<uint>(base + 7u);
    uint _e282 = local_15;
    output[_e282] = _e277;
    cursor = index * 3u;
    uint _e287 = cursor;
    cursor = _e287 + static_cast<uint>(1);
    uint _e292 = input[_e287];
    uint _e293 = cursor;
    cursor = _e293 + static_cast<uint>(1);
    uint _e298 = input[_e293];
    uint _e299 = cursor;
    cursor = _e299 + static_cast<uint>(1);
    uint _e304 = input[_e299];
    local_16 = static_cast<uint>(base + 8u);
    uint _e339 = local_16;
    output[_e339] = ((metal::max(metal::max(metal::max((_e292 & 65535u) ^ 32768u, (_e298 & 65535u) ^ 32768u), (_e304 & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) | (((metal::max(metal::max(metal::max(((_e292 >> 16u) & 65535u) ^ 32768u, ((_e298 >> 16u) & 65535u) ^ 32768u), ((_e304 >> 16u) & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) << 16u);
    cursor = index * 3u;
    uint _e343 = cursor;
    cursor = _e343 + static_cast<uint>(1);
    uint _e348 = input[_e343];
    uint _e349 = cursor;
    cursor = _e349 + static_cast<uint>(1);
    uint _e354 = input[_e349];
    uint _e355 = cursor;
    cursor = _e355 + static_cast<uint>(1);
    uint _e360 = input[_e355];
    local_17 = static_cast<uint>(base + 9u);
    uint _e395 = local_17;
    output[_e395] = ((metal::max(metal::min(metal::min((_e348 & 65535u) ^ 32768u, (_e354 & 65535u) ^ 32768u), (_e360 & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) | (((metal::max(metal::min(metal::min(((_e348 >> 16u) & 65535u) ^ 32768u, ((_e354 >> 16u) & 65535u) ^ 32768u), ((_e360 >> 16u) & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) << 16u);
    uint _e397 = cursor;
    local_18 = static_cast<uint>(base + 10u);
    uint _e402 = local_18;
    output[_e402] = _e397;
    bool _e438 = (((metal::max(metal::min(metal::min((4294967295u & 65535u) ^ 32768u, (196611u & 65535u) ^ 32768u), (458759u & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) | (((metal::max(metal::min(metal::min(((4294967295u >> 16u) & 65535u) ^ 32768u, ((196611u >> 16u) & 65535u) ^ 32768u), ((458759u >> 16u) & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) << 16u)) == 0u;
    local_20 = _e438;
    if (_e438) {
        local_20 = (((metal::max(metal::max(metal::max((4294967295u & 65535u) ^ 32768u, (196611u & 65535u) ^ 32768u), (458759u & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) | (((metal::max(metal::max(metal::max(((4294967295u >> 16u) & 65535u) ^ 32768u, ((196611u >> 16u) & 65535u) ^ 32768u), ((458759u >> 16u) & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) << 16u)) == 458759u;
    }
    bool _e475 = local_20;
    local_19 = static_cast<uint>(base + 11u);
    uint _e481 = local_19;
    output[_e481] = static_cast<uint>(_e475);
}
