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
struct type_3 {
    int inner[3];
};
struct type_4 {
    type_3 inner[2];
};
struct type_6 {
    float inner[3];
};
struct type_7 {
    type_6 inner[2];
};
typedef type_4 type_8[1];
typedef type_2 type_9[1];
struct type_10 {
    uint value;
    char _pad1[12];
};
typedef type_7 type_12[1];
struct type_13 {
    uint inner[2];
};

struct multi_rows_intInput {
};
kernel void multi_rows_int(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_8 const& input_2 [[buffer(0)]]
, device type_9& output_2 [[buffer(1)]]
, constant type_10& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    type_13 input = {};
    type_13 output = {};
    uint cursor = {};
    int local = {};
    int local_1 = {};
    type_13 planes = {};
    uint local_2 = {};
    int value = {};
    uint local_3 = {};
    uint local_4 = {};
    uint local_5 = {};
    int local_6 = {};
    type_13 planes_1 = {};
    uint lane = {};
    uint local_7 = {};
    uint local_8 = {};
    uint local_9 = {};
    int local_10 = {};
    type_13 planes_2 = {};
    type_13 planes_3 = {};
    type_13 local_11 = {};
    type_13 local_12 = {};
    uint local_13 = {};
    type_13 local_14 = {};
    uint local_15 = {};
    type_13 local_16 = {};
    uint local_17 = {};
    type_13 local_18 = {};
    uint local_19 = {};
    type_13 local_20 = {};
    uint local_21 = {};
    type_13 local_22 = {};
    uint local_23 = {};
    type_13 local_24 = {};
    uint local_25 = {};
    type_13 local_26 = {};
    uint local_27 = {};
    type_13 local_28 = {};
    uint local_29 = {};
    input = type_13 {};
    input.inner[0] = 2u;
    input.inner[1] = 0u;
    output = type_13 {};
    output.inner[0] = 3u;
    output.inner[1] = 0u;
    uint count_2 = count.value;
    uint lane_2 = (blockIdx.x * 4u) + threadIdx.x;
    if (lane_2 >= count_2) {
        return;
    }
    uint row = 1u + (lane_2 * 4u);
    cursor = lane_2;
    type_13 _e29 = input;
    local_2 = uint {};
    value = int {};
    local_3 = uint {};
    local_4 = uint {};
    local_5 = uint {};
    local_6 = int {};
    planes = _e29;
    type_13 _e44 = planes;
    uint _e45 = cursor;
    cursor = _e45 + static_cast<uint>(1);
    local_2 = static_cast<uint>(_e45);
    uint _e52 = local_2;
    uint _e54 = local_11.inner[1];
    local_11.inner[1] = _e54 + _e52;
    planes = _e44;
    type_13 _e57 = planes;
    local_3 = static_cast<uint>(0);
    local_4 = static_cast<uint>(1);
    local_5 = static_cast<uint>(2);
    local_12 = _e57;
    uint _e68 = local_3;
    uint _e70 = local_12.inner[1];
    local_12.inner[1] = _e70 + _e68;
    uint _e74 = local_12.inner[0];
    local_13 = static_cast<uint>(_e74);
    uint _e78 = local_12.inner[1];
    uint _e82 = local_4;
    uint _e84 = local_5;
    int _e86 = input_2[static_cast<uint>(_e78)].inner[_e82].inner[_e84];
    local_6 = _e86;
    int _e88 = local_6;
    value = _e88;
    int sampled = value;
    type_13 _e92 = output;
    local_14 = _e92;
    uint _e97 = local_14.inner[1];
    local_14.inner[1] = _e97 + row;
    uint _e101 = local_14.inner[0];
    local_15 = static_cast<uint>(_e101);
    uint _e105 = local_14.inner[1];
    output_2[static_cast<uint>(_e105)].inner[static_cast<uint>(0)] = sampled;
    type_13 _e110 = input;
    lane = uint {};
    local_7 = uint {};
    local_8 = uint {};
    local_9 = uint {};
    local_10 = int {};
    planes_1 = _e110;
    lane = lane_2;
    type_13 _e124 = planes_1;
    uint _e125 = lane;
    local_7 = _e125;
    local_8 = static_cast<uint>(0);
    local_9 = static_cast<uint>(1);
    local_16 = _e124;
    uint _e134 = local_7;
    uint _e136 = local_16.inner[1];
    local_16.inner[1] = _e136 + _e134;
    uint _e140 = local_16.inner[0];
    local_17 = static_cast<uint>(_e140);
    uint _e144 = local_16.inner[1];
    uint _e147 = local_8;
    uint _e149 = local_9;
    int _e151 = input_2[static_cast<uint>(_e144)].inner[_e147].inner[_e149];
    local_10 = _e151;
    int _e153 = local_10;
    type_13 _e154 = output;
    local_18 = _e154;
    uint _e159 = local_18.inner[1];
    local_18.inner[1] = _e159 + row;
    uint _e163 = local_18.inner[0];
    local_19 = static_cast<uint>(_e163);
    uint _e167 = local_18.inner[1];
    output_2[static_cast<uint>(_e167)].inner[static_cast<uint>(1)] = _e153;
    uint _e171 = cursor;
    type_13 _e173 = output;
    local_20 = _e173;
    uint _e181 = local_20.inner[1];
    local_20.inner[1] = _e181 + static_cast<uint>(row + 1u);
    uint _e185 = local_20.inner[0];
    local_21 = static_cast<uint>(_e185);
    uint _e189 = local_20.inner[1];
    output_2[static_cast<uint>(_e189)].inner[static_cast<uint>(0)] = static_cast<int>(_e171);
    type_13 _e193 = input;
    planes_2 = _e193;
    local = 2;
    int _e197 = local;
    type_13 _e198 = output;
    local_22 = _e198;
    uint _e206 = local_22.inner[1];
    local_22.inner[1] = _e206 + static_cast<uint>(row + 1u);
    uint _e210 = local_22.inner[0];
    local_23 = static_cast<uint>(_e210);
    uint _e214 = local_22.inner[1];
    output_2[static_cast<uint>(_e214)].inner[static_cast<uint>(1)] = _e197;
    type_13 _e218 = input;
    local_24 = _e218;
    uint _e225 = local_24.inner[1];
    local_24.inner[1] = _e225 + lane_2;
    uint _e229 = local_24.inner[0];
    local_25 = static_cast<uint>(_e229);
    uint _e233 = local_24.inner[1];
    int _e238 = input_2[static_cast<uint>(_e233)].inner[static_cast<uint>(0)].inner[static_cast<uint>(0)];
    type_13 _e239 = output;
    local_26 = _e239;
    uint _e247 = local_26.inner[1];
    local_26.inner[1] = _e247 + static_cast<uint>(row + 2u);
    uint _e251 = local_26.inner[0];
    local_27 = static_cast<uint>(_e251);
    uint _e255 = local_26.inner[1];
    output_2[static_cast<uint>(_e255)].inner[static_cast<uint>(0)] = _e238;
    type_13 _e259 = input;
    planes_3 = _e259;
    local_1 = 2;
    int _e263 = local_1;
    type_13 _e264 = output;
    local_28 = _e264;
    uint _e272 = local_28.inner[1];
    local_28.inner[1] = _e272 + static_cast<uint>(row + 2u);
    uint _e276 = local_28.inner[0];
    local_29 = static_cast<uint>(_e276);
    uint _e280 = local_28.inner[1];
    output_2[static_cast<uint>(_e280)].inner[static_cast<uint>(1)] = _e263;
}

