// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef uint type_3[1];
struct type_4 {
    uint value;
    char _pad1[12];
};

uint float_limit_kind(
    int value
) {
    return 1u;
}

uint float_limit_kind_1(
    float value_1
) {
    return 2u;
}
int naga_neg(int val) {
    return as_type<int>(-as_type<uint>(val));
}


struct float_header_runtimeInput {
};
kernel void float_header_runtime(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_3 const& input [[buffer(0)]]
, device type_3& output [[buffer(1)]]
, constant type_4& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    uint count_1 = count.value;
    uint lane = (blockIdx.x * 4u) + threadIdx.x;
    if (lane >= count_1) {
        return;
    }
    uint base = 4u + (lane * 16u);
    output[base] = as_type<uint>(340282350000000000000000000000000000000.0);
    output[static_cast<uint>(base + 1u)] = as_type<uint>(0.000000000000000000000000000000000000011754944);
    output[static_cast<uint>(base + 2u)] = as_type<uint>(0.00000011920929);
    output[static_cast<uint>(base + 3u)] = static_cast<uint>(2);
    output[static_cast<uint>(base + 4u)] = static_cast<uint>(24);
    output[static_cast<uint>(base + 5u)] = static_cast<uint>(6);
    output[static_cast<uint>(base + 6u)] = static_cast<uint>(9);
    output[static_cast<uint>(base + 7u)] = static_cast<uint>(naga_neg(125));
    output[static_cast<uint>(base + 8u)] = static_cast<uint>(128);
    uint _e70 = float_limit_kind(naga_neg(125));
    output[static_cast<uint>(base + 9u)] = _e70;
    uint _e76 = float_limit_kind_1(0.000000000000000000000000000000000000000000001);
    output[static_cast<uint>(base + 10u)] = _e76;
    uint _e83 = input[lane];
    output[static_cast<uint>(base + 11u)] = static_cast<uint>(as_type<float>(_e83) >= 0.000000000000000000000000000000000000011754944);
}
