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
    type_3 inner[3];
};
struct type_5 {
    type_4 inner[2];
};
struct type_6 {
    type_5 inner[2];
};
struct type_7 {
    int inner[2];
};
struct type_9 {
    float inner[3];
};
struct type_10 {
    type_9 inner[3];
};
struct type_11 {
    type_10 inner[2];
};
struct type_12 {
    type_11 inner[3];
};
struct type_13 {
    type_12 inner[2];
};
struct type_14 {
    float inner[2];
};
typedef type_6 type_15[1];
typedef type_7 type_16[1];
struct type_17 {
    uint value;
    char _pad1[12];
};
typedef type_13 type_19[1];
typedef type_14 type_20[1];
struct type_21 {
    uint inner[2];
};

struct multi_axis_rows_int_2_3_Input {
};
kernel void multi_axis_rows_int_2_3_(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_15 const& input_2 [[buffer(0)]]
, device type_16& output_2 [[buffer(1)]]
, constant type_17& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    type_21 input = {};
    type_21 output = {};
    uint cursor = {};
    type_21 local = {};
    uint bytes = {};
    type_21 local_1 = {};
    type_21 local_2 = {};
    type_21 local_3 = {};
    uint local_4 = {};
    type_21 local_5 = {};
    int local_6 = {};
    type_21 local_7 = {};
    uint local_8 = {};
    type_21 rows = {};
    type_21 local_9 = {};
    uint local_10 = {};
    uint local_11 = {};
    uint local_12 = {};
    uint local_13 = {};
    uint local_14 = {};
    uint local_15 = {};
    int local_16 = {};
    type_21 rows_1 = {};
    type_21 local_17 = {};
    uint local_18 = {};
    uint local_19 = {};
    type_21 local_20 = {};
    uint local_21 = {};
    uint local_22 = {};
    type_21 local_23 = {};
    uint local_24 = {};
    uint local_25 = {};
    type_21 local_26 = {};
    uint local_27 = {};
    uint local_28 = {};
    type_21 local_29 = {};
    uint local_30 = {};
    uint local_31 = {};
    input = type_21 {};
    input.inner[0] = 2u;
    input.inner[1] = 0u;
    output = type_21 {};
    output.inner[0] = 3u;
    output.inner[1] = 0u;
    uint count_2 = count.value;
    uint lane = (blockIdx.x * 4u) + threadIdx.x;
    if (lane >= count_2) {
        return;
    }
    cursor = lane;
    type_21 _e25 = input;
    local = _e25;
    uint _e27 = cursor;
    cursor = _e27 + static_cast<uint>(1);
    local_10 = uint {};
    local_11 = uint {};
    local_12 = uint {};
    local_13 = uint {};
    local_14 = uint {};
    local_15 = uint {};
    local_16 = int {};
    type_21 _e45 = local;
    rows = _e45;
    uint _e48 = rows.inner[1];
    rows.inner[1] = _e48 + _e27;
    type_21 _e52 = rows;
    local_9 = _e52;
    local_10 = static_cast<uint>(0);
    local_11 = static_cast<uint>(1);
    local_12 = static_cast<uint>(as_type<int>(as_type<uint>(2) - as_type<uint>(1)));
    local_13 = static_cast<uint>(as_type<int>(as_type<uint>(3) - as_type<uint>(1)));
    local_14 = static_cast<uint>(as_type<int>(as_type<uint>(2) - as_type<uint>(1)));
    local_15 = static_cast<uint>(2);
    type_21 _e78 = local_9;
    local_17 = _e78;
    uint _e80 = local_10;
    uint _e82 = local_17.inner[1];
    local_17.inner[1] = _e82 + _e80;
    uint _e86 = local_17.inner[0];
    local_18 = static_cast<uint>(_e86);
    uint _e90 = local_17.inner[1];
    local_19 = static_cast<uint>(_e90);
    uint _e93 = local_19;
    uint _e96 = local_11;
    uint _e98 = local_12;
    uint _e100 = local_13;
    uint _e102 = local_14;
    uint _e104 = local_15;
    int _e106 = input_2[_e93].inner[_e96].inner[_e98].inner[_e100].inner[_e102].inner[_e104];
    local_16 = _e106;
    int sample = local_16;
    uint base = 1u + (lane * 3u);
    bytes = 288u;
    type_21 _e116 = output;
    local_1 = _e116;
    type_21 _e120 = local_1;
    local_20 = _e120;
    uint _e123 = local_20.inner[1];
    local_20.inner[1] = _e123 + base;
    uint _e127 = local_20.inner[0];
    local_21 = static_cast<uint>(_e127);
    uint _e131 = local_20.inner[1];
    local_22 = static_cast<uint>(_e131);
    uint _e134 = local_22;
    output_2[_e134].inner[static_cast<uint>(0)] = sample;
    uint _e138 = cursor;
    type_21 _e140 = output;
    local_2 = _e140;
    type_21 _e144 = local_2;
    local_23 = _e144;
    uint _e147 = local_23.inner[1];
    local_23.inner[1] = _e147 + base;
    uint _e151 = local_23.inner[0];
    local_24 = static_cast<uint>(_e151);
    uint _e155 = local_23.inner[1];
    local_25 = static_cast<uint>(_e155);
    uint _e158 = local_25;
    output_2[_e158].inner[static_cast<uint>(1)] = static_cast<int>(_e138);
    type_21 _e161 = input;
    local_5 = _e161;
    type_21 _e163 = local_5;
    rows_1 = _e163;
    local_6 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(10) * as_type<uint>(2))) + as_type<uint>(3));
    int _e171 = local_6;
    type_21 _e172 = output;
    local_3 = _e172;
    local_4 = static_cast<uint>(base + 1u);
    type_21 _e180 = local_3;
    local_26 = _e180;
    uint _e182 = local_4;
    uint _e184 = local_26.inner[1];
    local_26.inner[1] = _e184 + _e182;
    uint _e188 = local_26.inner[0];
    local_27 = static_cast<uint>(_e188);
    uint _e192 = local_26.inner[1];
    local_28 = static_cast<uint>(_e192);
    uint _e195 = local_28;
    output_2[_e195].inner[static_cast<uint>(0)] = _e171;
    uint _e198 = bytes;
    type_21 _e200 = output;
    local_7 = _e200;
    local_8 = static_cast<uint>(base + 1u);
    type_21 _e208 = local_7;
    local_29 = _e208;
    uint _e210 = local_8;
    uint _e212 = local_29.inner[1];
    local_29.inner[1] = _e212 + _e210;
    uint _e216 = local_29.inner[0];
    local_30 = static_cast<uint>(_e216);
    uint _e220 = local_29.inner[1];
    local_31 = static_cast<uint>(_e220);
    uint _e223 = local_31;
    output_2[_e223].inner[static_cast<uint>(1)] = static_cast<int>(_e198);
}


