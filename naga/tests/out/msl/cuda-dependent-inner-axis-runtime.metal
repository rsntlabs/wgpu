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
    uint bytes = {};
    int local = {};
    type_17 rows = {};
    uint local_1 = {};
    uint local_2 = {};
    uint local_3 = {};
    uint local_4 = {};
    int local_5 = {};
    type_17 rows_1 = {};
    type_17 local_6 = {};
    uint local_7 = {};
    type_17 local_8 = {};
    uint local_9 = {};
    type_17 local_10 = {};
    uint local_11 = {};
    type_17 local_12 = {};
    uint local_13 = {};
    type_17 local_14 = {};
    uint local_15 = {};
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
    local_1 = uint {};
    local_2 = uint {};
    local_3 = uint {};
    local_4 = uint {};
    local_5 = int {};
    rows = _e25;
    uint _e42 = rows.inner[1];
    rows.inner[1] = _e42 + _e26;
    type_17 _e46 = rows;
    local_1 = static_cast<uint>(0);
    local_2 = static_cast<uint>(1);
    local_3 = static_cast<uint>(as_type<int>(as_type<uint>(3) - as_type<uint>(1)));
    local_4 = static_cast<uint>(2);
    local_6 = _e46;
    uint _e62 = local_1;
    uint _e64 = local_6.inner[1];
    local_6.inner[1] = _e64 + _e62;
    uint _e68 = local_6.inner[0];
    local_7 = static_cast<uint>(_e68);
    uint _e72 = local_6.inner[1];
    uint _e76 = local_2;
    uint _e78 = local_3;
    uint _e80 = local_4;
    int _e82 = input_2[static_cast<uint>(_e72)].inner[_e76].inner[_e78].inner[_e80];
    local_5 = _e82;
    int sample = local_5;
    uint base = 1u + (lane * 3u);
    bytes = 72u;
    type_17 _e92 = output;
    local_8 = _e92;
    uint _e97 = local_8.inner[1];
    local_8.inner[1] = _e97 + base;
    uint _e101 = local_8.inner[0];
    local_9 = static_cast<uint>(_e101);
    uint _e105 = local_8.inner[1];
    output_2[static_cast<uint>(_e105)].inner[static_cast<uint>(0)] = sample;
    uint _e110 = cursor;
    type_17 _e112 = output;
    local_10 = _e112;
    uint _e117 = local_10.inner[1];
    local_10.inner[1] = _e117 + base;
    uint _e121 = local_10.inner[0];
    local_11 = static_cast<uint>(_e121);
    uint _e125 = local_10.inner[1];
    output_2[static_cast<uint>(_e125)].inner[static_cast<uint>(1)] = static_cast<int>(_e110);
    type_17 _e129 = input;
    rows_1 = _e129;
    local = 3;
    int _e133 = local;
    type_17 _e134 = output;
    local_12 = _e134;
    uint _e142 = local_12.inner[1];
    local_12.inner[1] = _e142 + static_cast<uint>(base + 1u);
    uint _e146 = local_12.inner[0];
    local_13 = static_cast<uint>(_e146);
    uint _e150 = local_12.inner[1];
    output_2[static_cast<uint>(_e150)].inner[static_cast<uint>(0)] = _e133;
    uint _e154 = bytes;
    type_17 _e156 = output;
    local_14 = _e156;
    uint _e164 = local_14.inner[1];
    local_14.inner[1] = _e164 + static_cast<uint>(base + 1u);
    uint _e168 = local_14.inner[0];
    local_15 = static_cast<uint>(_e168);
    uint _e172 = local_14.inner[1];
    output_2[static_cast<uint>(_e172)].inner[static_cast<uint>(1)] = static_cast<int>(_e154);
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
    uint bytes_1 = {};
    int local_16 = {};
    type_17 rows_2 = {};
    uint local_17 = {};
    uint local_18 = {};
    uint local_19 = {};
    uint local_20 = {};
    float local_21 = {};
    type_17 rows_3 = {};
    type_17 local_22 = {};
    uint local_23 = {};
    type_17 local_24 = {};
    uint local_25 = {};
    type_17 local_26 = {};
    uint local_27 = {};
    type_17 local_28 = {};
    uint local_29 = {};
    type_17 local_30 = {};
    uint local_31 = {};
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
    local_17 = uint {};
    local_18 = uint {};
    local_19 = uint {};
    local_20 = uint {};
    local_21 = float {};
    rows_2 = _e25;
    uint _e42 = rows_2.inner[1];
    rows_2.inner[1] = _e42 + _e26;
    type_17 _e46 = rows_2;
    local_17 = static_cast<uint>(0);
    local_18 = static_cast<uint>(1);
    local_19 = static_cast<uint>(as_type<int>(as_type<uint>(4) - as_type<uint>(1)));
    local_20 = static_cast<uint>(2);
    local_22 = _e46;
    uint _e62 = local_17;
    uint _e64 = local_22.inner[1];
    local_22.inner[1] = _e64 + _e62;
    uint _e68 = local_22.inner[0];
    local_23 = static_cast<uint>(_e68);
    uint _e72 = local_22.inner[1];
    uint _e76 = local_18;
    uint _e78 = local_19;
    uint _e80 = local_20;
    float _e82 = input_3[static_cast<uint>(_e72)].inner[_e76].inner[_e78].inner[_e80];
    local_21 = _e82;
    float sample_1 = local_21;
    uint base_1 = 1u + (lane_1 * 3u);
    bytes_1 = 96u;
    type_17 _e92 = output_1;
    local_24 = _e92;
    uint _e97 = local_24.inner[1];
    local_24.inner[1] = _e97 + base_1;
    uint _e101 = local_24.inner[0];
    local_25 = static_cast<uint>(_e101);
    uint _e105 = local_24.inner[1];
    output_3[static_cast<uint>(_e105)].inner[static_cast<uint>(0)] = sample_1;
    uint _e110 = cursor_1;
    type_17 _e112 = output_1;
    local_26 = _e112;
    uint _e117 = local_26.inner[1];
    local_26.inner[1] = _e117 + base_1;
    uint _e121 = local_26.inner[0];
    local_27 = static_cast<uint>(_e121);
    uint _e125 = local_26.inner[1];
    output_3[static_cast<uint>(_e125)].inner[static_cast<uint>(1)] = static_cast<float>(_e110);
    type_17 _e129 = input_1;
    rows_3 = _e129;
    local_16 = 4;
    int _e133 = local_16;
    type_17 _e135 = output_1;
    local_28 = _e135;
    uint _e143 = local_28.inner[1];
    local_28.inner[1] = _e143 + static_cast<uint>(base_1 + 1u);
    uint _e147 = local_28.inner[0];
    local_29 = static_cast<uint>(_e147);
    uint _e151 = local_28.inner[1];
    output_3[static_cast<uint>(_e151)].inner[static_cast<uint>(0)] = static_cast<float>(_e133);
    uint _e155 = bytes_1;
    type_17 _e157 = output_1;
    local_30 = _e157;
    uint _e165 = local_30.inner[1];
    local_30.inner[1] = _e165 + static_cast<uint>(base_1 + 1u);
    uint _e169 = local_30.inner[0];
    local_31 = static_cast<uint>(_e169);
    uint _e173 = local_30.inner[1];
    output_3[static_cast<uint>(_e173)].inner[static_cast<uint>(1)] = static_cast<float>(_e155);
}
