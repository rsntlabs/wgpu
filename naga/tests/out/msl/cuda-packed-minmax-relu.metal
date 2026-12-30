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
    uint counter = {};
    uint cursor = {};
    bool local = {};
    uint count_1 = count.value;
    uint index = threadIdx.x + (blockIdx.x * 4u);
    if (index >= count_1) {
        return;
    }
    uint base = 4u + (index * 12u);
    uint a_2 = input[static_cast<uint>(index * 2u)];
    uint b_2 = input[static_cast<uint>((index * 2u) + 1u)];
    output[base] = ((metal::max(metal::max((a_2 & 65535u) ^ 32768u, (b_2 & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) | (((metal::max(metal::max(((a_2 >> 16u) & 65535u) ^ 32768u, ((b_2 >> 16u) & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) << 16u);
    output[static_cast<uint>(base + 1u)] = ((metal::max(metal::min((a_2 & 65535u) ^ 32768u, (b_2 & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) | (((metal::max(metal::min(((a_2 >> 16u) & 65535u) ^ 32768u, ((b_2 >> 16u) & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) << 16u);
    uint _e80 = maximum(a_2, b_2);
    output[static_cast<uint>(base + 2u)] = _e80;
    uint _e85 = minimum(a_2, b_2);
    output[static_cast<uint>(base + 3u)] = _e85;
    counter = 0u;
    uint _e92 = counter;
    counter = _e92 + static_cast<uint>(1);
    uint _e101 = ((_e92 * 3u) + 1u) * 65537u;
    uint _e102 = counter;
    counter = _e102 + static_cast<uint>(1);
    uint _e111 = (10u - (_e102 * 2u)) * 65537u;
    output[static_cast<uint>(base + 4u)] = ((metal::max(metal::max((_e101 & 65535u) ^ 32768u, (_e111 & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) | (((metal::max(metal::max(((_e101 >> 16u) & 65535u) ^ 32768u, ((_e111 >> 16u) & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) << 16u);
    uint _e139 = counter;
    output[static_cast<uint>(base + 6u)] = _e139;
    counter = 0u;
    uint _e145 = counter;
    counter = _e145 + static_cast<uint>(1);
    uint _e154 = ((_e145 * 3u) + 1u) * 65537u;
    uint _e155 = counter;
    counter = _e155 + static_cast<uint>(1);
    uint _e164 = (10u - (_e155 * 2u)) * 65537u;
    output[static_cast<uint>(base + 5u)] = ((metal::max(metal::min((_e154 & 65535u) ^ 32768u, (_e164 & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) | (((metal::max(metal::min(((_e154 >> 16u) & 65535u) ^ 32768u, ((_e164 >> 16u) & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) << 16u);
    uint _e192 = counter;
    output[static_cast<uint>(base + 7u)] = _e192;
    cursor = index * 2u;
    uint _e200 = cursor;
    cursor = _e200 + static_cast<uint>(1);
    uint _e205 = input[_e200];
    uint _e206 = cursor;
    cursor = _e206 + static_cast<uint>(1);
    uint _e211 = input[_e206];
    output[static_cast<uint>(base + 8u)] = ((metal::max(metal::max((_e205 & 65535u) ^ 32768u, (_e211 & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) | (((metal::max(metal::max(((_e205 >> 16u) & 65535u) ^ 32768u, ((_e211 >> 16u) & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) << 16u);
    cursor = index * 2u;
    uint _e241 = cursor;
    cursor = _e241 + static_cast<uint>(1);
    uint _e246 = input[_e241];
    uint _e247 = cursor;
    cursor = _e247 + static_cast<uint>(1);
    uint _e252 = input[_e247];
    output[static_cast<uint>(base + 9u)] = ((metal::max(metal::min((_e246 & 65535u) ^ 32768u, (_e252 & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) | (((metal::max(metal::min(((_e246 >> 16u) & 65535u) ^ 32768u, ((_e252 >> 16u) & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) << 16u);
    uint _e280 = cursor;
    output[static_cast<uint>(base + 10u)] = _e280;
    bool _e311 = (((metal::max(metal::min((4294967295u & 65535u) ^ 32768u, (458759u & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) | (((metal::max(metal::min(((4294967295u >> 16u) & 65535u) ^ 32768u, ((458759u >> 16u) & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) << 16u)) == 0u;
    local = _e311;
    if (_e311) {
        local = (((metal::max(metal::max((4294967295u & 65535u) ^ 32768u, (458759u & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) | (((metal::max(metal::max(((4294967295u >> 16u) & 65535u) ^ 32768u, ((458759u >> 16u) & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) << 16u)) == 458759u;
    }
    bool _e340 = local;
    output[static_cast<uint>(base + 11u)] = static_cast<uint>(_e340);
}
