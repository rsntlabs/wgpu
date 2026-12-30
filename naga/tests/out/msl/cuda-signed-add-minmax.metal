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
    uint counter = {};
    uint cursor = {};
    bool local = {};
    uint count_1 = count.value;
    uint index = threadIdx.x + (blockIdx.x * 4u);
    if (index >= count_1) {
        return;
    }
    uint base = 4u + (index * 16u);
    int a_2 = input[static_cast<uint>(index * 3u)];
    int b_2 = input[static_cast<uint>((index * 3u) + 1u)];
    int c_2 = input[static_cast<uint>((index * 3u) + 2u)];
    uint _e35 = as_type<uint>(a_2);
    uint _e36 = as_type<uint>(b_2);
    uint _e40 = (_e35 & 65535u) + (_e36 & 65535u);
    output[base] = static_cast<uint>(metal::max(as_type<int>((((((_e35 >> 16u) + (_e36 >> 16u)) + (_e40 >> 16u)) & 65535u) << 16u) | (_e40 & 65535u)), c_2));
    uint _e56 = as_type<uint>(a_2);
    uint _e57 = as_type<uint>(b_2);
    uint _e61 = (_e56 & 65535u) + (_e57 & 65535u);
    output[static_cast<uint>(base + 1u)] = static_cast<uint>(metal::min(as_type<int>((((((_e56 >> 16u) + (_e57 >> 16u)) + (_e61 >> 16u)) & 65535u) << 16u) | (_e61 & 65535u)), c_2));
    int _e79 = maximum(a_2, b_2, c_2);
    output[static_cast<uint>(base + 2u)] = static_cast<uint>(_e79);
    int _e85 = minimum(a_2, b_2, c_2);
    output[static_cast<uint>(base + 3u)] = static_cast<uint>(_e85);
    counter = 0u;
    uint _e93 = counter;
    counter = _e93 + static_cast<uint>(1);
    uint _e104 = counter;
    counter = _e104 + static_cast<uint>(1);
    uint _e112 = counter;
    counter = _e112 + static_cast<uint>(1);
    uint _e121 = as_type<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e93)) * as_type<uint>(3))) - as_type<uint>(11)));
    uint _e122 = as_type<uint>(as_type<int>(as_type<uint>(naga_neg(2)) - as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e104)) * as_type<uint>(2)))));
    uint _e126 = (_e121 & 65535u) + (_e122 & 65535u);
    output[static_cast<uint>(base + 4u)] = static_cast<uint>(metal::max(as_type<int>((((((_e121 >> 16u) + (_e122 >> 16u)) + (_e126 >> 16u)) & 65535u) << 16u) | (_e126 & 65535u)), as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e112)) * as_type<uint>(5))) - as_type<uint>(12))));
    uint _e144 = counter;
    output[static_cast<uint>(base + 6u)] = _e144;
    counter = 0u;
    uint _e150 = counter;
    counter = _e150 + static_cast<uint>(1);
    uint _e161 = counter;
    counter = _e161 + static_cast<uint>(1);
    uint _e169 = counter;
    counter = _e169 + static_cast<uint>(1);
    uint _e178 = as_type<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e150)) * as_type<uint>(3))) - as_type<uint>(11)));
    uint _e179 = as_type<uint>(as_type<int>(as_type<uint>(naga_neg(2)) - as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e161)) * as_type<uint>(2)))));
    uint _e183 = (_e178 & 65535u) + (_e179 & 65535u);
    output[static_cast<uint>(base + 5u)] = static_cast<uint>(metal::min(as_type<int>((((((_e178 >> 16u) + (_e179 >> 16u)) + (_e183 >> 16u)) & 65535u) << 16u) | (_e183 & 65535u)), as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e169)) * as_type<uint>(5))) - as_type<uint>(12))));
    uint _e201 = counter;
    output[static_cast<uint>(base + 7u)] = _e201;
    cursor = index * 3u;
    uint _e209 = cursor;
    cursor = _e209 + static_cast<uint>(1);
    int _e214 = input[_e209];
    uint _e215 = cursor;
    cursor = _e215 + static_cast<uint>(1);
    int _e220 = input[_e215];
    uint _e221 = cursor;
    cursor = _e221 + static_cast<uint>(1);
    int _e226 = input[_e221];
    uint _e227 = as_type<uint>(_e214);
    uint _e228 = as_type<uint>(_e220);
    uint _e232 = (_e227 & 65535u) + (_e228 & 65535u);
    output[static_cast<uint>(base + 8u)] = static_cast<uint>(metal::max(as_type<int>((((((_e227 >> 16u) + (_e228 >> 16u)) + (_e232 >> 16u)) & 65535u) << 16u) | (_e232 & 65535u)), _e226));
    cursor = index * 3u;
    uint _e252 = cursor;
    cursor = _e252 + static_cast<uint>(1);
    int _e257 = input[_e252];
    uint _e258 = cursor;
    cursor = _e258 + static_cast<uint>(1);
    int _e263 = input[_e258];
    uint _e264 = cursor;
    cursor = _e264 + static_cast<uint>(1);
    int _e269 = input[_e264];
    uint _e270 = as_type<uint>(_e257);
    uint _e271 = as_type<uint>(_e263);
    uint _e275 = (_e270 & 65535u) + (_e271 & 65535u);
    output[static_cast<uint>(base + 9u)] = static_cast<uint>(metal::min(as_type<int>((((((_e270 >> 16u) + (_e271 >> 16u)) + (_e275 >> 16u)) & 65535u) << 16u) | (_e275 & 65535u)), _e269));
    uint _e293 = cursor;
    output[static_cast<uint>(base + 10u)] = _e293;
    uint _e299 = as_type<uint>(2147483647);
    uint _e301 = as_type<uint>(1);
    uint _e305 = (_e299 & 65535u) + (_e301 & 65535u);
    output[static_cast<uint>(base + 12u)] = static_cast<uint>(metal::max(as_type<int>((((((_e299 >> 16u) + (_e301 >> 16u)) + (_e305 >> 16u)) & 65535u) << 16u) | (_e305 & 65535u)), 0));
    uint _e325 = as_type<uint>(2147483647);
    uint _e327 = as_type<uint>(1);
    uint _e331 = (_e325 & 65535u) + (_e327 & 65535u);
    output[static_cast<uint>(base + 13u)] = static_cast<uint>(metal::min(as_type<int>((((((_e325 >> 16u) + (_e327 >> 16u)) + (_e331 >> 16u)) & 65535u) << 16u) | (_e331 & 65535u)), 0));
    uint _e356 = as_type<uint>(as_type<int>(as_type<uint>(naga_neg(2147483647)) - as_type<uint>(1)));
    uint _e357 = as_type<uint>(naga_neg(1));
    uint _e361 = (_e356 & 65535u) + (_e357 & 65535u);
    output[static_cast<uint>(base + 14u)] = static_cast<uint>(metal::max(as_type<int>((((((_e356 >> 16u) + (_e357 >> 16u)) + (_e361 >> 16u)) & 65535u) << 16u) | (_e361 & 65535u)), 0));
    uint _e386 = as_type<uint>(as_type<int>(as_type<uint>(naga_neg(2147483647)) - as_type<uint>(1)));
    uint _e387 = as_type<uint>(naga_neg(1));
    uint _e391 = (_e386 & 65535u) + (_e387 & 65535u);
    output[static_cast<uint>(base + 15u)] = static_cast<uint>(metal::min(as_type<int>((((((_e386 >> 16u) + (_e387 >> 16u)) + (_e391 >> 16u)) & 65535u) << 16u) | (_e391 & 65535u)), 0));
    uint _e412 = as_type<uint>(naga_neg(1));
    uint _e414 = as_type<uint>(3);
    uint _e418 = (_e412 & 65535u) + (_e414 & 65535u);
    bool _e433 = metal::min(as_type<int>((((((_e412 >> 16u) + (_e414 >> 16u)) + (_e418 >> 16u)) & 65535u) << 16u) | (_e418 & 65535u)), 7) == 2;
    local = _e433;
    if (_e433) {
        uint _e437 = as_type<uint>(naga_neg(1));
        uint _e439 = as_type<uint>(3);
        uint _e443 = (_e437 & 65535u) + (_e439 & 65535u);
        local = metal::max(as_type<int>((((((_e437 >> 16u) + (_e439 >> 16u)) + (_e443 >> 16u)) & 65535u) << 16u) | (_e443 & 65535u)), 7) == 7;
    }
    bool _e459 = local;
    output[static_cast<uint>(base + 11u)] = static_cast<uint>(_e459);
}
