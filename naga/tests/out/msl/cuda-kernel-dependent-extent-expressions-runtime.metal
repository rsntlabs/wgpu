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
    type_17 local = {};
    type_17 row = {};
    uint bytes = {};
    uint slice_bytes = {};
    type_17 local_1 = {};
    type_17 local_2 = {};
    uint local_3 = {};
    uint local_4 = {};
    uint local_5 = {};
    type_17 local_6 = {};
    type_17 local_7 = {};
    uint local_8 = {};
    type_17 local_9 = {};
    uint local_10 = {};
    type_17 local_11 = {};
    uint local_12 = {};
    uint local_13 = {};
    type_17 local_14 = {};
    uint local_15 = {};
    uint local_16 = {};
    type_17 local_17 = {};
    uint local_18 = {};
    uint local_19 = {};
    type_17 local_20 = {};
    uint local_21 = {};
    uint local_22 = {};
    type_17 local_23 = {};
    uint local_24 = {};
    uint local_25 = {};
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
    local = _e25;
    uint _e27 = cursor;
    cursor = _e27 + static_cast<uint>(1);
    type_17 _e31 = local;
    row = _e31;
    uint _e34 = row.inner[1];
    row.inner[1] = _e34 + _e27;
    uint base = 1u + (lane * 3u);
    bytes = 96u;
    slice_bytes = 12u;
    type_17 _e46 = row;
    local_2 = _e46;
    local_3 = static_cast<uint>(0);
    local_4 = static_cast<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(3) + as_type<uint>(1))) * as_type<uint>(2))) - as_type<uint>(1)));
    local_5 = static_cast<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(3) - as_type<uint>(2))) - as_type<uint>(1)));
    type_17 _e69 = local_2;
    local_11 = _e69;
    uint _e71 = local_3;
    uint _e73 = local_11.inner[1];
    local_11.inner[1] = _e73 + _e71;
    uint _e77 = local_11.inner[0];
    local_12 = static_cast<uint>(_e77);
    uint _e81 = local_11.inner[1];
    local_13 = static_cast<uint>(_e81);
    uint _e84 = local_13;
    uint _e87 = local_4;
    uint _e89 = local_5;
    int _e92 = input_2[_e84].inner[_e87].inner[_e89].inner[static_cast<uint>(2)];
    type_17 _e94 = output;
    local_1 = _e94;
    type_17 _e98 = local_1;
    local_14 = _e98;
    uint _e101 = local_14.inner[1];
    local_14.inner[1] = _e101 + base;
    uint _e105 = local_14.inner[0];
    local_15 = static_cast<uint>(_e105);
    uint _e109 = local_14.inner[1];
    local_16 = static_cast<uint>(_e109);
    uint _e112 = local_16;
    output_2[_e112].inner[static_cast<uint>(0)] = _e92;
    uint _e116 = cursor;
    type_17 _e118 = output;
    local_6 = _e118;
    type_17 _e122 = local_6;
    local_17 = _e122;
    uint _e125 = local_17.inner[1];
    local_17.inner[1] = _e125 + base;
    uint _e129 = local_17.inner[0];
    local_18 = static_cast<uint>(_e129);
    uint _e133 = local_17.inner[1];
    local_19 = static_cast<uint>(_e133);
    uint _e136 = local_19;
    output_2[_e136].inner[static_cast<uint>(1)] = static_cast<int>(_e116);
    uint _e139 = bytes;
    type_17 _e141 = output;
    local_7 = _e141;
    local_8 = static_cast<uint>(base + 1u);
    type_17 _e149 = local_7;
    local_20 = _e149;
    uint _e151 = local_8;
    uint _e153 = local_20.inner[1];
    local_20.inner[1] = _e153 + _e151;
    uint _e157 = local_20.inner[0];
    local_21 = static_cast<uint>(_e157);
    uint _e161 = local_20.inner[1];
    local_22 = static_cast<uint>(_e161);
    uint _e164 = local_22;
    output_2[_e164].inner[static_cast<uint>(0)] = static_cast<int>(_e139);
    uint _e167 = slice_bytes;
    type_17 _e169 = output;
    local_9 = _e169;
    local_10 = static_cast<uint>(base + 1u);
    type_17 _e177 = local_9;
    local_23 = _e177;
    uint _e179 = local_10;
    uint _e181 = local_23.inner[1];
    local_23.inner[1] = _e181 + _e179;
    uint _e185 = local_23.inner[0];
    local_24 = static_cast<uint>(_e185);
    uint _e189 = local_23.inner[1];
    local_25 = static_cast<uint>(_e189);
    uint _e192 = local_25;
    output_2[_e192].inner[static_cast<uint>(1)] = static_cast<int>(_e167);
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
    type_17 local_26 = {};
    type_17 row_1 = {};
    uint bytes_1 = {};
    uint slice_bytes_1 = {};
    type_17 local_27 = {};
    type_17 local_28 = {};
    uint local_29 = {};
    uint local_30 = {};
    uint local_31 = {};
    type_17 local_32 = {};
    type_17 local_33 = {};
    uint local_34 = {};
    type_17 local_35 = {};
    uint local_36 = {};
    type_17 local_37 = {};
    uint local_38 = {};
    uint local_39 = {};
    type_17 local_40 = {};
    uint local_41 = {};
    uint local_42 = {};
    type_17 local_43 = {};
    uint local_44 = {};
    uint local_45 = {};
    type_17 local_46 = {};
    uint local_47 = {};
    uint local_48 = {};
    type_17 local_49 = {};
    uint local_50 = {};
    uint local_51 = {};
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
    local_26 = _e25;
    uint _e27 = cursor_1;
    cursor_1 = _e27 + static_cast<uint>(1);
    type_17 _e31 = local_26;
    row_1 = _e31;
    uint _e34 = row_1.inner[1];
    row_1.inner[1] = _e34 + _e27;
    uint base_1 = 1u + (lane_1 * 3u);
    bytes_1 = 180u;
    slice_bytes_1 = 36u;
    type_17 _e46 = row_1;
    local_28 = _e46;
    local_29 = static_cast<uint>(0);
    local_30 = static_cast<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(4) + as_type<uint>(1))) * as_type<uint>(1))) - as_type<uint>(1)));
    local_31 = static_cast<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(4) - as_type<uint>(1))) - as_type<uint>(1)));
    type_17 _e69 = local_28;
    local_37 = _e69;
    uint _e71 = local_29;
    uint _e73 = local_37.inner[1];
    local_37.inner[1] = _e73 + _e71;
    uint _e77 = local_37.inner[0];
    local_38 = static_cast<uint>(_e77);
    uint _e81 = local_37.inner[1];
    local_39 = static_cast<uint>(_e81);
    uint _e84 = local_39;
    uint _e87 = local_30;
    uint _e89 = local_31;
    float _e92 = input_3[_e84].inner[_e87].inner[_e89].inner[static_cast<uint>(2)];
    type_17 _e94 = output_1;
    local_27 = _e94;
    type_17 _e98 = local_27;
    local_40 = _e98;
    uint _e101 = local_40.inner[1];
    local_40.inner[1] = _e101 + base_1;
    uint _e105 = local_40.inner[0];
    local_41 = static_cast<uint>(_e105);
    uint _e109 = local_40.inner[1];
    local_42 = static_cast<uint>(_e109);
    uint _e112 = local_42;
    output_3[_e112].inner[static_cast<uint>(0)] = _e92;
    uint _e116 = cursor_1;
    type_17 _e118 = output_1;
    local_32 = _e118;
    type_17 _e122 = local_32;
    local_43 = _e122;
    uint _e125 = local_43.inner[1];
    local_43.inner[1] = _e125 + base_1;
    uint _e129 = local_43.inner[0];
    local_44 = static_cast<uint>(_e129);
    uint _e133 = local_43.inner[1];
    local_45 = static_cast<uint>(_e133);
    uint _e136 = local_45;
    output_3[_e136].inner[static_cast<uint>(1)] = static_cast<float>(_e116);
    uint _e139 = bytes_1;
    type_17 _e141 = output_1;
    local_33 = _e141;
    local_34 = static_cast<uint>(base_1 + 1u);
    type_17 _e149 = local_33;
    local_46 = _e149;
    uint _e151 = local_34;
    uint _e153 = local_46.inner[1];
    local_46.inner[1] = _e153 + _e151;
    uint _e157 = local_46.inner[0];
    local_47 = static_cast<uint>(_e157);
    uint _e161 = local_46.inner[1];
    local_48 = static_cast<uint>(_e161);
    uint _e164 = local_48;
    output_3[_e164].inner[static_cast<uint>(0)] = static_cast<float>(_e139);
    uint _e167 = slice_bytes_1;
    type_17 _e169 = output_1;
    local_35 = _e169;
    local_36 = static_cast<uint>(base_1 + 1u);
    type_17 _e177 = local_35;
    local_49 = _e177;
    uint _e179 = local_36;
    uint _e181 = local_49.inner[1];
    local_49.inner[1] = _e181 + _e179;
    uint _e185 = local_49.inner[0];
    local_50 = static_cast<uint>(_e185);
    uint _e189 = local_49.inner[1];
    local_51 = static_cast<uint>(_e189);
    uint _e192 = local_51;
    output_3[_e192].inner[static_cast<uint>(1)] = static_cast<float>(_e167);
}
