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
    output[static_cast<uint>(base + 1u)] = static_cast<uint>(static_cast<int>(_e29));
    uint _e36 = counter;
    output[static_cast<uint>(base + 2u)] = _e36;
    uint _e41 = inline_copy_unsigned(seed);
    output[static_cast<uint>(base + 3u)] = _e41;
}
