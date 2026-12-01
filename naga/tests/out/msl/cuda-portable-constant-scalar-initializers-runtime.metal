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
    uint local = {};
    int flag = {};
    uint local_1 = {};
    uint local_2 = {};
    uint stamp = {};
    uint sequence = {};
    uint local_3 = {};
    uint local_4 = {};
    uint local_5 = {};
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
    local = static_cast<uint>(base + 1u);
    uint _e44 = local;
    output[_e44].inner[static_cast<uint>(0)] = as_type<int>(as_type<uint>(_e35) + as_type<uint>(5));
    flag = 1;
    int _e49 = flag;
    if (_e49 != 0) {
        uint _e52 = unsigned_value;
        int _e53 = flag;
        local_1 = static_cast<uint>(base + 1u);
        local_2 = static_cast<uint>(1);
        uint _e64 = local_1;
        local_5 = _e64;
        uint _e66 = local_5;
        uint _e68 = local_2;
        output[_e66].inner[_e68] = static_cast<int>(_e52 + static_cast<uint>(_e53));
    }
    stamp = lane + 1u;
    uint _e73 = stamp;
    stamp = _e73 * 4u;
    sequence = 20u;
    uint _e78 = sequence;
    uint _e79 = stamp;
    local_3 = static_cast<uint>(base + 2u);
    uint _e88 = local_3;
    output[_e88].inner[static_cast<uint>(0)] = static_cast<int>(_e78 + _e79);
    uint _e91 = stamp;
    local_4 = static_cast<uint>(base + 2u);
    uint _e99 = local_4;
    output[_e99].inner[static_cast<uint>(1)] = static_cast<int>(_e91);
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
    uint local_6 = {};
    int flag_1 = {};
    uint local_7 = {};
    uint local_8 = {};
    uint stamp_1 = {};
    uint sequence_1 = {};
    uint local_9 = {};
    uint local_10 = {};
    uint local_11 = {};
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
    local_6 = static_cast<uint>(base_1 + 1u);
    uint _e45 = local_6;
    output_1[_e45].inner[static_cast<uint>(0)] = static_cast<uint>(as_type<int>(as_type<uint>(_e35) + as_type<uint>(5)));
    flag_1 = 1;
    int _e50 = flag_1;
    if (_e50 != 0) {
        uint _e53 = unsigned_value_1;
        int _e54 = flag_1;
        local_7 = static_cast<uint>(base_1 + 1u);
        local_8 = static_cast<uint>(1);
        uint _e64 = local_7;
        local_11 = _e64;
        uint _e66 = local_11;
        uint _e68 = local_8;
        output_1[_e66].inner[_e68] = _e53 + static_cast<uint>(_e54);
    }
    stamp_1 = lane_1 + 1u;
    uint _e73 = stamp_1;
    stamp_1 = _e73 * 4u;
    sequence_1 = 20u;
    uint _e78 = sequence_1;
    uint _e79 = stamp_1;
    local_9 = static_cast<uint>(base_1 + 2u);
    uint _e87 = local_9;
    output_1[_e87].inner[static_cast<uint>(0)] = _e78 + _e79;
    uint _e90 = stamp_1;
    local_10 = static_cast<uint>(base_1 + 2u);
    uint _e97 = local_10;
    output_1[_e97].inner[static_cast<uint>(1)] = _e90;
}
