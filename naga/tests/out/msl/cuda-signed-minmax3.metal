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
    uint counter = {};
    uint cursor = {};
    bool local = {};
    uint count_1 = count.value;
    uint index = threadIdx.x + (blockIdx.x * 4u);
    if (index >= count_1) {
        return;
    }
    uint base = 4u + (index * 12u);
    int a_2 = input[static_cast<uint>(index * 3u)];
    int b_2 = input[static_cast<uint>((index * 3u) + 1u)];
    int c_2 = input[static_cast<uint>((index * 3u) + 2u)];
    output[base] = static_cast<uint>(metal::max(metal::max(a_2, b_2), c_2));
    output[static_cast<uint>(base + 1u)] = static_cast<uint>(metal::min(metal::min(a_2, b_2), c_2));
    int _e47 = maximum(a_2, b_2, c_2);
    output[static_cast<uint>(base + 2u)] = static_cast<uint>(_e47);
    int _e53 = minimum(a_2, b_2, c_2);
    output[static_cast<uint>(base + 3u)] = static_cast<uint>(_e53);
    counter = 0u;
    uint _e61 = counter;
    counter = _e61 + static_cast<uint>(1);
    uint _e72 = counter;
    counter = _e72 + static_cast<uint>(1);
    uint _e80 = counter;
    counter = _e80 + static_cast<uint>(1);
    output[static_cast<uint>(base + 4u)] = static_cast<uint>(metal::max(metal::max(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e61)) * as_type<uint>(3))) - as_type<uint>(11)), as_type<int>(as_type<uint>(naga_neg(2)) - as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e72)) * as_type<uint>(2))))), as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e80)) * as_type<uint>(5))) - as_type<uint>(12))));
    uint _e96 = counter;
    output[static_cast<uint>(base + 6u)] = _e96;
    counter = 0u;
    uint _e102 = counter;
    counter = _e102 + static_cast<uint>(1);
    uint _e113 = counter;
    counter = _e113 + static_cast<uint>(1);
    uint _e121 = counter;
    counter = _e121 + static_cast<uint>(1);
    output[static_cast<uint>(base + 5u)] = static_cast<uint>(metal::min(metal::min(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e102)) * as_type<uint>(3))) - as_type<uint>(11)), as_type<int>(as_type<uint>(naga_neg(2)) - as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e113)) * as_type<uint>(2))))), as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e121)) * as_type<uint>(5))) - as_type<uint>(12))));
    uint _e137 = counter;
    output[static_cast<uint>(base + 7u)] = _e137;
    cursor = index * 3u;
    uint _e145 = cursor;
    cursor = _e145 + static_cast<uint>(1);
    int _e150 = input[_e145];
    uint _e151 = cursor;
    cursor = _e151 + static_cast<uint>(1);
    int _e156 = input[_e151];
    uint _e157 = cursor;
    cursor = _e157 + static_cast<uint>(1);
    int _e162 = input[_e157];
    output[static_cast<uint>(base + 8u)] = static_cast<uint>(metal::max(metal::max(_e150, _e156), _e162));
    cursor = index * 3u;
    uint _e172 = cursor;
    cursor = _e172 + static_cast<uint>(1);
    int _e177 = input[_e172];
    uint _e178 = cursor;
    cursor = _e178 + static_cast<uint>(1);
    int _e183 = input[_e178];
    uint _e184 = cursor;
    cursor = _e184 + static_cast<uint>(1);
    int _e189 = input[_e184];
    output[static_cast<uint>(base + 9u)] = static_cast<uint>(metal::min(metal::min(_e177, _e183), _e189));
    uint _e197 = cursor;
    output[static_cast<uint>(base + 10u)] = _e197;
    bool _e210 = metal::min(metal::min(naga_neg(1), 3), 7) == naga_neg(1);
    local = _e210;
    if (_e210) {
        local = metal::max(metal::max(naga_neg(1), 3), 7) == 7;
    }
    bool _e220 = local;
    output[static_cast<uint>(base + 11u)] = static_cast<uint>(_e220);
}
