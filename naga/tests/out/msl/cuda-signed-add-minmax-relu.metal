// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef int type_2[1];
typedef uint type_3[1];
struct type_4 {
    uint value;
    char _pad1[12];
};

int maximum(
    int a,
    int b,
    int c
) {
    uint _e3 = as_type<uint>(a);
    uint _e4 = as_type<uint>(b);
    uint _e8 = (_e3 & 65535u) + (_e4 & 65535u);
    return metal::max(metal::max(as_type<int>((((((_e3 >> 16u) + (_e4 >> 16u)) + (_e8 >> 16u)) & 65535u) << 16u) | (_e8 & 65535u)), c), 0);
}

int minimum(
    int a_1,
    int b_1,
    int c_1
) {
    uint _e3 = as_type<uint>(a_1);
    uint _e4 = as_type<uint>(b_1);
    uint _e8 = (_e3 & 65535u) + (_e4 & 65535u);
    return metal::max(metal::min(as_type<int>((((((_e3 >> 16u) + (_e4 >> 16u)) + (_e8 >> 16u)) & 65535u) << 16u) | (_e8 & 65535u)), c_1), 0);
}
int naga_neg(int val) {
    return as_type<int>(-as_type<uint>(val));
}


struct select_add_minmax_reluInput {
};
kernel void select_add_minmax_relu(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, device type_2 const& input [[buffer(0)]]
, device type_3& output [[buffer(1)]]
, constant type_4& count [[buffer(2)]]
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
    uint base = 4u + (index * 20u);
    int a_2 = input[static_cast<uint>(index * 3u)];
    int b_2 = input[static_cast<uint>((index * 3u) + 1u)];
    int c_2 = input[static_cast<uint>((index * 3u) + 2u)];
    uint _e35 = as_type<uint>(a_2);
    uint _e36 = as_type<uint>(b_2);
    uint _e40 = (_e35 & 65535u) + (_e36 & 65535u);
    output[base] = static_cast<uint>(metal::max(metal::max(as_type<int>((((((_e35 >> 16u) + (_e36 >> 16u)) + (_e40 >> 16u)) & 65535u) << 16u) | (_e40 & 65535u)), c_2), 0));
    uint _e58 = as_type<uint>(a_2);
    uint _e59 = as_type<uint>(b_2);
    uint _e63 = (_e58 & 65535u) + (_e59 & 65535u);
    output[static_cast<uint>(base + 1u)] = static_cast<uint>(metal::max(metal::min(as_type<int>((((((_e58 >> 16u) + (_e59 >> 16u)) + (_e63 >> 16u)) & 65535u) << 16u) | (_e63 & 65535u)), c_2), 0));
    int _e83 = maximum(a_2, b_2, c_2);
    output[static_cast<uint>(base + 2u)] = static_cast<uint>(_e83);
    int _e89 = minimum(a_2, b_2, c_2);
    output[static_cast<uint>(base + 3u)] = static_cast<uint>(_e89);
    counter = 0u;
    uint _e97 = counter;
    counter = _e97 + static_cast<uint>(1);
    uint _e106 = counter;
    counter = _e106 + static_cast<uint>(1);
    uint _e115 = counter;
    counter = _e115 + static_cast<uint>(1);
    uint _e124 = as_type<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e97)) * as_type<uint>(3))) + as_type<uint>(1)));
    uint _e125 = as_type<uint>(as_type<int>(as_type<uint>(10) - as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e106)) * as_type<uint>(2)))));
    uint _e129 = (_e124 & 65535u) + (_e125 & 65535u);
    output[static_cast<uint>(base + 4u)] = static_cast<uint>(metal::max(metal::max(as_type<int>((((((_e124 >> 16u) + (_e125 >> 16u)) + (_e129 >> 16u)) & 65535u) << 16u) | (_e129 & 65535u)), as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e115)) * as_type<uint>(5))) + as_type<uint>(2))), 0));
    uint _e149 = counter;
    output[static_cast<uint>(base + 6u)] = _e149;
    counter = 0u;
    uint _e155 = counter;
    counter = _e155 + static_cast<uint>(1);
    uint _e164 = counter;
    counter = _e164 + static_cast<uint>(1);
    uint _e173 = counter;
    counter = _e173 + static_cast<uint>(1);
    uint _e182 = as_type<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e155)) * as_type<uint>(3))) + as_type<uint>(1)));
    uint _e183 = as_type<uint>(as_type<int>(as_type<uint>(10) - as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e164)) * as_type<uint>(2)))));
    uint _e187 = (_e182 & 65535u) + (_e183 & 65535u);
    output[static_cast<uint>(base + 5u)] = static_cast<uint>(metal::max(metal::min(as_type<int>((((((_e182 >> 16u) + (_e183 >> 16u)) + (_e187 >> 16u)) & 65535u) << 16u) | (_e187 & 65535u)), as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e173)) * as_type<uint>(5))) + as_type<uint>(2))), 0));
    uint _e207 = counter;
    output[static_cast<uint>(base + 7u)] = _e207;
    cursor = index * 3u;
    uint _e215 = cursor;
    cursor = _e215 + static_cast<uint>(1);
    int _e220 = input[_e215];
    uint _e221 = cursor;
    cursor = _e221 + static_cast<uint>(1);
    int _e226 = input[_e221];
    uint _e227 = cursor;
    cursor = _e227 + static_cast<uint>(1);
    int _e232 = input[_e227];
    uint _e233 = as_type<uint>(_e220);
    uint _e234 = as_type<uint>(_e226);
    uint _e238 = (_e233 & 65535u) + (_e234 & 65535u);
    output[static_cast<uint>(base + 8u)] = static_cast<uint>(metal::max(metal::max(as_type<int>((((((_e233 >> 16u) + (_e234 >> 16u)) + (_e238 >> 16u)) & 65535u) << 16u) | (_e238 & 65535u)), _e232), 0));
    cursor = index * 3u;
    uint _e260 = cursor;
    cursor = _e260 + static_cast<uint>(1);
    int _e265 = input[_e260];
    uint _e266 = cursor;
    cursor = _e266 + static_cast<uint>(1);
    int _e271 = input[_e266];
    uint _e272 = cursor;
    cursor = _e272 + static_cast<uint>(1);
    int _e277 = input[_e272];
    uint _e278 = as_type<uint>(_e265);
    uint _e279 = as_type<uint>(_e271);
    uint _e283 = (_e278 & 65535u) + (_e279 & 65535u);
    output[static_cast<uint>(base + 9u)] = static_cast<uint>(metal::max(metal::min(as_type<int>((((((_e278 >> 16u) + (_e279 >> 16u)) + (_e283 >> 16u)) & 65535u) << 16u) | (_e283 & 65535u)), _e277), 0));
    uint _e303 = cursor;
    output[static_cast<uint>(base + 10u)] = _e303;
    uint _e309 = as_type<uint>(2147483647);
    uint _e311 = as_type<uint>(1);
    uint _e315 = (_e309 & 65535u) + (_e311 & 65535u);
    output[static_cast<uint>(base + 12u)] = static_cast<uint>(metal::max(metal::max(as_type<int>((((((_e309 >> 16u) + (_e311 >> 16u)) + (_e315 >> 16u)) & 65535u) << 16u) | (_e315 & 65535u)), 0), 0));
    uint _e337 = as_type<uint>(2147483647);
    uint _e339 = as_type<uint>(1);
    uint _e343 = (_e337 & 65535u) + (_e339 & 65535u);
    output[static_cast<uint>(base + 13u)] = static_cast<uint>(metal::max(metal::min(as_type<int>((((((_e337 >> 16u) + (_e339 >> 16u)) + (_e343 >> 16u)) & 65535u) << 16u) | (_e343 & 65535u)), 0), 0));
    uint _e370 = as_type<uint>(as_type<int>(as_type<uint>(naga_neg(2147483647)) - as_type<uint>(1)));
    uint _e371 = as_type<uint>(naga_neg(1));
    uint _e375 = (_e370 & 65535u) + (_e371 & 65535u);
    output[static_cast<uint>(base + 14u)] = static_cast<uint>(metal::max(metal::max(as_type<int>((((((_e370 >> 16u) + (_e371 >> 16u)) + (_e375 >> 16u)) & 65535u) << 16u) | (_e375 & 65535u)), 0), 0));
    uint _e402 = as_type<uint>(as_type<int>(as_type<uint>(naga_neg(2147483647)) - as_type<uint>(1)));
    uint _e403 = as_type<uint>(naga_neg(1));
    uint _e407 = (_e402 & 65535u) + (_e403 & 65535u);
    output[static_cast<uint>(base + 15u)] = static_cast<uint>(metal::max(metal::min(as_type<int>((((((_e402 >> 16u) + (_e403 >> 16u)) + (_e407 >> 16u)) & 65535u) << 16u) | (_e407 & 65535u)), 0), 0));
    uint _e431 = as_type<uint>(3);
    uint _e432 = as_type<uint>(naga_neg(2));
    uint _e436 = (_e431 & 65535u) + (_e432 & 65535u);
    output[static_cast<uint>(base + 16u)] = static_cast<uint>(metal::max(metal::min(as_type<int>((((((_e431 >> 16u) + (_e432 >> 16u)) + (_e436 >> 16u)) & 65535u) << 16u) | (_e436 & 65535u)), 9), 0));
    uint _e461 = as_type<uint>(naga_neg(3));
    uint _e463 = as_type<uint>(2);
    uint _e467 = (_e461 & 65535u) + (_e463 & 65535u);
    output[static_cast<uint>(base + 17u)] = static_cast<uint>(metal::max(metal::max(as_type<int>((((((_e461 >> 16u) + (_e463 >> 16u)) + (_e467 >> 16u)) & 65535u) << 16u) | (_e467 & 65535u)), naga_neg(9)), 0));
    uint _e491 = as_type<uint>(naga_neg(3));
    uint _e493 = as_type<uint>(2);
    uint _e497 = (_e491 & 65535u) + (_e493 & 65535u);
    output[static_cast<uint>(base + 18u)] = static_cast<uint>(metal::max(metal::min(as_type<int>((((((_e491 >> 16u) + (_e493 >> 16u)) + (_e497 >> 16u)) & 65535u) << 16u) | (_e497 & 65535u)), naga_neg(9)), 0));
    uint _e525 = as_type<uint>(as_type<int>(as_type<uint>(naga_neg(2147483647)) - as_type<uint>(1)));
    uint _e526 = as_type<uint>(as_type<int>(as_type<uint>(naga_neg(2147483647)) - as_type<uint>(1)));
    uint _e530 = (_e525 & 65535u) + (_e526 & 65535u);
    output[static_cast<uint>(base + 19u)] = static_cast<uint>(metal::max(metal::max(as_type<int>((((((_e525 >> 16u) + (_e526 >> 16u)) + (_e530 >> 16u)) & 65535u) << 16u) | (_e530 & 65535u)), 1), 0));
    uint _e553 = as_type<uint>(naga_neg(1));
    uint _e555 = as_type<uint>(3);
    uint _e559 = (_e553 & 65535u) + (_e555 & 65535u);
    bool _e576 = metal::max(metal::min(as_type<int>((((((_e553 >> 16u) + (_e555 >> 16u)) + (_e559 >> 16u)) & 65535u) << 16u) | (_e559 & 65535u)), 7), 0) == 2;
    local = _e576;
    if (_e576) {
        uint _e580 = as_type<uint>(naga_neg(1));
        uint _e582 = as_type<uint>(3);
        uint _e586 = (_e580 & 65535u) + (_e582 & 65535u);
        local = metal::max(metal::max(as_type<int>((((((_e580 >> 16u) + (_e582 >> 16u)) + (_e586 >> 16u)) & 65535u) << 16u) | (_e586 & 65535u)), 7), 0) == 7;
    }
    bool _e604 = local;
    output[static_cast<uint>(base + 11u)] = static_cast<uint>(_e604);
}
