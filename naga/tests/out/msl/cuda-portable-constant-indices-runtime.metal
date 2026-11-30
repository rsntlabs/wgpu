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
    type_15 local = {};
    type_15 row = {};
    type_2 local_1 = {};
    uint subscript = {};
    type_15 local_2 = {};
    type_15 local_3 = {};
    uint local_4 = {};
    type_15 local_5 = {};
    type_15 local_6 = {};
    uint local_7 = {};
    type_15 local_8 = {};
    uint local_9 = {};
    type_15 local_10 = {};
    uint local_11 = {};
    type_15 local_12 = {};
    uint local_13 = {};
    uint local_14 = {};
    type_15 local_15 = {};
    uint local_16 = {};
    uint local_17 = {};
    type_15 local_18 = {};
    uint local_19 = {};
    uint local_20 = {};
    type_15 local_21 = {};
    uint local_22 = {};
    uint local_23 = {};
    type_15 local_24 = {};
    uint local_25 = {};
    uint local_26 = {};
    type_15 local_27 = {};
    uint local_28 = {};
    uint local_29 = {};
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
    local_1.inner[0] = 5;
    local_1.inner[1] = 11;
    local_1.inner[2] = 23;
    local_1.inner[3] = 31;
    subscript = 1u;
    uint _e48 = subscript;
    subscript = _e48 + static_cast<uint>(1);
    int observed = local_1.inner[_e48];
    uint base = 1u + (lane * 3u);
    type_15 _e59 = row;
    local_3 = _e59;
    local_4 = static_cast<uint>(0);
    type_15 _e70 = local_3;
    local_12 = _e70;
    uint _e72 = local_4;
    uint _e74 = local_12.inner[1];
    local_12.inner[1] = _e74 + _e72;
    uint _e78 = local_12.inner[0];
    local_13 = static_cast<uint>(_e78);
    uint _e82 = local_12.inner[1];
    local_14 = static_cast<uint>(_e82);
    uint _e85 = local_14;
    int _e90 = input_2[_e85].inner[static_cast<uint>(1u)].inner[static_cast<uint>(3u)];
    int _e91 = local_1.inner[2u];
    type_15 _e94 = output;
    local_2 = _e94;
    type_15 _e98 = local_2;
    local_15 = _e98;
    uint _e101 = local_15.inner[1];
    local_15.inner[1] = _e101 + base;
    uint _e105 = local_15.inner[0];
    local_16 = static_cast<uint>(_e105);
    uint _e109 = local_15.inner[1];
    local_17 = static_cast<uint>(_e109);
    uint _e112 = local_17;
    output_2[_e112].inner[static_cast<uint>(0)] = as_type<int>(as_type<uint>(_e90) + as_type<uint>(_e91));
    type_15 _e116 = row;
    local_6 = _e116;
    local_7 = static_cast<uint>(0);
    type_15 _e127 = local_6;
    local_18 = _e127;
    uint _e129 = local_7;
    uint _e131 = local_18.inner[1];
    local_18.inner[1] = _e131 + _e129;
    uint _e135 = local_18.inner[0];
    local_19 = static_cast<uint>(_e135);
    uint _e139 = local_18.inner[1];
    local_20 = static_cast<uint>(_e139);
    uint _e142 = local_20;
    int _e146 = input_2[_e142].inner[static_cast<uint>(1u)].inner[static_cast<uint>(3u)];
    int _e147 = local_1.inner[2u];
    type_15 _e149 = output;
    local_5 = _e149;
    type_15 _e153 = local_5;
    local_21 = _e153;
    uint _e156 = local_21.inner[1];
    local_21.inner[1] = _e156 + base;
    uint _e160 = local_21.inner[0];
    local_22 = static_cast<uint>(_e160);
    uint _e164 = local_21.inner[1];
    local_23 = static_cast<uint>(_e164);
    uint _e167 = local_23;
    output_2[_e167].inner[static_cast<uint>(1)] = as_type<int>(as_type<uint>(_e146) + as_type<uint>(_e147));
    uint _e170 = cursor;
    type_15 _e172 = output;
    local_8 = _e172;
    local_9 = static_cast<uint>(base + 1u);
    type_15 _e180 = local_8;
    local_24 = _e180;
    uint _e182 = local_9;
    uint _e184 = local_24.inner[1];
    local_24.inner[1] = _e184 + _e182;
    uint _e188 = local_24.inner[0];
    local_25 = static_cast<uint>(_e188);
    uint _e192 = local_24.inner[1];
    local_26 = static_cast<uint>(_e192);
    uint _e195 = local_26;
    output_2[_e195].inner[static_cast<uint>(0)] = static_cast<int>(_e170);
    uint _e198 = subscript;
    type_15 _e201 = output;
    local_10 = _e201;
    local_11 = static_cast<uint>(base + 1u);
    type_15 _e209 = local_10;
    local_27 = _e209;
    uint _e211 = local_11;
    uint _e213 = local_27.inner[1];
    local_27.inner[1] = _e213 + _e211;
    uint _e217 = local_27.inner[0];
    local_28 = static_cast<uint>(_e217);
    uint _e221 = local_27.inner[1];
    local_29 = static_cast<uint>(_e221);
    uint _e224 = local_29;
    output_2[_e224].inner[static_cast<uint>(1)] = as_type<int>(as_type<uint>(observed) + as_type<uint>(static_cast<int>(_e198)));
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
    type_15 local_30 = {};
    type_15 row_1 = {};
    type_6 local_31 = {};
    uint subscript_1 = {};
    type_15 local_32 = {};
    type_15 local_33 = {};
    uint local_34 = {};
    type_15 local_35 = {};
    type_15 local_36 = {};
    uint local_37 = {};
    type_15 local_38 = {};
    uint local_39 = {};
    type_15 local_40 = {};
    uint local_41 = {};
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
    type_15 local_54 = {};
    uint local_55 = {};
    uint local_56 = {};
    type_15 local_57 = {};
    uint local_58 = {};
    uint local_59 = {};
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
    local_30 = _e25;
    uint _e27 = cursor_1;
    cursor_1 = _e27 + static_cast<uint>(1);
    type_15 _e31 = local_30;
    row_1 = _e31;
    uint _e34 = row_1.inner[1];
    row_1.inner[1] = _e34 + _e27;
    local_31.inner[0] = static_cast<float>(5);
    local_31.inner[1] = static_cast<float>(11);
    local_31.inner[2] = static_cast<float>(23);
    local_31.inner[3] = static_cast<float>(31);
    subscript_1 = 1u;
    uint _e52 = subscript_1;
    subscript_1 = _e52 + static_cast<uint>(1);
    float observed_1 = local_31.inner[_e52];
    uint base_1 = 1u + (lane_1 * 3u);
    type_15 _e63 = row_1;
    local_33 = _e63;
    local_34 = static_cast<uint>(0);
    type_15 _e74 = local_33;
    local_42 = _e74;
    uint _e76 = local_34;
    uint _e78 = local_42.inner[1];
    local_42.inner[1] = _e78 + _e76;
    uint _e82 = local_42.inner[0];
    local_43 = static_cast<uint>(_e82);
    uint _e86 = local_42.inner[1];
    local_44 = static_cast<uint>(_e86);
    uint _e89 = local_44;
    float _e94 = input_3[_e89].inner[static_cast<uint>(1u)].inner[static_cast<uint>(3u)];
    float _e95 = local_31.inner[2u];
    type_15 _e98 = output_1;
    local_32 = _e98;
    type_15 _e102 = local_32;
    local_45 = _e102;
    uint _e105 = local_45.inner[1];
    local_45.inner[1] = _e105 + base_1;
    uint _e109 = local_45.inner[0];
    local_46 = static_cast<uint>(_e109);
    uint _e113 = local_45.inner[1];
    local_47 = static_cast<uint>(_e113);
    uint _e116 = local_47;
    output_3[_e116].inner[static_cast<uint>(0)] = _e94 + _e95;
    type_15 _e120 = row_1;
    local_36 = _e120;
    local_37 = static_cast<uint>(0);
    type_15 _e131 = local_36;
    local_48 = _e131;
    uint _e133 = local_37;
    uint _e135 = local_48.inner[1];
    local_48.inner[1] = _e135 + _e133;
    uint _e139 = local_48.inner[0];
    local_49 = static_cast<uint>(_e139);
    uint _e143 = local_48.inner[1];
    local_50 = static_cast<uint>(_e143);
    uint _e146 = local_50;
    float _e150 = input_3[_e146].inner[static_cast<uint>(1u)].inner[static_cast<uint>(3u)];
    float _e151 = local_31.inner[2u];
    type_15 _e153 = output_1;
    local_35 = _e153;
    type_15 _e157 = local_35;
    local_51 = _e157;
    uint _e160 = local_51.inner[1];
    local_51.inner[1] = _e160 + base_1;
    uint _e164 = local_51.inner[0];
    local_52 = static_cast<uint>(_e164);
    uint _e168 = local_51.inner[1];
    local_53 = static_cast<uint>(_e168);
    uint _e171 = local_53;
    output_3[_e171].inner[static_cast<uint>(1)] = _e150 + _e151;
    uint _e174 = cursor_1;
    type_15 _e176 = output_1;
    local_38 = _e176;
    local_39 = static_cast<uint>(base_1 + 1u);
    type_15 _e184 = local_38;
    local_54 = _e184;
    uint _e186 = local_39;
    uint _e188 = local_54.inner[1];
    local_54.inner[1] = _e188 + _e186;
    uint _e192 = local_54.inner[0];
    local_55 = static_cast<uint>(_e192);
    uint _e196 = local_54.inner[1];
    local_56 = static_cast<uint>(_e196);
    uint _e199 = local_56;
    output_3[_e199].inner[static_cast<uint>(0)] = static_cast<float>(_e174);
    uint _e202 = subscript_1;
    type_15 _e205 = output_1;
    local_40 = _e205;
    local_41 = static_cast<uint>(base_1 + 1u);
    type_15 _e213 = local_40;
    local_57 = _e213;
    uint _e215 = local_41;
    uint _e217 = local_57.inner[1];
    local_57.inner[1] = _e217 + _e215;
    uint _e221 = local_57.inner[0];
    local_58 = static_cast<uint>(_e221);
    uint _e225 = local_57.inner[1];
    local_59 = static_cast<uint>(_e225);
    uint _e228 = local_59;
    output_3[_e228].inner[static_cast<uint>(1)] = observed_1 + static_cast<float>(_e202);
}
