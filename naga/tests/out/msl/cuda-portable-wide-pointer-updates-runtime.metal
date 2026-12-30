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
struct type_4 {
    float inner[2];
};
typedef type_2 type_5[1];
struct type_6 {
    uint value;
    char _pad1[12];
};
typedef type_4 type_8[1];
struct type_9 {
    uint inner[2];
};

struct portable_updates_intInput {
};
kernel void portable_updates_int(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_5 const& input_2 [[buffer(0)]]
, device type_5& output_2 [[buffer(1)]]
, constant type_6& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    type_9 input = {};
    type_9 output = {};
    uint cursor = {};
    type_9 origin = {};
    type_9 row = {};
    uint local = {};
    uint local_1 = {};
    uint local_2 = {};
    uint local_3 = {};
    uint local_4 = {};
    type_9 local_5 = {};
    uint local_6 = {};
    type_9 local_7 = {};
    uint local_8 = {};
    type_9 local_9 = {};
    uint local_10 = {};
    type_9 local_11 = {};
    uint local_12 = {};
    type_9 local_13 = {};
    uint local_14 = {};
    type_9 local_15 = {};
    uint local_16 = {};
    type_9 local_17 = {};
    uint local_18 = {};
    type_9 local_19 = {};
    uint local_20 = {};
    type_9 local_21 = {};
    uint local_22 = {};
    type_9 local_23 = {};
    uint local_24 = {};
    type_9 local_25 = {};
    uint local_26 = {};
    input = type_9 {};
    input.inner[0] = 2u;
    input.inner[1] = 0u;
    output = type_9 {};
    output.inner[0] = 3u;
    output.inner[1] = 0u;
    uint count_2 = count.value;
    uint lane = (blockIdx.x * 4u) + threadIdx.x;
    if (lane >= count_2) {
        return;
    }
    cursor = lane;
    type_9 _e25 = input;
    uint _e26 = cursor;
    cursor = _e26 + static_cast<uint>(1);
    origin = _e25;
    uint _e32 = origin.inner[1];
    origin.inner[1] = _e32 + _e26;
    type_9 _e36 = origin;
    row = _e36;
    uint base = 1u + (lane * 4u);
    uint _e44 = row.inner[1];
    row.inner[1] = _e44 + 3u;
    type_9 _e48 = row;
    local = static_cast<uint>(0);
    local_5 = _e48;
    uint _e55 = local;
    uint _e57 = local_5.inner[1];
    local_5.inner[1] = _e57 + _e55;
    uint _e61 = local_5.inner[0];
    local_6 = static_cast<uint>(_e61);
    uint _e65 = local_5.inner[1];
    int _e70 = input_2[static_cast<uint>(_e65)].inner[static_cast<uint>(0)];
    type_9 _e72 = output;
    local_7 = _e72;
    uint _e77 = local_7.inner[1];
    local_7.inner[1] = _e77 + base;
    uint _e81 = local_7.inner[0];
    local_8 = static_cast<uint>(_e81);
    uint _e85 = local_7.inner[1];
    output_2[static_cast<uint>(_e85)].inner[static_cast<uint>(0)] = _e70;
    uint _e91 = row.inner[1];
    row.inner[1] = _e91 - 2u;
    type_9 _e95 = row;
    local_1 = static_cast<uint>(0);
    local_9 = _e95;
    uint _e102 = local_1;
    uint _e104 = local_9.inner[1];
    local_9.inner[1] = _e104 + _e102;
    uint _e108 = local_9.inner[0];
    local_10 = static_cast<uint>(_e108);
    uint _e112 = local_9.inner[1];
    int _e116 = input_2[static_cast<uint>(_e112)].inner[static_cast<uint>(1)];
    type_9 _e117 = output;
    local_11 = _e117;
    uint _e122 = local_11.inner[1];
    local_11.inner[1] = _e122 + base;
    uint _e126 = local_11.inner[0];
    local_12 = static_cast<uint>(_e126);
    uint _e130 = local_11.inner[1];
    output_2[static_cast<uint>(_e130)].inner[static_cast<uint>(1)] = _e116;
    uint _e137 = row.inner[1];
    row.inner[1] = _e137 + static_cast<uint>(-1);
    type_9 _e140 = row;
    local_2 = static_cast<uint>(0);
    local_13 = _e140;
    uint _e147 = local_2;
    uint _e149 = local_13.inner[1];
    local_13.inner[1] = _e149 + _e147;
    uint _e153 = local_13.inner[0];
    local_14 = static_cast<uint>(_e153);
    uint _e157 = local_13.inner[1];
    int _e161 = input_2[static_cast<uint>(_e157)].inner[static_cast<uint>(0)];
    type_9 _e162 = output;
    local_15 = _e162;
    uint _e170 = local_15.inner[1];
    local_15.inner[1] = _e170 + static_cast<uint>(base + 1u);
    uint _e174 = local_15.inner[0];
    local_16 = static_cast<uint>(_e174);
    uint _e178 = local_15.inner[1];
    output_2[static_cast<uint>(_e178)].inner[static_cast<uint>(0)] = _e161;
    uint _e185 = row.inner[1];
    row.inner[1] = _e185 - static_cast<uint>(-1);
    type_9 _e188 = row;
    local_3 = static_cast<uint>(0);
    local_17 = _e188;
    uint _e195 = local_3;
    uint _e197 = local_17.inner[1];
    local_17.inner[1] = _e197 + _e195;
    uint _e201 = local_17.inner[0];
    local_18 = static_cast<uint>(_e201);
    uint _e205 = local_17.inner[1];
    int _e209 = input_2[static_cast<uint>(_e205)].inner[static_cast<uint>(0)];
    type_9 _e210 = output;
    local_19 = _e210;
    uint _e218 = local_19.inner[1];
    local_19.inner[1] = _e218 + static_cast<uint>(base + 1u);
    uint _e222 = local_19.inner[0];
    local_20 = static_cast<uint>(_e222);
    uint _e226 = local_19.inner[1];
    output_2[static_cast<uint>(_e226)].inner[static_cast<uint>(1)] = _e209;
    type_9 _e230 = origin;
    row = _e230;
    uint _e231 = cursor;
    cursor = _e231 + static_cast<uint>(1);
    uint _e236 = row.inner[1];
    row.inner[1] = _e236 + 1u;
    type_9 _e240 = row;
    local_4 = static_cast<uint>(0);
    local_21 = _e240;
    uint _e247 = local_4;
    uint _e249 = local_21.inner[1];
    local_21.inner[1] = _e249 + _e247;
    uint _e253 = local_21.inner[0];
    local_22 = static_cast<uint>(_e253);
    uint _e257 = local_21.inner[1];
    int _e261 = input_2[static_cast<uint>(_e257)].inner[static_cast<uint>(1)];
    type_9 _e262 = output;
    local_23 = _e262;
    uint _e270 = local_23.inner[1];
    local_23.inner[1] = _e270 + static_cast<uint>(base + 2u);
    uint _e274 = local_23.inner[0];
    local_24 = static_cast<uint>(_e274);
    uint _e278 = local_23.inner[1];
    output_2[static_cast<uint>(_e278)].inner[static_cast<uint>(0)] = _e261;
    uint _e282 = cursor;
    type_9 _e284 = output;
    local_25 = _e284;
    uint _e292 = local_25.inner[1];
    local_25.inner[1] = _e292 + static_cast<uint>(base + 2u);
    uint _e296 = local_25.inner[0];
    local_26 = static_cast<uint>(_e296);
    uint _e300 = local_25.inner[1];
    output_2[static_cast<uint>(_e300)].inner[static_cast<uint>(1)] = static_cast<int>(_e282);
}


