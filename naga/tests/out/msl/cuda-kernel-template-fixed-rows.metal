// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
    uint size3;
    uint size4;
};

struct type_1 {
    int inner[3];
};
struct type_2 {
    int inner[2];
};
typedef type_1 type_4[1];
typedef type_2 type_5[1];
struct type_6 {
    uint value;
    char _pad1[12];
};

struct tile_rows_7_Input {
};
kernel void tile_rows_7_(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_4 const& input [[buffer(0)]]
, device type_5& output [[buffer(1)]]
, constant type_6& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    uint count_2 = count.value;
    uint lane = (blockIdx.x * 4u) + threadIdx.x;
    if (lane >= count_2) {
        return;
    }
    uint row = 1u + (lane * 2u);
    int _e20 = input[lane].inner[static_cast<uint>(2)];
    output[row].inner[static_cast<uint>(0)] = as_type<int>(as_type<uint>(_e20) + as_type<uint>(7));
    int _e32 = input[lane].inner[static_cast<uint>(0)];
    output[row].inner[static_cast<uint>(1)] = _e32;
}


struct tile_rows_11_Input {
};
kernel void tile_rows_11_(
  metal::uint3 blockIdx_1 [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx_1 [[thread_position_in_threadgroup]]
, device type_4 const& input_1 [[buffer(0)]]
, device type_5& output_1 [[buffer(1)]]
, constant type_6& count_1 [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    uint count_3 = count_1.value;
    uint lane_1 = (blockIdx_1.x * 4u) + threadIdx_1.x;
    if (lane_1 >= count_3) {
        return;
    }
    uint row_1 = 1u + (lane_1 * 2u);
    int _e20 = input_1[lane_1].inner[static_cast<uint>(2)];
    output_1[row_1].inner[static_cast<uint>(0)] = as_type<int>(as_type<uint>(_e20) + as_type<uint>(11));
    int _e32 = input_1[lane_1].inner[static_cast<uint>(0)];
    output_1[row_1].inner[static_cast<uint>(1)] = _e32;
}
