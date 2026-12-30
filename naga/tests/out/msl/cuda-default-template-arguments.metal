// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

struct Record_cuda_record_0_ {
    int x;
    int y;
};
typedef uint type_2[1];
typedef int type_3[1];
struct float3_ {
    float x;
    float y;
    float z;
};
struct dim3_ {
    uint x;
    uint y;
    uint z;
};
struct type_7 {
    uint inner[2];
};

int kind(
    int value_2
) {
    return 1;
}

int kind_1(
    uint value_3
) {
    return 2;
}

int selected(
    int value_4
) {
    return as_type<int>(as_type<uint>(10) + as_type<uint>(value_4));
}

uint default_value_unsigned(
) {
    return static_cast<uint>(7);
}

uint self_named_unsigned(
) {
    return static_cast<uint>(9);
}

int deduced_kind_int(
    int value_5
) {
    int _e1 = kind(value_5);
    return _e1;
}

int deduced_kind_unsigned(
    uint value_6
) {
    int _e1 = kind_1(value_6);
    return _e1;
}

uint converted_unsigned_int(
    int value_7
) {
    return static_cast<uint>(value_7);
}

int converted_int_unsigned(
    uint value_8
) {
    return static_cast<int>(value_8);
}

int selected_unsigned(
    uint value_9
) {
    return as_type<int>(as_type<uint>(20) + as_type<uint>(static_cast<int>(value_9)));
}

int selected_int(
    int value_10
) {
    return as_type<int>(as_type<uint>(20) + as_type<uint>(value_10));
}

int frozen_cv_const_u0020_int(
) {
    int value_11 = {};
    int local_58 = {};
    value_11 = 7;
    local_58 = 4;
    int _e3 = local_58;
    return _e3;
}

int frozen_cv_int(
) {
    int value_12 = {};
    int local_59 = {};
    value_12 = 7;
    local_59 = 3;
    int _e3 = local_59;
    return _e3;
}

int naga_f2i32(float value) {
    return static_cast<int>(metal::clamp(value, -2147483600.0, 2147483500.0));
}

int vector_value_float3_(
) {
    float3_ value_13 = {};
    value_13.x = 1.0;
    value_13.y = 2.0;
    value_13.z = 3.0;
    float _e8 = value_13.z;
    return naga_f2i32(_e8);
}

int record_value_Record(
) {
    Record_cuda_record_0_ value_14 = {};
    value_14.x = 4;
    value_14.y = 5;
    int _e7 = value_14.x;
    int _e8 = value_14.y;
    return as_type<int>(as_type<uint>(_e7) + as_type<uint>(_e8));
}

uint shape_value_dim3_(
) {
    dim3_ value_15 = {};
    value_15 = dim3_ {1u, 1u, 1u};
    uint _e8 = value_15.y;
    uint _e10 = value_15.x;
    uint _e14 = value_15.z;
    return (_e10 + (10u * _e8)) + (100u * _e14);
}

void null_value_decltype_u0028_nullptr_u0029_(
) {
    return;
}

