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
    type_2 inner[3];
};
struct type_4 {
    type_3 inner[2];
};
struct type_5 {
    int inner[2];
};
struct type_7 {
    float inner[3];
};
struct type_8 {
    type_7 inner[4];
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

struct inner_axis_rows_int_3_Input {
};
kernel void inner_axis_rows_int_3_(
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
    uint bytes = {};
    type_17 local_1 = {};
    type_17 local_2 = {};
    type_17 local_3 = {};
    uint local_4 = {};
    type_17 local_5 = {};
    int local_6 = {};
    type_17 local_7 = {};
    uint local_8 = {};
    type_17 rows = {};
    type_17 local_9 = {};
    uint local_10 = {};
    uint local_11 = {};
    uint local_12 = {};
    uint local_13 = {};
    int local_14 = {};
    type_17 rows_1 = {};
    type_17 local_15 = {};
    uint local_16 = {};
    uint local_17 = {};
    type_17 local_18 = {};
    uint local_19 = {};
    uint local_20 = {};
    type_17 local_21 = {};
    uint local_22 = {};
    uint local_23 = {};
    type_17 local_24 = {};
    uint local_25 = {};
    uint local_26 = {};
    type_17 local_27 = {};
    uint local_28 = {};
    uint local_29 = {};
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
    local_10 = uint {};
    local_11 = uint {};
    local_12 = uint {};
    local_13 = uint {};
    local_14 = int {};
    type_17 _e41 = local;
    rows = _e41;
    uint _e44 = rows.inner[1];
    rows.inner[1] = _e44 + _e27;
    type_17 _e48 = rows;
    local_9 = _e48;
    local_10 = static_cast<uint>(0);
    local_11 = static_cast<uint>(1);
    local_12 = static_cast<uint>(as_type<int>(as_type<uint>(3) - as_type<uint>(1)));
    local_13 = static_cast<uint>(2);
    type_17 _e64 = local_9;
    local_15 = _e64;
    uint _e66 = local_10;
    uint _e68 = local_15.inner[1];
    local_15.inner[1] = _e68 + _e66;
    uint _e72 = local_15.inner[0];
    local_16 = static_cast<uint>(_e72);
    uint _e76 = local_15.inner[1];
    local_17 = static_cast<uint>(_e76);
    uint _e79 = local_17;
    uint _e82 = local_11;
    uint _e84 = local_12;
    uint _e86 = local_13;
    int _e88 = input_2[_e79].inner[_e82].inner[_e84].inner[_e86];
    local_14 = _e88;
    int sample = local_14;
    uint base = 1u + (lane * 3u);
    bytes = 72u;
    type_17 _e98 = output;
    local_1 = _e98;
    type_17 _e102 = local_1;
    local_18 = _e102;
    uint _e105 = local_18.inner[1];
    local_18.inner[1] = _e105 + base;
    uint _e109 = local_18.inner[0];
    local_19 = static_cast<uint>(_e109);
    uint _e113 = local_18.inner[1];
    local_20 = static_cast<uint>(_e113);
    uint _e116 = local_20;
    output_2[_e116].inner[static_cast<uint>(0)] = sample;
    uint _e120 = cursor;
    type_17 _e122 = output;
    local_2 = _e122;
    type_17 _e126 = local_2;
    local_21 = _e126;
    uint _e129 = local_21.inner[1];
    local_21.inner[1] = _e129 + base;
    uint _e133 = local_21.inner[0];
    local_22 = static_cast<uint>(_e133);
    uint _e137 = local_21.inner[1];
    local_23 = static_cast<uint>(_e137);
    uint _e140 = local_23;
    output_2[_e140].inner[static_cast<uint>(1)] = static_cast<int>(_e120);
    type_17 _e143 = input;
    local_5 = _e143;
    type_17 _e145 = local_5;
    rows_1 = _e145;
    local_6 = 3;
    int _e149 = local_6;
    type_17 _e150 = output;
    local_3 = _e150;
    local_4 = static_cast<uint>(base + 1u);
    type_17 _e158 = local_3;
    local_24 = _e158;
    uint _e160 = local_4;
    uint _e162 = local_24.inner[1];
    local_24.inner[1] = _e162 + _e160;
    uint _e166 = local_24.inner[0];
    local_25 = static_cast<uint>(_e166);
    uint _e170 = local_24.inner[1];
    local_26 = static_cast<uint>(_e170);
    uint _e173 = local_26;
    output_2[_e173].inner[static_cast<uint>(0)] = _e149;
    uint _e176 = bytes;
    type_17 _e178 = output;
    local_7 = _e178;
    local_8 = static_cast<uint>(base + 1u);
    type_17 _e186 = local_7;
    local_27 = _e186;
    uint _e188 = local_8;
    uint _e190 = local_27.inner[1];
    local_27.inner[1] = _e190 + _e188;
    uint _e194 = local_27.inner[0];
    local_28 = static_cast<uint>(_e194);
    uint _e198 = local_27.inner[1];
    local_29 = static_cast<uint>(_e198);
    uint _e201 = local_29;
    output_2[_e201].inner[static_cast<uint>(1)] = static_cast<int>(_e176);
}


struct inner_axis_rows_float_4_Input {
};
kernel void inner_axis_rows_float_4_(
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
    type_17 local_30 = {};
    uint bytes_1 = {};
    type_17 local_31 = {};
    type_17 local_32 = {};
    type_17 local_33 = {};
    uint local_34 = {};
    type_17 local_35 = {};
    int local_36 = {};
    type_17 local_37 = {};
    uint local_38 = {};
    type_17 rows_2 = {};
    type_17 local_39 = {};
    uint local_40 = {};
    uint local_41 = {};
    uint local_42 = {};
    uint local_43 = {};
    float local_44 = {};
    type_17 rows_3 = {};
    type_17 local_45 = {};
    uint local_46 = {};
    uint local_47 = {};
    type_17 local_48 = {};
    uint local_49 = {};
    uint local_50 = {};
    type_17 local_51 = {};
    uint local_52 = {};
    uint local_53 = {};
    type_17 local_54 = {};
    uint local_55 = {};
    uint local_56 = {};
    type_17 local_57 = {};
    uint local_58 = {};
    uint local_59 = {};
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
    local_30 = _e25;
    uint _e27 = cursor_1;
    cursor_1 = _e27 + static_cast<uint>(1);
    local_40 = uint {};
    local_41 = uint {};
    local_42 = uint {};
    local_43 = uint {};
    local_44 = float {};
    type_17 _e41 = local_30;
    rows_2 = _e41;
    uint _e44 = rows_2.inner[1];
    rows_2.inner[1] = _e44 + _e27;
    type_17 _e48 = rows_2;
    local_39 = _e48;
    local_40 = static_cast<uint>(0);
    local_41 = static_cast<uint>(1);
    local_42 = static_cast<uint>(as_type<int>(as_type<uint>(4) - as_type<uint>(1)));
    local_43 = static_cast<uint>(2);
    type_17 _e64 = local_39;
    local_45 = _e64;
    uint _e66 = local_40;
    uint _e68 = local_45.inner[1];
    local_45.inner[1] = _e68 + _e66;
    uint _e72 = local_45.inner[0];
    local_46 = static_cast<uint>(_e72);
    uint _e76 = local_45.inner[1];
    local_47 = static_cast<uint>(_e76);
    uint _e79 = local_47;
    uint _e82 = local_41;
    uint _e84 = local_42;
    uint _e86 = local_43;
    float _e88 = input_3[_e79].inner[_e82].inner[_e84].inner[_e86];
    local_44 = _e88;
    float sample_1 = local_44;
    uint base_1 = 1u + (lane_1 * 3u);
    bytes_1 = 96u;
    type_17 _e98 = output_1;
    local_31 = _e98;
    type_17 _e102 = local_31;
    local_48 = _e102;
    uint _e105 = local_48.inner[1];
    local_48.inner[1] = _e105 + base_1;
    uint _e109 = local_48.inner[0];
    local_49 = static_cast<uint>(_e109);
    uint _e113 = local_48.inner[1];
    local_50 = static_cast<uint>(_e113);
    uint _e116 = local_50;
    output_3[_e116].inner[static_cast<uint>(0)] = sample_1;
    uint _e120 = cursor_1;
    type_17 _e122 = output_1;
    local_32 = _e122;
    type_17 _e126 = local_32;
    local_51 = _e126;
    uint _e129 = local_51.inner[1];
    local_51.inner[1] = _e129 + base_1;
    uint _e133 = local_51.inner[0];
    local_52 = static_cast<uint>(_e133);
    uint _e137 = local_51.inner[1];
    local_53 = static_cast<uint>(_e137);
    uint _e140 = local_53;
    output_3[_e140].inner[static_cast<uint>(1)] = static_cast<float>(_e120);
    type_17 _e143 = input_1;
    local_35 = _e143;
    type_17 _e145 = local_35;
    rows_3 = _e145;
    local_36 = 4;
    int _e149 = local_36;
    type_17 _e151 = output_1;
    local_33 = _e151;
    local_34 = static_cast<uint>(base_1 + 1u);
    type_17 _e159 = local_33;
    local_54 = _e159;
    uint _e161 = local_34;
    uint _e163 = local_54.inner[1];
    local_54.inner[1] = _e163 + _e161;
    uint _e167 = local_54.inner[0];
    local_55 = static_cast<uint>(_e167);
    uint _e171 = local_54.inner[1];
    local_56 = static_cast<uint>(_e171);
    uint _e174 = local_56;
    output_3[_e174].inner[static_cast<uint>(0)] = static_cast<float>(_e149);
    uint _e177 = bytes_1;
    type_17 _e179 = output_1;
    local_37 = _e179;
    local_38 = static_cast<uint>(base_1 + 1u);
    type_17 _e187 = local_37;
    local_57 = _e187;
    uint _e189 = local_38;
    uint _e191 = local_57.inner[1];
    local_57.inner[1] = _e191 + _e189;
    uint _e195 = local_57.inner[0];
    local_58 = static_cast<uint>(_e195);
    uint _e199 = local_57.inner[1];
    local_59 = static_cast<uint>(_e199);
    uint _e202 = local_59;
    output_3[_e202].inner[static_cast<uint>(1)] = static_cast<float>(_e177);
}
