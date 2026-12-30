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
    int inner[2];
};
struct type_3 {
    int inner[3];
};
struct type_4 {
    int inner[4];
};
typedef type_3 type_5[1];
typedef type_1 type_6[1];
struct type_7 {
    uint value;
    char _pad1[12];
};
typedef type_4 type_9[1];
struct type_10 {
    uint inner[2];
};

struct bound_rows_3_Input {
};
kernel void bound_rows_3_(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_5 const& input_2 [[buffer(0)]]
, device type_6& output_2 [[buffer(1)]]
, constant type_7& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    type_10 input = {};
    type_10 output = {};
    uint cursor = {};
    type_10 row = {};
    uint bytes = {};
    uint local = {};
    uint local_1 = {};
    uint local_2 = {};
    uint local_3 = {};
    type_10 local_4 = {};
    uint local_5 = {};
    type_10 local_6 = {};
    uint local_7 = {};
    type_10 local_8 = {};
    uint local_9 = {};
    type_10 local_10 = {};
    uint local_11 = {};
    type_10 local_12 = {};
    uint local_13 = {};
    type_10 local_14 = {};
    uint local_15 = {};
    type_10 local_16 = {};
    uint local_17 = {};
    type_10 local_18 = {};
    uint local_19 = {};
    type_10 local_20 = {};
    uint local_21 = {};
    input = type_10 {};
    input.inner[0] = 2u;
    input.inner[1] = 0u;
    output = type_10 {};
    output.inner[0] = 3u;
    output.inner[1] = 0u;
    uint count_2 = count.value;
    uint lane = (blockIdx.x * 4u) + threadIdx.x;
    if (lane >= count_2) {
        return;
    }
    cursor = lane;
    type_10 _e25 = input;
    uint _e26 = cursor;
    cursor = _e26 + static_cast<uint>(1);
    row = _e25;
    uint _e32 = row.inner[1];
    row.inner[1] = _e32 + _e26;
    bytes = 12u;
    uint base = 1u + (lane * 4u);
    type_10 _e42 = row;
    local = static_cast<uint>(0);
    local_1 = static_cast<uint>(as_type<int>(as_type<uint>(3) - as_type<uint>(1)));
    local_4 = _e42;
    uint _e52 = local;
    uint _e54 = local_4.inner[1];
    local_4.inner[1] = _e54 + _e52;
    uint _e58 = local_4.inner[0];
    local_5 = static_cast<uint>(_e58);
    uint _e62 = local_4.inner[1];
    uint _e66 = local_1;
    int _e68 = input_2[static_cast<uint>(_e62)].inner[_e66];
    type_10 _e70 = output;
    local_6 = _e70;
    uint _e75 = local_6.inner[1];
    local_6.inner[1] = _e75 + base;
    uint _e79 = local_6.inner[0];
    local_7 = static_cast<uint>(_e79);
    uint _e83 = local_6.inner[1];
    output_2[static_cast<uint>(_e83)].inner[static_cast<uint>(0)] = _e68;
    type_10 _e88 = row;
    local_2 = static_cast<uint>(0);
    local_8 = _e88;
    uint _e95 = local_2;
    uint _e97 = local_8.inner[1];
    local_8.inner[1] = _e97 + _e95;
    uint _e101 = local_8.inner[0];
    local_9 = static_cast<uint>(_e101);
    uint _e105 = local_8.inner[1];
    int _e109 = input_2[static_cast<uint>(_e105)].inner[static_cast<uint>(0)];
    type_10 _e110 = output;
    local_10 = _e110;
    uint _e115 = local_10.inner[1];
    local_10.inner[1] = _e115 + base;
    uint _e119 = local_10.inner[0];
    local_11 = static_cast<uint>(_e119);
    uint _e123 = local_10.inner[1];
    output_2[static_cast<uint>(_e123)].inner[static_cast<uint>(1)] = _e109;
    uint _e127 = cursor;
    type_10 _e129 = output;
    local_12 = _e129;
    uint _e137 = local_12.inner[1];
    local_12.inner[1] = _e137 + static_cast<uint>(base + 1u);
    uint _e141 = local_12.inner[0];
    local_13 = static_cast<uint>(_e141);
    uint _e145 = local_12.inner[1];
    output_2[static_cast<uint>(_e145)].inner[static_cast<uint>(0)] = static_cast<int>(_e127);
    type_10 _e149 = output;
    local_14 = _e149;
    uint _e157 = local_14.inner[1];
    local_14.inner[1] = _e157 + static_cast<uint>(base + 1u);
    uint _e161 = local_14.inner[0];
    local_15 = static_cast<uint>(_e161);
    uint _e165 = local_14.inner[1];
    output_2[static_cast<uint>(_e165)].inner[static_cast<uint>(1)] = 3;
    uint _e170 = bytes;
    type_10 _e172 = output;
    local_16 = _e172;
    uint _e180 = local_16.inner[1];
    local_16.inner[1] = _e180 + static_cast<uint>(base + 2u);
    uint _e184 = local_16.inner[0];
    local_17 = static_cast<uint>(_e184);
    uint _e188 = local_16.inner[1];
    output_2[static_cast<uint>(_e188)].inner[static_cast<uint>(0)] = static_cast<int>(_e170);
    type_10 _e192 = row;
    local_3 = static_cast<uint>(0);
    local_18 = _e192;
    uint _e199 = local_3;
    uint _e201 = local_18.inner[1];
    local_18.inner[1] = _e201 + _e199;
    uint _e205 = local_18.inner[0];
    local_19 = static_cast<uint>(_e205);
    uint _e209 = local_18.inner[1];
    int _e213 = input_2[static_cast<uint>(_e209)].inner[static_cast<uint>(1)];
    type_10 _e214 = output;
    local_20 = _e214;
    uint _e222 = local_20.inner[1];
    local_20.inner[1] = _e222 + static_cast<uint>(base + 2u);
    uint _e226 = local_20.inner[0];
    local_21 = static_cast<uint>(_e226);
    uint _e230 = local_20.inner[1];
    output_2[static_cast<uint>(_e230)].inner[static_cast<uint>(1)] = _e213;
}


