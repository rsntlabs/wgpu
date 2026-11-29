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
    int b
) {
    return metal::max(metal::max(a, b), 0);
}

int minimum(
    int a_1,
    int b_1
) {
    return metal::max(metal::min(a_1, b_1), 0);
}
int naga_neg(int val) {
    return as_type<int>(-as_type<uint>(val));
}


struct select_reluInput {
};
kernel void select_relu(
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
    uint counter = {};
    uint local_5 = {};
    int local_6 = {};
    int local_7 = {};
    uint local_8 = {};
    uint local_9 = {};
    int local_10 = {};
    int local_11 = {};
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
    int a_2 = input[_e19];
    local_1 = static_cast<uint>((index * 2u) + 1u);
    uint _e29 = local_1;
    int b_2 = input[_e29];
    output[base] = static_cast<uint>(metal::max(metal::max(a_2, b_2), 0));
    local_2 = static_cast<uint>(base + 1u);
    uint _e46 = local_2;
    output[_e46] = static_cast<uint>(metal::max(metal::min(a_2, b_2), 0));
    int _e48 = maximum(a_2, b_2);
    local_3 = static_cast<uint>(base + 2u);
    uint _e54 = local_3;
    output[_e54] = static_cast<uint>(_e48);
    int _e56 = minimum(a_2, b_2);
    local_4 = static_cast<uint>(base + 3u);
    uint _e62 = local_4;
    output[_e62] = static_cast<uint>(_e56);
    counter = 0u;
    uint _e66 = counter;
    counter = _e66 + static_cast<uint>(1);
    local_6 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e66)) * as_type<uint>(3))) + as_type<uint>(1));
    int _e76 = local_6;
    uint _e77 = counter;
    counter = _e77 + static_cast<uint>(1);
    local_7 = as_type<int>(as_type<uint>(10) - as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e77)) * as_type<uint>(2))));
    int _e87 = local_7;
    local_5 = static_cast<uint>(base + 4u);
    uint _e96 = local_5;
    output[_e96] = static_cast<uint>(metal::max(metal::max(_e76, _e87), 0));
    uint _e98 = counter;
    local_8 = static_cast<uint>(base + 6u);
    uint _e103 = local_8;
    output[_e103] = _e98;
    counter = 0u;
    uint _e106 = counter;
    counter = _e106 + static_cast<uint>(1);
    local_10 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e106)) * as_type<uint>(3))) + as_type<uint>(1));
    int _e116 = local_10;
    uint _e117 = counter;
    counter = _e117 + static_cast<uint>(1);
    local_11 = as_type<int>(as_type<uint>(10) - as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e117)) * as_type<uint>(2))));
    int _e127 = local_11;
    local_9 = static_cast<uint>(base + 5u);
    uint _e136 = local_9;
    output[_e136] = static_cast<uint>(metal::max(metal::min(_e116, _e127), 0));
    uint _e138 = counter;
    local_12 = static_cast<uint>(base + 7u);
    uint _e143 = local_12;
    output[_e143] = _e138;
    cursor = index * 2u;
    uint _e148 = cursor;
    cursor = _e148 + static_cast<uint>(1);
    int _e153 = input[_e148];
    uint _e154 = cursor;
    cursor = _e154 + static_cast<uint>(1);
    int _e159 = input[_e154];
    local_13 = static_cast<uint>(base + 8u);
    uint _e168 = local_13;
    output[_e168] = static_cast<uint>(metal::max(metal::max(_e153, _e159), 0));
    cursor = index * 2u;
    uint _e172 = cursor;
    cursor = _e172 + static_cast<uint>(1);
    int _e177 = input[_e172];
    uint _e178 = cursor;
    cursor = _e178 + static_cast<uint>(1);
    int _e183 = input[_e178];
    local_14 = static_cast<uint>(base + 9u);
    uint _e192 = local_14;
    output[_e192] = static_cast<uint>(metal::max(metal::min(_e177, _e183), 0));
    uint _e194 = cursor;
    local_15 = static_cast<uint>(base + 10u);
    uint _e199 = local_15;
    output[_e199] = _e194;
    bool _e208 = metal::max(metal::min(naga_neg(1), 7), 0) == 0;
    local_17 = _e208;
    if (_e208) {
        local_17 = metal::max(metal::max(naga_neg(1), 7), 0) == 7;
    }
    bool _e218 = local_17;
    local_16 = static_cast<uint>(base + 11u);
    uint _e224 = local_16;
    output[_e224] = static_cast<uint>(_e218);
}
