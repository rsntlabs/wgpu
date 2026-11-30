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
    int inner[3];
};
struct type_4 {
    type_3 inner[1];
};
struct type_5 {
    type_4 inner[2];
};
struct type_6 {
    int inner[2];
};
struct type_8 {
    float inner[3];
};
struct type_9 {
    type_8 inner[4];
};
struct type_10 {
    type_9 inner[5];
};
struct type_11 {
    float inner[2];
};
typedef type_5 type_12[1];
typedef type_6 type_13[1];
struct type_14 {
    uint value;
    char _pad1[12];
};
typedef type_10 type_16[1];
typedef type_11 type_17[1];
struct type_18 {
    uint inner[2];
};
constant int Padding = 2;
constant bool Enabled = true;
constant uint Fallback = 1u;

struct global_extent_rows_int_0_Input {
};
kernel void global_extent_rows_int_0_(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_12 const& input_2 [[buffer(0)]]
, device type_13& output_2 [[buffer(1)]]
, constant type_14& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    bool local = {};
    uint local_1 = {};
    type_18 input = {};
    type_18 output = {};
    uint cursor = {};
    bool local_2 = {};
    uint local_3 = {};
    type_18 local_4 = {};
    type_18 row = {};
    uint bytes = {};
    uint slice_bytes = {};
    uint outer = {};
    uint inner = {};
    type_18 local_5 = {};
    type_18 local_6 = {};
    uint local_7 = {};
    uint local_8 = {};
    uint local_9 = {};
    type_18 local_10 = {};
    type_18 local_11 = {};
    uint local_12 = {};
    type_18 local_13 = {};
    uint local_14 = {};
    type_18 local_15 = {};
    uint local_16 = {};
    uint local_17 = {};
    type_18 local_18 = {};
    uint local_19 = {};
    uint local_20 = {};
    type_18 local_21 = {};
    uint local_22 = {};
    uint local_23 = {};
    type_18 local_24 = {};
    uint local_25 = {};
    uint local_26 = {};
    type_18 local_27 = {};
    uint local_28 = {};
    uint local_29 = {};
    input = type_18 {};
    input.inner[0] = 2u;
    input.inner[1] = 0u;
    output = type_18 {};
    output.inner[0] = 3u;
    output.inner[1] = 0u;
    uint count_2 = count.value;
    uint lane = (blockIdx.x * 4u) + threadIdx.x;
    if (lane >= count_2) {
        return;
    }
    cursor = lane;
    type_18 _e25 = input;
    local_4 = _e25;
    uint _e27 = cursor;
    cursor = _e27 + static_cast<uint>(1);
    type_18 _e31 = local_4;
    row = _e31;
    uint _e34 = row.inner[1];
    row.inner[1] = _e34 + _e27;
    bytes = 24u;
    slice_bytes = 12u;
    outer = 2u;
    inner = 1u;
    uint base = 1u + (lane * 3u);
    type_18 _e50 = row;
    local_6 = _e50;
    local_7 = static_cast<uint>(0);
    uint _e55 = outer;
    local_8 = static_cast<uint>(_e55 - 1u);
    uint _e60 = inner;
    local_9 = static_cast<uint>(_e60 - 1u);
    type_18 _e67 = local_6;
    local_15 = _e67;
    uint _e69 = local_7;
    uint _e71 = local_15.inner[1];
    local_15.inner[1] = _e71 + _e69;
    uint _e75 = local_15.inner[0];
    local_16 = static_cast<uint>(_e75);
    uint _e79 = local_15.inner[1];
    local_17 = static_cast<uint>(_e79);
    uint _e82 = local_17;
    uint _e85 = local_8;
    uint _e87 = local_9;
    int _e90 = input_2[_e82].inner[_e85].inner[_e87].inner[static_cast<uint>(2)];
    type_18 _e92 = output;
    local_5 = _e92;
    type_18 _e96 = local_5;
    local_18 = _e96;
    uint _e99 = local_18.inner[1];
    local_18.inner[1] = _e99 + base;
    uint _e103 = local_18.inner[0];
    local_19 = static_cast<uint>(_e103);
    uint _e107 = local_18.inner[1];
    local_20 = static_cast<uint>(_e107);
    uint _e110 = local_20;
    output_2[_e110].inner[static_cast<uint>(0)] = _e90;
    uint _e114 = cursor;
    type_18 _e116 = output;
    local_10 = _e116;
    type_18 _e120 = local_10;
    local_21 = _e120;
    uint _e123 = local_21.inner[1];
    local_21.inner[1] = _e123 + base;
    uint _e127 = local_21.inner[0];
    local_22 = static_cast<uint>(_e127);
    uint _e131 = local_21.inner[1];
    local_23 = static_cast<uint>(_e131);
    uint _e134 = local_23;
    output_2[_e134].inner[static_cast<uint>(1)] = static_cast<int>(_e114);
    uint _e137 = bytes;
    type_18 _e139 = output;
    local_11 = _e139;
    local_12 = static_cast<uint>(base + 1u);
    type_18 _e147 = local_11;
    local_24 = _e147;
    uint _e149 = local_12;
    uint _e151 = local_24.inner[1];
    local_24.inner[1] = _e151 + _e149;
    uint _e155 = local_24.inner[0];
    local_25 = static_cast<uint>(_e155);
    uint _e159 = local_24.inner[1];
    local_26 = static_cast<uint>(_e159);
    uint _e162 = local_26;
    output_2[_e162].inner[static_cast<uint>(0)] = static_cast<int>(_e137);
    uint _e165 = slice_bytes;
    type_18 _e167 = output;
    local_13 = _e167;
    local_14 = static_cast<uint>(base + 1u);
    type_18 _e175 = local_13;
    local_27 = _e175;
    uint _e177 = local_14;
    uint _e179 = local_27.inner[1];
    local_27.inner[1] = _e179 + _e177;
    uint _e183 = local_27.inner[0];
    local_28 = static_cast<uint>(_e183);
    uint _e187 = local_27.inner[1];
    local_29 = static_cast<uint>(_e187);
    uint _e190 = local_29;
    output_2[_e190].inner[static_cast<uint>(1)] = static_cast<int>(_e165);
}