struct bound_rows_4_Input {
};
kernel void bound_rows_4_(
  metal::uint3 blockIdx_1 [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx_1 [[thread_position_in_threadgroup]]
, device type_9 const& input_3 [[buffer(0)]]
, device type_6& output_3 [[buffer(1)]]
, constant type_7& count_1 [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    type_10 input_1 = {};
    type_10 output_1 = {};
    uint cursor_1 = {};
    type_10 row_1 = {};
    uint bytes_1 = {};
    uint local_22 = {};
    uint local_23 = {};
    uint local_24 = {};
    uint local_25 = {};
    type_10 local_26 = {};
    uint local_27 = {};
    type_10 local_28 = {};
    uint local_29 = {};
    type_10 local_30 = {};
    uint local_31 = {};
    type_10 local_32 = {};
    uint local_33 = {};
    type_10 local_34 = {};
    uint local_35 = {};
    type_10 local_36 = {};
    uint local_37 = {};
    type_10 local_38 = {};
    uint local_39 = {};
    type_10 local_40 = {};
    uint local_41 = {};
    type_10 local_42 = {};
    uint local_43 = {};
    input_1 = type_10 {};
    input_1.inner[0] = 2u;
    input_1.inner[1] = 0u;
    output_1 = type_10 {};
    output_1.inner[0] = 3u;
    output_1.inner[1] = 0u;
    uint count_3 = count_1.value;
    uint lane_1 = (blockIdx_1.x * 4u) + threadIdx_1.x;
    if (lane_1 >= count_3) {
        return;
    }
    cursor_1 = lane_1;
    type_10 _e25 = input_1;
    uint _e26 = cursor_1;
    cursor_1 = _e26 + static_cast<uint>(1);
    row_1 = _e25;
    uint _e32 = row_1.inner[1];
    row_1.inner[1] = _e32 + _e26;
    bytes_1 = 16u;
    uint base_1 = 1u + (lane_1 * 4u);
    type_10 _e42 = row_1;
    local_22 = static_cast<uint>(0);
    local_23 = static_cast<uint>(as_type<int>(as_type<uint>(4) - as_type<uint>(1)));
    local_26 = _e42;
    uint _e52 = local_22;
    uint _e54 = local_26.inner[1];
    local_26.inner[1] = _e54 + _e52;
    uint _e58 = local_26.inner[0];
    local_27 = static_cast<uint>(_e58);
    uint _e62 = local_26.inner[1];
    uint _e66 = local_23;
    int _e68 = input_3[static_cast<uint>(_e62)].inner[_e66];
    type_10 _e70 = output_1;
    local_28 = _e70;
    uint _e75 = local_28.inner[1];
    local_28.inner[1] = _e75 + base_1;
    uint _e79 = local_28.inner[0];
    local_29 = static_cast<uint>(_e79);
    uint _e83 = local_28.inner[1];
    output_3[static_cast<uint>(_e83)].inner[static_cast<uint>(0)] = _e68;
    type_10 _e88 = row_1;
    local_24 = static_cast<uint>(0);
    local_30 = _e88;
    uint _e95 = local_24;
    uint _e97 = local_30.inner[1];
    local_30.inner[1] = _e97 + _e95;
    uint _e101 = local_30.inner[0];
    local_31 = static_cast<uint>(_e101);
    uint _e105 = local_30.inner[1];
    int _e109 = input_3[static_cast<uint>(_e105)].inner[static_cast<uint>(0)];
    type_10 _e110 = output_1;
    local_32 = _e110;
    uint _e115 = local_32.inner[1];
    local_32.inner[1] = _e115 + base_1;
    uint _e119 = local_32.inner[0];
    local_33 = static_cast<uint>(_e119);
    uint _e123 = local_32.inner[1];
    output_3[static_cast<uint>(_e123)].inner[static_cast<uint>(1)] = _e109;
    uint _e127 = cursor_1;
    type_10 _e129 = output_1;
    local_34 = _e129;
    uint _e137 = local_34.inner[1];
    local_34.inner[1] = _e137 + static_cast<uint>(base_1 + 1u);
    uint _e141 = local_34.inner[0];
    local_35 = static_cast<uint>(_e141);
    uint _e145 = local_34.inner[1];
    output_3[static_cast<uint>(_e145)].inner[static_cast<uint>(0)] = static_cast<int>(_e127);
    type_10 _e149 = output_1;
    local_36 = _e149;
    uint _e157 = local_36.inner[1];
    local_36.inner[1] = _e157 + static_cast<uint>(base_1 + 1u);
    uint _e161 = local_36.inner[0];
    local_37 = static_cast<uint>(_e161);
    uint _e165 = local_36.inner[1];
    output_3[static_cast<uint>(_e165)].inner[static_cast<uint>(1)] = 4;
    uint _e170 = bytes_1;
    type_10 _e172 = output_1;
    local_38 = _e172;
    uint _e180 = local_38.inner[1];
    local_38.inner[1] = _e180 + static_cast<uint>(base_1 + 2u);
    uint _e184 = local_38.inner[0];
    local_39 = static_cast<uint>(_e184);
    uint _e188 = local_38.inner[1];
    output_3[static_cast<uint>(_e188)].inner[static_cast<uint>(0)] = static_cast<int>(_e170);
    type_10 _e192 = row_1;
    local_25 = static_cast<uint>(0);
    local_40 = _e192;
    uint _e199 = local_25;
    uint _e201 = local_40.inner[1];
    local_40.inner[1] = _e201 + _e199;
    uint _e205 = local_40.inner[0];
    local_41 = static_cast<uint>(_e205);
    uint _e209 = local_40.inner[1];
    int _e213 = input_3[static_cast<uint>(_e209)].inner[static_cast<uint>(1)];
    type_10 _e214 = output_1;
    local_42 = _e214;
    uint _e222 = local_42.inner[1];
    local_42.inner[1] = _e222 + static_cast<uint>(base_1 + 2u);
    uint _e226 = local_42.inner[0];
    local_43 = static_cast<uint>(_e226);
    uint _e230 = local_42.inner[1];
    output_3[static_cast<uint>(_e230)].inner[static_cast<uint>(1)] = _e213;
}
