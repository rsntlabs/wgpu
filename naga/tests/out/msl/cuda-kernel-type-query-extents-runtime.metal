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
    type_15 local = {};
    type_15 row = {};
    uint bytes = {};
    uint slice_bytes = {};
    uint outer = {};
    uint inner = {};
    type_15 local_1 = {};
    type_15 local_2 = {};
    uint local_3 = {};
    uint local_4 = {};
    uint local_5 = {};
    type_15 local_6 = {};
    type_15 local_7 = {};
    uint local_8 = {};
    type_15 local_9 = {};
    uint local_10 = {};
    type_15 local_11 = {};
    uint local_12 = {};
    uint local_13 = {};
    type_15 local_14 = {};
    uint local_15 = {};
    uint local_16 = {};
    type_15 local_17 = {};
    uint local_18 = {};
    uint local_19 = {};
    type_15 local_20 = {};
    uint local_21 = {};
    uint local_22 = {};
    type_15 local_23 = {};
    uint local_24 = {};
    uint local_25 = {};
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
    local = _e25;
    uint _e27 = cursor;
    cursor = _e27 + static_cast<uint>(1);
    type_15 _e31 = local;
    row = _e31;
    uint _e34 = row.inner[1];
    row.inner[1] = _e34 + _e27;
    bytes = 12u;
    slice_bytes = 12u;
    outer = 1u;
    inner = 1u;
    uint base = 1u + (lane * 3u);
    type_15 _e50 = row;
    local_2 = _e50;
    local_3 = static_cast<uint>(0);
    uint _e55 = outer;
    local_4 = static_cast<uint>(_e55 - 1u);
    uint _e60 = inner;
    local_5 = static_cast<uint>(_e60 - 1u);
    type_15 _e67 = local_2;
    local_11 = _e67;
    uint _e69 = local_3;
    uint _e71 = local_11.inner[1];
    local_11.inner[1] = _e71 + _e69;
    uint _e75 = local_11.inner[0];
    local_12 = static_cast<uint>(_e75);
    uint _e79 = local_11.inner[1];
    local_13 = static_cast<uint>(_e79);
    uint _e82 = local_13;
    uint _e85 = local_4;
    uint _e87 = local_5;
    int _e90 = input_2[_e82].inner[_e85].inner[_e87].inner[static_cast<uint>(2)];
    int _e91 = sample_value(_e90);
    type_15 _e93 = output;
    local_1 = _e93;
    type_15 _e97 = local_1;
    local_14 = _e97;
    uint _e100 = local_14.inner[1];
    local_14.inner[1] = _e100 + base;
    uint _e104 = local_14.inner[0];
    local_15 = static_cast<uint>(_e104);
    uint _e108 = local_14.inner[1];
    local_16 = static_cast<uint>(_e108);
    uint _e111 = local_16;
    output_2[_e111].inner[static_cast<uint>(0)] = _e91;
    uint _e115 = cursor;
    type_15 _e117 = output;
    local_6 = _e117;
    type_15 _e121 = local_6;
    local_17 = _e121;
    uint _e124 = local_17.inner[1];
    local_17.inner[1] = _e124 + base;
    uint _e128 = local_17.inner[0];
    local_18 = static_cast<uint>(_e128);
    uint _e132 = local_17.inner[1];
    local_19 = static_cast<uint>(_e132);
    uint _e135 = local_19;
    output_2[_e135].inner[static_cast<uint>(1)] = static_cast<int>(_e115);
    uint _e138 = bytes;
    type_15 _e140 = output;
    local_7 = _e140;
    local_8 = static_cast<uint>(base + 1u);
    type_15 _e148 = local_7;
    local_20 = _e148;
    uint _e150 = local_8;
    uint _e152 = local_20.inner[1];
    local_20.inner[1] = _e152 + _e150;
    uint _e156 = local_20.inner[0];
    local_21 = static_cast<uint>(_e156);
    uint _e160 = local_20.inner[1];
    local_22 = static_cast<uint>(_e160);
    uint _e163 = local_22;
    output_2[_e163].inner[static_cast<uint>(0)] = static_cast<int>(_e138);
    uint _e166 = slice_bytes;
    type_15 _e168 = output;
    local_9 = _e168;
    local_10 = static_cast<uint>(base + 1u);
    type_15 _e176 = local_9;
    local_23 = _e176;
    uint _e178 = local_10;
    uint _e180 = local_23.inner[1];
    local_23.inner[1] = _e180 + _e178;
    uint _e184 = local_23.inner[0];
    local_24 = static_cast<uint>(_e184);
    uint _e188 = local_23.inner[1];
    local_25 = static_cast<uint>(_e188);
    uint _e191 = local_25;
    output_2[_e191].inner[static_cast<uint>(1)] = static_cast<int>(_e166);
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
    type_15 local_26 = {};
    type_15 row_1 = {};
    uint bytes_1 = {};
    uint slice_bytes_1 = {};
    uint outer_1 = {};
    uint inner_1 = {};
    type_15 local_27 = {};
    type_15 local_28 = {};
    uint local_29 = {};
    uint local_30 = {};
    uint local_31 = {};
    type_15 local_32 = {};
    type_15 local_33 = {};
    uint local_34 = {};
    type_15 local_35 = {};
    uint local_36 = {};
    metal::float2 local_37 = {};
    type_15 local_38 = {};
    uint local_39 = {};
    uint local_40 = {};
    metal::float2 local_41 = {};
    type_15 local_42 = {};
    uint local_43 = {};
    uint local_44 = {};
    type_15 local_45 = {};
    uint local_46 = {};
    uint local_47 = {};
    type_15 local_48 = {};
    uint local_49 = {};
    uint local_50 = {};
    type_15 local_51 = {};
    uint local_52 = {};
    uint local_53 = {};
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
    local_26 = _e25;
    uint _e27 = cursor_1;
    cursor_1 = _e27 + static_cast<uint>(1);
    type_15 _e31 = local_26;
    row_1 = _e31;
    uint _e34 = row_1.inner[1];
    row_1.inner[1] = _e34 + _e27;
    bytes_1 = 96u;
    slice_bytes_1 = 48u;
    outer_1 = 2u;
    inner_1 = 2u;
    uint base_1 = 1u + (lane_1 * 3u);
    type_15 _e50 = row_1;
    local_28 = _e50;
    local_29 = static_cast<uint>(0);
    uint _e55 = outer_1;
    local_30 = static_cast<uint>(_e55 - 1u);
    uint _e60 = inner_1;
    local_31 = static_cast<uint>(_e60 - 1u);
    type_15 _e67 = local_28;
    local_38 = _e67;
    uint _e69 = local_29;
    uint _e71 = local_38.inner[1];
    local_38.inner[1] = _e71 + _e69;
    uint _e75 = local_38.inner[0];
    local_39 = static_cast<uint>(_e75);
    uint _e79 = local_38.inner[1];
    local_40 = static_cast<uint>(_e79);
    uint _e82 = local_40;
    uint _e85 = local_30;
    uint _e87 = local_31;
    metal::float2 _e90 = input_3[_e82].inner[_e85].inner[_e87].inner[static_cast<uint>(2)];
    local_41 = _e90;
    metal::float2 _e92 = local_41;
    local_37 = _e92;
    metal::float2 _e94 = local_37;
    int _e95 = sample_value_1(_e94);
    type_15 _e97 = output_1;
    local_27 = _e97;
    type_15 _e101 = local_27;
    local_42 = _e101;
    uint _e104 = local_42.inner[1];
    local_42.inner[1] = _e104 + base_1;
    uint _e108 = local_42.inner[0];
    local_43 = static_cast<uint>(_e108);
    uint _e112 = local_42.inner[1];
    local_44 = static_cast<uint>(_e112);
    uint _e115 = local_44;
    output_3[_e115].inner[static_cast<uint>(0)] = _e95;
    uint _e119 = cursor_1;
    type_15 _e121 = output_1;
    local_32 = _e121;
    type_15 _e125 = local_32;
    local_45 = _e125;
    uint _e128 = local_45.inner[1];
    local_45.inner[1] = _e128 + base_1;
    uint _e132 = local_45.inner[0];
    local_46 = static_cast<uint>(_e132);
    uint _e136 = local_45.inner[1];
    local_47 = static_cast<uint>(_e136);
    uint _e139 = local_47;
    output_3[_e139].inner[static_cast<uint>(1)] = static_cast<int>(_e119);
    uint _e142 = bytes_1;
    type_15 _e144 = output_1;
    local_33 = _e144;
    local_34 = static_cast<uint>(base_1 + 1u);
    type_15 _e152 = local_33;
    local_48 = _e152;
    uint _e154 = local_34;
    uint _e156 = local_48.inner[1];
    local_48.inner[1] = _e156 + _e154;
    uint _e160 = local_48.inner[0];
    local_49 = static_cast<uint>(_e160);
    uint _e164 = local_48.inner[1];
    local_50 = static_cast<uint>(_e164);
    uint _e167 = local_50;
    output_3[_e167].inner[static_cast<uint>(0)] = static_cast<int>(_e142);
    uint _e170 = slice_bytes_1;
    type_15 _e172 = output_1;
    local_35 = _e172;
    local_36 = static_cast<uint>(base_1 + 1u);
    type_15 _e180 = local_35;
    local_51 = _e180;
    uint _e182 = local_36;
    uint _e184 = local_51.inner[1];
    local_51.inner[1] = _e184 + _e182;
    uint _e188 = local_51.inner[0];
    local_52 = static_cast<uint>(_e188);
    uint _e192 = local_51.inner[1];
    local_53 = static_cast<uint>(_e192);
    uint _e195 = local_53;
    output_3[_e195].inner[static_cast<uint>(1)] = static_cast<int>(_e170);
}
