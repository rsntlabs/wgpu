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
    uint local_24 = {};
    uint local_25 = {};
    uint local_26 = {};
    uint local_27 = {};
    bool local_28 = {};
    uint count_1 = count.value;
    uint index = threadIdx.x + (blockIdx.x * 4u);
    if (index >= count_1) {
        return;
    }
    uint base = 4u + (index * 20u);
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
    output[base] = static_cast<uint>(metal::max(metal::max(as_type<int>((((((_e41 >> 16u) + (_e42 >> 16u)) + (_e46 >> 16u)) & 65535u) << 16u) | (_e46 & 65535u)), c_2), 0));
    uint _e64 = as_type<uint>(a_2);
    uint _e65 = as_type<uint>(b_2);
    uint _e69 = (_e64 & 65535u) + (_e65 & 65535u);
    local_3 = static_cast<uint>(base + 1u);
    uint _e89 = local_3;
    output[_e89] = static_cast<uint>(metal::max(metal::min(as_type<int>((((((_e64 >> 16u) + (_e65 >> 16u)) + (_e69 >> 16u)) & 65535u) << 16u) | (_e69 & 65535u)), c_2), 0));
    int _e91 = maximum(a_2, b_2, c_2);
    local_4 = static_cast<uint>(base + 2u);
    uint _e97 = local_4;
    output[_e97] = static_cast<uint>(_e91);
    int _e99 = minimum(a_2, b_2, c_2);
    local_5 = static_cast<uint>(base + 3u);
    uint _e105 = local_5;
    output[_e105] = static_cast<uint>(_e99);
    counter = 0u;
    uint _e109 = counter;
    counter = _e109 + static_cast<uint>(1);
    local_7 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e109)) * as_type<uint>(3))) + as_type<uint>(1));
    int _e119 = local_7;
    uint _e120 = counter;
    counter = _e120 + static_cast<uint>(1);
    local_8 = as_type<int>(as_type<uint>(10) - as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e120)) * as_type<uint>(2))));
    int _e130 = local_8;
    uint _e131 = counter;
    counter = _e131 + static_cast<uint>(1);
    local_9 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e131)) * as_type<uint>(5))) + as_type<uint>(2));
    int _e141 = local_9;
    uint _e142 = as_type<uint>(_e119);
    uint _e143 = as_type<uint>(_e130);
    uint _e147 = (_e142 & 65535u) + (_e143 & 65535u);
    local_6 = static_cast<uint>(base + 4u);
    uint _e167 = local_6;
    output[_e167] = static_cast<uint>(metal::max(metal::max(as_type<int>((((((_e142 >> 16u) + (_e143 >> 16u)) + (_e147 >> 16u)) & 65535u) << 16u) | (_e147 & 65535u)), _e141), 0));
    uint _e169 = counter;
    local_10 = static_cast<uint>(base + 6u);
    uint _e174 = local_10;
    output[_e174] = _e169;
    counter = 0u;
    uint _e177 = counter;
    counter = _e177 + static_cast<uint>(1);
    local_12 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e177)) * as_type<uint>(3))) + as_type<uint>(1));
    int _e187 = local_12;
    uint _e188 = counter;
    counter = _e188 + static_cast<uint>(1);
    local_13 = as_type<int>(as_type<uint>(10) - as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e188)) * as_type<uint>(2))));
    int _e198 = local_13;
    uint _e199 = counter;
    counter = _e199 + static_cast<uint>(1);
    local_14 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e199)) * as_type<uint>(5))) + as_type<uint>(2));
    int _e209 = local_14;
    uint _e210 = as_type<uint>(_e187);
    uint _e211 = as_type<uint>(_e198);
    uint _e215 = (_e210 & 65535u) + (_e211 & 65535u);
    local_11 = static_cast<uint>(base + 5u);
    uint _e235 = local_11;
    output[_e235] = static_cast<uint>(metal::max(metal::min(as_type<int>((((((_e210 >> 16u) + (_e211 >> 16u)) + (_e215 >> 16u)) & 65535u) << 16u) | (_e215 & 65535u)), _e209), 0));
    uint _e237 = counter;
    local_15 = static_cast<uint>(base + 7u);
    uint _e242 = local_15;
    output[_e242] = _e237;
    cursor = index * 3u;
    uint _e247 = cursor;
    cursor = _e247 + static_cast<uint>(1);
    int _e252 = input[_e247];
    uint _e253 = cursor;
    cursor = _e253 + static_cast<uint>(1);
    int _e258 = input[_e253];
    uint _e259 = cursor;
    cursor = _e259 + static_cast<uint>(1);
    int _e264 = input[_e259];
    uint _e265 = as_type<uint>(_e252);
    uint _e266 = as_type<uint>(_e258);
    uint _e270 = (_e265 & 65535u) + (_e266 & 65535u);
    local_16 = static_cast<uint>(base + 8u);
    uint _e290 = local_16;
    output[_e290] = static_cast<uint>(metal::max(metal::max(as_type<int>((((((_e265 >> 16u) + (_e266 >> 16u)) + (_e270 >> 16u)) & 65535u) << 16u) | (_e270 & 65535u)), _e264), 0));
    cursor = index * 3u;
    uint _e294 = cursor;
    cursor = _e294 + static_cast<uint>(1);
    int _e299 = input[_e294];
    uint _e300 = cursor;
    cursor = _e300 + static_cast<uint>(1);
    int _e305 = input[_e300];
    uint _e306 = cursor;
    cursor = _e306 + static_cast<uint>(1);
    int _e311 = input[_e306];
    uint _e312 = as_type<uint>(_e299);
    uint _e313 = as_type<uint>(_e305);
    uint _e317 = (_e312 & 65535u) + (_e313 & 65535u);
    local_17 = static_cast<uint>(base + 9u);
    uint _e337 = local_17;
    output[_e337] = static_cast<uint>(metal::max(metal::min(as_type<int>((((((_e312 >> 16u) + (_e313 >> 16u)) + (_e317 >> 16u)) & 65535u) << 16u) | (_e317 & 65535u)), _e311), 0));
    uint _e339 = cursor;
    local_18 = static_cast<uint>(base + 10u);
    uint _e344 = local_18;
    output[_e344] = _e339;
    uint _e347 = as_type<uint>(2147483647);
    uint _e349 = as_type<uint>(1);
    uint _e353 = (_e347 & 65535u) + (_e349 & 65535u);
    local_19 = static_cast<uint>(base + 12u);
    uint _e374 = local_19;
    output[_e374] = static_cast<uint>(metal::max(metal::max(as_type<int>((((((_e347 >> 16u) + (_e349 >> 16u)) + (_e353 >> 16u)) & 65535u) << 16u) | (_e353 & 65535u)), 0), 0));
    uint _e377 = as_type<uint>(2147483647);
    uint _e379 = as_type<uint>(1);
    uint _e383 = (_e377 & 65535u) + (_e379 & 65535u);
    local_20 = static_cast<uint>(base + 13u);
    uint _e404 = local_20;
    output[_e404] = static_cast<uint>(metal::max(metal::min(as_type<int>((((((_e377 >> 16u) + (_e379 >> 16u)) + (_e383 >> 16u)) & 65535u) << 16u) | (_e383 & 65535u)), 0), 0));
    uint _e412 = as_type<uint>(as_type<int>(as_type<uint>(naga_neg(2147483647)) - as_type<uint>(1)));
    uint _e413 = as_type<uint>(naga_neg(1));
    uint _e417 = (_e412 & 65535u) + (_e413 & 65535u);
    local_21 = static_cast<uint>(base + 14u);
    uint _e438 = local_21;
    output[_e438] = static_cast<uint>(metal::max(metal::max(as_type<int>((((((_e412 >> 16u) + (_e413 >> 16u)) + (_e417 >> 16u)) & 65535u) << 16u) | (_e417 & 65535u)), 0), 0));
    uint _e446 = as_type<uint>(as_type<int>(as_type<uint>(naga_neg(2147483647)) - as_type<uint>(1)));
    uint _e447 = as_type<uint>(naga_neg(1));
    uint _e451 = (_e446 & 65535u) + (_e447 & 65535u);
    local_22 = static_cast<uint>(base + 15u);
    uint _e472 = local_22;
    output[_e472] = static_cast<uint>(metal::max(metal::min(as_type<int>((((((_e446 >> 16u) + (_e447 >> 16u)) + (_e451 >> 16u)) & 65535u) << 16u) | (_e451 & 65535u)), 0), 0));
    uint _e477 = as_type<uint>(3);
    uint _e478 = as_type<uint>(naga_neg(2));
    uint _e482 = (_e477 & 65535u) + (_e478 & 65535u);
    local_23 = static_cast<uint>(base + 16u);
    uint _e503 = local_23;
    output[_e503] = static_cast<uint>(metal::max(metal::min(as_type<int>((((((_e477 >> 16u) + (_e478 >> 16u)) + (_e482 >> 16u)) & 65535u) << 16u) | (_e482 & 65535u)), 9), 0));
    uint _e509 = as_type<uint>(naga_neg(3));
    uint _e511 = as_type<uint>(2);
    uint _e515 = (_e509 & 65535u) + (_e511 & 65535u);
    local_24 = static_cast<uint>(base + 17u);
    uint _e535 = local_24;
    output[_e535] = static_cast<uint>(metal::max(metal::max(as_type<int>((((((_e509 >> 16u) + (_e511 >> 16u)) + (_e515 >> 16u)) & 65535u) << 16u) | (_e515 & 65535u)), naga_neg(9)), 0));
    uint _e541 = as_type<uint>(naga_neg(3));
    uint _e543 = as_type<uint>(2);
    uint _e547 = (_e541 & 65535u) + (_e543 & 65535u);
    local_25 = static_cast<uint>(base + 18u);
    uint _e567 = local_25;
    output[_e567] = static_cast<uint>(metal::max(metal::min(as_type<int>((((((_e541 >> 16u) + (_e543 >> 16u)) + (_e547 >> 16u)) & 65535u) << 16u) | (_e547 & 65535u)), naga_neg(9)), 0));
    uint _e577 = as_type<uint>(as_type<int>(as_type<uint>(naga_neg(2147483647)) - as_type<uint>(1)));
    uint _e578 = as_type<uint>(as_type<int>(as_type<uint>(naga_neg(2147483647)) - as_type<uint>(1)));
    uint _e582 = (_e577 & 65535u) + (_e578 & 65535u);
    local_26 = static_cast<uint>(base + 19u);
    uint _e603 = local_26;
    output[_e603] = static_cast<uint>(metal::max(metal::max(as_type<int>((((((_e577 >> 16u) + (_e578 >> 16u)) + (_e582 >> 16u)) & 65535u) << 16u) | (_e582 & 65535u)), 1), 0));
    uint _e607 = as_type<uint>(naga_neg(1));
    uint _e609 = as_type<uint>(3);
    uint _e613 = (_e607 & 65535u) + (_e609 & 65535u);
    bool _e630 = metal::max(metal::min(as_type<int>((((((_e607 >> 16u) + (_e609 >> 16u)) + (_e613 >> 16u)) & 65535u) << 16u) | (_e613 & 65535u)), 7), 0) == 2;
    local_28 = _e630;
    if (_e630) {
        uint _e634 = as_type<uint>(naga_neg(1));
        uint _e636 = as_type<uint>(3);
        uint _e640 = (_e634 & 65535u) + (_e636 & 65535u);
        local_28 = metal::max(metal::max(as_type<int>((((((_e634 >> 16u) + (_e636 >> 16u)) + (_e640 >> 16u)) & 65535u) << 16u) | (_e640 & 65535u)), 7), 0) == 7;
    }
    bool _e658 = local_28;
    local_27 = static_cast<uint>(base + 11u);
    uint _e664 = local_27;
    output[_e664] = static_cast<uint>(_e658);
}
