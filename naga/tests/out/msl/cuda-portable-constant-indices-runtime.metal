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
    int inner[4];
};
struct type_3 {
    type_2 inner[2];
};
struct type_4 {
    int inner[2];
};
struct type_6 {
    float inner[4];
};
struct type_7 {
    type_6 inner[2];
};
struct type_8 {
    float inner[2];
};
typedef type_3 type_9[1];
typedef type_4 type_10[1];
struct type_11 {
    uint value;
    char _pad1[12];
};
typedef type_7 type_13[1];
typedef type_8 type_14[1];
struct type_15 {
    uint inner[2];
};

struct portable_indices_intInput {
};
kernel void portable_indices_int(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_9 const& input_2 [[buffer(0)]]
, device type_10& output_2 [[buffer(1)]]
, constant type_11& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    type_15 input = {};
    type_15 output = {};
    uint cursor = {};
    type_15 row = {};
    type_2 local = {};
    uint subscript = {};
    uint local_1 = {};
    uint local_2 = {};
    type_15 local_3 = {};
    uint local_4 = {};
    type_15 local_5 = {};
    uint local_6 = {};
    type_15 local_7 = {};
    uint local_8 = {};
    type_15 local_9 = {};
    uint local_10 = {};
    type_15 local_11 = {};
    uint local_12 = {};
    type_15 local_13 = {};
    uint local_14 = {};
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
    uint _e26 = cursor;
    cursor = _e26 + static_cast<uint>(1);
    row = _e25;
    uint _e32 = row.inner[1];
    row.inner[1] = _e32 + _e26;
    local.inner[0] = 5;
    local.inner[1] = 11;
    local.inner[2] = 23;
    local.inner[3] = 31;
    subscript = 1u;
    uint _e46 = subscript;
    subscript = _e46 + static_cast<uint>(1);
    int observed = local.inner[_e46];
    uint base = 1u + (lane * 3u);
    type_15 _e57 = row;
    local_1 = static_cast<uint>(0);
    local_3 = _e57;
    uint _e68 = local_1;
    uint _e70 = local_3.inner[1];
    local_3.inner[1] = _e70 + _e68;
    uint _e74 = local_3.inner[0];
    local_4 = static_cast<uint>(_e74);
    uint _e78 = local_3.inner[1];
    int _e84 = input_2[static_cast<uint>(_e78)].inner[static_cast<uint>(1u)].inner[static_cast<uint>(3u)];
    int _e85 = local.inner[2u];
    type_15 _e88 = output;
    local_5 = _e88;
    uint _e93 = local_5.inner[1];
    local_5.inner[1] = _e93 + base;
    uint _e97 = local_5.inner[0];
    local_6 = static_cast<uint>(_e97);
    uint _e101 = local_5.inner[1];
    output_2[static_cast<uint>(_e101)].inner[static_cast<uint>(0)] = as_type<int>(as_type<uint>(_e84) + as_type<uint>(_e85));
    type_15 _e106 = row;
    local_2 = static_cast<uint>(0);
    local_7 = _e106;
    uint _e117 = local_2;
    uint _e119 = local_7.inner[1];
    local_7.inner[1] = _e119 + _e117;
    uint _e123 = local_7.inner[0];
    local_8 = static_cast<uint>(_e123);
    uint _e127 = local_7.inner[1];
    int _e132 = input_2[static_cast<uint>(_e127)].inner[static_cast<uint>(1u)].inner[static_cast<uint>(3u)];
    int _e133 = local.inner[2u];
    type_15 _e135 = output;
    local_9 = _e135;
    uint _e140 = local_9.inner[1];
    local_9.inner[1] = _e140 + base;
    uint _e144 = local_9.inner[0];
    local_10 = static_cast<uint>(_e144);
    uint _e148 = local_9.inner[1];
    output_2[static_cast<uint>(_e148)].inner[static_cast<uint>(1)] = as_type<int>(as_type<uint>(_e132) + as_type<uint>(_e133));
    uint _e152 = cursor;
    type_15 _e154 = output;
    local_11 = _e154;
    uint _e162 = local_11.inner[1];
    local_11.inner[1] = _e162 + static_cast<uint>(base + 1u);
    uint _e166 = local_11.inner[0];
    local_12 = static_cast<uint>(_e166);
    uint _e170 = local_11.inner[1];
    output_2[static_cast<uint>(_e170)].inner[static_cast<uint>(0)] = static_cast<int>(_e152);
    uint _e174 = subscript;
    type_15 _e177 = output;
    local_13 = _e177;
    uint _e185 = local_13.inner[1];
    local_13.inner[1] = _e185 + static_cast<uint>(base + 1u);
    uint _e189 = local_13.inner[0];
    local_14 = static_cast<uint>(_e189);
    uint _e193 = local_13.inner[1];
    output_2[static_cast<uint>(_e193)].inner[static_cast<uint>(1)] = as_type<int>(as_type<uint>(observed) + as_type<uint>(static_cast<int>(_e174)));
}


