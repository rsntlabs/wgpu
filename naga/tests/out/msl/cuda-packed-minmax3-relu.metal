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
    output[base] = ((metal::max(metal::max(metal::max((a_2 & 65535u) ^ 32768u, (b_2 & 65535u) ^ 32768u), (c_2 & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) | (((metal::max(metal::max(metal::max(((a_2 >> 16u) & 65535u) ^ 32768u, ((b_2 >> 16u) & 65535u) ^ 32768u), ((c_2 >> 16u) & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) << 16u);
    output[static_cast<uint>(base + 1u)] = ((metal::max(metal::min(metal::min((a_2 & 65535u) ^ 32768u, (b_2 & 65535u) ^ 32768u), (c_2 & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) | (((metal::max(metal::min(metal::min(((a_2 >> 16u) & 65535u) ^ 32768u, ((b_2 >> 16u) & 65535u) ^ 32768u), ((c_2 >> 16u) & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) << 16u);
    uint _e101 = maximum(a_2, b_2, c_2);
    output[static_cast<uint>(base + 2u)] = _e101;
    uint _e106 = minimum(a_2, b_2, c_2);
    output[static_cast<uint>(base + 3u)] = _e106;
    counter = 0u;
    uint _e113 = counter;
    counter = _e113 + static_cast<uint>(1);
    uint _e122 = ((_e113 * 3u) + 1u) * 65537u;
    uint _e123 = counter;
    counter = _e123 + static_cast<uint>(1);
    uint _e132 = (10u - (_e123 * 2u)) * 65537u;
    uint _e133 = counter;
    counter = _e133 + static_cast<uint>(1);
    uint _e142 = ((_e133 * 5u) + 2u) * 65537u;
    output[static_cast<uint>(base + 4u)] = ((metal::max(metal::max(metal::max((_e122 & 65535u) ^ 32768u, (_e132 & 65535u) ^ 32768u), (_e142 & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) | (((metal::max(metal::max(metal::max(((_e122 >> 16u) & 65535u) ^ 32768u, ((_e132 >> 16u) & 65535u) ^ 32768u), ((_e142 >> 16u) & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) << 16u);
    uint _e177 = counter;
    output[static_cast<uint>(base + 6u)] = _e177;
    counter = 0u;
    uint _e183 = counter;
    counter = _e183 + static_cast<uint>(1);
    uint _e192 = ((_e183 * 3u) + 1u) * 65537u;
    uint _e193 = counter;
    counter = _e193 + static_cast<uint>(1);
    uint _e202 = (10u - (_e193 * 2u)) * 65537u;
    uint _e203 = counter;
    counter = _e203 + static_cast<uint>(1);
    uint _e212 = ((_e203 * 5u) + 2u) * 65537u;
    output[static_cast<uint>(base + 5u)] = ((metal::max(metal::min(metal::min((_e192 & 65535u) ^ 32768u, (_e202 & 65535u) ^ 32768u), (_e212 & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) | (((metal::max(metal::min(metal::min(((_e192 >> 16u) & 65535u) ^ 32768u, ((_e202 >> 16u) & 65535u) ^ 32768u), ((_e212 >> 16u) & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) << 16u);
    uint _e247 = counter;
    output[static_cast<uint>(base + 7u)] = _e247;
    cursor = index * 3u;
    uint _e255 = cursor;
    cursor = _e255 + static_cast<uint>(1);
    uint _e260 = input[_e255];
    uint _e261 = cursor;
    cursor = _e261 + static_cast<uint>(1);
    uint _e266 = input[_e261];
    uint _e267 = cursor;
    cursor = _e267 + static_cast<uint>(1);
    uint _e272 = input[_e267];
    output[static_cast<uint>(base + 8u)] = ((metal::max(metal::max(metal::max((_e260 & 65535u) ^ 32768u, (_e266 & 65535u) ^ 32768u), (_e272 & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) | (((metal::max(metal::max(metal::max(((_e260 >> 16u) & 65535u) ^ 32768u, ((_e266 >> 16u) & 65535u) ^ 32768u), ((_e272 >> 16u) & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) << 16u);
    cursor = index * 3u;
    uint _e309 = cursor;
    cursor = _e309 + static_cast<uint>(1);
    uint _e314 = input[_e309];
    uint _e315 = cursor;
    cursor = _e315 + static_cast<uint>(1);
    uint _e320 = input[_e315];
    uint _e321 = cursor;
    cursor = _e321 + static_cast<uint>(1);
    uint _e326 = input[_e321];
    output[static_cast<uint>(base + 9u)] = ((metal::max(metal::min(metal::min((_e314 & 65535u) ^ 32768u, (_e320 & 65535u) ^ 32768u), (_e326 & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) | (((metal::max(metal::min(metal::min(((_e314 >> 16u) & 65535u) ^ 32768u, ((_e320 >> 16u) & 65535u) ^ 32768u), ((_e326 >> 16u) & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) << 16u);
    uint _e361 = cursor;
    output[static_cast<uint>(base + 10u)] = _e361;
    bool _e400 = (((metal::max(metal::min(metal::min((4294967295u & 65535u) ^ 32768u, (196611u & 65535u) ^ 32768u), (458759u & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) | (((metal::max(metal::min(metal::min(((4294967295u >> 16u) & 65535u) ^ 32768u, ((196611u >> 16u) & 65535u) ^ 32768u), ((458759u >> 16u) & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) << 16u)) == 0u;
    local = _e400;
    if (_e400) {
        local = (((metal::max(metal::max(metal::max((4294967295u & 65535u) ^ 32768u, (196611u & 65535u) ^ 32768u), (458759u & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) | (((metal::max(metal::max(metal::max(((4294967295u >> 16u) & 65535u) ^ 32768u, ((196611u >> 16u) & 65535u) ^ 32768u), ((458759u >> 16u) & 65535u) ^ 32768u), 32768u) ^ 32768u) & 65535u) << 16u)) == 458759u;
    }
    bool _e437 = local;
    output[static_cast<uint>(base + 11u)] = static_cast<uint>(_e437);
}
