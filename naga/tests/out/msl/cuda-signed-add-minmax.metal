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
    return metal::max(as_type<int>((((((_e3 >> 16u) + (_e4 >> 16u)) + (_e8 >> 16u)) & 65535u) << 16u) | (_e8 & 65535u)), c);
}

int minimum(
    int a_1,
    int b_1,
    int c_1
) {
    uint _e3 = as_type<uint>(a_1);
    uint _e4 = as_type<uint>(b_1);
    uint _e8 = (_e3 & 65535u) + (_e4 & 65535u);
    return metal::min(as_type<int>((((((_e3 >> 16u) + (_e4 >> 16u)) + (_e8 >> 16u)) & 65535u) << 16u) | (_e8 & 65535u)), c_1);
}
int naga_neg(int val) {
    return as_type<int>(-as_type<uint>(val));
}


struct select_add_minmaxInput {
};
kernel void select_add_minmax(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, device type_2 const& input [[buffer(0)]]
, device type_3& output [[buffer(1)]]
, constant type_4& count [[buffer(2)]]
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
    int local_7 = {};
    int local_8 = {};
    int local_9 = {};
    uint local_10 = {};
    uint local_11 = {};
    int local_12 = {};
    int local_13 = {};
    int local_14 = {};
    uint local_15 = {};
    uint cursor = {};
    uint local_16 = {};
    uint local_17 = {};
    uint local_18 = {};
    uint local_19 = {};
    uint local_20 = {};
    uint local_21 = {};
    uint local_22 = {};
    uint local_23 = {};
    bool local_24 = {};
    uint count_1 = count.value;
    uint index = threadIdx.x + (blockIdx.x * 4u);
    if (index >= count_1) {
        return;
    }
    uint base = 4u + (index * 16u);
    local = static_cast<uint>(index * 3u);
    uint _e19 = local;
    int a_2 = input[_e19];
    local_1 = static_cast<uint>((index * 3u) + 1u);
    uint _e29 = local_1;
    int b_2 = input[_e29];
    local_2 = static_cast<uint>((index * 3u) + 2u);
    uint _e38 = local_2;
    int c_2 = input[_e38];
    uint _e41 = as_type<uint>(a_2);
    uint _e42 = as_type<uint>(b_2);
    uint _e46 = (_e41 & 65535u) + (_e42 & 65535u);
    output[base] = static_cast<uint>(metal::max(as_type<int>((((((_e41 >> 16u) + (_e42 >> 16u)) + (_e46 >> 16u)) & 65535u) << 16u) | (_e46 & 65535u)), c_2));
    uint _e62 = as_type<uint>(a_2);
    uint _e63 = as_type<uint>(b_2);
    uint _e67 = (_e62 & 65535u) + (_e63 & 65535u);
    local_3 = static_cast<uint>(base + 1u);
    uint _e85 = local_3;
    output[_e85] = static_cast<uint>(metal::min(as_type<int>((((((_e62 >> 16u) + (_e63 >> 16u)) + (_e67 >> 16u)) & 65535u) << 16u) | (_e67 & 65535u)), c_2));
    int _e87 = maximum(a_2, b_2, c_2);
    local_4 = static_cast<uint>(base + 2u);
    uint _e93 = local_4;
    output[_e93] = static_cast<uint>(_e87);
    int _e95 = minimum(a_2, b_2, c_2);
    local_5 = static_cast<uint>(base + 3u);
    uint _e101 = local_5;
    output[_e101] = static_cast<uint>(_e95);
    counter = 0u;
    uint _e105 = counter;
    counter = _e105 + static_cast<uint>(1);
    local_7 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e105)) * as_type<uint>(3))) - as_type<uint>(11));
    int _e115 = local_7;
    uint _e118 = counter;
    counter = _e118 + static_cast<uint>(1);
    local_8 = as_type<int>(as_type<uint>(naga_neg(2)) - as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e118)) * as_type<uint>(2))));
    int _e127 = local_8;
    uint _e128 = counter;
    counter = _e128 + static_cast<uint>(1);
    local_9 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e128)) * as_type<uint>(5))) - as_type<uint>(12));
    int _e138 = local_9;
    uint _e139 = as_type<uint>(_e115);
    uint _e140 = as_type<uint>(_e127);
    uint _e144 = (_e139 & 65535u) + (_e140 & 65535u);
    local_6 = static_cast<uint>(base + 4u);
    uint _e162 = local_6;
    output[_e162] = static_cast<uint>(metal::max(as_type<int>((((((_e139 >> 16u) + (_e140 >> 16u)) + (_e144 >> 16u)) & 65535u) << 16u) | (_e144 & 65535u)), _e138));
    uint _e164 = counter;
    local_10 = static_cast<uint>(base + 6u);
    uint _e169 = local_10;
    output[_e169] = _e164;
    counter = 0u;
    uint _e172 = counter;
    counter = _e172 + static_cast<uint>(1);
    local_12 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e172)) * as_type<uint>(3))) - as_type<uint>(11));
    int _e182 = local_12;
    uint _e185 = counter;
    counter = _e185 + static_cast<uint>(1);
    local_13 = as_type<int>(as_type<uint>(naga_neg(2)) - as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e185)) * as_type<uint>(2))));
    int _e194 = local_13;
    uint _e195 = counter;
    counter = _e195 + static_cast<uint>(1);
    local_14 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e195)) * as_type<uint>(5))) - as_type<uint>(12));
    int _e205 = local_14;
    uint _e206 = as_type<uint>(_e182);
    uint _e207 = as_type<uint>(_e194);
    uint _e211 = (_e206 & 65535u) + (_e207 & 65535u);
    local_11 = static_cast<uint>(base + 5u);
    uint _e229 = local_11;
    output[_e229] = static_cast<uint>(metal::min(as_type<int>((((((_e206 >> 16u) + (_e207 >> 16u)) + (_e211 >> 16u)) & 65535u) << 16u) | (_e211 & 65535u)), _e205));
    uint _e231 = counter;
    local_15 = static_cast<uint>(base + 7u);
    uint _e236 = local_15;
    output[_e236] = _e231;
    cursor = index * 3u;
    uint _e241 = cursor;
    cursor = _e241 + static_cast<uint>(1);
    int _e246 = input[_e241];
    uint _e247 = cursor;
    cursor = _e247 + static_cast<uint>(1);
    int _e252 = input[_e247];
    uint _e253 = cursor;
    cursor = _e253 + static_cast<uint>(1);
    int _e258 = input[_e253];
    uint _e259 = as_type<uint>(_e246);
    uint _e260 = as_type<uint>(_e252);
    uint _e264 = (_e259 & 65535u) + (_e260 & 65535u);
    local_16 = static_cast<uint>(base + 8u);
    uint _e282 = local_16;
    output[_e282] = static_cast<uint>(metal::max(as_type<int>((((((_e259 >> 16u) + (_e260 >> 16u)) + (_e264 >> 16u)) & 65535u) << 16u) | (_e264 & 65535u)), _e258));
    cursor = index * 3u;
    uint _e286 = cursor;
    cursor = _e286 + static_cast<uint>(1);
    int _e291 = input[_e286];
    uint _e292 = cursor;
    cursor = _e292 + static_cast<uint>(1);
    int _e297 = input[_e292];
    uint _e298 = cursor;
    cursor = _e298 + static_cast<uint>(1);
    int _e303 = input[_e298];
    uint _e304 = as_type<uint>(_e291);
    uint _e305 = as_type<uint>(_e297);
    uint _e309 = (_e304 & 65535u) + (_e305 & 65535u);
    local_17 = static_cast<uint>(base + 9u);
    uint _e327 = local_17;
    output[_e327] = static_cast<uint>(metal::min(as_type<int>((((((_e304 >> 16u) + (_e305 >> 16u)) + (_e309 >> 16u)) & 65535u) << 16u) | (_e309 & 65535u)), _e303));
    uint _e329 = cursor;
    local_18 = static_cast<uint>(base + 10u);
    uint _e334 = local_18;
    output[_e334] = _e329;
    uint _e337 = as_type<uint>(2147483647);
    uint _e339 = as_type<uint>(1);
    uint _e343 = (_e337 & 65535u) + (_e339 & 65535u);
    local_19 = static_cast<uint>(base + 12u);
    uint _e362 = local_19;
    output[_e362] = static_cast<uint>(metal::max(as_type<int>((((((_e337 >> 16u) + (_e339 >> 16u)) + (_e343 >> 16u)) & 65535u) << 16u) | (_e343 & 65535u)), 0));
    uint _e365 = as_type<uint>(2147483647);
    uint _e367 = as_type<uint>(1);
    uint _e371 = (_e365 & 65535u) + (_e367 & 65535u);
    local_20 = static_cast<uint>(base + 13u);
    uint _e390 = local_20;
    output[_e390] = static_cast<uint>(metal::min(as_type<int>((((((_e365 >> 16u) + (_e367 >> 16u)) + (_e371 >> 16u)) & 65535u) << 16u) | (_e371 & 65535u)), 0));
    uint _e398 = as_type<uint>(as_type<int>(as_type<uint>(naga_neg(2147483647)) - as_type<uint>(1)));
    uint _e399 = as_type<uint>(naga_neg(1));
    uint _e403 = (_e398 & 65535u) + (_e399 & 65535u);
    local_21 = static_cast<uint>(base + 14u);
    uint _e422 = local_21;
    output[_e422] = static_cast<uint>(metal::max(as_type<int>((((((_e398 >> 16u) + (_e399 >> 16u)) + (_e403 >> 16u)) & 65535u) << 16u) | (_e403 & 65535u)), 0));
    uint _e430 = as_type<uint>(as_type<int>(as_type<uint>(naga_neg(2147483647)) - as_type<uint>(1)));
    uint _e431 = as_type<uint>(naga_neg(1));
    uint _e435 = (_e430 & 65535u) + (_e431 & 65535u);
    local_22 = static_cast<uint>(base + 15u);
    uint _e454 = local_22;
    output[_e454] = static_cast<uint>(metal::min(as_type<int>((((((_e430 >> 16u) + (_e431 >> 16u)) + (_e435 >> 16u)) & 65535u) << 16u) | (_e435 & 65535u)), 0));
    uint _e458 = as_type<uint>(naga_neg(1));
    uint _e460 = as_type<uint>(3);
    uint _e464 = (_e458 & 65535u) + (_e460 & 65535u);
    bool _e479 = metal::min(as_type<int>((((((_e458 >> 16u) + (_e460 >> 16u)) + (_e464 >> 16u)) & 65535u) << 16u) | (_e464 & 65535u)), 7) == 2;
    local_24 = _e479;
    if (_e479) {
        uint _e483 = as_type<uint>(naga_neg(1));
        uint _e485 = as_type<uint>(3);
        uint _e489 = (_e483 & 65535u) + (_e485 & 65535u);
        local_24 = metal::max(as_type<int>((((((_e483 >> 16u) + (_e485 >> 16u)) + (_e489 >> 16u)) & 65535u) << 16u) | (_e489 & 65535u)), 7) == 7;
    }
    bool _e505 = local_24;
    local_23 = static_cast<uint>(base + 11u);
    uint _e511 = local_23;
    output[_e511] = static_cast<uint>(_e505);
}
