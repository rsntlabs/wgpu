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
    type_3 inner[4];
};
struct type_5 {
    int inner[2];
};
struct type_8 {
    float inner[3];
};
struct type_9 {
    type_8 inner[3];
};
struct type_10 {
    type_9 inner[2];
};
struct type_11 {
    float inner[2];
};
typedef type_4 type_12[1];
typedef type_5 type_13[1];
struct type_14 {
    uint value;
    char _pad1[12];
};
typedef type_10 type_16[1];
typedef type_11 type_17[1];
struct type_18 {
    uint inner[2];
};

struct conditional_extent_rows_int_0_Input {
};
kernel void conditional_extent_rows_int_0_(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_12 const& input_2 [[buffer(0)]]
, device type_13& output_2 [[buffer(1)]]
, constant type_14& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    int local = {};
    bool local_1 = {};
    int local_2 = {};
    type_18 input = {};
    type_18 output = {};
    uint cursor = {};
    int local_3 = {};
    bool local_4 = {};
    int local_5 = {};
    type_18 local_6 = {};
    type_18 row = {};
    uint bytes = {};
    uint slice_bytes = {};
    uint outer = {};
    uint inner = {};
    type_18 local_7 = {};
    type_18 local_8 = {};
    uint local_9 = {};
    uint local_10 = {};
    uint local_11 = {};
    type_18 local_12 = {};
    type_18 local_13 = {};
    uint local_14 = {};
    type_18 local_15 = {};
    uint local_16 = {};
    type_18 local_17 = {};
    uint local_18 = {};
    uint local_19 = {};
    type_18 local_20 = {};
    uint local_21 = {};
    uint local_22 = {};
    type_18 local_23 = {};
    uint local_24 = {};
    uint local_25 = {};
    type_18 local_26 = {};
    uint local_27 = {};
    uint local_28 = {};
    type_18 local_29 = {};
    uint local_30 = {};
    uint local_31 = {};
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
    local_6 = _e25;
    uint _e27 = cursor;
    cursor = _e27 + static_cast<uint>(1);
    type_18 _e31 = local_6;
    row = _e31;
    uint _e34 = row.inner[1];
    row.inner[1] = _e34 + _e27;
    bytes = 96u;
    slice_bytes = 24u;
    outer = 4u;
    inner = 2u;
    uint base = 1u + (lane * 3u);
    type_18 _e50 = row;
    local_8 = _e50;
    local_9 = static_cast<uint>(0);
    uint _e55 = outer;
    local_10 = static_cast<uint>(_e55 - 1u);
    uint _e60 = inner;
    local_11 = static_cast<uint>(_e60 - 1u);
    type_18 _e67 = local_8;
    local_17 = _e67;
    uint _e69 = local_9;
    uint _e71 = local_17.inner[1];
    local_17.inner[1] = _e71 + _e69;
    uint _e75 = local_17.inner[0];
    local_18 = static_cast<uint>(_e75);
    uint _e79 = local_17.inner[1];
    local_19 = static_cast<uint>(_e79);
    uint _e82 = local_19;
    uint _e85 = local_10;
    uint _e87 = local_11;
    int _e90 = input_2[_e82].inner[_e85].inner[_e87].inner[static_cast<uint>(2)];
    type_18 _e92 = output;
    local_7 = _e92;
    type_18 _e96 = local_7;
    local_20 = _e96;
    uint _e99 = local_20.inner[1];
    local_20.inner[1] = _e99 + base;
    uint _e103 = local_20.inner[0];
    local_21 = static_cast<uint>(_e103);
    uint _e107 = local_20.inner[1];
    local_22 = static_cast<uint>(_e107);
    uint _e110 = local_22;
    output_2[_e110].inner[static_cast<uint>(0)] = _e90;
    uint _e114 = cursor;
    type_18 _e116 = output;
    local_12 = _e116;
    type_18 _e120 = local_12;
    local_23 = _e120;
    uint _e123 = local_23.inner[1];
    local_23.inner[1] = _e123 + base;
    uint _e127 = local_23.inner[0];
    local_24 = static_cast<uint>(_e127);
    uint _e131 = local_23.inner[1];
    local_25 = static_cast<uint>(_e131);
    uint _e134 = local_25;
    output_2[_e134].inner[static_cast<uint>(1)] = static_cast<int>(_e114);
    uint _e137 = bytes;
    type_18 _e139 = output;
    local_13 = _e139;
    local_14 = static_cast<uint>(base + 1u);
    type_18 _e147 = local_13;
    local_26 = _e147;
    uint _e149 = local_14;
    uint _e151 = local_26.inner[1];
    local_26.inner[1] = _e151 + _e149;
    uint _e155 = local_26.inner[0];
    local_27 = static_cast<uint>(_e155);
    uint _e159 = local_26.inner[1];
    local_28 = static_cast<uint>(_e159);
    uint _e162 = local_28;
    output_2[_e162].inner[static_cast<uint>(0)] = static_cast<int>(_e137);
    uint _e165 = slice_bytes;
    type_18 _e167 = output;
    local_15 = _e167;
    local_16 = static_cast<uint>(base + 1u);
    type_18 _e175 = local_15;
    local_29 = _e175;
    uint _e177 = local_16;
    uint _e179 = local_29.inner[1];
    local_29.inner[1] = _e179 + _e177;
    uint _e183 = local_29.inner[0];
    local_30 = static_cast<uint>(_e183);
    uint _e187 = local_29.inner[1];
    local_31 = static_cast<uint>(_e187);
    uint _e190 = local_31;
    output_2[_e190].inner[static_cast<uint>(1)] = static_cast<int>(_e165);
}


