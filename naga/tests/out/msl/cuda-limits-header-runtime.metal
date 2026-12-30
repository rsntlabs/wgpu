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

uint limit_kind(
    int value
) {
    return 1u;
}

uint limit_kind_1(
    uint value_1
) {
    return 2u;
}
int naga_neg(int val) {
    return as_type<int>(-as_type<uint>(val));
}


struct limits_header_runtimeInput {
};
kernel void limits_header_runtime(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_2 const& input [[buffer(0)]]
, device type_2& output [[buffer(1)]]
, constant type_3& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    uint count_1 = count.value;
    uint lane = (blockIdx.x * 4u) + threadIdx.x;
    if (lane >= count_1) {
        return;
    }
    uint bits = input[lane];
    uint base = 4u + (lane * 12u);
    output[base] = (bits & static_cast<uint>(2147483647)) | (bits & static_cast<uint>(as_type<int>(as_type<uint>(naga_neg(2147483647)) - as_type<uint>(1))));
    output[static_cast<uint>(base + 1u)] = bits ^ 4294967295u;
    uint _e40 = limit_kind(as_type<int>(as_type<uint>(naga_neg(32767)) - as_type<uint>(1)));
    output[static_cast<uint>(base + 2u)] = _e40;
    uint _e46 = limit_kind(32767);
    output[static_cast<uint>(base + 3u)] = _e46;
    uint _e52 = limit_kind(65535);
    output[static_cast<uint>(base + 4u)] = _e52;
    uint _e58 = limit_kind_1(4294967295u);
    output[static_cast<uint>(base + 5u)] = _e58;
    output[static_cast<uint>(base + 6u)] = static_cast<uint>(65535);
    output[static_cast<uint>(base + 7u)] = static_cast<uint>(as_type<int>(as_type<uint>(naga_neg(32767)) - as_type<uint>(1)));
}