int naga_f2i32(float value) {
    return static_cast<int>(metal::clamp(value, -2147483600.0, 2147483500.0));
}


struct multi_rows_floatInput {
};
kernel void multi_rows_float(
  metal::uint3 blockIdx_1 [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx_1 [[thread_position_in_threadgroup]]
, device type_12 const& input_3 [[buffer(0)]]
, device type_9& output_3 [[buffer(1)]]
, constant type_10& count_1 [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    type_13 input_1 = {};
    type_13 output_1 = {};
    uint cursor_1 = {};
    int local_30 = {};
    int local_31 = {};
    type_13 planes_4 = {};
    uint local_32 = {};
    float value_1 = {};
    uint local_33 = {};
    uint local_34 = {};
    uint local_35 = {};
    float local_36 = {};
    type_13 planes_5 = {};
    uint lane_1 = {};
    uint local_37 = {};
    uint local_38 = {};
    uint local_39 = {};
    float local_40 = {};
    type_13 planes_6 = {};
    type_13 planes_7 = {};
    type_13 local_41 = {};
    type_13 local_42 = {};
    uint local_43 = {};
    type_13 local_44 = {};
    uint local_45 = {};
    type_13 local_46 = {};
    uint local_47 = {};
    type_13 local_48 = {};
    uint local_49 = {};
    type_13 local_50 = {};
    uint local_51 = {};
    type_13 local_52 = {};
    uint local_53 = {};
    type_13 local_54 = {};
    uint local_55 = {};
    type_13 local_56 = {};
    uint local_57 = {};
    type_13 local_58 = {};
    uint local_59 = {};
    input_1 = type_13 {};
    input_1.inner[0] = 2u;
    input_1.inner[1] = 0u;
    output_1 = type_13 {};
    output_1.inner[0] = 3u;
    output_1.inner[1] = 0u;
    uint count_3 = count_1.value;
    uint lane_3 = (blockIdx_1.x * 4u) + threadIdx_1.x;
    if (lane_3 >= count_3) {
        return;
    }
    uint row_1 = 1u + (lane_3 * 4u);
    cursor_1 = lane_3;
    type_13 _e29 = input_1;
    local_32 = uint {};
    value_1 = float {};
    local_33 = uint {};
    local_34 = uint {};
    local_35 = uint {};
    local_36 = float {};
    planes_4 = _e29;
    type_13 _e44 = planes_4;
    uint _e45 = cursor_1;
    cursor_1 = _e45 + static_cast<uint>(1);
    local_32 = static_cast<uint>(_e45);
    uint _e52 = local_32;
    uint _e54 = local_41.inner[1];
    local_41.inner[1] = _e54 + _e52;
    planes_4 = _e44;
    type_13 _e57 = planes_4;
    local_33 = static_cast<uint>(0);
    local_34 = static_cast<uint>(1);
    local_35 = static_cast<uint>(2);
    local_42 = _e57;
    uint _e68 = local_33;
    uint _e70 = local_42.inner[1];
    local_42.inner[1] = _e70 + _e68;
    uint _e74 = local_42.inner[0];
    local_43 = static_cast<uint>(_e74);
    uint _e78 = local_42.inner[1];
    uint _e82 = local_34;
    uint _e84 = local_35;
    float _e86 = input_3[static_cast<uint>(_e78)].inner[_e82].inner[_e84];
    local_36 = _e86;
    float _e88 = local_36;
    value_1 = _e88;
    float sampled_1 = value_1;
    type_13 _e93 = output_1;
    local_44 = _e93;
    uint _e98 = local_44.inner[1];
    local_44.inner[1] = _e98 + row_1;
    uint _e102 = local_44.inner[0];
    local_45 = static_cast<uint>(_e102);
    uint _e106 = local_44.inner[1];
    output_3[static_cast<uint>(_e106)].inner[static_cast<uint>(0)] = naga_f2i32(sampled_1);
    type_13 _e111 = input_1;
    lane_1 = uint {};
    local_37 = uint {};
    local_38 = uint {};
    local_39 = uint {};
    local_40 = float {};
    planes_5 = _e111;
    lane_1 = lane_3;
    type_13 _e125 = planes_5;
    uint _e126 = lane_1;
    local_37 = _e126;
    local_38 = static_cast<uint>(0);
    local_39 = static_cast<uint>(1);
    local_46 = _e125;
    uint _e135 = local_37;
    uint _e137 = local_46.inner[1];
    local_46.inner[1] = _e137 + _e135;
    uint _e141 = local_46.inner[0];
    local_47 = static_cast<uint>(_e141);
    uint _e145 = local_46.inner[1];
    uint _e148 = local_38;
    uint _e150 = local_39;
    float _e152 = input_3[static_cast<uint>(_e145)].inner[_e148].inner[_e150];
    local_40 = _e152;
    float _e154 = local_40;
    type_13 _e156 = output_1;
    local_48 = _e156;
    uint _e161 = local_48.inner[1];
    local_48.inner[1] = _e161 + row_1;
    uint _e165 = local_48.inner[0];
    local_49 = static_cast<uint>(_e165);
    uint _e169 = local_48.inner[1];
    output_3[static_cast<uint>(_e169)].inner[static_cast<uint>(1)] = naga_f2i32(_e154);
    uint _e173 = cursor_1;
    type_13 _e175 = output_1;
    local_50 = _e175;
    uint _e183 = local_50.inner[1];
    local_50.inner[1] = _e183 + static_cast<uint>(row_1 + 1u);
    uint _e187 = local_50.inner[0];
    local_51 = static_cast<uint>(_e187);
    uint _e191 = local_50.inner[1];
    output_3[static_cast<uint>(_e191)].inner[static_cast<uint>(0)] = static_cast<int>(_e173);
    type_13 _e195 = input_1;
    planes_6 = _e195;
    local_30 = 2;
    int _e199 = local_30;
    type_13 _e200 = output_1;
    local_52 = _e200;
    uint _e208 = local_52.inner[1];
    local_52.inner[1] = _e208 + static_cast<uint>(row_1 + 1u);
    uint _e212 = local_52.inner[0];
    local_53 = static_cast<uint>(_e212);
    uint _e216 = local_52.inner[1];
    output_3[static_cast<uint>(_e216)].inner[static_cast<uint>(1)] = _e199;
    type_13 _e220 = input_1;
    local_54 = _e220;
    uint _e227 = local_54.inner[1];
    local_54.inner[1] = _e227 + lane_3;
    uint _e231 = local_54.inner[0];
    local_55 = static_cast<uint>(_e231);
    uint _e235 = local_54.inner[1];
    float _e240 = input_3[static_cast<uint>(_e235)].inner[static_cast<uint>(0)].inner[static_cast<uint>(0)];
    type_13 _e242 = output_1;
    local_56 = _e242;
    uint _e250 = local_56.inner[1];
    local_56.inner[1] = _e250 + static_cast<uint>(row_1 + 2u);
    uint _e254 = local_56.inner[0];
    local_57 = static_cast<uint>(_e254);
    uint _e258 = local_56.inner[1];
    output_3[static_cast<uint>(_e258)].inner[static_cast<uint>(0)] = naga_f2i32(_e240);
    type_13 _e262 = input_1;
    planes_7 = _e262;
    local_31 = 2;
    int _e266 = local_31;
    type_13 _e267 = output_1;
    local_58 = _e267;
    uint _e275 = local_58.inner[1];
    local_58.inner[1] = _e275 + static_cast<uint>(row_1 + 2u);
    uint _e279 = local_58.inner[0];
    local_59 = static_cast<uint>(_e279);
    uint _e283 = local_58.inner[1];
    output_3[static_cast<uint>(_e283)].inner[static_cast<uint>(1)] = _e266;
}
