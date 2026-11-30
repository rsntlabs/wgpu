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
    uint local = {};
    uint local_1 = {};
    uint stamp = {};
    uint local_2 = {};
    uint local_3 = {};
    uint local_4 = {};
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
    local = static_cast<uint>(base + 1u);
    uint _e41 = local;
    output[_e41].inner[static_cast<uint>(0)] = as_type<int>(as_type<uint>(_e32) + as_type<uint>(5));
    uint _e44 = unsigned_value;
    local_1 = static_cast<uint>(base + 1u);
    uint _e52 = local_1;
    output[_e52].inner[static_cast<uint>(1)] = static_cast<int>(_e44);
    stamp = lane + 1u;
    uint _e58 = stamp;
    stamp = _e58 * 4u;
    uint _e61 = stamp;
    local_2 = static_cast<uint>(base + 2u);
    uint _e66 = stamp;
    stamp = _e66 + static_cast<uint>(1);
    local_3 = static_cast<uint>(_e66 & 1u);
    uint _e75 = local_2;
    uint _e77 = local_3;
    output[_e75].inner[_e77] = static_cast<int>(_e61);
    uint _e79 = stamp;
    local_4 = static_cast<uint>(base + 2u);
    uint _e87 = local_4;
    output[_e87].inner[static_cast<uint>(1)] = static_cast<int>(_e79);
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
    uint local_5 = {};
    uint local_6 = {};
    uint stamp_1 = {};
    uint local_7 = {};
    uint local_8 = {};
    uint local_9 = {};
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
    local_5 = static_cast<uint>(base_1 + 1u);
    uint _e42 = local_5;
    output_1[_e42].inner[static_cast<uint>(0)] = static_cast<uint>(as_type<int>(as_type<uint>(_e32) + as_type<uint>(5)));
    uint _e45 = unsigned_value_1;
    local_6 = static_cast<uint>(base_1 + 1u);
    uint _e52 = local_6;
    output_1[_e52].inner[static_cast<uint>(1)] = _e45;
    stamp_1 = lane_1 + 1u;
    uint _e58 = stamp_1;
    stamp_1 = _e58 * 4u;
    uint _e61 = stamp_1;
    local_7 = static_cast<uint>(base_1 + 2u);
    uint _e66 = stamp_1;
    stamp_1 = _e66 + static_cast<uint>(1);
    local_8 = static_cast<uint>(_e66 & 1u);
    uint _e74 = local_7;
    uint _e76 = local_8;
    output_1[_e74].inner[_e76] = _e61;
    uint _e78 = stamp_1;
    local_9 = static_cast<uint>(base_1 + 2u);
    uint _e85 = local_9;
    output_1[_e85].inner[static_cast<uint>(1)] = _e78;
}
