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

struct type_1 {
    int inner[3];
};
struct type_2 {
    int inner[2];
};
typedef type_1 type_4[1];
typedef type_2 type_5[1];
struct type_6 {
    uint value;
    char _pad1[12];
};
struct type_8 {
    uint inner[2];
};

struct grouped_template_rows_7_Input {
};
kernel void grouped_template_rows_7_(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_4 const& input_2 [[buffer(0)]]
, device type_5& output_2 [[buffer(1)]]
, constant type_6& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    type_8 input = {};
    type_8 output = {};
    uint cursor = {};
    type_8 rows = {};
    uint local = {};
    uint local_1 = {};
    int local_2 = {};
    type_8 rows_1 = {};
    uint lane = {};
    uint local_3 = {};
    uint local_4 = {};
    int local_5 = {};
    type_8 local_6 = {};
    uint local_7 = {};
    type_8 local_8 = {};
    uint local_9 = {};
    type_8 local_10 = {};
    uint local_11 = {};
    type_8 local_12 = {};
    uint local_13 = {};
    type_8 local_14 = {};
    uint local_15 = {};
    type_8 local_16 = {};
    uint local_17 = {};
    type_8 local_18 = {};
    uint local_19 = {};
    input = type_8 {};
    input.inner[0] = 2u;
    input.inner[1] = 0u;
    output = type_8 {};
    output.inner[0] = 3u;
    output.inner[1] = 0u;
    uint count_2 = count.value;
    uint lane_2 = (blockIdx.x * 4u) + threadIdx.x;
    if (lane_2 >= count_2) {
        return;
    }
    uint row = 1u + (lane_2 * 3u);
    cursor = lane_2;
    type_8 _e29 = input;
    local = uint {};
    local_1 = uint {};
    local_2 = int {};
    rows = _e29;
    type_8 _e38 = rows;
    uint _e39 = cursor;
    cursor = _e39 + static_cast<uint>(1);
    local = static_cast<uint>(_e39);
    local_1 = static_cast<uint>(2);
    local_6 = _e38;
    uint _e49 = local;
    uint _e51 = local_6.inner[1];
    local_6.inner[1] = _e51 + _e49;
    uint _e55 = local_6.inner[0];
    local_7 = static_cast<uint>(_e55);
    uint _e59 = local_6.inner[1];
    uint _e63 = local_1;
    int _e65 = input_2[static_cast<uint>(_e59)].inner[_e63];
    local_2 = _e65;
    int _e67 = local_2;
    type_8 _e71 = output;
    local_8 = _e71;
    uint _e76 = local_8.inner[1];
    local_8.inner[1] = _e76 + row;
    uint _e80 = local_8.inner[0];
    local_9 = static_cast<uint>(_e80);
    uint _e84 = local_8.inner[1];
    output_2[static_cast<uint>(_e84)].inner[static_cast<uint>(0)] = as_type<int>(as_type<uint>(_e67) + as_type<uint>(7));
    type_8 _e89 = input;
    lane = uint {};
    local_3 = uint {};
    local_4 = uint {};
    local_5 = int {};
    rows_1 = _e89;
    lane = lane_2;
    type_8 _e101 = rows_1;
    uint _e102 = lane;
    local_3 = _e102;
    local_4 = static_cast<uint>(1);
    local_10 = _e101;
    uint _e108 = local_3;
    uint _e110 = local_10.inner[1];
    local_10.inner[1] = _e110 + _e108;
    uint _e114 = local_10.inner[0];
    local_11 = static_cast<uint>(_e114);
    uint _e118 = local_10.inner[1];
    uint _e121 = local_4;
    int _e123 = input_2[static_cast<uint>(_e118)].inner[_e121];
    local_5 = _e123;
    int _e125 = local_5;
    type_8 _e128 = output;
    local_12 = _e128;
    uint _e133 = local_12.inner[1];
    local_12.inner[1] = _e133 + row;
    uint _e137 = local_12.inner[0];
    local_13 = static_cast<uint>(_e137);
    uint _e141 = local_12.inner[1];
    output_2[static_cast<uint>(_e141)].inner[static_cast<uint>(1)] = as_type<int>(as_type<uint>(_e125) + as_type<uint>(7));
    type_8 _e145 = input;
    local_14 = _e145;
    uint _e150 = local_14.inner[1];
    local_14.inner[1] = _e150 + lane_2;
    uint _e154 = local_14.inner[0];
    local_15 = static_cast<uint>(_e154);
    uint _e158 = local_14.inner[1];
    int _e162 = input_2[static_cast<uint>(_e158)].inner[static_cast<uint>(0)];
    type_8 _e163 = output;
    local_16 = _e163;
    uint _e171 = local_16.inner[1];
    local_16.inner[1] = _e171 + static_cast<uint>(row + 1u);
    uint _e175 = local_16.inner[0];
    local_17 = static_cast<uint>(_e175);
    uint _e179 = local_16.inner[1];
    output_2[static_cast<uint>(_e179)].inner[static_cast<uint>(0)] = _e162;
    uint _e183 = cursor;
    type_8 _e185 = output;
    local_18 = _e185;
    uint _e193 = local_18.inner[1];
    local_18.inner[1] = _e193 + static_cast<uint>(row + 1u);
    uint _e197 = local_18.inner[0];
    local_19 = static_cast<uint>(_e197);
    uint _e201 = local_18.inner[1];
    output_2[static_cast<uint>(_e201)].inner[static_cast<uint>(1)] = static_cast<int>(_e183);
}