struct multi_axis_rows_float_3_2_Input {
};
kernel void multi_axis_rows_float_3_2_(
  metal::uint3 blockIdx_1 [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx_1 [[thread_position_in_threadgroup]]
, device type_19 const& input_3 [[buffer(0)]]
, device type_20& output_3 [[buffer(1)]]
, constant type_17& count_1 [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    type_21 input_1 = {};
    type_21 output_1 = {};
    uint cursor_1 = {};
    type_21 local_32 = {};
    uint bytes_1 = {};
    type_21 local_33 = {};
    type_21 local_34 = {};
    type_21 local_35 = {};
    uint local_36 = {};
    type_21 local_37 = {};
    int local_38 = {};
    type_21 local_39 = {};
    uint local_40 = {};
    type_21 rows_2 = {};
    type_21 local_41 = {};
    uint local_42 = {};
    uint local_43 = {};
    uint local_44 = {};
    uint local_45 = {};
    uint local_46 = {};
    uint local_47 = {};
    float local_48 = {};
    type_21 rows_3 = {};
    type_21 local_49 = {};
    uint local_50 = {};
    uint local_51 = {};
    type_21 local_52 = {};
    uint local_53 = {};
    uint local_54 = {};
    type_21 local_55 = {};
    uint local_56 = {};
    uint local_57 = {};
    type_21 local_58 = {};
    uint local_59 = {};
    uint local_60 = {};
    type_21 local_61 = {};
    uint local_62 = {};
    uint local_63 = {};
    input_1 = type_21 {};
    input_1.inner[0] = 2u;
    input_1.inner[1] = 0u;
    output_1 = type_21 {};
    output_1.inner[0] = 3u;
    output_1.inner[1] = 0u;
    uint count_3 = count_1.value;
    uint lane_1 = (blockIdx_1.x * 4u) + threadIdx_1.x;
    if (lane_1 >= count_3) {
        return;
    }
    cursor_1 = lane_1;
    type_21 _e25 = input_1;
    local_32 = _e25;
    uint _e27 = cursor_1;
    cursor_1 = _e27 + static_cast<uint>(1);
    local_42 = uint {};
    local_43 = uint {};
    local_44 = uint {};
    local_45 = uint {};
    local_46 = uint {};
    local_47 = uint {};
    local_48 = float {};
    type_21 _e45 = local_32;
    rows_2 = _e45;
    uint _e48 = rows_2.inner[1];
    rows_2.inner[1] = _e48 + _e27;
    type_21 _e52 = rows_2;
    local_41 = _e52;
    local_42 = static_cast<uint>(0);
    local_43 = static_cast<uint>(1);
    local_44 = static_cast<uint>(as_type<int>(as_type<uint>(3) - as_type<uint>(1)));
    local_45 = static_cast<uint>(as_type<int>(as_type<uint>(2) - as_type<uint>(1)));
    local_46 = static_cast<uint>(as_type<int>(as_type<uint>(3) - as_type<uint>(1)));
    local_47 = static_cast<uint>(2);
    type_21 _e78 = local_41;
    local_49 = _e78;
    uint _e80 = local_42;
    uint _e82 = local_49.inner[1];
    local_49.inner[1] = _e82 + _e80;
    uint _e86 = local_49.inner[0];
    local_50 = static_cast<uint>(_e86);
    uint _e90 = local_49.inner[1];
    local_51 = static_cast<uint>(_e90);
    uint _e93 = local_51;
    uint _e96 = local_43;
    uint _e98 = local_44;
    uint _e100 = local_45;
    uint _e102 = local_46;
    uint _e104 = local_47;
    float _e106 = input_3[_e93].inner[_e96].inner[_e98].inner[_e100].inner[_e102].inner[_e104];
    local_48 = _e106;
    float sample_1 = local_48;
    uint base_1 = 1u + (lane_1 * 3u);
    bytes_1 = 432u;
    type_21 _e116 = output_1;
    local_33 = _e116;
    type_21 _e120 = local_33;
    local_52 = _e120;
    uint _e123 = local_52.inner[1];
    local_52.inner[1] = _e123 + base_1;
    uint _e127 = local_52.inner[0];
    local_53 = static_cast<uint>(_e127);
    uint _e131 = local_52.inner[1];
    local_54 = static_cast<uint>(_e131);
    uint _e134 = local_54;
    output_3[_e134].inner[static_cast<uint>(0)] = sample_1;
    uint _e138 = cursor_1;
    type_21 _e140 = output_1;
    local_34 = _e140;
    type_21 _e144 = local_34;
    local_55 = _e144;
    uint _e147 = local_55.inner[1];
    local_55.inner[1] = _e147 + base_1;
    uint _e151 = local_55.inner[0];
    local_56 = static_cast<uint>(_e151);
    uint _e155 = local_55.inner[1];
    local_57 = static_cast<uint>(_e155);
    uint _e158 = local_57;
    output_3[_e158].inner[static_cast<uint>(1)] = static_cast<float>(_e138);
    type_21 _e161 = input_1;
    local_37 = _e161;
    type_21 _e163 = local_37;
    rows_3 = _e163;
    local_38 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(10) * as_type<uint>(3))) + as_type<uint>(2));
    int _e171 = local_38;
    type_21 _e173 = output_1;
    local_35 = _e173;
    local_36 = static_cast<uint>(base_1 + 1u);
    type_21 _e181 = local_35;
    local_58 = _e181;
    uint _e183 = local_36;
    uint _e185 = local_58.inner[1];
    local_58.inner[1] = _e185 + _e183;
    uint _e189 = local_58.inner[0];
    local_59 = static_cast<uint>(_e189);
    uint _e193 = local_58.inner[1];
    local_60 = static_cast<uint>(_e193);
    uint _e196 = local_60;
    output_3[_e196].inner[static_cast<uint>(0)] = static_cast<float>(_e171);
    uint _e199 = bytes_1;
    type_21 _e201 = output_1;
    local_39 = _e201;
    local_40 = static_cast<uint>(base_1 + 1u);
    type_21 _e209 = local_39;
    local_61 = _e209;
    uint _e211 = local_40;
    uint _e213 = local_61.inner[1];
    local_61.inner[1] = _e213 + _e211;
    uint _e217 = local_61.inner[0];
    local_62 = static_cast<uint>(_e217);
    uint _e221 = local_61.inner[1];
    local_63 = static_cast<uint>(_e221);
    uint _e224 = local_63;
    output_3[_e224].inner[static_cast<uint>(1)] = static_cast<float>(_e199);
}
