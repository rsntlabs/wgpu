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
    type_2 inner[1];
};
struct type_4 {
    type_3 inner[8];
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
    type_8 inner[5];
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

struct extent_expr_rows_int_3_2_Input {
};
kernel void extent_expr_rows_int_3_2_(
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
    uint local = {};
    uint local_1 = {};
    uint local_2 = {};
    type_17 local_3 = {};
    uint local_4 = {};
    type_17 local_5 = {};
    uint local_6 = {};
    type_17 local_7 = {};
    uint local_8 = {};
    type_17 local_9 = {};
    uint local_10 = {};
    type_17 local_11 = {};
    uint local_12 = {};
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
    uint base = 1u + (lane * 3u);
    bytes = 96u;
    slice_bytes = 12u;
    type_17 _e44 = row;
    local = static_cast<uint>(0);
    local_1 = static_cast<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(3) + as_type<uint>(1))) * as_type<uint>(2))) - as_type<uint>(1)));
    local_2 = static_cast<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(3) - as_type<uint>(2))) - as_type<uint>(1)));
    local_3 = _e44;
    uint _e67 = local;
    uint _e69 = local_3.inner[1];
    local_3.inner[1] = _e69 + _e67;
    uint _e73 = local_3.inner[0];
    local_4 = static_cast<uint>(_e73);
    uint _e77 = local_3.inner[1];
    uint _e81 = local_1;
    uint _e83 = local_2;
    int _e86 = input_2[static_cast<uint>(_e77)].inner[_e81].inner[_e83].inner[static_cast<uint>(2)];
    type_17 _e88 = output;
    local_5 = _e88;
    uint _e93 = local_5.inner[1];
    local_5.inner[1] = _e93 + base;
    uint _e97 = local_5.inner[0];
    local_6 = static_cast<uint>(_e97);
    uint _e101 = local_5.inner[1];
    output_2[static_cast<uint>(_e101)].inner[static_cast<uint>(0)] = _e86;
    uint _e106 = cursor;
    type_17 _e108 = output;
    local_7 = _e108;
    uint _e113 = local_7.inner[1];
    local_7.inner[1] = _e113 + base;
    uint _e117 = local_7.inner[0];
    local_8 = static_cast<uint>(_e117);
    uint _e121 = local_7.inner[1];
    output_2[static_cast<uint>(_e121)].inner[static_cast<uint>(1)] = static_cast<int>(_e106);
    uint _e125 = bytes;
    type_17 _e127 = output;
    local_9 = _e127;
    uint _e135 = local_9.inner[1];
    local_9.inner[1] = _e135 + static_cast<uint>(base + 1u);
    uint _e139 = local_9.inner[0];
    local_10 = static_cast<uint>(_e139);
    uint _e143 = local_9.inner[1];
    output_2[static_cast<uint>(_e143)].inner[static_cast<uint>(0)] = static_cast<int>(_e125);
    uint _e147 = slice_bytes;
    type_17 _e149 = output;
    local_11 = _e149;
    uint _e157 = local_11.inner[1];
    local_11.inner[1] = _e157 + static_cast<uint>(base + 1u);
    uint _e161 = local_11.inner[0];
    local_12 = static_cast<uint>(_e161);
    uint _e165 = local_11.inner[1];
    output_2[static_cast<uint>(_e165)].inner[static_cast<uint>(1)] = static_cast<int>(_e147);
}


struct extent_expr_rows_float_4_1_Input {
};
kernel void extent_expr_rows_float_4_1_(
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
    uint local_13 = {};
    uint local_14 = {};
    uint local_15 = {};
    type_17 local_16 = {};
    uint local_17 = {};
    type_17 local_18 = {};
    uint local_19 = {};
    type_17 local_20 = {};
    uint local_21 = {};
    type_17 local_22 = {};
    uint local_23 = {};
    type_17 local_24 = {};
    uint local_25 = {};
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
    uint base_1 = 1u + (lane_1 * 3u);
    bytes_1 = 180u;
    slice_bytes_1 = 36u;
    type_17 _e44 = row_1;
    local_13 = static_cast<uint>(0);
    local_14 = static_cast<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(4) + as_type<uint>(1))) * as_type<uint>(1))) - as_type<uint>(1)));
    local_15 = static_cast<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(4) - as_type<uint>(1))) - as_type<uint>(1)));
    local_16 = _e44;
    uint _e67 = local_13;
    uint _e69 = local_16.inner[1];
    local_16.inner[1] = _e69 + _e67;
    uint _e73 = local_16.inner[0];
    local_17 = static_cast<uint>(_e73);
    uint _e77 = local_16.inner[1];
    uint _e81 = local_14;
    uint _e83 = local_15;
    float _e86 = input_3[static_cast<uint>(_e77)].inner[_e81].inner[_e83].inner[static_cast<uint>(2)];
    type_17 _e88 = output_1;
    local_18 = _e88;
    uint _e93 = local_18.inner[1];
    local_18.inner[1] = _e93 + base_1;
    uint _e97 = local_18.inner[0];
    local_19 = static_cast<uint>(_e97);
    uint _e101 = local_18.inner[1];
    output_3[static_cast<uint>(_e101)].inner[static_cast<uint>(0)] = _e86;
    uint _e106 = cursor_1;
    type_17 _e108 = output_1;
    local_20 = _e108;
    uint _e113 = local_20.inner[1];
    local_20.inner[1] = _e113 + base_1;
    uint _e117 = local_20.inner[0];
    local_21 = static_cast<uint>(_e117);
    uint _e121 = local_20.inner[1];
    output_3[static_cast<uint>(_e121)].inner[static_cast<uint>(1)] = static_cast<float>(_e106);
    uint _e125 = bytes_1;
    type_17 _e127 = output_1;
    local_22 = _e127;
    uint _e135 = local_22.inner[1];
    local_22.inner[1] = _e135 + static_cast<uint>(base_1 + 1u);
    uint _e139 = local_22.inner[0];
    local_23 = static_cast<uint>(_e139);
    uint _e143 = local_22.inner[1];
    output_3[static_cast<uint>(_e143)].inner[static_cast<uint>(0)] = static_cast<float>(_e125);
    uint _e147 = slice_bytes_1;
    type_17 _e149 = output_1;
    local_24 = _e149;
    uint _e157 = local_24.inner[1];
    local_24.inner[1] = _e157 + static_cast<uint>(base_1 + 1u);
    uint _e161 = local_24.inner[0];
    local_25 = static_cast<uint>(_e161);
    uint _e165 = local_24.inner[1];
    output_3[static_cast<uint>(_e165)].inner[static_cast<uint>(1)] = static_cast<float>(_e147);
}