struct portable_indices_floatInput {
};
kernel void portable_indices_float(
  metal::uint3 blockIdx_1 [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx_1 [[thread_position_in_threadgroup]]
, device type_13 const& input_3 [[buffer(0)]]
, device type_14& output_3 [[buffer(1)]]
, constant type_11& count_1 [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    type_15 input_1 = {};
    type_15 output_1 = {};
    uint cursor_1 = {};
    type_15 row_1 = {};
    type_6 local_15 = {};
    uint subscript_1 = {};
    uint local_16 = {};
    uint local_17 = {};
    type_15 local_18 = {};
    uint local_19 = {};
    type_15 local_20 = {};
    uint local_21 = {};
    type_15 local_22 = {};
    uint local_23 = {};
    type_15 local_24 = {};
    uint local_25 = {};
    type_15 local_26 = {};
    uint local_27 = {};
    type_15 local_28 = {};
    uint local_29 = {};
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
    uint _e26 = cursor_1;
    cursor_1 = _e26 + static_cast<uint>(1);
    row_1 = _e25;
    uint _e32 = row_1.inner[1];
    row_1.inner[1] = _e32 + _e26;
    local_15.inner[0] = static_cast<float>(5);
    local_15.inner[1] = static_cast<float>(11);
    local_15.inner[2] = static_cast<float>(23);
    local_15.inner[3] = static_cast<float>(31);
    subscript_1 = 1u;
    uint _e50 = subscript_1;
    subscript_1 = _e50 + static_cast<uint>(1);
    float observed_1 = local_15.inner[_e50];
    uint base_1 = 1u + (lane_1 * 3u);
    type_15 _e61 = row_1;
    local_16 = static_cast<uint>(0);
    local_18 = _e61;
    uint _e72 = local_16;
    uint _e74 = local_18.inner[1];
    local_18.inner[1] = _e74 + _e72;
    uint _e78 = local_18.inner[0];
    local_19 = static_cast<uint>(_e78);
    uint _e82 = local_18.inner[1];
    float _e88 = input_3[static_cast<uint>(_e82)].inner[static_cast<uint>(1u)].inner[static_cast<uint>(3u)];
    float _e89 = local_15.inner[2u];
    type_15 _e92 = output_1;
    local_20 = _e92;
    uint _e97 = local_20.inner[1];
    local_20.inner[1] = _e97 + base_1;
    uint _e101 = local_20.inner[0];
    local_21 = static_cast<uint>(_e101);
    uint _e105 = local_20.inner[1];
    output_3[static_cast<uint>(_e105)].inner[static_cast<uint>(0)] = _e88 + _e89;
    type_15 _e110 = row_1;
    local_17 = static_cast<uint>(0);
    local_22 = _e110;
    uint _e121 = local_17;
    uint _e123 = local_22.inner[1];
    local_22.inner[1] = _e123 + _e121;
    uint _e127 = local_22.inner[0];
    local_23 = static_cast<uint>(_e127);
    uint _e131 = local_22.inner[1];
    float _e136 = input_3[static_cast<uint>(_e131)].inner[static_cast<uint>(1u)].inner[static_cast<uint>(3u)];
    float _e137 = local_15.inner[2u];
    type_15 _e139 = output_1;
    local_24 = _e139;
    uint _e144 = local_24.inner[1];
    local_24.inner[1] = _e144 + base_1;
    uint _e148 = local_24.inner[0];
    local_25 = static_cast<uint>(_e148);
    uint _e152 = local_24.inner[1];
    output_3[static_cast<uint>(_e152)].inner[static_cast<uint>(1)] = _e136 + _e137;
    uint _e156 = cursor_1;
    type_15 _e158 = output_1;
    local_26 = _e158;
    uint _e166 = local_26.inner[1];
    local_26.inner[1] = _e166 + static_cast<uint>(base_1 + 1u);
    uint _e170 = local_26.inner[0];
    local_27 = static_cast<uint>(_e170);
    uint _e174 = local_26.inner[1];
    output_3[static_cast<uint>(_e174)].inner[static_cast<uint>(0)] = static_cast<float>(_e156);
    uint _e178 = subscript_1;
    type_15 _e181 = output_1;
    local_28 = _e181;
    uint _e189 = local_28.inner[1];
    local_28.inner[1] = _e189 + static_cast<uint>(base_1 + 1u);
    uint _e193 = local_28.inner[0];
    local_29 = static_cast<uint>(_e193);
    uint _e197 = local_28.inner[1];
    output_3[static_cast<uint>(_e197)].inner[static_cast<uint>(1)] = observed_1 + static_cast<float>(_e178);
}