struct portable_updates_floatInput {
};
kernel void portable_updates_float(
  metal::uint3 blockIdx_1 [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx_1 [[thread_position_in_threadgroup]]
, device type_8 const& input_3 [[buffer(0)]]
, device type_8& output_3 [[buffer(1)]]
, constant type_6& count_1 [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    type_9 input_1 = {};
    type_9 output_1 = {};
    uint cursor_1 = {};
    type_9 origin_1 = {};
    type_9 row_1 = {};
    uint local_27 = {};
    uint local_28 = {};
    uint local_29 = {};
    uint local_30 = {};
    uint local_31 = {};
    type_9 local_32 = {};
    uint local_33 = {};
    type_9 local_34 = {};
    uint local_35 = {};
    type_9 local_36 = {};
    uint local_37 = {};
    type_9 local_38 = {};
    uint local_39 = {};
    type_9 local_40 = {};
    uint local_41 = {};
    type_9 local_42 = {};
    uint local_43 = {};
    type_9 local_44 = {};
    uint local_45 = {};
    type_9 local_46 = {};
    uint local_47 = {};
    type_9 local_48 = {};
    uint local_49 = {};
    type_9 local_50 = {};
    uint local_51 = {};
    type_9 local_52 = {};
    uint local_53 = {};
    input_1 = type_9 {};
    input_1.inner[0] = 2u;
    input_1.inner[1] = 0u;
    output_1 = type_9 {};
    output_1.inner[0] = 3u;
    output_1.inner[1] = 0u;
    uint count_3 = count_1.value;
    uint lane_1 = (blockIdx_1.x * 4u) + threadIdx_1.x;
    if (lane_1 >= count_3) {
        return;
    }
    cursor_1 = lane_1;
    type_9 _e25 = input_1;
    uint _e26 = cursor_1;
    cursor_1 = _e26 + static_cast<uint>(1);
    origin_1 = _e25;
    uint _e32 = origin_1.inner[1];
    origin_1.inner[1] = _e32 + _e26;
    type_9 _e36 = origin_1;
    row_1 = _e36;
    uint base_1 = 1u + (lane_1 * 4u);
    uint _e44 = row_1.inner[1];
    row_1.inner[1] = _e44 + 3u;
    type_9 _e48 = row_1;
    local_27 = static_cast<uint>(0);
    local_32 = _e48;
    uint _e55 = local_27;
    uint _e57 = local_32.inner[1];
    local_32.inner[1] = _e57 + _e55;
    uint _e61 = local_32.inner[0];
    local_33 = static_cast<uint>(_e61);
    uint _e65 = local_32.inner[1];
    float _e70 = input_3[static_cast<uint>(_e65)].inner[static_cast<uint>(0)];
    type_9 _e72 = output_1;
    local_34 = _e72;
    uint _e77 = local_34.inner[1];
    local_34.inner[1] = _e77 + base_1;
    uint _e81 = local_34.inner[0];
    local_35 = static_cast<uint>(_e81);
    uint _e85 = local_34.inner[1];
    output_3[static_cast<uint>(_e85)].inner[static_cast<uint>(0)] = _e70;
    uint _e91 = row_1.inner[1];
    row_1.inner[1] = _e91 - 2u;
    type_9 _e95 = row_1;
    local_28 = static_cast<uint>(0);
    local_36 = _e95;
    uint _e102 = local_28;
    uint _e104 = local_36.inner[1];
    local_36.inner[1] = _e104 + _e102;
    uint _e108 = local_36.inner[0];
    local_37 = static_cast<uint>(_e108);
    uint _e112 = local_36.inner[1];
    float _e116 = input_3[static_cast<uint>(_e112)].inner[static_cast<uint>(1)];
    type_9 _e117 = output_1;
    local_38 = _e117;
    uint _e122 = local_38.inner[1];
    local_38.inner[1] = _e122 + base_1;
    uint _e126 = local_38.inner[0];
    local_39 = static_cast<uint>(_e126);
    uint _e130 = local_38.inner[1];
    output_3[static_cast<uint>(_e130)].inner[static_cast<uint>(1)] = _e116;
    uint _e137 = row_1.inner[1];
    row_1.inner[1] = _e137 + static_cast<uint>(-1);
    type_9 _e140 = row_1;
    local_29 = static_cast<uint>(0);
    local_40 = _e140;
    uint _e147 = local_29;
    uint _e149 = local_40.inner[1];
    local_40.inner[1] = _e149 + _e147;
    uint _e153 = local_40.inner[0];
    local_41 = static_cast<uint>(_e153);
    uint _e157 = local_40.inner[1];
    float _e161 = input_3[static_cast<uint>(_e157)].inner[static_cast<uint>(0)];
    type_9 _e162 = output_1;
    local_42 = _e162;
    uint _e170 = local_42.inner[1];
    local_42.inner[1] = _e170 + static_cast<uint>(base_1 + 1u);
    uint _e174 = local_42.inner[0];
    local_43 = static_cast<uint>(_e174);
    uint _e178 = local_42.inner[1];
    output_3[static_cast<uint>(_e178)].inner[static_cast<uint>(0)] = _e161;
    uint _e185 = row_1.inner[1];
    row_1.inner[1] = _e185 - static_cast<uint>(-1);
    type_9 _e188 = row_1;
    local_30 = static_cast<uint>(0);
    local_44 = _e188;
    uint _e195 = local_30;
    uint _e197 = local_44.inner[1];
    local_44.inner[1] = _e197 + _e195;
    uint _e201 = local_44.inner[0];
    local_45 = static_cast<uint>(_e201);
    uint _e205 = local_44.inner[1];
    float _e209 = input_3[static_cast<uint>(_e205)].inner[static_cast<uint>(0)];
    type_9 _e210 = output_1;
    local_46 = _e210;
    uint _e218 = local_46.inner[1];
    local_46.inner[1] = _e218 + static_cast<uint>(base_1 + 1u);
    uint _e222 = local_46.inner[0];
    local_47 = static_cast<uint>(_e222);
    uint _e226 = local_46.inner[1];
    output_3[static_cast<uint>(_e226)].inner[static_cast<uint>(1)] = _e209;
    type_9 _e230 = origin_1;
    row_1 = _e230;
    uint _e231 = cursor_1;
    cursor_1 = _e231 + static_cast<uint>(1);
    uint _e236 = row_1.inner[1];
    row_1.inner[1] = _e236 + 1u;
    type_9 _e240 = row_1;
    local_31 = static_cast<uint>(0);
    local_48 = _e240;
    uint _e247 = local_31;
    uint _e249 = local_48.inner[1];
    local_48.inner[1] = _e249 + _e247;
    uint _e253 = local_48.inner[0];
    local_49 = static_cast<uint>(_e253);
    uint _e257 = local_48.inner[1];
    float _e261 = input_3[static_cast<uint>(_e257)].inner[static_cast<uint>(1)];
    type_9 _e262 = output_1;
    local_50 = _e262;
    uint _e270 = local_50.inner[1];
    local_50.inner[1] = _e270 + static_cast<uint>(base_1 + 2u);
    uint _e274 = local_50.inner[0];
    local_51 = static_cast<uint>(_e274);
    uint _e278 = local_50.inner[1];
    output_3[static_cast<uint>(_e278)].inner[static_cast<uint>(0)] = _e261;
    uint _e282 = cursor_1;
    type_9 _e284 = output_1;
    local_52 = _e284;
    uint _e292 = local_52.inner[1];
    local_52.inner[1] = _e292 + static_cast<uint>(base_1 + 2u);
    uint _e296 = local_52.inner[0];
    local_53 = static_cast<uint>(_e296);
    uint _e300 = local_52.inner[1];
    output_3[static_cast<uint>(_e300)].inner[static_cast<uint>(1)] = static_cast<float>(_e282);
}
