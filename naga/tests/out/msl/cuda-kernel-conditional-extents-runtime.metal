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

struct type_2 {
    int inner[3];
};
struct type_3 {
    type_2 inner[2];
};
struct type_4 {
    type_3 inner[4];
};
struct type_5 {
    int inner[2];
};
struct type_7 {
    float inner[3];
};
struct type_8 {
    type_7 inner[3];
};
struct type_9 {
    type_8 inner[2];
};
struct type_10 {
    float inner[2];
};
typedef type_4 type_11[1];
typedef type_5 type_12[1];
struct type_13 {
    uint value;
    char _pad1[12];
};
typedef type_9 type_15[1];
typedef type_10 type_16[1];
struct type_17 {
    uint inner[2];
};

struct conditional_extent_rows_int_0_Input {
};
kernel void conditional_extent_rows_int_0_(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_11 const& input_2 [[buffer(0)]]
, device type_12& output_2 [[buffer(1)]]
, constant type_13& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    type_17 input = {};
    type_17 output = {};
    uint cursor = {};
    type_17 row = {};
    uint bytes = {};
    uint slice_bytes = {};
    uint outer = {};
    uint inner = {};
    uint local = {};
    type_17 local_1 = {};
    uint local_2 = {};
    type_17 local_3 = {};
    uint local_4 = {};
    type_17 local_5 = {};
    uint local_6 = {};
    type_17 local_7 = {};
    uint local_8 = {};
    type_17 local_9 = {};
    uint local_10 = {};
    input = type_17 {};
    input.inner[0] = 2u;
    input.inner[1] = 0u;
    output = type_17 {};
    output.inner[0] = 3u;
    output.inner[1] = 0u;
    uint count_2 = count.value;
    uint lane = (blockIdx.x * 4u) + threadIdx.x;
    if (lane >= count_2) {
        return;
    }
    cursor = lane;
    type_17 _e25 = input;
    uint _e26 = cursor;
    cursor = _e26 + static_cast<uint>(1);
    row = _e25;
    uint _e32 = row.inner[1];
    row.inner[1] = _e32 + _e26;
    bytes = 96u;
    slice_bytes = 24u;
    outer = 4u;
    inner = 2u;
    uint base = 1u + (lane * 3u);
    type_17 _e48 = row;
    local = static_cast<uint>(0);
    uint _e52 = outer;
    uint _e56 = inner;
    local_1 = _e48;
    uint _e63 = local;
    uint _e65 = local_1.inner[1];
    local_1.inner[1] = _e65 + _e63;
    uint _e69 = local_1.inner[0];
    local_2 = static_cast<uint>(_e69);
    uint _e73 = local_1.inner[1];
    int _e80 = input_2[static_cast<uint>(_e73)].inner[static_cast<uint>(_e52 - 1u)].inner[static_cast<uint>(_e56 - 1u)].inner[static_cast<uint>(2)];
    type_17 _e82 = output;
    local_3 = _e82;
    uint _e87 = local_3.inner[1];
    local_3.inner[1] = _e87 + base;
    uint _e91 = local_3.inner[0];
    local_4 = static_cast<uint>(_e91);
    uint _e95 = local_3.inner[1];
    output_2[static_cast<uint>(_e95)].inner[static_cast<uint>(0)] = _e80;
    uint _e100 = cursor;
    type_17 _e102 = output;
    local_5 = _e102;
    uint _e107 = local_5.inner[1];
    local_5.inner[1] = _e107 + base;
    uint _e111 = local_5.inner[0];
    local_6 = static_cast<uint>(_e111);
    uint _e115 = local_5.inner[1];
    output_2[static_cast<uint>(_e115)].inner[static_cast<uint>(1)] = static_cast<int>(_e100);
    uint _e119 = bytes;
    type_17 _e121 = output;
    local_7 = _e121;
    uint _e129 = local_7.inner[1];
    local_7.inner[1] = _e129 + static_cast<uint>(base + 1u);
    uint _e133 = local_7.inner[0];
    local_8 = static_cast<uint>(_e133);
    uint _e137 = local_7.inner[1];
    output_2[static_cast<uint>(_e137)].inner[static_cast<uint>(0)] = static_cast<int>(_e119);
    uint _e141 = slice_bytes;
    type_17 _e143 = output;
    local_9 = _e143;
    uint _e151 = local_9.inner[1];
    local_9.inner[1] = _e151 + static_cast<uint>(base + 1u);
    uint _e155 = local_9.inner[0];
    local_10 = static_cast<uint>(_e155);
    uint _e159 = local_9.inner[1];
    output_2[static_cast<uint>(_e159)].inner[static_cast<uint>(1)] = static_cast<int>(_e141);
}


