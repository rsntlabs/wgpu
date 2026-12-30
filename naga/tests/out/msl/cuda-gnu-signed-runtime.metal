// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef int type_2[1];
struct type_3 {
    uint value;
    char _pad1[12];
};

uint signed_kind(
    int value_1
) {
    return 1u;
}

int canonical_add(
    int value_2
) {
    return as_type<int>(as_type<uint>(value_2) + as_type<uint>(3));
}

int alternate_add(
    int value_3
) {
    return as_type<int>(as_type<uint>(value_3) + as_type<uint>(3));
}

int signed_copy_int(
    int value_4
) {
    return value_4;
}
int naga_f2i32(float value) {
    return static_cast<int>(metal::clamp(value, -2147483600.0, 2147483500.0));
}


struct gnu_signed_runtimeInput {
};
kernel void gnu_signed_runtime(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_2 const& input [[buffer(0)]]
, device type_2& output [[buffer(1)]]
, constant type_3& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    uint counter = {};
    int value = {};
    uint count_1 = count.value;
    uint lane = (blockIdx.x * 4u) + threadIdx.x;
    if (lane >= count_1) {
        return;
    }
    int seed = input[lane];
    int _e14 = signed_copy_int(seed);
    counter = 0u;
    uint base = 4u + (lane * 8u);
    int _e21 = alternate_add(seed);
    output[base] = _e21;
    int _e24 = canonical_add(seed);
    output[static_cast<uint>(base + 1u)] = _e24;
    uint _e29 = signed_kind(_e14);
    output[static_cast<uint>(base + 2u)] = static_cast<int>(_e29);
    output[static_cast<uint>(base + 3u)] = naga_f2i32(-(3.75));
    value = int {};
    value = seed;
    uint _e45 = counter;
    counter = _e45 + static_cast<uint>(1);
    uint _e49 = counter;
    int _e51 = value;
    output[static_cast<uint>(base + 4u)] = as_type<int>(as_type<uint>(_e51) + as_type<uint>(static_cast<int>(_e49)));
    uint _e57 = counter;
    output[static_cast<uint>(base + 5u)] = static_cast<int>(_e57);
}
