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

int hinted_add(
    int value
) {
    return as_type<int>(as_type<uint>(value) + as_type<uint>(7));
}

int plain_add(
    int value_1
) {
    return as_type<int>(as_type<uint>(value_1) + as_type<uint>(7));
}

uint hinted_copy_unsigned(
    uint value_2
) {
    return value_2;
}

struct inline_hint_runtimeInput {
};
kernel void inline_hint_runtime(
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
    int _e21 = hinted_add(static_cast<int>(seed));
    output[base] = static_cast<uint>(_e21);
    int _e26 = plain_add(static_cast<int>(seed));
    output[static_cast<uint>(base + 1u)] = static_cast<uint>(_e26);
    uint _e32 = counter;
    counter = _e32 + static_cast<uint>(1);
    uint _e36 = counter;
    output[static_cast<uint>(base + 2u)] = static_cast<uint>(static_cast<int>(_e36));
    uint _e43 = counter;
    output[static_cast<uint>(base + 3u)] = _e43;
    uint _e48 = hinted_copy_unsigned(seed);
    output[static_cast<uint>(base + 4u)] = _e48;
    output[static_cast<uint>(base + 5u)] = seed;
}