struct conditional_extent_rows_float_4_Input {
};
kernel void conditional_extent_rows_float_4_(
  metal::uint3 blockIdx_1 [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx_1 [[thread_position_in_threadgroup]]
, device type_15 const& input_3 [[buffer(0)]]
, device type_16& output_3 [[buffer(1)]]
, constant type_13& count_1 [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    type_17 input_1 = {};
    type_17 output_1 = {};
    uint cursor_1 = {};
    type_17 row_1 = {};
    uint bytes_1 = {};
    uint slice_bytes_1 = {};
    uint outer_1 = {};
    uint inner_1 = {};
    uint local_11 = {};
    type_17 local_12 = {};
    uint local_13 = {};
    type_17 local_14 = {};
    uint local_15 = {};
    type_17 local_16 = {};
    uint local_17 = {};
    type_17 local_18 = {};
    uint local_19 = {};
    type_17 local_20 = {};
    uint local_21 = {};
    input_1 = type_17 {};
    input_1.inner[0] = 2u;
    input_1.inner[1] = 0u;
    output_1 = type_17 {};
    output_1.inner[0] = 3u;
    output_1.inner[1] = 0u;
    uint count_3 = count_1.value;
    uint lane_1 = (blockIdx_1.x * 4u) + threadIdx_1.x;
    if (lane_1 >= count_3) {
        return;
    }
    cursor_1 = lane_1;
    type_17 _e25 = input_1;
    uint _e26 = cursor_1;
    cursor_1 = _e26 + static_cast<uint>(1);
    row_1 = _e25;
    uint _e32 = row_1.inner[1];
    row_1.inner[1] = _e32 + _e26;
    bytes_1 = 72u;
    slice_bytes_1 = 36u;
    outer_1 = 2u;
    inner_1 = 3u;
    uint base_1 = 1u + (lane_1 * 3u);
    type_17 _e48 = row_1;
    local_11 = static_cast<uint>(0);
    uint _e52 = outer_1;
    uint _e56 = inner_1;
    local_12 = _e48;
    uint _e63 = local_11;
    uint _e65 = local_12.inner[1];
    local_12.inner[1] = _e65 + _e63;
    uint _e69 = local_12.inner[0];
    local_13 = static_cast<uint>(_e69);
    uint _e73 = local_12.inner[1];
    float _e80 = input_3[static_cast<uint>(_e73)].inner[static_cast<uint>(_e52 - 1u)].inner[static_cast<uint>(_e56 - 1u)].inner[static_cast<uint>(2)];
    type_17 _e82 = output_1;
    local_14 = _e82;
    uint _e87 = local_14.inner[1];
    local_14.inner[1] = _e87 + base_1;
    uint _e91 = local_14.inner[0];
    local_15 = static_cast<uint>(_e91);
    uint _e95 = local_14.inner[1];
    output_3[static_cast<uint>(_e95)].inner[static_cast<uint>(0)] = _e80;
    uint _e100 = cursor_1;
    type_17 _e102 = output_1;
    local_16 = _e102;
    uint _e107 = local_16.inner[1];
    local_16.inner[1] = _e107 + base_1;
    uint _e111 = local_16.inner[0];
    local_17 = static_cast<uint>(_e111);
    uint _e115 = local_16.inner[1];
    output_3[static_cast<uint>(_e115)].inner[static_cast<uint>(1)] = static_cast<float>(_e100);
    uint _e119 = bytes_1;
    type_17 _e121 = output_1;
    local_18 = _e121;
    uint _e129 = local_18.inner[1];
    local_18.inner[1] = _e129 + static_cast<uint>(base_1 + 1u);
    uint _e133 = local_18.inner[0];
    local_19 = static_cast<uint>(_e133);
    uint _e137 = local_18.inner[1];
    output_3[static_cast<uint>(_e137)].inner[static_cast<uint>(0)] = static_cast<float>(_e119);
    uint _e141 = slice_bytes_1;
    type_17 _e143 = output_1;
    local_20 = _e143;
    uint _e151 = local_20.inner[1];
    local_20.inner[1] = _e151 + static_cast<uint>(base_1 + 1u);
    uint _e155 = local_20.inner[0];
    local_21 = static_cast<uint>(_e155);
    uint _e159 = local_20.inner[1];
    output_3[static_cast<uint>(_e159)].inner[static_cast<uint>(1)] = static_cast<float>(_e141);
}
