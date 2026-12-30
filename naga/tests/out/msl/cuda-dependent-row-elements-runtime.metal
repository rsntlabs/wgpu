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

struct type_3 {
    int inner[2];
};
struct type_4 {
    int inner[3];
};
struct type_5 {
    float inner[3];
};
typedef type_4 type_6[1];
typedef type_3 type_7[1];
struct type_8 {
    uint value;
    char _pad1[12];
};
typedef type_5 type_10[1];
struct type_11 {
    uint inner[2];
};

int dependent_kind(
    int value_2
) {
    return 1;
}

int dependent_kind_1(
    float value_3
) {
    return 2;
}

struct dependent_rows_intInput {
};
kernel void dependent_rows_int(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_6 const& input_2 [[buffer(0)]]
, device type_7& output_2 [[buffer(1)]]
, constant type_8& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    type_11 input = {};
    type_11 output = {};
    uint cursor = {};
    type_11 rows = {};
    uint local = {};
    int value = {};
    uint local_1 = {};
    uint local_2 = {};
    int local_3 = {};
    type_11 rows_1 = {};
    uint lane = {};
    uint local_4 = {};
    uint local_5 = {};
    int local_6 = {};
    type_11 rows_2 = {};
    uint lane_1 = {};
    uint local_7 = {};
    uint local_8 = {};
    int local_9 = {};
    type_11 local_10 = {};
    type_11 local_11 = {};
    uint local_12 = {};
    type_11 local_13 = {};
    uint local_14 = {};
    type_11 local_15 = {};
    uint local_16 = {};
    type_11 local_17 = {};
    uint local_18 = {};
    type_11 local_19 = {};
    uint local_20 = {};
    type_11 local_21 = {};
    uint local_22 = {};
    type_11 local_23 = {};
    uint local_24 = {};
    type_11 local_25 = {};
    uint local_26 = {};
    type_11 local_27 = {};
    uint local_28 = {};
    type_11 local_29 = {};
    uint local_30 = {};
    input = type_11 {};
    input.inner[0] = 2u;
    input.inner[1] = 0u;
    output = type_11 {};
    output.inner[0] = 3u;
    output.inner[1] = 0u;
    uint count_2 = count.value;
    uint lane_4 = (blockIdx.x * 4u) + threadIdx.x;
    if (lane_4 >= count_2) {
        return;
    }
    uint row = 1u + (lane_4 * 4u);
    cursor = lane_4;
    type_11 _e29 = input;
    local = uint {};
    value = int {};
    local_1 = uint {};
    local_2 = uint {};
    local_3 = int {};
    rows = _e29;
    type_11 _e42 = rows;
    uint _e43 = cursor;
    cursor = _e43 + static_cast<uint>(1);
    local = static_cast<uint>(_e43);
    uint _e50 = local;
    uint _e52 = local_10.inner[1];
    local_10.inner[1] = _e52 + _e50;
    rows = _e42;
    type_11 _e55 = rows;
    local_1 = static_cast<uint>(0);
    local_2 = static_cast<uint>(2);
    local_11 = _e55;
    uint _e63 = local_1;
    uint _e65 = local_11.inner[1];
    local_11.inner[1] = _e65 + _e63;
    uint _e69 = local_11.inner[0];
    local_12 = static_cast<uint>(_e69);
    uint _e73 = local_11.inner[1];
    uint _e77 = local_2;
    int _e79 = input_2[static_cast<uint>(_e73)].inner[_e77];
    local_3 = _e79;
    int _e81 = local_3;
    value = _e81;
    int sampled = value;
    type_11 _e85 = output;
    local_13 = _e85;
    uint _e90 = local_13.inner[1];
    local_13.inner[1] = _e90 + row;
    uint _e94 = local_13.inner[0];
    local_14 = static_cast<uint>(_e94);
    uint _e98 = local_13.inner[1];
    output_2[static_cast<uint>(_e98)].inner[static_cast<uint>(0)] = sampled;
    type_11 _e103 = input;
    lane = uint {};
    local_4 = uint {};
    local_5 = uint {};
    local_6 = int {};
    rows_1 = _e103;
    lane = lane_4;
    type_11 _e115 = rows_1;
    uint _e116 = lane;
    local_4 = _e116;
    local_5 = static_cast<uint>(1);
    local_15 = _e115;
    uint _e122 = local_4;
    uint _e124 = local_15.inner[1];
    local_15.inner[1] = _e124 + _e122;
    uint _e128 = local_15.inner[0];
    local_16 = static_cast<uint>(_e128);
    uint _e132 = local_15.inner[1];
    uint _e135 = local_5;
    int _e137 = input_2[static_cast<uint>(_e132)].inner[_e135];
    local_6 = _e137;
    int _e139 = local_6;
    type_11 _e140 = output;
    local_17 = _e140;
    uint _e145 = local_17.inner[1];
    local_17.inner[1] = _e145 + row;
    uint _e149 = local_17.inner[0];
    local_18 = static_cast<uint>(_e149);
    uint _e153 = local_17.inner[1];
    output_2[static_cast<uint>(_e153)].inner[static_cast<uint>(1)] = _e139;
    uint _e157 = cursor;
    type_11 _e159 = output;
    local_19 = _e159;
    uint _e167 = local_19.inner[1];
    local_19.inner[1] = _e167 + static_cast<uint>(row + 1u);
    uint _e171 = local_19.inner[0];
    local_20 = static_cast<uint>(_e171);
    uint _e175 = local_19.inner[1];
    output_2[static_cast<uint>(_e175)].inner[static_cast<uint>(0)] = static_cast<int>(_e157);
    int _e179 = dependent_kind(sampled);
    type_11 _e180 = output;
    local_21 = _e180;
    uint _e188 = local_21.inner[1];
    local_21.inner[1] = _e188 + static_cast<uint>(row + 1u);
    uint _e192 = local_21.inner[0];
    local_22 = static_cast<uint>(_e192);
    uint _e196 = local_21.inner[1];
    output_2[static_cast<uint>(_e196)].inner[static_cast<uint>(1)] = _e179;
    type_11 _e200 = input;
    local_23 = _e200;
    uint _e205 = local_23.inner[1];
    local_23.inner[1] = _e205 + lane_4;
    uint _e209 = local_23.inner[0];
    local_24 = static_cast<uint>(_e209);
    uint _e213 = local_23.inner[1];
    int _e217 = input_2[static_cast<uint>(_e213)].inner[static_cast<uint>(0)];
    type_11 _e218 = output;
    local_25 = _e218;
    uint _e226 = local_25.inner[1];
    local_25.inner[1] = _e226 + static_cast<uint>(row + 2u);
    uint _e230 = local_25.inner[0];
    local_26 = static_cast<uint>(_e230);
    uint _e234 = local_25.inner[1];
    output_2[static_cast<uint>(_e234)].inner[static_cast<uint>(0)] = _e217;
    type_11 _e238 = input;
    lane_1 = uint {};
    local_7 = uint {};
    local_8 = uint {};
    local_9 = int {};
    rows_2 = _e238;
    lane_1 = lane_4;
    type_11 _e250 = rows_2;
    uint _e251 = lane_1;
    local_7 = _e251;
    local_8 = static_cast<uint>(1);
    local_27 = _e250;
    uint _e257 = local_7;
    uint _e259 = local_27.inner[1];
    local_27.inner[1] = _e259 + _e257;
    uint _e263 = local_27.inner[0];
    local_28 = static_cast<uint>(_e263);
    uint _e267 = local_27.inner[1];
    uint _e270 = local_8;
    int _e272 = input_2[static_cast<uint>(_e267)].inner[_e270];
    local_9 = _e272;
    int _e274 = local_9;
    int _e275 = dependent_kind(_e274);
    type_11 _e276 = output;
    local_29 = _e276;
    uint _e284 = local_29.inner[1];
    local_29.inner[1] = _e284 + static_cast<uint>(row + 2u);
    uint _e288 = local_29.inner[0];
    local_30 = static_cast<uint>(_e288);
    uint _e292 = local_29.inner[1];
    output_2[static_cast<uint>(_e292)].inner[static_cast<uint>(1)] = _e275;
}

