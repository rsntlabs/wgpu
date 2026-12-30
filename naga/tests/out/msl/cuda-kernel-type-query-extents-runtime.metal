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
    int inner[2];
};
struct type_4 {
    int inner[3];
};
struct type_5 {
    type_4 inner[1];
};
struct type_6 {
    type_5 inner[1];
};
struct type_7 {
    metal::float2 inner[3];
};
struct type_8 {
    type_7 inner[2];
};
struct type_9 {
    type_8 inner[2];
};
typedef type_6 type_10[1];
typedef type_2 type_11[1];
struct type_12 {
    uint value;
    char _pad1[12];
};
typedef type_9 type_14[1];
struct type_15 {
    uint inner[2];
};

int sample_value(
    int value
) {
    return value;
}

int naga_f2i32(float value) {
    return static_cast<int>(metal::clamp(value, -2147483600.0, 2147483500.0));
}

int sample_value_1(
    metal::float2 value_1
) {
    metal::float2 value_2 = {};
    value_2 = value_1;
    float _e4 = value_2.x;
    float _e5 = value_2.y;
    return naga_f2i32(_e4 + _e5);
}

struct query_extent_rows_intInput {
};
kernel void query_extent_rows_int(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_10 const& input_2 [[buffer(0)]]
, device type_11& output_2 [[buffer(1)]]
, constant type_12& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    type_15 input = {};
    type_15 output = {};
    uint cursor = {};
    type_15 row = {};
    uint bytes = {};
    uint slice_bytes = {};
    uint outer = {};
    uint inner = {};
    uint local = {};
    type_15 local_1 = {};
    uint local_2 = {};
    type_15 local_3 = {};
    uint local_4 = {};
    type_15 local_5 = {};
    uint local_6 = {};
    type_15 local_7 = {};
    uint local_8 = {};
    type_15 local_9 = {};
    uint local_10 = {};
    input = type_15 {};
    input.inner[0] = 2u;
    input.inner[1] = 0u;
    output = type_15 {};
    output.inner[0] = 3u;
    output.inner[1] = 0u;
    uint count_2 = count.value;
    uint lane = (blockIdx.x * 4u) + threadIdx.x;
    if (lane >= count_2) {
        return;
    }
    cursor = lane;
    type_15 _e25 = input;
    uint _e26 = cursor;
    cursor = _e26 + static_cast<uint>(1);
    row = _e25;
    uint _e32 = row.inner[1];
    row.inner[1] = _e32 + _e26;
    bytes = 12u;
    slice_bytes = 12u;
    outer = 1u;
    inner = 1u;
    uint base = 1u + (lane * 3u);
    type_15 _e48 = row;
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
    int _e81 = sample_value(_e80);
    type_15 _e83 = output;
    local_3 = _e83;
    uint _e88 = local_3.inner[1];
    local_3.inner[1] = _e88 + base;
    uint _e92 = local_3.inner[0];
    local_4 = static_cast<uint>(_e92);
    uint _e96 = local_3.inner[1];
    output_2[static_cast<uint>(_e96)].inner[static_cast<uint>(0)] = _e81;
    uint _e101 = cursor;
    type_15 _e103 = output;
    local_5 = _e103;
    uint _e108 = local_5.inner[1];
    local_5.inner[1] = _e108 + base;
    uint _e112 = local_5.inner[0];
    local_6 = static_cast<uint>(_e112);
    uint _e116 = local_5.inner[1];
    output_2[static_cast<uint>(_e116)].inner[static_cast<uint>(1)] = static_cast<int>(_e101);
    uint _e120 = bytes;
    type_15 _e122 = output;
    local_7 = _e122;
    uint _e130 = local_7.inner[1];
    local_7.inner[1] = _e130 + static_cast<uint>(base + 1u);
    uint _e134 = local_7.inner[0];
    local_8 = static_cast<uint>(_e134);
    uint _e138 = local_7.inner[1];
    output_2[static_cast<uint>(_e138)].inner[static_cast<uint>(0)] = static_cast<int>(_e120);
    uint _e142 = slice_bytes;
    type_15 _e144 = output;
    local_9 = _e144;
    uint _e152 = local_9.inner[1];
    local_9.inner[1] = _e152 + static_cast<uint>(base + 1u);
    uint _e156 = local_9.inner[0];
    local_10 = static_cast<uint>(_e156);
    uint _e160 = local_9.inner[1];
    output_2[static_cast<uint>(_e160)].inner[static_cast<uint>(1)] = static_cast<int>(_e142);
}