struct default_template_argumentsInput {
};
kernel void default_template_arguments(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_2& output_1 [[buffer(0)]]
, device type_3 const& input_2 [[buffer(1)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(2)]]
) {
    type_7 output = {};
    type_7 input = {};
    uint local = {};
    int value = {};
    bool local_1 = {};
    bool local_2 = {};
    uint local_3 = {};
    type_7 input_1 = {};
    type_7 value_1 = {};
    uint local_4 = {};
    int local_5 = {};
    int amount = {};
    int old = {};
    int amount_1 = {};
    int old_1 = {};
    int amount_2 = {};
    int old_2 = {};
    int amount_3 = {};
    int old_3 = {};
    int amount_4 = {};
    int old_4 = {};
    int amount_5 = {};
    int old_5 = {};
    type_7 local_6 = {};
    uint local_7 = {};
    type_7 local_8 = {};
    uint local_9 = {};
    type_7 local_10 = {};
    uint local_11 = {};
    type_7 local_12 = {};
    uint local_13 = {};
    type_7 local_14 = {};
    uint local_15 = {};
    type_7 local_16 = {};
    uint local_17 = {};
    type_7 local_18 = {};
    uint local_19 = {};
    type_7 local_20 = {};
    uint local_21 = {};
    type_7 local_22 = {};
    uint local_23 = {};
    type_7 local_24 = {};
    uint local_25 = {};
    type_7 local_26 = {};
    uint local_27 = {};
    type_7 local_28 = {};
    uint local_29 = {};
    type_7 local_30 = {};
    uint local_31 = {};
    type_7 local_32 = {};
    uint local_33 = {};
    type_7 local_34 = {};
    uint local_35 = {};
    type_7 local_36 = {};
    uint local_37 = {};
    type_7 local_38 = {};
    uint local_39 = {};
    type_7 local_40 = {};
    uint local_41 = {};
    type_7 local_42 = {};
    uint local_43 = {};
    type_7 local_44 = {};
    uint local_45 = {};
    type_7 local_46 = {};
    uint local_47 = {};
    type_7 local_48 = {};
    uint local_49 = {};
    type_7 local_50 = {};
    uint local_51 = {};
    type_7 local_52 = {};
    uint local_53 = {};
    type_7 local_54 = {};
    uint local_55 = {};
    type_7 local_56 = {};
    uint local_57 = {};
    output = type_7 {};
    output.inner[0] = 2u;
    output.inner[1] = 0u;
    input = type_7 {};
    input.inner[0] = 3u;
    input.inner[1] = 0u;
    uint lane = threadIdx.x;
    uint base = 4u + (lane * 24u);
    uint _e18 = default_value_unsigned();
    type_7 _e20 = output;
    local_6 = _e20;
    uint _e23 = local_6.inner[1];
    local_6.inner[1] = _e23 + base;
    uint _e27 = local_6.inner[0];
    local_7 = static_cast<uint>(_e27);
    uint _e31 = local_6.inner[1];
    output_1[static_cast<uint>(_e31)] = _e18;
    uint _e35 = default_value_unsigned();
    type_7 _e36 = output;
    local_8 = _e36;
    uint _e42 = local_8.inner[1];
    local_8.inner[1] = _e42 + static_cast<uint>(base + 1u);
    uint _e46 = local_8.inner[0];
    local_9 = static_cast<uint>(_e46);
    uint _e50 = local_8.inner[1];
    output_1[static_cast<uint>(_e50)] = _e35;
    uint _e53 = default_value_unsigned();
    type_7 _e54 = output;
    local_10 = _e54;
    uint _e60 = local_10.inner[1];
    local_10.inner[1] = _e60 + static_cast<uint>(base + 2u);
    uint _e64 = local_10.inner[0];
    local_11 = static_cast<uint>(_e64);
    uint _e68 = local_10.inner[1];
    output_1[static_cast<uint>(_e68)] = _e53;
    uint _e71 = self_named_unsigned();
    type_7 _e72 = output;
    local_12 = _e72;
    uint _e78 = local_12.inner[1];
    local_12.inner[1] = _e78 + static_cast<uint>(base + 3u);
    uint _e82 = local_12.inner[0];
    local_13 = static_cast<uint>(_e82);
    uint _e86 = local_12.inner[1];
    output_1[static_cast<uint>(_e86)] = _e71;
    int _e90 = deduced_kind_int(1);
    type_7 _e92 = output;
    local_14 = _e92;
    uint _e98 = local_14.inner[1];
    local_14.inner[1] = _e98 + static_cast<uint>(base + 4u);
    uint _e102 = local_14.inner[0];
    local_15 = static_cast<uint>(_e102);
    uint _e106 = local_14.inner[1];
    output_1[static_cast<uint>(_e106)] = static_cast<uint>(_e90);
    int _e110 = deduced_kind_unsigned(1u);
    type_7 _e112 = output;
    local_16 = _e112;
    uint _e118 = local_16.inner[1];
    local_16.inner[1] = _e118 + static_cast<uint>(base + 5u);
    uint _e122 = local_16.inner[0];
    local_17 = static_cast<uint>(_e122);
    uint _e126 = local_16.inner[1];
    output_1[static_cast<uint>(_e126)] = static_cast<uint>(_e110);
    uint _e130 = converted_unsigned_int(3);
    int _e131 = kind_1(_e130);
    type_7 _e133 = output;
    local_18 = _e133;
    uint _e139 = local_18.inner[1];
    local_18.inner[1] = _e139 + static_cast<uint>(base + 6u);
    uint _e143 = local_18.inner[0];
    local_19 = static_cast<uint>(_e143);
    uint _e147 = local_18.inner[1];
    output_1[static_cast<uint>(_e147)] = static_cast<uint>(_e131);
    int _e151 = converted_int_unsigned(3u);
    int _e152 = kind(_e151);
    type_7 _e154 = output;
    local_20 = _e154;
    uint _e160 = local_20.inner[1];
    local_20.inner[1] = _e160 + static_cast<uint>(base + 7u);
    uint _e164 = local_20.inner[0];
    local_21 = static_cast<uint>(_e164);
    uint _e168 = local_20.inner[1];
    output_1[static_cast<uint>(_e168)] = static_cast<uint>(_e152);
    int _e172 = selected(1);
    type_7 _e174 = output;
    local_22 = _e174;
    uint _e180 = local_22.inner[1];
    local_22.inner[1] = _e180 + static_cast<uint>(base + 8u);
    uint _e184 = local_22.inner[0];
    local_23 = static_cast<uint>(_e184);
    uint _e188 = local_22.inner[1];
    output_1[static_cast<uint>(_e188)] = static_cast<uint>(_e172);
    int _e192 = selected_unsigned(1u);
    type_7 _e194 = output;
    local_24 = _e194;
    uint _e200 = local_24.inner[1];
    local_24.inner[1] = _e200 + static_cast<uint>(base + 9u);
    uint _e204 = local_24.inner[0];
    local_25 = static_cast<uint>(_e204);
    uint _e208 = local_24.inner[1];
    output_1[static_cast<uint>(_e208)] = static_cast<uint>(_e192);
    int _e212 = selected_int(1);
    type_7 _e214 = output;
    local_26 = _e214;
    uint _e220 = local_26.inner[1];
    local_26.inner[1] = _e220 + static_cast<uint>(base + 10u);
    uint _e224 = local_26.inner[0];
    local_27 = static_cast<uint>(_e224);
    uint _e228 = local_26.inner[1];
    output_1[static_cast<uint>(_e228)] = static_cast<uint>(_e212);
    int _e231 = frozen_cv_const_u0020_int();
    type_7 _e233 = output;
    local_28 = _e233;
    uint _e239 = local_28.inner[1];
    local_28.inner[1] = _e239 + static_cast<uint>(base + 11u);
    uint _e243 = local_28.inner[0];
    local_29 = static_cast<uint>(_e243);
    uint _e247 = local_28.inner[1];
    output_1[static_cast<uint>(_e247)] = static_cast<uint>(_e231);
    int _e250 = frozen_cv_int();
    type_7 _e252 = output;
    local_30 = _e252;
    uint _e258 = local_30.inner[1];
    local_30.inner[1] = _e258 + static_cast<uint>(base + 12u);
    uint _e262 = local_30.inner[0];
    local_31 = static_cast<uint>(_e262);
    uint _e266 = local_30.inner[1];
    output_1[static_cast<uint>(_e266)] = static_cast<uint>(_e250);
    int _e269 = vector_value_float3_();
    type_7 _e271 = output;
    local_32 = _e271;
    uint _e277 = local_32.inner[1];
    local_32.inner[1] = _e277 + static_cast<uint>(base + 13u);
    uint _e281 = local_32.inner[0];
    local_33 = static_cast<uint>(_e281);
    uint _e285 = local_32.inner[1];
    output_1[static_cast<uint>(_e285)] = static_cast<uint>(_e269);
    int _e288 = record_value_Record();
    type_7 _e290 = output;
    local_34 = _e290;
    uint _e296 = local_34.inner[1];
    local_34.inner[1] = _e296 + static_cast<uint>(base + 14u);
    uint _e300 = local_34.inner[0];
    local_35 = static_cast<uint>(_e300);
    uint _e304 = local_34.inner[1];
    output_1[static_cast<uint>(_e304)] = static_cast<uint>(_e288);
    uint _e307 = shape_value_dim3_();
    type_7 _e308 = output;
    local_36 = _e308;
    uint _e314 = local_36.inner[1];
    local_36.inner[1] = _e314 + static_cast<uint>(base + 15u);
    uint _e318 = local_36.inner[0];
    local_37 = static_cast<uint>(_e318);
    uint _e322 = local_36.inner[1];
    output_1[static_cast<uint>(_e322)] = _e307;
    null_value_decltype_u0028_nullptr_u0029_();
    type_7 _e327 = output;
    local_38 = _e327;
    uint _e333 = local_38.inner[1];
    local_38.inner[1] = _e333 + static_cast<uint>(base + 16u);
    uint _e337 = local_38.inner[0];
    local_39 = static_cast<uint>(_e337);
    uint _e341 = local_38.inner[1];
    output_1[static_cast<uint>(_e341)] = static_cast<uint>(true);
    type_7 _e345 = input;
    local = static_cast<uint>(1);
    local_4 = uint {};
    local_5 = int {};
    input_1 = _e345;
    uint _e354 = local;
    uint _e356 = input_1.inner[1];
    input_1.inner[1] = _e356 + _e354;
    type_7 _e360 = input_1;
    value_1 = _e360;
    type_7 _e363 = value_1;
    local_4 = static_cast<uint>(0);
    local_40 = _e363;
    uint _e368 = local_4;
    uint _e370 = local_40.inner[1];
    local_40.inner[1] = _e370 + _e368;
    uint _e374 = local_40.inner[0];
    local_41 = static_cast<uint>(_e374);
    uint _e378 = local_40.inner[1];
    int _e382 = input_2[static_cast<uint>(_e378)];
    local_5 = _e382;
    int _e384 = local_5;
    type_7 _e386 = output;
    local_42 = _e386;
    uint _e392 = local_42.inner[1];
    local_42.inner[1] = _e392 + static_cast<uint>(base + 17u);
    uint _e396 = local_42.inner[0];
    local_43 = static_cast<uint>(_e396);
    uint _e400 = local_42.inner[1];
    output_1[static_cast<uint>(_e400)] = static_cast<uint>(_e384);
    value = as_type<int>(as_type<uint>(static_cast<int>(lane)) + as_type<uint>(1));
    amount = int {};
    old = int {};
    amount = 2;
    int _e413 = value;
    old = _e413;
    int _e415 = amount;
    int _e416 = value;
    value = as_type<int>(as_type<uint>(_e416) + as_type<uint>(_e415));
    int _e418 = old;
    type_7 _e420 = output;
    local_44 = _e420;
    uint _e426 = local_44.inner[1];
    local_44.inner[1] = _e426 + static_cast<uint>(base + 18u);
    uint _e430 = local_44.inner[0];
    local_45 = static_cast<uint>(_e430);
    uint _e434 = local_44.inner[1];
    output_1[static_cast<uint>(_e434)] = static_cast<uint>(_e418);
    amount_1 = int {};
    old_1 = int {};
    amount_1 = 3;
    int _e443 = value;
    old_1 = _e443;
    int _e445 = amount_1;
    int _e446 = value;
    value = as_type<int>(as_type<uint>(_e446) + as_type<uint>(_e445));
    int _e448 = old_1;
    type_7 _e450 = output;
    local_46 = _e450;
    uint _e456 = local_46.inner[1];
    local_46.inner[1] = _e456 + static_cast<uint>(base + 19u);
    uint _e460 = local_46.inner[0];
    local_47 = static_cast<uint>(_e460);
    uint _e464 = local_46.inner[1];
    output_1[static_cast<uint>(_e464)] = static_cast<uint>(_e448);
    local_1 = false;
    if (false) {
        amount_2 = int {};
        old_2 = int {};
        amount_2 = 2;
        int _e475 = value;
        old_2 = _e475;
        int _e477 = amount_2;
        int _e478 = value;
        value = as_type<int>(as_type<uint>(_e478) + as_type<uint>(_e477));
        int _e480 = old_2;
        local_1 = _e480 != 0;
    }
    local_2 = true;
    if (true) {
    } else {
        amount_3 = int {};
        old_3 = int {};
        amount_3 = 2;
        int _e491 = value;
        old_3 = _e491;
        int _e493 = amount_3;
        int _e494 = value;
        value = as_type<int>(as_type<uint>(_e494) + as_type<uint>(_e493));
        int _e496 = old_3;
        local_2 = _e496 != 0;
    }
    amount_4 = int {};
    old_4 = int {};
    amount_4 = 2;
    int _e505 = value;
    old_4 = _e505;
    int _e507 = amount_4;
    int _e508 = value;
    value = as_type<int>(as_type<uint>(_e508) + as_type<uint>(_e507));
    int _e510 = value;
    type_7 _e512 = output;
    local_48 = _e512;
    uint _e518 = local_48.inner[1];
    local_48.inner[1] = _e518 + static_cast<uint>(base + 20u);
    uint _e522 = local_48.inner[0];
    local_49 = static_cast<uint>(_e522);
    uint _e526 = local_48.inner[1];
    output_1[static_cast<uint>(_e526)] = static_cast<uint>(_e510);
    uint _e529 = default_value_unsigned();
    int _e530 = kind_1(_e529);
    type_7 _e532 = output;
    local_50 = _e532;
    uint _e538 = local_50.inner[1];
    local_50.inner[1] = _e538 + static_cast<uint>(base + 21u);
    uint _e542 = local_50.inner[0];
    local_51 = static_cast<uint>(_e542);
    uint _e546 = local_50.inner[1];
    output_1[static_cast<uint>(_e546)] = static_cast<uint>(_e530);
    type_7 _e549 = input;
    local_3 = static_cast<uint>(0);
    local_52 = _e549;
    uint _e554 = local_3;
    uint _e556 = local_52.inner[1];
    local_52.inner[1] = _e556 + _e554;
    uint _e560 = local_52.inner[0];
    local_53 = static_cast<uint>(_e560);
    uint _e564 = local_52.inner[1];
    int _e567 = input_2[static_cast<uint>(_e564)];
    amount_5 = int {};
    old_5 = int {};
    amount_5 = _e567;
    int _e573 = value;
    old_5 = _e573;
    int _e575 = amount_5;
    int _e576 = value;
    value = as_type<int>(as_type<uint>(_e576) + as_type<uint>(_e575));
    int _e578 = old_5;
    type_7 _e580 = output;
    local_54 = _e580;
    uint _e586 = local_54.inner[1];
    local_54.inner[1] = _e586 + static_cast<uint>(base + 22u);
    uint _e590 = local_54.inner[0];
    local_55 = static_cast<uint>(_e590);
    uint _e594 = local_54.inner[1];
    output_1[static_cast<uint>(_e594)] = static_cast<uint>(_e578);
    int _e597 = value;
    type_7 _e599 = output;
    local_56 = _e599;
    uint _e605 = local_56.inner[1];
    local_56.inner[1] = _e605 + static_cast<uint>(base + 23u);
    uint _e609 = local_56.inner[0];
    local_57 = static_cast<uint>(_e609);
    uint _e613 = local_56.inner[1];
    output_1[static_cast<uint>(_e613)] = static_cast<uint>(_e597);
}
