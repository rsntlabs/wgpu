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

struct portable_initializers_intInput {
};
kernel void portable_initializers_int(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_4& output [[buffer(0)]]
, constant type_5& count [[buffer(1)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(2)]]
) {
    int size = {};
    uint direct = {};
    int signed_value = {};
    uint unsigned_value = {};
    int flag = {};
    uint local = {};
    uint stamp = {};
    uint sequence = {};
    uint count_2 = count.value;
    uint lane = (blockIdx.x * 4u) + threadIdx.x;
    if (lane >= count_2) {
        return;
    }
    uint base = 1u + (lane * 4u);
    size = 3;
    direct = 7u;
    int _e19 = size;
    output[base].inner[static_cast<uint>(0)] = _e19;
    uint _e25 = direct;
    output[base].inner[static_cast<uint>(1)] = static_cast<int>(_e25);
    signed_value = -3;
    unsigned_value = 11u;
    int _e35 = signed_value;
    output[static_cast<uint>(base + 1u)].inner[static_cast<uint>(0)] = as_type<int>(as_type<uint>(_e35) + as_type<uint>(5));
    flag = 1;
    int _e47 = flag;
    if (_e47 != 0) {
        uint _e50 = unsigned_value;
        int _e51 = flag;
        local = static_cast<uint>(1);
        uint _e62 = local;
        output[static_cast<uint>(base + 1u)].inner[_e62] = static_cast<int>(_e50 + static_cast<uint>(_e51));
    }
    stamp = lane + 1u;
    uint _e67 = stamp;
    stamp = _e67 * 4u;
    sequence = 20u;
    uint _e72 = sequence;
    uint _e73 = stamp;
    output[static_cast<uint>(base + 2u)].inner[static_cast<uint>(0)] = static_cast<int>(_e72 + _e73);
    uint _e83 = stamp;
    output[static_cast<uint>(base + 2u)].inner[static_cast<uint>(1)] = static_cast<int>(_e83);
}


struct portable_initializers_unsignedInput {
};
kernel void portable_initializers_unsigned(
  metal::uint3 blockIdx_1 [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx_1 [[thread_position_in_threadgroup]]
, device type_7& output_1 [[buffer(0)]]
, constant type_5& count_1 [[buffer(1)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(2)]]
) {
    int size_1 = {};
    uint direct_1 = {};
    int signed_value_1 = {};
    uint unsigned_value_1 = {};
    int flag_1 = {};
    uint local_1 = {};
    uint stamp_1 = {};
    uint sequence_1 = {};
    uint count_3 = count_1.value;
    uint lane_1 = (blockIdx_1.x * 4u) + threadIdx_1.x;
    if (lane_1 >= count_3) {
        return;
    }
    uint base_1 = 1u + (lane_1 * 4u);
    size_1 = 3;
    direct_1 = 7u;
    int _e19 = size_1;
    output_1[base_1].inner[static_cast<uint>(0)] = static_cast<uint>(_e19);
    uint _e26 = direct_1;
    output_1[base_1].inner[static_cast<uint>(1)] = _e26;
    signed_value_1 = -3;
    unsigned_value_1 = 11u;
    int _e35 = signed_value_1;
    output_1[static_cast<uint>(base_1 + 1u)].inner[static_cast<uint>(0)] = static_cast<uint>(as_type<int>(as_type<uint>(_e35) + as_type<uint>(5)));
    flag_1 = 1;
    int _e48 = flag_1;
    if (_e48 != 0) {
        uint _e51 = unsigned_value_1;
        int _e52 = flag_1;
        local_1 = static_cast<uint>(1);
        uint _e62 = local_1;
        output_1[static_cast<uint>(base_1 + 1u)].inner[_e62] = _e51 + static_cast<uint>(_e52);
    }
    stamp_1 = lane_1 + 1u;
    uint _e67 = stamp_1;
    stamp_1 = _e67 * 4u;
    sequence_1 = 20u;
    uint _e72 = sequence_1;
    uint _e73 = stamp_1;
    output_1[static_cast<uint>(base_1 + 2u)].inner[static_cast<uint>(0)] = _e72 + _e73;
    uint _e82 = stamp_1;
    output_1[static_cast<uint>(base_1 + 2u)].inner[static_cast<uint>(1)] = _e82;
}
