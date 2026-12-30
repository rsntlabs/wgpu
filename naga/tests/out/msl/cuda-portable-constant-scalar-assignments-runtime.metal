// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size2;
};

struct type_2 {
    int inner[2];
};
struct type_3 {
    uint inner[2];
};
typedef type_2 type_4[1];
struct type_5 {
    uint value;
    char _pad1[12];
};
typedef type_3 type_7[1];

struct portable_assignments_intInput {
};
kernel void portable_assignments_int(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_4& output [[buffer(0)]]
, constant type_5& count [[buffer(1)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(2)]]
) {
    int signed_value = {};
    uint unsigned_value = {};
    uint stamp = {};
    uint count_2 = count.value;
    uint lane = (blockIdx.x * 4u) + threadIdx.x;
    if (lane >= count_2) {
        return;
    }
    uint base = 1u + (lane * 4u);
    output[base].inner[static_cast<uint>(0)] = 3;
    output[base].inner[static_cast<uint>(1)] = 7;
    signed_value = 0;
    unsigned_value = 0u;
    signed_value = -3;
    unsigned_value = 11u;
    int _e32 = signed_value;
    output[static_cast<uint>(base + 1u)].inner[static_cast<uint>(0)] = as_type<int>(as_type<uint>(_e32) + as_type<uint>(5));
    uint _e42 = unsigned_value;
    output[static_cast<uint>(base + 1u)].inner[static_cast<uint>(1)] = static_cast<int>(_e42);
    stamp = lane + 1u;
    uint _e54 = stamp;
    stamp = _e54 * 4u;
    uint _e57 = stamp;
    uint _e61 = stamp;
    stamp = _e61 + static_cast<uint>(1);
    output[static_cast<uint>(base + 2u)].inner[static_cast<uint>(_e61 & 1u)] = static_cast<int>(_e57);
    uint _e71 = stamp;
    output[static_cast<uint>(base + 2u)].inner[static_cast<uint>(1)] = static_cast<int>(_e71);
}


struct portable_assignments_unsignedInput {
};
kernel void portable_assignments_unsigned(
  metal::uint3 blockIdx_1 [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx_1 [[thread_position_in_threadgroup]]
, device type_7& output_1 [[buffer(0)]]
, constant type_5& count_1 [[buffer(1)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(2)]]
) {
    int signed_value_1 = {};
    uint unsigned_value_1 = {};
    uint stamp_1 = {};
    uint count_3 = count_1.value;
    uint lane_1 = (blockIdx_1.x * 4u) + threadIdx_1.x;
    if (lane_1 >= count_3) {
        return;
    }
    uint base_1 = 1u + (lane_1 * 4u);
    output_1[base_1].inner[static_cast<uint>(0)] = 3u;
    output_1[base_1].inner[static_cast<uint>(1)] = 7u;
    signed_value_1 = 0;
    unsigned_value_1 = 0u;
    signed_value_1 = -3;
    unsigned_value_1 = 11u;
    int _e32 = signed_value_1;
    output_1[static_cast<uint>(base_1 + 1u)].inner[static_cast<uint>(0)] = static_cast<uint>(as_type<int>(as_type<uint>(_e32) + as_type<uint>(5)));
    uint _e43 = unsigned_value_1;
    output_1[static_cast<uint>(base_1 + 1u)].inner[static_cast<uint>(1)] = _e43;
    stamp_1 = lane_1 + 1u;
    uint _e54 = stamp_1;
    stamp_1 = _e54 * 4u;
    uint _e57 = stamp_1;
    uint _e61 = stamp_1;
    stamp_1 = _e61 + static_cast<uint>(1);
    output_1[static_cast<uint>(base_1 + 2u)].inner[static_cast<uint>(_e61 & 1u)] = _e57;
    uint _e70 = stamp_1;
    output_1[static_cast<uint>(base_1 + 2u)].inner[static_cast<uint>(1)] = _e70;
}
