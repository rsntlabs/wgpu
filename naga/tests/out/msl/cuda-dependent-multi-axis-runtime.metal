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
    uint bytes = {};
    int local = {};
    type_21 rows = {};
    uint local_1 = {};
    uint local_2 = {};
    uint local_3 = {};
    uint local_4 = {};
    uint local_5 = {};
    uint local_6 = {};
    int local_7 = {};
    type_21 rows_1 = {};
    type_21 local_8 = {};
    uint local_9 = {};
    type_21 local_10 = {};
    uint local_11 = {};
    type_21 local_12 = {};
    uint local_13 = {};
    type_21 local_14 = {};
    uint local_15 = {};
    type_21 local_16 = {};
    uint local_17 = {};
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
    uint _e26 = cursor;
    cursor = _e26 + static_cast<uint>(1);
    local_1 = uint {};
    local_2 = uint {};
    local_3 = uint {};
    local_4 = uint {};
    local_5 = uint {};
    local_6 = uint {};
    local_7 = int {};
    rows = _e25;
    uint _e46 = rows.inner[1];
    rows.inner[1] = _e46 + _e26;
    type_21 _e50 = rows;
    local_1 = static_cast<uint>(0);
    local_2 = static_cast<uint>(1);
    local_3 = static_cast<uint>(as_type<int>(as_type<uint>(2) - as_type<uint>(1)));
    local_4 = static_cast<uint>(as_type<int>(as_type<uint>(3) - as_type<uint>(1)));
    local_5 = static_cast<uint>(as_type<int>(as_type<uint>(2) - as_type<uint>(1)));
    local_6 = static_cast<uint>(2);
    local_8 = _e50;
    uint _e76 = local_1;
    uint _e78 = local_8.inner[1];
    local_8.inner[1] = _e78 + _e76;
    uint _e82 = local_8.inner[0];
    local_9 = static_cast<uint>(_e82);
    uint _e86 = local_8.inner[1];
    uint _e90 = local_2;
    uint _e92 = local_3;
    uint _e94 = local_4;
    uint _e96 = local_5;
    uint _e98 = local_6;
    int _e100 = input_2[static_cast<uint>(_e86)].inner[_e90].inner[_e92].inner[_e94].inner[_e96].inner[_e98];
    local_7 = _e100;
    int sample = local_7;
    uint base = 1u + (lane * 3u);
    bytes = 288u;
    type_21 _e110 = output;
    local_10 = _e110;
    uint _e115 = local_10.inner[1];
    local_10.inner[1] = _e115 + base;
    uint _e119 = local_10.inner[0];
    local_11 = static_cast<uint>(_e119);
    uint _e123 = local_10.inner[1];
    output_2[static_cast<uint>(_e123)].inner[static_cast<uint>(0)] = sample;
    uint _e128 = cursor;
    type_21 _e130 = output;
    local_12 = _e130;
    uint _e135 = local_12.inner[1];
    local_12.inner[1] = _e135 + base;
    uint _e139 = local_12.inner[0];
    local_13 = static_cast<uint>(_e139);
    uint _e143 = local_12.inner[1];
    output_2[static_cast<uint>(_e143)].inner[static_cast<uint>(1)] = static_cast<int>(_e128);
    type_21 _e147 = input;
    rows_1 = _e147;
    local = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(10) * as_type<uint>(2))) + as_type<uint>(3));
    int _e155 = local;
    type_21 _e156 = output;
    local_14 = _e156;
    uint _e164 = local_14.inner[1];
    local_14.inner[1] = _e164 + static_cast<uint>(base + 1u);
    uint _e168 = local_14.inner[0];
    local_15 = static_cast<uint>(_e168);
    uint _e172 = local_14.inner[1];
    output_2[static_cast<uint>(_e172)].inner[static_cast<uint>(0)] = _e155;
    uint _e176 = bytes;
    type_21 _e178 = output;
    local_16 = _e178;
    uint _e186 = local_16.inner[1];
    local_16.inner[1] = _e186 + static_cast<uint>(base + 1u);
    uint _e190 = local_16.inner[0];
    local_17 = static_cast<uint>(_e190);
    uint _e194 = local_16.inner[1];
    output_2[static_cast<uint>(_e194)].inner[static_cast<uint>(1)] = static_cast<int>(_e176);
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
    uint bytes_1 = {};
    int local_18 = {};
    type_21 rows_2 = {};
    uint local_19 = {};
    uint local_20 = {};
    uint local_21 = {};
    uint local_22 = {};
    uint local_23 = {};
    uint local_24 = {};
    float local_25 = {};
    type_21 rows_3 = {};
    type_21 local_26 = {};
    uint local_27 = {};
    type_21 local_28 = {};
    uint local_29 = {};
    type_21 local_30 = {};
    uint local_31 = {};
    type_21 local_32 = {};
    uint local_33 = {};
    type_21 local_34 = {};
    uint local_35 = {};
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
    uint _e26 = cursor_1;
    cursor_1 = _e26 + static_cast<uint>(1);
    local_19 = uint {};
    local_20 = uint {};
    local_21 = uint {};
    local_22 = uint {};
    local_23 = uint {};
    local_24 = uint {};
    local_25 = float {};
    rows_2 = _e25;
    uint _e46 = rows_2.inner[1];
    rows_2.inner[1] = _e46 + _e26;
    type_21 _e50 = rows_2;
    local_19 = static_cast<uint>(0);
    local_20 = static_cast<uint>(1);
    local_21 = static_cast<uint>(as_type<int>(as_type<uint>(3) - as_type<uint>(1)));
    local_22 = static_cast<uint>(as_type<int>(as_type<uint>(2) - as_type<uint>(1)));
    local_23 = static_cast<uint>(as_type<int>(as_type<uint>(3) - as_type<uint>(1)));
    local_24 = static_cast<uint>(2);
    local_26 = _e50;
    uint _e76 = local_19;
    uint _e78 = local_26.inner[1];
    local_26.inner[1] = _e78 + _e76;
    uint _e82 = local_26.inner[0];
    local_27 = static_cast<uint>(_e82);
    uint _e86 = local_26.inner[1];
    uint _e90 = local_20;
    uint _e92 = local_21;
    uint _e94 = local_22;
    uint _e96 = local_23;
    uint _e98 = local_24;
    float _e100 = input_3[static_cast<uint>(_e86)].inner[_e90].inner[_e92].inner[_e94].inner[_e96].inner[_e98];
    local_25 = _e100;
    float sample_1 = local_25;
    uint base_1 = 1u + (lane_1 * 3u);
    bytes_1 = 432u;
    type_21 _e110 = output_1;
    local_28 = _e110;
    uint _e115 = local_28.inner[1];
    local_28.inner[1] = _e115 + base_1;
    uint _e119 = local_28.inner[0];
    local_29 = static_cast<uint>(_e119);
    uint _e123 = local_28.inner[1];
    output_3[static_cast<uint>(_e123)].inner[static_cast<uint>(0)] = sample_1;
    uint _e128 = cursor_1;
    type_21 _e130 = output_1;
    local_30 = _e130;
    uint _e135 = local_30.inner[1];
    local_30.inner[1] = _e135 + base_1;
    uint _e139 = local_30.inner[0];
    local_31 = static_cast<uint>(_e139);
    uint _e143 = local_30.inner[1];
    output_3[static_cast<uint>(_e143)].inner[static_cast<uint>(1)] = static_cast<float>(_e128);
    type_21 _e147 = input_1;
    rows_3 = _e147;
    local_18 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(10) * as_type<uint>(3))) + as_type<uint>(2));
    int _e155 = local_18;
    type_21 _e157 = output_1;
    local_32 = _e157;
    uint _e165 = local_32.inner[1];
    local_32.inner[1] = _e165 + static_cast<uint>(base_1 + 1u);
    uint _e169 = local_32.inner[0];
    local_33 = static_cast<uint>(_e169);
    uint _e173 = local_32.inner[1];
    output_3[static_cast<uint>(_e173)].inner[static_cast<uint>(0)] = static_cast<float>(_e155);
    uint _e177 = bytes_1;
    type_21 _e179 = output_1;
    local_34 = _e179;
    uint _e187 = local_34.inner[1];
    local_34.inner[1] = _e187 + static_cast<uint>(base_1 + 1u);
    uint _e191 = local_34.inner[0];
    local_35 = static_cast<uint>(_e191);
    uint _e195 = local_34.inner[1];
    output_3[static_cast<uint>(_e195)].inner[static_cast<uint>(1)] = static_cast<float>(_e177);
}
