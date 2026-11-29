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

int inline_add(
    int value
) {
    return as_type<int>(as_type<uint>(value) + as_type<uint>(7));
}

uint inline_copy_unsigned(
    uint value_1
) {
    return value_1;
}

struct inline_spellingsInput {
};
kernel void inline_spellings(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_2 const& input [[buffer(0)]]
, device type_2& output [[buffer(1)]]
, constant type_3& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    uint counter = {};
    uint local = {};
    int local_1 = {};
    uint local_2 = {};
    uint local_3 = {};
    uint count_1 = count.value;
    uint lane = (blockIdx.x * 4u) + threadIdx.x;
    if (lane >= count_1) {
        return;
    }
    uint seed = input[lane];
    counter = 0u;
    uint base = 4u + (lane * 8u);
    int _e21 = inline_add(static_cast<int>(seed));
    output[base] = static_cast<uint>(_e21);
    uint _e25 = counter;
    counter = _e25 + static_cast<uint>(1);
    uint _e29 = counter;
    local_1 = static_cast<int>(_e29);
    int _e32 = local_1;
    local = static_cast<uint>(base + 1u);
    uint _e38 = local;
    output[_e38] = static_cast<uint>(_e32);
    uint _e40 = counter;
    local_2 = static_cast<uint>(base + 2u);
    uint _e45 = local_2;
    output[_e45] = _e40;
    uint _e47 = inline_copy_unsigned(seed);
    local_3 = static_cast<uint>(base + 3u);
    uint _e52 = local_3;
    output[_e52] = _e47;
}
