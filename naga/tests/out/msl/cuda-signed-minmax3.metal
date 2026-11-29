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
    return metal::max(metal::max(a, b), c);
}

int minimum(
    int a_1,
    int b_1,
    int c_1
) {
    return metal::min(metal::min(a_1, b_1), c_1);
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
    bool local_20 = {};
    uint count_1 = count.value;
    uint index = threadIdx.x + (blockIdx.x * 4u);
    if (index >= count_1) {
        return;
    }
    uint base = 4u + (index * 12u);
    local = static_cast<uint>(index * 3u);
    uint _e19 = local;
    int a_2 = input[_e19];
    local_1 = static_cast<uint>((index * 3u) + 1u);
    uint _e29 = local_1;
    int b_2 = input[_e29];
    local_2 = static_cast<uint>((index * 3u) + 2u);
    uint _e38 = local_2;
    int c_2 = input[_e38];
    output[base] = static_cast<uint>(metal::max(metal::max(a_2, b_2), c_2));
    local_3 = static_cast<uint>(base + 1u);
    uint _e53 = local_3;
    output[_e53] = static_cast<uint>(metal::min(metal::min(a_2, b_2), c_2));
    int _e55 = maximum(a_2, b_2, c_2);
    local_4 = static_cast<uint>(base + 2u);
    uint _e61 = local_4;
    output[_e61] = static_cast<uint>(_e55);
    int _e63 = minimum(a_2, b_2, c_2);
    local_5 = static_cast<uint>(base + 3u);
    uint _e69 = local_5;
    output[_e69] = static_cast<uint>(_e63);
    counter = 0u;
    uint _e73 = counter;
    counter = _e73 + static_cast<uint>(1);
    local_7 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e73)) * as_type<uint>(3))) - as_type<uint>(11));
    int _e83 = local_7;
    uint _e86 = counter;
    counter = _e86 + static_cast<uint>(1);
    local_8 = as_type<int>(as_type<uint>(naga_neg(2)) - as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e86)) * as_type<uint>(2))));
    int _e95 = local_8;
    uint _e96 = counter;
    counter = _e96 + static_cast<uint>(1);
    local_9 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e96)) * as_type<uint>(5))) - as_type<uint>(12));
    int _e106 = local_9;
    local_6 = static_cast<uint>(base + 4u);
    uint _e114 = local_6;
    output[_e114] = static_cast<uint>(metal::max(metal::max(_e83, _e95), _e106));
    uint _e116 = counter;
    local_10 = static_cast<uint>(base + 6u);
    uint _e121 = local_10;
    output[_e121] = _e116;
    counter = 0u;
    uint _e124 = counter;
    counter = _e124 + static_cast<uint>(1);
    local_12 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e124)) * as_type<uint>(3))) - as_type<uint>(11));
    int _e134 = local_12;
    uint _e137 = counter;
    counter = _e137 + static_cast<uint>(1);
    local_13 = as_type<int>(as_type<uint>(naga_neg(2)) - as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e137)) * as_type<uint>(2))));
    int _e146 = local_13;
    uint _e147 = counter;
    counter = _e147 + static_cast<uint>(1);
    local_14 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e147)) * as_type<uint>(5))) - as_type<uint>(12));
    int _e157 = local_14;
    local_11 = static_cast<uint>(base + 5u);
    uint _e165 = local_11;
    output[_e165] = static_cast<uint>(metal::min(metal::min(_e134, _e146), _e157));
    uint _e167 = counter;
    local_15 = static_cast<uint>(base + 7u);
    uint _e172 = local_15;
    output[_e172] = _e167;
    cursor = index * 3u;
    uint _e177 = cursor;
    cursor = _e177 + static_cast<uint>(1);
    int _e182 = input[_e177];
    uint _e183 = cursor;
    cursor = _e183 + static_cast<uint>(1);
    int _e188 = input[_e183];
    uint _e189 = cursor;
    cursor = _e189 + static_cast<uint>(1);
    int _e194 = input[_e189];
    local_16 = static_cast<uint>(base + 8u);
    uint _e202 = local_16;
    output[_e202] = static_cast<uint>(metal::max(metal::max(_e182, _e188), _e194));
    cursor = index * 3u;
    uint _e206 = cursor;
    cursor = _e206 + static_cast<uint>(1);
    int _e211 = input[_e206];
    uint _e212 = cursor;
    cursor = _e212 + static_cast<uint>(1);
    int _e217 = input[_e212];
    uint _e218 = cursor;
    cursor = _e218 + static_cast<uint>(1);
    int _e223 = input[_e218];
    local_17 = static_cast<uint>(base + 9u);
    uint _e231 = local_17;
    output[_e231] = static_cast<uint>(metal::min(metal::min(_e211, _e217), _e223));
    uint _e233 = cursor;
    local_18 = static_cast<uint>(base + 10u);
    uint _e238 = local_18;
    output[_e238] = _e233;
    bool _e248 = metal::min(metal::min(naga_neg(1), 3), 7) == naga_neg(1);
    local_20 = _e248;
    if (_e248) {
        local_20 = metal::max(metal::max(naga_neg(1), 3), 7) == 7;
    }
    bool _e258 = local_20;
    local_19 = static_cast<uint>(base + 11u);
    uint _e264 = local_19;
    output[_e264] = static_cast<uint>(_e258);
}