struct query_extent_rows_float2_Input {
};
kernel void query_extent_rows_float2_(
  metal::uint3 blockIdx_1 [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx_1 [[thread_position_in_threadgroup]]
, device type_14 const& input_3 [[buffer(0)]]
, device type_11& output_3 [[buffer(1)]]
, constant type_12& count_1 [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    type_15 input_1 = {};
    type_15 output_1 = {};
    uint cursor_1 = {};
    type_15 row_1 = {};
    uint bytes_1 = {};
    uint slice_bytes_1 = {};
    uint outer_1 = {};
    uint inner_1 = {};
    uint local_11 = {};
    type_15 local_12 = {};
    uint local_13 = {};
    type_15 local_14 = {};
    uint local_15 = {};
    type_15 local_16 = {};
    uint local_17 = {};
    type_15 local_18 = {};
    uint local_19 = {};
    type_15 local_20 = {};
    uint local_21 = {};
    input_1 = type_15 {};
    input_1.inner[0] = 2u;
    input_1.inner[1] = 0u;
    output_1 = type_15 {};
    output_1.inner[0] = 3u;
    output_1.inner[1] = 0u;
    uint count_3 = count_1.value;
    uint lane_1 = (blockIdx_1.x * 4u) + threadIdx_1.x;
    if (lane_1 >= count_3) {
        return;
    }
    cursor_1 = lane_1;
    type_15 _e25 = input_1;
    uint _e26 = cursor_1;
    cursor_1 = _e26 + static_cast<uint>(1);
    row_1 = _e25;
    uint _e32 = row_1.inner[1];
    row_1.inner[1] = _e32 + _e26;
    bytes_1 = 96u;
    slice_bytes_1 = 48u;
    outer_1 = 2u;
    inner_1 = 2u;
    uint base_1 = 1u + (lane_1 * 3u);
    type_15 _e48 = row_1;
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
    metal::float2 _e80 = input_3[static_cast<uint>(_e73)].inner[static_cast<uint>(_e52 - 1u)].inner[static_cast<uint>(_e56 - 1u)].inner[static_cast<uint>(2)];
    int _e81 = sample_value_1(_e80);
    type_15 _e83 = output_1;
    local_14 = _e83;
    uint _e88 = local_14.inner[1];
    local_14.inner[1] = _e88 + base_1;
    uint _e92 = local_14.inner[0];
    local_15 = static_cast<uint>(_e92);
    uint _e96 = local_14.inner[1];
    output_3[static_cast<uint>(_e96)].inner[static_cast<uint>(0)] = _e81;
    uint _e101 = cursor_1;
    type_15 _e103 = output_1;
    local_16 = _e103;
    uint _e108 = local_16.inner[1];
    local_16.inner[1] = _e108 + base_1;
    uint _e112 = local_16.inner[0];
    local_17 = static_cast<uint>(_e112);
    uint _e116 = local_16.inner[1];
    output_3[static_cast<uint>(_e116)].inner[static_cast<uint>(1)] = static_cast<int>(_e101);
    uint _e120 = bytes_1;
    type_15 _e122 = output_1;
    local_18 = _e122;
    uint _e130 = local_18.inner[1];
    local_18.inner[1] = _e130 + static_cast<uint>(base_1 + 1u);
    uint _e134 = local_18.inner[0];
    local_19 = static_cast<uint>(_e134);
    uint _e138 = local_18.inner[1];
    output_3[static_cast<uint>(_e138)].inner[static_cast<uint>(0)] = static_cast<int>(_e120);
    uint _e142 = slice_bytes_1;
    type_15 _e144 = output_1;
    local_20 = _e144;
    uint _e152 = local_20.inner[1];
    local_20.inner[1] = _e152 + static_cast<uint>(base_1 + 1u);
    uint _e156 = local_20.inner[0];
    local_21 = static_cast<uint>(_e156);
    uint _e160 = local_20.inner[1];
    output_3[static_cast<uint>(_e160)].inner[static_cast<uint>(1)] = static_cast<int>(_e142);
}