struct grouped_template_rows_11_Input {
};
kernel void grouped_template_rows_11_(
  metal::uint3 blockIdx_1 [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx_1 [[thread_position_in_threadgroup]]
, device type_4 const& input_3 [[buffer(0)]]
, device type_5& output_3 [[buffer(1)]]
, constant type_6& count_1 [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    type_8 input_1 = {};
    type_8 output_1 = {};
    uint cursor_1 = {};
    type_8 rows_2 = {};
    uint local_20 = {};
    uint local_21 = {};
    int local_22 = {};
    type_8 rows_3 = {};
    uint lane_1 = {};
    uint local_23 = {};
    uint local_24 = {};
    int local_25 = {};
    type_8 local_26 = {};
    uint local_27 = {};
    type_8 local_28 = {};
    uint local_29 = {};
    type_8 local_30 = {};
    uint local_31 = {};
    type_8 local_32 = {};
    uint local_33 = {};
    type_8 local_34 = {};
    uint local_35 = {};
    type_8 local_36 = {};
    uint local_37 = {};
    type_8 local_38 = {};
    uint local_39 = {};
    input_1 = type_8 {};
    input_1.inner[0] = 2u;
    input_1.inner[1] = 0u;
    output_1 = type_8 {};
    output_1.inner[0] = 3u;
    output_1.inner[1] = 0u;
    uint count_3 = count_1.value;
    uint lane_3 = (blockIdx_1.x * 4u) + threadIdx_1.x;
    if (lane_3 >= count_3) {
        return;
    }
    uint row_1 = 1u + (lane_3 * 3u);
    cursor_1 = lane_3;
    type_8 _e29 = input_1;
    local_20 = uint {};
    local_21 = uint {};
    local_22 = int {};
    rows_2 = _e29;
    type_8 _e38 = rows_2;
    uint _e39 = cursor_1;
    cursor_1 = _e39 + static_cast<uint>(1);
    local_20 = static_cast<uint>(_e39);
    local_21 = static_cast<uint>(2);
    local_26 = _e38;
    uint _e49 = local_20;
    uint _e51 = local_26.inner[1];
    local_26.inner[1] = _e51 + _e49;
    uint _e55 = local_26.inner[0];
    local_27 = static_cast<uint>(_e55);
    uint _e59 = local_26.inner[1];
    uint _e63 = local_21;
    int _e65 = input_3[static_cast<uint>(_e59)].inner[_e63];
    local_22 = _e65;
    int _e67 = local_22;
    type_8 _e71 = output_1;
    local_28 = _e71;
    uint _e76 = local_28.inner[1];
    local_28.inner[1] = _e76 + row_1;
    uint _e80 = local_28.inner[0];
    local_29 = static_cast<uint>(_e80);
    uint _e84 = local_28.inner[1];
    output_3[static_cast<uint>(_e84)].inner[static_cast<uint>(0)] = as_type<int>(as_type<uint>(_e67) + as_type<uint>(11));
    type_8 _e89 = input_1;
    lane_1 = uint {};
    local_23 = uint {};
    local_24 = uint {};
    local_25 = int {};
    rows_3 = _e89;
    lane_1 = lane_3;
    type_8 _e101 = rows_3;
    uint _e102 = lane_1;
    local_23 = _e102;
    local_24 = static_cast<uint>(1);
    local_30 = _e101;
    uint _e108 = local_23;
    uint _e110 = local_30.inner[1];
    local_30.inner[1] = _e110 + _e108;
    uint _e114 = local_30.inner[0];
    local_31 = static_cast<uint>(_e114);
    uint _e118 = local_30.inner[1];
    uint _e121 = local_24;
    int _e123 = input_3[static_cast<uint>(_e118)].inner[_e121];
    local_25 = _e123;
    int _e125 = local_25;
    type_8 _e128 = output_1;
    local_32 = _e128;
    uint _e133 = local_32.inner[1];
    local_32.inner[1] = _e133 + row_1;
    uint _e137 = local_32.inner[0];
    local_33 = static_cast<uint>(_e137);
    uint _e141 = local_32.inner[1];
    output_3[static_cast<uint>(_e141)].inner[static_cast<uint>(1)] = as_type<int>(as_type<uint>(_e125) + as_type<uint>(11));
    type_8 _e145 = input_1;
    local_34 = _e145;
    uint _e150 = local_34.inner[1];
    local_34.inner[1] = _e150 + lane_3;
    uint _e154 = local_34.inner[0];
    local_35 = static_cast<uint>(_e154);
    uint _e158 = local_34.inner[1];
    int _e162 = input_3[static_cast<uint>(_e158)].inner[static_cast<uint>(0)];
    type_8 _e163 = output_1;
    local_36 = _e163;
    uint _e171 = local_36.inner[1];
    local_36.inner[1] = _e171 + static_cast<uint>(row_1 + 1u);
    uint _e175 = local_36.inner[0];
    local_37 = static_cast<uint>(_e175);
    uint _e179 = local_36.inner[1];
    output_3[static_cast<uint>(_e179)].inner[static_cast<uint>(0)] = _e162;
    uint _e183 = cursor_1;
    type_8 _e185 = output_1;
    local_38 = _e185;
    uint _e193 = local_38.inner[1];
    local_38.inner[1] = _e193 + static_cast<uint>(row_1 + 1u);
    uint _e197 = local_38.inner[0];
    local_39 = static_cast<uint>(_e197);
    uint _e201 = local_38.inner[1];
    output_3[static_cast<uint>(_e201)].inner[static_cast<uint>(1)] = static_cast<int>(_e183);
}