struct global_extent_rows_float_3_Input {
};
kernel void global_extent_rows_float_3_(
  metal::uint3 blockIdx_1 [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx_1 [[thread_position_in_threadgroup]]
, device type_16 const& input_3 [[buffer(0)]]
, device type_17& output_3 [[buffer(1)]]
, constant type_14& count_1 [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    bool local_30 = {};
    uint local_31 = {};
    type_18 input_1 = {};
    type_18 output_1 = {};
    uint cursor_1 = {};
    bool local_32 = {};
    uint local_33 = {};
    type_18 local_34 = {};
    type_18 row_1 = {};
    uint bytes_1 = {};
    uint slice_bytes_1 = {};
    uint outer_1 = {};
    uint inner_1 = {};
    type_18 local_35 = {};
    type_18 local_36 = {};
    uint local_37 = {};
    uint local_38 = {};
    uint local_39 = {};
    type_18 local_40 = {};
    type_18 local_41 = {};
    uint local_42 = {};
    type_18 local_43 = {};
    uint local_44 = {};
    type_18 local_45 = {};
    uint local_46 = {};
    uint local_47 = {};
    type_18 local_48 = {};
    uint local_49 = {};
    uint local_50 = {};
    type_18 local_51 = {};
    uint local_52 = {};
    uint local_53 = {};
    type_18 local_54 = {};
    uint local_55 = {};
    uint local_56 = {};
    type_18 local_57 = {};
    uint local_58 = {};
    uint local_59 = {};
    input_1 = type_18 {};
    input_1.inner[0] = 2u;
    input_1.inner[1] = 0u;
    output_1 = type_18 {};
    output_1.inner[0] = 3u;
    output_1.inner[1] = 0u;
    uint count_3 = count_1.value;
    uint lane_1 = (blockIdx_1.x * 4u) + threadIdx_1.x;
    if (lane_1 >= count_3) {
        return;
    }
    cursor_1 = lane_1;
    type_18 _e25 = input_1;
    local_34 = _e25;
    uint _e27 = cursor_1;
    cursor_1 = _e27 + static_cast<uint>(1);
    type_18 _e31 = local_34;
    row_1 = _e31;
    uint _e34 = row_1.inner[1];
    row_1.inner[1] = _e34 + _e27;
    bytes_1 = 240u;
    slice_bytes_1 = 48u;
    outer_1 = 5u;
    inner_1 = 4u;
    uint base_1 = 1u + (lane_1 * 3u);
    type_18 _e50 = row_1;
    local_36 = _e50;
    local_37 = static_cast<uint>(0);
    uint _e55 = outer_1;
    local_38 = static_cast<uint>(_e55 - 1u);
    uint _e60 = inner_1;
    local_39 = static_cast<uint>(_e60 - 1u);
    type_18 _e67 = local_36;
    local_45 = _e67;
    uint _e69 = local_37;
    uint _e71 = local_45.inner[1];
    local_45.inner[1] = _e71 + _e69;
    uint _e75 = local_45.inner[0];
    local_46 = static_cast<uint>(_e75);
    uint _e79 = local_45.inner[1];
    local_47 = static_cast<uint>(_e79);
    uint _e82 = local_47;
    uint _e85 = local_38;
    uint _e87 = local_39;
    float _e90 = input_3[_e82].inner[_e85].inner[_e87].inner[static_cast<uint>(2)];
    type_18 _e92 = output_1;
    local_35 = _e92;
    type_18 _e96 = local_35;
    local_48 = _e96;
    uint _e99 = local_48.inner[1];
    local_48.inner[1] = _e99 + base_1;
    uint _e103 = local_48.inner[0];
    local_49 = static_cast<uint>(_e103);
    uint _e107 = local_48.inner[1];
    local_50 = static_cast<uint>(_e107);
    uint _e110 = local_50;
    output_3[_e110].inner[static_cast<uint>(0)] = _e90;
    uint _e114 = cursor_1;
    type_18 _e116 = output_1;
    local_40 = _e116;
    type_18 _e120 = local_40;
    local_51 = _e120;
    uint _e123 = local_51.inner[1];
    local_51.inner[1] = _e123 + base_1;
    uint _e127 = local_51.inner[0];
    local_52 = static_cast<uint>(_e127);
    uint _e131 = local_51.inner[1];
    local_53 = static_cast<uint>(_e131);
    uint _e134 = local_53;
    output_3[_e134].inner[static_cast<uint>(1)] = static_cast<float>(_e114);
    uint _e137 = bytes_1;
    type_18 _e139 = output_1;
    local_41 = _e139;
    local_42 = static_cast<uint>(base_1 + 1u);
    type_18 _e147 = local_41;
    local_54 = _e147;
    uint _e149 = local_42;
    uint _e151 = local_54.inner[1];
    local_54.inner[1] = _e151 + _e149;
    uint _e155 = local_54.inner[0];
    local_55 = static_cast<uint>(_e155);
    uint _e159 = local_54.inner[1];
    local_56 = static_cast<uint>(_e159);
    uint _e162 = local_56;
    output_3[_e162].inner[static_cast<uint>(0)] = static_cast<float>(_e137);
    uint _e165 = slice_bytes_1;
    type_18 _e167 = output_1;
    local_43 = _e167;
    local_44 = static_cast<uint>(base_1 + 1u);
    type_18 _e175 = local_43;
    local_57 = _e175;
    uint _e177 = local_44;
    uint _e179 = local_57.inner[1];
    local_57.inner[1] = _e179 + _e177;
    uint _e183 = local_57.inner[0];
    local_58 = static_cast<uint>(_e183);
    uint _e187 = local_57.inner[1];
    local_59 = static_cast<uint>(_e187);
    uint _e190 = local_59;
    output_3[_e190].inner[static_cast<uint>(1)] = static_cast<float>(_e165);
}
