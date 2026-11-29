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
    uint local = {};
    uint local_1 = {};
    uint local_2 = {};
    uint local_3 = {};
    uint local_4 = {};
    uint local_5 = {};
    uint local_6 = {};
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
    output[base] = static_cast<uint>(_e19);
    local = static_cast<uint>(base + 1u);
    uint _e31 = local;
    output[_e31] = bits;
    uint _e33 = kind(_e19);
    local_1 = static_cast<uint>(base + 2u);
    uint _e38 = local_1;
    output[_e38] = _e33;
    uint _e40 = kind_1(bits);
    local_2 = static_cast<uint>(base + 3u);
    uint _e45 = local_2;
    output[_e45] = _e40;
    local_3 = static_cast<uint>(base + 4u);
    uint _e55 = local_3;
    output[_e55] = static_cast<uint>(_e19 >> static_cast<uint>(31));
    local_4 = static_cast<uint>(base + 5u);
    uint _e63 = local_4;
    output[_e63] = bits >> 31u;
    local_5 = static_cast<uint>(base + 6u);
    uint _e70 = local_5;
    output[_e70] = ~(bits);
    uint _e72 = cursor;
    local_6 = static_cast<uint>(base + 7u);
    uint _e77 = local_6;
    output[_e77] = _e72;
}
