// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef int type_2[1];
typedef uint type_3[1];
struct type_4 {
    uint value;
    char _pad1[12];
};
struct type_6 {
    uint inner[2];
};

int gnu_const_copy_int(
    int value_3
) {
    return value_3;
}

struct gnu_const_runtimeInput {
};
kernel void gnu_const_runtime(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_2 const& input_1 [[buffer(0)]]
, device type_3& output_1 [[buffer(1)]]
, constant type_4& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    type_6 input = {};
    type_6 output = {};
    type_6 local = {};
    int value = {};
    type_6 fixed = {};
    type_6 local_1 = {};
    type_6 alias = {};
    type_6 local_2 = {};
    type_6 local_3 = {};
    type_6 local_4 = {};
    uint local_5 = {};
    uint local_6 = {};
    type_6 local_7 = {};
    uint local_8 = {};
    uint local_9 = {};
    type_6 local_10 = {};
    type_6 local_11 = {};
    uint local_12 = {};
    type_6 local_13 = {};
    uint local_14 = {};
    type_6 local_15 = {};
    uint local_16 = {};
    type_6 local_17 = {};
    type_6 value_1 = {};
    type_6 local_18 = {};
    uint local_19 = {};
    int local_20 = {};
    type_6 value_2 = {};
    type_6 local_21 = {};
    uint local_22 = {};
    int local_23 = {};
    type_6 local_24 = {};
    uint local_25 = {};
    uint local_26 = {};
    type_6 local_27 = {};
    uint local_28 = {};
    uint local_29 = {};
    type_6 local_30 = {};
    uint local_31 = {};
    uint local_32 = {};
    type_6 local_33 = {};
    uint local_34 = {};
    uint local_35 = {};
    type_6 local_36 = {};
    uint local_37 = {};
    uint local_38 = {};
    type_6 local_39 = {};
    uint local_40 = {};
    uint local_41 = {};
    type_6 local_42 = {};
    uint local_43 = {};
    uint local_44 = {};
    type_6 local_45 = {};
    uint local_46 = {};
    uint local_47 = {};
    type_6 local_48 = {};
    uint local_49 = {};
    uint local_50 = {};
    type_6 local_51 = {};
    uint local_52 = {};
    uint local_53 = {};
    input = type_6 {};
    input.inner[0] = 2u;
    input.inner[1] = 0u;
    output = type_6 {};
    output.inner[0] = 3u;
    output.inner[1] = 0u;
    uint count_1 = count.value;
    uint lane = (blockIdx.x * 4u) + threadIdx.x;
    if (lane >= count_1) {
        return;
    }
    type_6 _e24 = input;
    local = _e24;
    type_6 _e26 = local;
    local_24 = _e26;
    uint _e29 = local_24.inner[1];
    local_24.inner[1] = _e29 + lane;
    uint _e33 = local_24.inner[0];
    local_25 = static_cast<uint>(_e33);
    uint _e37 = local_24.inner[1];
    local_26 = static_cast<uint>(_e37);
    uint _e40 = local_26;
    int frozen = input_1[_e40];
    value = frozen;
    fixed = type_6 {};
    fixed.inner[0] = 4u;
    fixed.inner[1] = 0u;
    type_6 _e51 = input;
    local_1 = _e51;
    type_6 _e53 = local_1;
    alias = _e53;
    uint _e56 = alias.inner[1];
    alias.inner[1] = _e56 + lane;
    uint base = 4u + (lane * 12u);
    type_6 _e64 = alias;
    local_3 = _e64;
    local_19 = uint {};
    local_20 = int {};
    type_6 _e70 = local_3;
    value_1 = _e70;
    type_6 _e73 = value_1;
    local_18 = _e73;
    local_19 = static_cast<uint>(0);
    type_6 _e78 = local_18;
    local_27 = _e78;
    uint _e80 = local_19;
    uint _e82 = local_27.inner[1];
    local_27.inner[1] = _e82 + _e80;
    uint _e86 = local_27.inner[0];
    local_28 = static_cast<uint>(_e86);
    uint _e90 = local_27.inner[1];
    local_29 = static_cast<uint>(_e90);
    uint _e93 = local_29;
    int _e95 = input_1[_e93];
    local_20 = _e95;
    int _e97 = local_20;
    type_6 _e100 = output;
    local_2 = _e100;
    type_6 _e102 = local_2;
    local_30 = _e102;
    uint _e105 = local_30.inner[1];
    local_30.inner[1] = _e105 + base;
    uint _e109 = local_30.inner[0];
    local_31 = static_cast<uint>(_e109);
    uint _e113 = local_30.inner[1];
    local_32 = static_cast<uint>(_e113);
    uint _e116 = local_32;
    output_1[_e116] = static_cast<uint>(_e97);
    local_6 = 1u;
    uint _e121 = local_6;
    type_6 _e122 = output;
    local_4 = _e122;
    local_5 = static_cast<uint>(base + 1u);
    type_6 _e128 = local_4;
    local_33 = _e128;
    uint _e130 = local_5;
    uint _e132 = local_33.inner[1];
    local_33.inner[1] = _e132 + _e130;
    uint _e136 = local_33.inner[0];
    local_34 = static_cast<uint>(_e136);
    uint _e140 = local_33.inner[1];
    local_35 = static_cast<uint>(_e140);
    uint _e143 = local_35;
    output_1[_e143] = _e121;
    local_9 = 2u;
    uint _e147 = local_9;
    type_6 _e148 = output;
    local_7 = _e148;
    local_8 = static_cast<uint>(base + 2u);
    type_6 _e154 = local_7;
    local_36 = _e154;
    uint _e156 = local_8;
    uint _e158 = local_36.inner[1];
    local_36.inner[1] = _e158 + _e156;
    uint _e162 = local_36.inner[0];
    local_37 = static_cast<uint>(_e162);
    uint _e166 = local_36.inner[1];
    local_38 = static_cast<uint>(_e166);
    uint _e169 = local_38;
    output_1[_e169] = _e147;
    type_6 _e172 = fixed;
    local_10 = _e172;
    type_6 _e174 = local_10;
    local_39 = _e174;
    uint _e177 = local_39.inner[0];
    local_40 = static_cast<uint>(_e177);
    uint _e181 = local_39.inner[1];
    local_41 = static_cast<uint>(_e181);
    int _e184 = value;
    value = as_type<int>(as_type<uint>(_e184) + as_type<uint>(1));
    int _e187 = value;
    type_6 _e189 = output;
    local_11 = _e189;
    local_12 = static_cast<uint>(base + 3u);
    type_6 _e195 = local_11;
    local_42 = _e195;
    uint _e197 = local_12;
    uint _e199 = local_42.inner[1];
    local_42.inner[1] = _e199 + _e197;
    uint _e203 = local_42.inner[0];
    local_43 = static_cast<uint>(_e203);
    uint _e207 = local_42.inner[1];
    local_44 = static_cast<uint>(_e207);
    uint _e210 = local_44;
    output_1[_e210] = static_cast<uint>(_e187);
    int _e212 = gnu_const_copy_int(frozen);
    type_6 _e214 = output;
    local_13 = _e214;
    local_14 = static_cast<uint>(base + 4u);
    type_6 _e220 = local_13;
    local_45 = _e220;
    uint _e222 = local_14;
    uint _e224 = local_45.inner[1];
    local_45.inner[1] = _e224 + _e222;
    uint _e228 = local_45.inner[0];
    local_46 = static_cast<uint>(_e228);
    uint _e232 = local_45.inner[1];
    local_47 = static_cast<uint>(_e232);
    uint _e235 = local_47;
    output_1[_e235] = static_cast<uint>(_e212);
    type_6 _e237 = input;
    local_17 = _e237;
    local_22 = uint {};
    local_23 = int {};
    type_6 _e243 = local_17;
    value_2 = _e243;
    uint _e246 = value_2.inner[1];
    value_2.inner[1] = _e246 + lane;
    type_6 _e250 = value_2;
    local_21 = _e250;
    local_22 = static_cast<uint>(0);
    type_6 _e255 = local_21;
    local_48 = _e255;
    uint _e257 = local_22;
    uint _e259 = local_48.inner[1];
    local_48.inner[1] = _e259 + _e257;
    uint _e263 = local_48.inner[0];
    local_49 = static_cast<uint>(_e263);
    uint _e267 = local_48.inner[1];
    local_50 = static_cast<uint>(_e267);
    uint _e270 = local_50;
    int _e272 = input_1[_e270];
    local_23 = _e272;
    int _e274 = local_23;
    type_6 _e276 = output;
    local_15 = _e276;
    local_16 = static_cast<uint>(base + 5u);
    type_6 _e282 = local_15;
    local_51 = _e282;
    uint _e284 = local_16;
    uint _e286 = local_51.inner[1];
    local_51.inner[1] = _e286 + _e284;
    uint _e290 = local_51.inner[0];
    local_52 = static_cast<uint>(_e290);
    uint _e294 = local_51.inner[1];
    local_53 = static_cast<uint>(_e294);
    uint _e297 = local_53;
    output_1[_e297] = static_cast<uint>(_e274);
}