int naga_f2i32(float value) {
    return static_cast<int>(metal::clamp(value, -2147483600.0, 2147483500.0));
}


struct dependent_rows_floatInput {
};
kernel void dependent_rows_float(
  metal::uint3 blockIdx_1 [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx_1 [[thread_position_in_threadgroup]]
, device type_10 const& input_3 [[buffer(0)]]
, device type_7& output_3 [[buffer(1)]]
, constant type_8& count_1 [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    type_11 input_1 = {};
    type_11 output_1 = {};
    uint cursor_1 = {};
    type_11 rows_3 = {};
    uint local_31 = {};
    float value_1 = {};
    uint local_32 = {};
    uint local_33 = {};
    float local_34 = {};
    type_11 rows_4 = {};
    uint lane_2 = {};
    uint local_35 = {};
    uint local_36 = {};
    float local_37 = {};
    type_11 rows_5 = {};
    uint lane_3 = {};
    uint local_38 = {};
    uint local_39 = {};
    float local_40 = {};
    type_11 local_41 = {};
    type_11 local_42 = {};
    uint local_43 = {};
    type_11 local_44 = {};
    uint local_45 = {};
    type_11 local_46 = {};
    uint local_47 = {};
    type_11 local_48 = {};
    uint local_49 = {};
    type_11 local_50 = {};
    uint local_51 = {};
    type_11 local_52 = {};
    uint local_53 = {};
    type_11 local_54 = {};
    uint local_55 = {};
    type_11 local_56 = {};
    uint local_57 = {};
    type_11 local_58 = {};
    uint local_59 = {};
    type_11 local_60 = {};
    uint local_61 = {};
    input_1 = type_11 {};
    input_1.inner[0] = 2u;
    input_1.inner[1] = 0u;
    output_1 = type_11 {};
    output_1.inner[0] = 3u;
    output_1.inner[1] = 0u;
    uint count_3 = count_1.value;
    uint lane_5 = (blockIdx_1.x * 4u) + threadIdx_1.x;
    if (lane_5 >= count_3) {
        return;
    }
    uint row_1 = 1u + (lane_5 * 4u);
    cursor_1 = lane_5;
    type_11 _e29 = input_1;
    local_31 = uint {};
    value_1 = float {};
    local_32 = uint {};
    local_33 = uint {};
    local_34 = float {};
    rows_3 = _e29;
    type_11 _e42 = rows_3;
    uint _e43 = cursor_1;
    cursor_1 = _e43 + static_cast<uint>(1);
    local_31 = static_cast<uint>(_e43);
    uint _e50 = local_31;
    uint _e52 = local_41.inner[1];
    local_41.inner[1] = _e52 + _e50;
    rows_3 = _e42;
    type_11 _e55 = rows_3;
    local_32 = static_cast<uint>(0);
    local_33 = static_cast<uint>(2);
    local_42 = _e55;
    uint _e63 = local_32;
    uint _e65 = local_42.inner[1];
    local_42.inner[1] = _e65 + _e63;
    uint _e69 = local_42.inner[0];
    local_43 = static_cast<uint>(_e69);
    uint _e73 = local_42.inner[1];
    uint _e77 = local_33;
    float _e79 = input_3[static_cast<uint>(_e73)].inner[_e77];
    local_34 = _e79;
    float _e81 = local_34;
    value_1 = _e81;
    float sampled_1 = value_1;
    type_11 _e86 = output_1;
    local_44 = _e86;
    uint _e91 = local_44.inner[1];
    local_44.inner[1] = _e91 + row_1;
    uint _e95 = local_44.inner[0];
    local_45 = static_cast<uint>(_e95);
    uint _e99 = local_44.inner[1];
    output_3[static_cast<uint>(_e99)].inner[static_cast<uint>(0)] = naga_f2i32(sampled_1);
    type_11 _e104 = input_1;
    lane_2 = uint {};
    local_35 = uint {};
    local_36 = uint {};
    local_37 = float {};
    rows_4 = _e104;
    lane_2 = lane_5;
    type_11 _e116 = rows_4;
    uint _e117 = lane_2;
    local_35 = _e117;
    local_36 = static_cast<uint>(1);
    local_46 = _e116;
    uint _e123 = local_35;
    uint _e125 = local_46.inner[1];
    local_46.inner[1] = _e125 + _e123;
    uint _e129 = local_46.inner[0];
    local_47 = static_cast<uint>(_e129);
    uint _e133 = local_46.inner[1];
    uint _e136 = local_36;
    float _e138 = input_3[static_cast<uint>(_e133)].inner[_e136];
    local_37 = _e138;
    float _e140 = local_37;
    type_11 _e142 = output_1;
    local_48 = _e142;
    uint _e147 = local_48.inner[1];
    local_48.inner[1] = _e147 + row_1;
    uint _e151 = local_48.inner[0];
    local_49 = static_cast<uint>(_e151);
    uint _e155 = local_48.inner[1];
    output_3[static_cast<uint>(_e155)].inner[static_cast<uint>(1)] = naga_f2i32(_e140);
    uint _e159 = cursor_1;
    type_11 _e161 = output_1;
    local_50 = _e161;
    uint _e169 = local_50.inner[1];
    local_50.inner[1] = _e169 + static_cast<uint>(row_1 + 1u);
    uint _e173 = local_50.inner[0];
    local_51 = static_cast<uint>(_e173);
    uint _e177 = local_50.inner[1];
    output_3[static_cast<uint>(_e177)].inner[static_cast<uint>(0)] = static_cast<int>(_e159);
    int _e181 = dependent_kind_1(sampled_1);
    type_11 _e182 = output_1;
    local_52 = _e182;
    uint _e190 = local_52.inner[1];
    local_52.inner[1] = _e190 + static_cast<uint>(row_1 + 1u);
    uint _e194 = local_52.inner[0];
    local_53 = static_cast<uint>(_e194);
    uint _e198 = local_52.inner[1];
    output_3[static_cast<uint>(_e198)].inner[static_cast<uint>(1)] = _e181;
    type_11 _e202 = input_1;
    local_54 = _e202;
    uint _e207 = local_54.inner[1];
    local_54.inner[1] = _e207 + lane_5;
    uint _e211 = local_54.inner[0];
    local_55 = static_cast<uint>(_e211);
    uint _e215 = local_54.inner[1];
    float _e219 = input_3[static_cast<uint>(_e215)].inner[static_cast<uint>(0)];
    type_11 _e221 = output_1;
    local_56 = _e221;
    uint _e229 = local_56.inner[1];
    local_56.inner[1] = _e229 + static_cast<uint>(row_1 + 2u);
    uint _e233 = local_56.inner[0];
    local_57 = static_cast<uint>(_e233);
    uint _e237 = local_56.inner[1];
    output_3[static_cast<uint>(_e237)].inner[static_cast<uint>(0)] = naga_f2i32(_e219);
    type_11 _e241 = input_1;
    lane_3 = uint {};
    local_38 = uint {};
    local_39 = uint {};
    local_40 = float {};
    rows_5 = _e241;
    lane_3 = lane_5;
    type_11 _e253 = rows_5;
    uint _e254 = lane_3;
    local_38 = _e254;
    local_39 = static_cast<uint>(1);
    local_58 = _e253;
    uint _e260 = local_38;
    uint _e262 = local_58.inner[1];
    local_58.inner[1] = _e262 + _e260;
    uint _e266 = local_58.inner[0];
    local_59 = static_cast<uint>(_e266);
    uint _e270 = local_58.inner[1];
    uint _e273 = local_39;
    float _e275 = input_3[static_cast<uint>(_e270)].inner[_e273];
    local_40 = _e275;
    float _e277 = local_40;
    int _e278 = dependent_kind_1(_e277);
    type_11 _e279 = output_1;
    local_60 = _e279;
    uint _e287 = local_60.inner[1];
    local_60.inner[1] = _e287 + static_cast<uint>(row_1 + 2u);
    uint _e291 = local_60.inner[0];
    local_61 = static_cast<uint>(_e291);
    uint _e295 = local_60.inner[1];
    output_3[static_cast<uint>(_e295)].inner[static_cast<uint>(1)] = _e278;
}