struct conditional_extent_rows_float_4_Input {
};
kernel void conditional_extent_rows_float_4_(
  metal::uint3 blockIdx_1 [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx_1 [[thread_position_in_threadgroup]]
, device type_16 const& input_3 [[buffer(0)]]
, device type_17& output_3 [[buffer(1)]]
, constant type_14& count_1 [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    int local_32 = {};
    bool local_33 = {};
    int local_34 = {};
    type_18 input_1 = {};
    type_18 output_1 = {};
    uint cursor_1 = {};
    int local_35 = {};
    bool local_36 = {};
    int local_37 = {};
    type_18 local_38 = {};
    type_18 row_1 = {};
    uint bytes_1 = {};
    uint slice_bytes_1 = {};
    uint outer_1 = {};
    uint inner_1 = {};
    type_18 local_39 = {};
    type_18 local_40 = {};
    uint local_41 = {};
    uint local_42 = {};
    uint local_43 = {};
    type_18 local_44 = {};
    type_18 local_45 = {};
    uint local_46 = {};
    type_18 local_47 = {};
    uint local_48 = {};
    type_18 local_49 = {};
    uint local_50 = {};
    uint local_51 = {};
    type_18 local_52 = {};
    uint local_53 = {};
    uint local_54 = {};
    type_18 local_55 = {};
    uint local_56 = {};
    uint local_57 = {};
    type_18 local_58 = {};
    uint local_59 = {};
    uint local_60 = {};
    type_18 local_61 = {};
    uint local_62 = {};
    uint local_63 = {};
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
    local_38 = _e25;
    uint _e27 = cursor_1;
    cursor_1 = _e27 + static_cast<uint>(1);
    type_18 _e31 = local_38;
    row_1 = _e31;
    uint _e34 = row_1.inner[1];
    row_1.inner[1] = _e34 + _e27;
    bytes_1 = 72u;
    slice_bytes_1 = 36u;
    outer_1 = 2u;
    inner_1 = 3u;
    uint base_1 = 1u + (lane_1 * 3u);
    type_18 _e50 = row_1;
    local_40 = _e50;
    local_41 = static_cast<uint>(0);
    uint _e55 = outer_1;
    local_42 = static_cast<uint>(_e55 - 1u);
    uint _e60 = inner_1;
    local_43 = static_cast<uint>(_e60 - 1u);
    type_18 _e67 = local_40;
    local_49 = _e67;
    uint _e69 = local_41;
    uint _e71 = local_49.inner[1];
    local_49.inner[1] = _e71 + _e69;
    uint _e75 = local_49.inner[0];
    local_50 = static_cast<uint>(_e75);
    uint _e79 = local_49.inner[1];
    local_51 = static_cast<uint>(_e79);
    uint _e82 = local_51;
    uint _e85 = local_42;
    uint _e87 = local_43;
    float _e90 = input_3[_e82].inner[_e85].inner[_e87].inner[static_cast<uint>(2)];
    type_18 _e92 = output_1;
    local_39 = _e92;
    type_18 _e96 = local_39;
    local_52 = _e96;
    uint _e99 = local_52.inner[1];
    local_52.inner[1] = _e99 + base_1;
    uint _e103 = local_52.inner[0];
    local_53 = static_cast<uint>(_e103);
    uint _e107 = local_52.inner[1];
    local_54 = static_cast<uint>(_e107);
    uint _e110 = local_54;
    output_3[_e110].inner[static_cast<uint>(0)] = _e90;
    uint _e114 = cursor_1;
    type_18 _e116 = output_1;
    local_44 = _e116;
    type_18 _e120 = local_44;
    local_55 = _e120;
    uint _e123 = local_55.inner[1];
    local_55.inner[1] = _e123 + base_1;
    uint _e127 = local_55.inner[0];
    local_56 = static_cast<uint>(_e127);
    uint _e131 = local_55.inner[1];
    local_57 = static_cast<uint>(_e131);
    uint _e134 = local_57;
    output_3[_e134].inner[static_cast<uint>(1)] = static_cast<float>(_e114);
    uint _e137 = bytes_1;
    type_18 _e139 = output_1;
    local_45 = _e139;
    local_46 = static_cast<uint>(base_1 + 1u);
    type_18 _e147 = local_45;
    local_58 = _e147;
    uint _e149 = local_46;
    uint _e151 = local_58.inner[1];
    local_58.inner[1] = _e151 + _e149;
    uint _e155 = local_58.inner[0];
    local_59 = static_cast<uint>(_e155);
    uint _e159 = local_58.inner[1];
    local_60 = static_cast<uint>(_e159);
    uint _e162 = local_60;
    output_3[_e162].inner[static_cast<uint>(0)] = static_cast<float>(_e137);
    uint _e165 = slice_bytes_1;
    type_18 _e167 = output_1;
    local_47 = _e167;
    local_48 = static_cast<uint>(base_1 + 1u);
    type_18 _e175 = local_47;
    local_61 = _e175;
    uint _e177 = local_48;
    uint _e179 = local_61.inner[1];
    local_61.inner[1] = _e179 + _e177;
    uint _e183 = local_61.inner[0];
    local_62 = static_cast<uint>(_e183);
    uint _e187 = local_61.inner[1];
    local_63 = static_cast<uint>(_e187);
    uint _e190 = local_63;
    output_3[_e190].inner[static_cast<uint>(1)] = static_cast<float>(_e165);
}
