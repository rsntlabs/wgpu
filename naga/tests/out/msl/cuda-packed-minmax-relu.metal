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
    uint b
) {
    return ((metal::max(metal::max((a & 65535u) ^ 32768u, (b & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) | (((metal::max(metal::max(((a >> 16u) & 65535u) ^ 32768u, ((b >> 16u) & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) << 16u);
}

uint minimum(
    uint a_1,
    uint b_1
) {
    return ((metal::max(metal::min((a_1 & 65535u) ^ 32768u, (b_1 & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) | (((metal::max(metal::min(((a_1 >> 16u) & 65535u) ^ 32768u, ((b_1 >> 16u) & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) << 16u);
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
    uint counter = {};
    uint local_5 = {};
    uint local_6 = {};
    uint local_7 = {};
    uint local_8 = {};
    uint local_9 = {};
    uint local_10 = {};
    uint local_11 = {};
    uint local_12 = {};
    uint cursor = {};
    uint local_13 = {};
    uint local_14 = {};
    uint local_15 = {};
    uint local_16 = {};
    bool local_17 = {};
    uint count_1 = count.value;
    uint index = threadIdx.x + (blockIdx.x * 4u);
    if (index >= count_1) {
        return;
    }
    uint base = 4u + (index * 12u);
    local = static_cast<uint>(index * 2u);
    uint _e19 = local;
    uint a_2 = input[_e19];
    local_1 = static_cast<uint>((index * 2u) + 1u);
    uint _e29 = local_1;
    uint b_2 = input[_e29];
    output[base] = ((metal::max(metal::max((a_2 & 65535u) ^ 32768u, (b_2 & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) | (((metal::max(metal::max(((a_2 >> 16u) & 65535u) ^ 32768u, ((b_2 >> 16u) & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) << 16u);
    local_2 = static_cast<uint>(base + 1u);
    uint _e84 = local_2;
    output[_e84] = ((metal::max(metal::min((a_2 & 65535u) ^ 32768u, (b_2 & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) | (((metal::max(metal::min(((a_2 >> 16u) & 65535u) ^ 32768u, ((b_2 >> 16u) & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) << 16u);
    uint _e86 = maximum(a_2, b_2);
    local_3 = static_cast<uint>(base + 2u);
    uint _e91 = local_3;
    output[_e91] = _e86;
    uint _e93 = minimum(a_2, b_2);
    local_4 = static_cast<uint>(base + 3u);
    uint _e98 = local_4;
    output[_e98] = _e93;
    counter = 0u;
    uint _e102 = counter;
    counter = _e102 + static_cast<uint>(1);
    local_6 = ((_e102 * 3u) + 1u) * 65537u;
    uint _e113 = local_6;
    uint _e114 = counter;
    counter = _e114 + static_cast<uint>(1);
    local_7 = (10u - (_e114 * 2u)) * 65537u;
    uint _e125 = local_7;
    local_5 = static_cast<uint>(base + 4u);
    uint _e153 = local_5;
    output[_e153] = ((metal::max(metal::max((_e113 & 65535u) ^ 32768u, (_e125 & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) | (((metal::max(metal::max(((_e113 >> 16u) & 65535u) ^ 32768u, ((_e125 >> 16u) & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) << 16u);
    uint _e155 = counter;
    local_8 = static_cast<uint>(base + 6u);
    uint _e160 = local_8;
    output[_e160] = _e155;
    counter = 0u;
    uint _e163 = counter;
    counter = _e163 + static_cast<uint>(1);
    local_10 = ((_e163 * 3u) + 1u) * 65537u;
    uint _e174 = local_10;
    uint _e175 = counter;
    counter = _e175 + static_cast<uint>(1);
    local_11 = (10u - (_e175 * 2u)) * 65537u;
    uint _e186 = local_11;
    local_9 = static_cast<uint>(base + 5u);
    uint _e214 = local_9;
    output[_e214] = ((metal::max(metal::min((_e174 & 65535u) ^ 32768u, (_e186 & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) | (((metal::max(metal::min(((_e174 >> 16u) & 65535u) ^ 32768u, ((_e186 >> 16u) & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) << 16u);
    uint _e216 = counter;
    local_12 = static_cast<uint>(base + 7u);
    uint _e221 = local_12;
    output[_e221] = _e216;
    cursor = index * 2u;
    uint _e226 = cursor;
    cursor = _e226 + static_cast<uint>(1);
    uint _e231 = input[_e226];
    uint _e232 = cursor;
    cursor = _e232 + static_cast<uint>(1);
    uint _e237 = input[_e232];
    local_13 = static_cast<uint>(base + 8u);
    uint _e265 = local_13;
    output[_e265] = ((metal::max(metal::max((_e231 & 65535u) ^ 32768u, (_e237 & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) | (((metal::max(metal::max(((_e231 >> 16u) & 65535u) ^ 32768u, ((_e237 >> 16u) & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) << 16u);
    cursor = index * 2u;
    uint _e269 = cursor;
    cursor = _e269 + static_cast<uint>(1);
    uint _e274 = input[_e269];
    uint _e275 = cursor;
    cursor = _e275 + static_cast<uint>(1);
    uint _e280 = input[_e275];
    local_14 = static_cast<uint>(base + 9u);
    uint _e308 = local_14;
    output[_e308] = ((metal::max(metal::min((_e274 & 65535u) ^ 32768u, (_e280 & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) | (((metal::max(metal::min(((_e274 >> 16u) & 65535u) ^ 32768u, ((_e280 >> 16u) & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) << 16u);
    uint _e310 = cursor;
    local_15 = static_cast<uint>(base + 10u);
    uint _e315 = local_15;
    output[_e315] = _e310;
    bool _e343 = (((metal::max(metal::min((4294967295u & 65535u) ^ 32768u, (458759u & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) | (((metal::max(metal::min(((4294967295u >> 16u) & 65535u) ^ 32768u, ((458759u >> 16u) & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) << 16u)) == 0u;
    local_17 = _e343;
    if (_e343) {
        local_17 = (((metal::max(metal::max((4294967295u & 65535u) ^ 32768u, (458759u & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) | (((metal::max(metal::max(((4294967295u >> 16u) & 65535u) ^ 32768u, ((458759u >> 16u) & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) << 16u)) == 458759u;
    }
    bool _e372 = local_17;
    local_16 = static_cast<uint>(base + 11u);
    uint _e378 = local_16;
    output[_e378] = static_cast<uint>(_e372);
}
