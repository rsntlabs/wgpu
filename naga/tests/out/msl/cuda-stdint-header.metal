// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef uint type_2[1];
struct type_3 {
    uint value;
    char _pad1[12];
};

uint kind(
    int value
) {
    return 1u;
}

uint kind_1(
    uint value_1
) {
    return 2u;
}

int signed_word(
    uint value_2
) {
    return static_cast<int>(value_2);
}
int naga_neg(int val) {
    return as_type<int>(-as_type<uint>(val));
}


struct stdint_wordsInput {
};
kernel void stdint_words(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_2 const& input [[buffer(0)]]
, device type_2& output [[buffer(1)]]
, constant type_3& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    uint cursor = {};
    uint complement_mask = {};
    uint count_1 = count.value;
    uint index = (blockIdx.x * 4u) + threadIdx.x;
    if (index >= count_1) {
        return;
    }
    cursor = index;
    uint _e12 = cursor;
    cursor = _e12 + static_cast<uint>(1);
    uint bits = input[_e12];
    int _e19 = signed_word(bits);
    uint base = 4u + (index * 8u);
    output[base] = static_cast<uint>(_e19) & 4294967295u;
    output[static_cast<uint>(base + 1u)] = (bits & static_cast<uint>(2147483647)) | (bits & static_cast<uint>(as_type<int>(as_type<uint>(naga_neg(2147483647)) - as_type<uint>(1))));
    uint _e43 = kind(_e19);
    output[static_cast<uint>(base + 2u)] = _e43;
    uint _e48 = kind_1(bits);
    output[static_cast<uint>(base + 3u)] = _e48;
    output[static_cast<uint>(base + 4u)] = static_cast<uint>(_e19 >> static_cast<uint>(31));
    output[static_cast<uint>(base + 5u)] = bits >> 31u;
    complement_mask = 4294967295u;
    uint _e69 = complement_mask;
    output[static_cast<uint>(base + 6u)] = bits ^ _e69;
    uint _e75 = cursor;
    output[static_cast<uint>(base + 7u)] = _e75;
}
