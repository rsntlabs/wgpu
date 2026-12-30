// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef uint type_4[1];
typedef int type_5[1];
struct type_7 {
    uint inner[2];
};
constant int Frozen_1 = 3;

int choose_template_default(
    bool value_3,
    int bias_1
) {
    return as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(400) + as_type<uint>(static_cast<int>(value_3)))) + as_type<uint>(bias_1));
}

int tied_template_default(
    int value_4,
    int bias_2
) {
    return as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(400) + as_type<uint>(value_4))) + as_type<uint>(bias_2));
}

int inner_template_default(
    int value_5,
    int extra
) {
    return as_type<int>(as_type<uint>(value_5) + as_type<uint>(extra));
}

int add_template_default_int(
    int renamed,
    int other
) {
    return as_type<int>(as_type<uint>(renamed) + as_type<uint>(other));
}

int naga_f2i32(float value) {
    return static_cast<int>(metal::clamp(value, -2147483600.0, 2147483500.0));
}

int converted_template_default_int(
    int value_6,
    int bias_3,
    bool enabled,
    float scale
) {
    return as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(value_6) + as_type<uint>(bias_3))) + as_type<uint>(static_cast<int>(enabled)))) + as_type<uint>(naga_f2i32(scale)));
}

uint wrapped_template_default_int(
    uint value_7
) {
    return value_7;
}

int choose_template_default_int(
    int value_8,
    int bias_4
) {
    return as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(300) + as_type<uint>(value_8))) + as_type<uint>(bias_4));
}

int choose_template_default_bool(
    bool value_9,
    int bias_5
) {
    return as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(300) + as_type<uint>(static_cast<int>(value_9)))) + as_type<uint>(bias_5));
}

int tied_template_default_unsigned(
    uint value_10,
    int bias_6
) {
    return as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(500) + as_type<uint>(static_cast<int>(value_10)))) + as_type<uint>(bias_6));
}

int erased_template_default_5_(
    int result
) {
    return as_type<int>(as_type<uint>(result) + as_type<uint>(5));
}

int add_template_default_unsigned(
    uint renamed_1,
    int other_1
) {
    return as_type<int>(as_type<uint>(static_cast<int>(renamed_1)) + as_type<uint>(other_1));
}

int conditional_template_default_int(
    int value_11,
    int count
) {
    return as_type<int>(as_type<uint>(value_11) + as_type<uint>(count));
}

int casted_template_default_int(
    int value_12,
    int count_1
) {
    return as_type<int>(as_type<uint>(value_12) + as_type<uint>(count_1));
}

int explicit_value_template_default_3_(
    int bias_7
) {
    int _e2 = inner_template_default(bias_7, 2);
    return as_type<int>(as_type<uint>(_e2) + as_type<uint>(3));
}

struct template_default_argumentsInput {
};
kernel void template_default_arguments(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_4& output_1 [[buffer(0)]]
, device type_5 const& input_3 [[buffer(1)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(2)]]
) {
    type_7 output = {};
    type_7 input = {};
    int value = {};
    int Frozen = {};
    int index = {};
    bool local = {};
    bool local_1 = {};
    int local_2 = {};
    type_7 value_1 = {};
    int local_3 = {};
    type_7 value_2 = {};
    int bias = {};
    int local_4 = {};
    int step = {};
    int old = {};
    int step_1 = {};
    int old_1 = {};
    type_7 input_1 = {};
    int index_1 = {};
    uint local_5 = {};
    int local_6 = {};
    type_7 input_2 = {};
    int index_2 = {};
    uint local_7 = {};
    int local_8 = {};
    int step_2 = {};
    int old_2 = {};
    int step_3 = {};
    int old_3 = {};
    int step_4 = {};
    int old_4 = {};
    int step_5 = {};
    int old_5 = {};
    int step_6 = {};
    int old_6 = {};
    type_7 local_9 = {};
    uint local_10 = {};
    type_7 local_11 = {};
    uint local_12 = {};
    type_7 local_13 = {};
    uint local_14 = {};
    type_7 local_15 = {};
    uint local_16 = {};
    type_7 local_17 = {};
    uint local_18 = {};
    type_7 local_19 = {};
    uint local_20 = {};
    type_7 local_21 = {};
    uint local_22 = {};
    type_7 local_23 = {};
    uint local_24 = {};
    type_7 local_25 = {};
    uint local_26 = {};
    type_7 local_27 = {};
    uint local_28 = {};
    type_7 local_29 = {};
    uint local_30 = {};
    type_7 local_31 = {};
    uint local_32 = {};
    type_7 local_33 = {};
    uint local_34 = {};
    type_7 local_35 = {};
    uint local_36 = {};
    type_7 local_37 = {};
    uint local_38 = {};
    type_7 local_39 = {};
    uint local_40 = {};
    type_7 local_41 = {};
    uint local_42 = {};
    type_7 local_43 = {};
    uint local_44 = {};
    type_7 local_45 = {};
    uint local_46 = {};
    type_7 local_47 = {};
    uint local_48 = {};
    type_7 local_49 = {};
    uint local_50 = {};
    type_7 local_51 = {};
    uint local_52 = {};
    type_7 local_53 = {};
    uint local_54 = {};
    type_7 local_55 = {};
    uint local_56 = {};
    type_7 local_57 = {};
    uint local_58 = {};
    type_7 local_59 = {};
    uint local_60 = {};
    type_7 local_61 = {};
    uint local_62 = {};
    output = type_7 {};
    output.inner[0] = 2u;
    output.inner[1] = 0u;
    input = type_7 {};
    input.inner[0] = 3u;
    input.inner[1] = 0u;
    uint lane = threadIdx.x;
    uint base = 4u + (lane * 23u);
    value = as_type<int>(as_type<uint>(static_cast<int>(lane)) + as_type<uint>(1));
    Frozen = 99;
    int _e24 = value;
    int _e26 = add_template_default_int(_e24, 3);
    type_7 _e29 = output;
    local_9 = _e29;
    uint _e32 = local_9.inner[1];
    local_9.inner[1] = _e32 + base;
    uint _e36 = local_9.inner[0];
    local_10 = static_cast<uint>(_e36);
    uint _e40 = local_9.inner[1];
    output_1[static_cast<uint>(_e40)] = static_cast<uint>(_e26);
    int _e44 = value;
    int _e46 = add_template_default_int(_e44, 9);
    type_7 _e48 = output;
    local_11 = _e48;
    uint _e54 = local_11.inner[1];
    local_11.inner[1] = _e54 + static_cast<uint>(base + 1u);
    uint _e58 = local_11.inner[0];
    local_12 = static_cast<uint>(_e58);
    uint _e62 = local_11.inner[1];
    output_1[static_cast<uint>(_e62)] = static_cast<uint>(_e46);
    int _e65 = value;
    int _e69 = converted_template_default_int(_e65, 3, true, 2.0);
    type_7 _e71 = output;
    local_13 = _e71;
    uint _e77 = local_13.inner[1];
    local_13.inner[1] = _e77 + static_cast<uint>(base + 2u);
    uint _e81 = local_13.inner[0];
    local_14 = static_cast<uint>(_e81);
    uint _e85 = local_13.inner[1];
    output_1[static_cast<uint>(_e85)] = static_cast<uint>(_e69);
    uint _e89 = wrapped_template_default_int(4294967295u);
    type_7 _e90 = output;
    local_15 = _e90;
    uint _e96 = local_15.inner[1];
    local_15.inner[1] = _e96 + static_cast<uint>(base + 3u);
    uint _e100 = local_15.inner[0];
    local_16 = static_cast<uint>(_e100);
    uint _e104 = local_15.inner[1];
    output_1[static_cast<uint>(_e104)] = _e89;
    int _e109 = choose_template_default(true, 4);
    type_7 _e111 = output;
    local_17 = _e111;
    uint _e117 = local_17.inner[1];
    local_17.inner[1] = _e117 + static_cast<uint>(base + 4u);
    uint _e121 = local_17.inner[0];
    local_18 = static_cast<uint>(_e121);
    uint _e125 = local_17.inner[1];
    output_1[static_cast<uint>(_e125)] = static_cast<uint>(_e109);
    int _e130 = choose_template_default_int(1, 3);
    type_7 _e132 = output;
    local_19 = _e132;
    uint _e138 = local_19.inner[1];
    local_19.inner[1] = _e138 + static_cast<uint>(base + 5u);
    uint _e142 = local_19.inner[0];
    local_20 = static_cast<uint>(_e142);
    uint _e146 = local_19.inner[1];
    output_1[static_cast<uint>(_e146)] = static_cast<uint>(_e130);
    int _e151 = choose_template_default_bool(true, 3);
    type_7 _e153 = output;
    local_21 = _e153;
    uint _e159 = local_21.inner[1];
    local_21.inner[1] = _e159 + static_cast<uint>(base + 6u);
    uint _e163 = local_21.inner[0];
    local_22 = static_cast<uint>(_e163);
    uint _e167 = local_21.inner[1];
    output_1[static_cast<uint>(_e167)] = static_cast<uint>(_e151);
    type_7 _e171 = input;
    local_3 = int {};
    value_1 = _e171;
    type_7 _e176 = value_1;
    local_23 = _e176;
    uint _e179 = local_23.inner[0];
    local_24 = static_cast<uint>(_e179);
    uint _e183 = local_23.inner[1];
    int _e187 = input_3[static_cast<uint>(_e183)];
    local_3 = _e187;
    int _e189 = local_3;
    type_7 _e193 = output;
    local_25 = _e193;
    uint _e199 = local_25.inner[1];
    local_25.inner[1] = _e199 + static_cast<uint>(base + 7u);
    uint _e203 = local_25.inner[0];
    local_26 = static_cast<uint>(_e203);
    uint _e207 = local_25.inner[1];
    output_1[static_cast<uint>(_e207)] = static_cast<uint>(as_type<int>(as_type<uint>(200) + as_type<uint>(_e189)));
    type_7 _e210 = input;
    bias = int {};
    local_4 = int {};
    value_2 = _e210;
    bias = 4;
    type_7 _e219 = value_2;
    local_27 = _e219;
    uint _e222 = local_27.inner[0];
    local_28 = static_cast<uint>(_e222);
    uint _e226 = local_27.inner[1];
    int _e229 = input_3[static_cast<uint>(_e226)];
    local_4 = _e229;
    int _e231 = local_4;
    int _e234 = bias;
    type_7 _e237 = output;
    local_29 = _e237;
    uint _e243 = local_29.inner[1];
    local_29.inner[1] = _e243 + static_cast<uint>(base + 8u);
    uint _e247 = local_29.inner[0];
    local_30 = static_cast<uint>(_e247);
    uint _e251 = local_29.inner[1];
    output_1[static_cast<uint>(_e251)] = static_cast<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(200) + as_type<uint>(_e231))) + as_type<uint>(_e234)));
    int _e256 = tied_template_default(1, 2);
    type_7 _e258 = output;
    local_31 = _e258;
    uint _e264 = local_31.inner[1];
    local_31.inner[1] = _e264 + static_cast<uint>(base + 9u);
    uint _e268 = local_31.inner[0];
    local_32 = static_cast<uint>(_e268);
    uint _e272 = local_31.inner[1];
    output_1[static_cast<uint>(_e272)] = static_cast<uint>(_e256);
    int _e277 = tied_template_default_unsigned(1u, 3);
    type_7 _e279 = output;
    local_33 = _e279;
    uint _e285 = local_33.inner[1];
    local_33.inner[1] = _e285 + static_cast<uint>(base + 10u);
    uint _e289 = local_33.inner[0];
    local_34 = static_cast<uint>(_e289);
    uint _e293 = local_33.inner[1];
    output_1[static_cast<uint>(_e293)] = static_cast<uint>(_e277);
    step = int {};
    old = int {};
    step = 2;
    int _e302 = value;
    old = _e302;
    int _e304 = step;
    int _e305 = value;
    value = as_type<int>(as_type<uint>(_e305) + as_type<uint>(_e304));
    int _e307 = old;
    type_7 _e309 = output;
    local_35 = _e309;
    uint _e315 = local_35.inner[1];
    local_35.inner[1] = _e315 + static_cast<uint>(base + 11u);
    uint _e319 = local_35.inner[0];
    local_36 = static_cast<uint>(_e319);
    uint _e323 = local_35.inner[1];
    output_1[static_cast<uint>(_e323)] = static_cast<uint>(_e307);
    step_1 = int {};
    old_1 = int {};
    step_1 = 5;
    int _e332 = value;
    old_1 = _e332;
    int _e334 = step_1;
    int _e335 = value;
    value = as_type<int>(as_type<uint>(_e335) + as_type<uint>(_e334));
    int _e337 = old_1;
    type_7 _e339 = output;
    local_37 = _e339;
    uint _e345 = local_37.inner[1];
    local_37.inner[1] = _e345 + static_cast<uint>(base + 12u);
    uint _e349 = local_37.inner[0];
    local_38 = static_cast<uint>(_e349);
    uint _e353 = local_37.inner[1];
    output_1[static_cast<uint>(_e353)] = static_cast<uint>(_e337);
    type_7 _e356 = input;
    index_1 = int {};
    local_5 = uint {};
    local_6 = int {};
    input_1 = _e356;
    index_1 = 1;
    type_7 _e367 = input_1;
    int _e368 = index_1;
    local_5 = static_cast<uint>(_e368);
    local_39 = _e367;
    uint _e372 = local_5;
    uint _e374 = local_39.inner[1];
    local_39.inner[1] = _e374 + _e372;
    uint _e378 = local_39.inner[0];
    local_40 = static_cast<uint>(_e378);
    uint _e382 = local_39.inner[1];
    int _e385 = input_3[static_cast<uint>(_e382)];
    local_6 = _e385;
    int _e387 = local_6;
    type_7 _e389 = output;
    local_41 = _e389;
    uint _e395 = local_41.inner[1];
    local_41.inner[1] = _e395 + static_cast<uint>(base + 13u);
    uint _e399 = local_41.inner[0];
    local_42 = static_cast<uint>(_e399);
    uint _e403 = local_41.inner[1];
    output_1[static_cast<uint>(_e403)] = static_cast<uint>(_e387);
    int _e407 = erased_template_default_5_(7);
    type_7 _e409 = output;
    local_43 = _e409;
    uint _e415 = local_43.inner[1];
    local_43.inner[1] = _e415 + static_cast<uint>(base + 14u);
    uint _e419 = local_43.inner[0];
    local_44 = static_cast<uint>(_e419);
    uint _e423 = local_43.inner[1];
    output_1[static_cast<uint>(_e423)] = static_cast<uint>(_e407);
    index = 0;
    type_7 _e428 = input;
    int _e429 = index;
    index = as_type<int>(as_type<uint>(_e429) + as_type<uint>(1));
    index_2 = int {};
    local_7 = uint {};
    local_8 = int {};
    input_2 = _e428;
    uint _e441 = input_2.inner[1];
    input_2.inner[1] = _e441 + static_cast<uint>(_e429);
    index_2 = 1;
    type_7 _e447 = input_2;
    int _e448 = index_2;
    local_7 = static_cast<uint>(_e448);
    local_45 = _e447;
    uint _e452 = local_7;
    uint _e454 = local_45.inner[1];
    local_45.inner[1] = _e454 + _e452;
    uint _e458 = local_45.inner[0];
    local_46 = static_cast<uint>(_e458);
    uint _e462 = local_45.inner[1];
    int _e465 = input_3[static_cast<uint>(_e462)];
    local_8 = _e465;
    int _e467 = local_8;
    type_7 _e469 = output;
    local_47 = _e469;
    uint _e475 = local_47.inner[1];
    local_47.inner[1] = _e475 + static_cast<uint>(base + 15u);
    uint _e479 = local_47.inner[0];
    local_48 = static_cast<uint>(_e479);
    uint _e483 = local_47.inner[1];
    output_1[static_cast<uint>(_e483)] = static_cast<uint>(_e467);
    local = false;
    if (false) {
        step_2 = int {};
        old_2 = int {};
        step_2 = 2;
        int _e494 = value;
        old_2 = _e494;
        int _e496 = step_2;
        int _e497 = value;
        value = as_type<int>(as_type<uint>(_e497) + as_type<uint>(_e496));
        int _e499 = old_2;
        local = _e499 != 0;
    }
    local_1 = true;
    if (true) {
    } else {
        step_3 = int {};
        old_3 = int {};
        step_3 = 2;
        int _e510 = value;
        old_3 = _e510;
        int _e512 = step_3;
        int _e513 = value;
        value = as_type<int>(as_type<uint>(_e513) + as_type<uint>(_e512));
        int _e515 = old_3;
        local_1 = _e515 != 0;
    }
    if ((lane & 1u) == 0u) {
        step_4 = int {};
        old_4 = int {};
        step_4 = 2;
        int _e528 = value;
        old_4 = _e528;
        int _e530 = step_4;
        int _e531 = value;
        value = as_type<int>(as_type<uint>(_e531) + as_type<uint>(_e530));
        int _e533 = old_4;
        local_2 = _e533;
    } else {
        step_5 = int {};
        old_5 = int {};
        step_5 = 3;
        int _e541 = value;
        old_5 = _e541;
        int _e543 = step_5;
        int _e544 = value;
        value = as_type<int>(as_type<uint>(_e544) + as_type<uint>(_e543));
        int _e546 = old_5;
        local_2 = _e546;
    }
    step_6 = int {};
    old_6 = int {};
    step_6 = 2;
    int _e554 = value;
    old_6 = _e554;
    int _e556 = step_6;
    int _e557 = value;
    value = as_type<int>(as_type<uint>(_e557) + as_type<uint>(_e556));
    int _e559 = value;
    type_7 _e561 = output;
    local_49 = _e561;
    uint _e567 = local_49.inner[1];
    local_49.inner[1] = _e567 + static_cast<uint>(base + 16u);
    uint _e571 = local_49.inner[0];
    local_50 = static_cast<uint>(_e571);
    uint _e575 = local_49.inner[1];
    output_1[static_cast<uint>(_e575)] = static_cast<uint>(_e559);
    int _e578 = index;
    type_7 _e580 = output;
    local_51 = _e580;
    uint _e586 = local_51.inner[1];
    local_51.inner[1] = _e586 + static_cast<uint>(base + 17u);
    uint _e590 = local_51.inner[0];
    local_52 = static_cast<uint>(_e590);
    uint _e594 = local_51.inner[1];
    output_1[static_cast<uint>(_e594)] = static_cast<uint>(_e578);
    int _e599 = add_template_default_int(0, 3);
    type_7 _e601 = output;
    local_53 = _e601;
    uint _e607 = local_53.inner[1];
    local_53.inner[1] = _e607 + static_cast<uint>(base + 18u);
    uint _e611 = local_53.inner[0];
    local_54 = static_cast<uint>(_e611);
    uint _e615 = local_53.inner[1];
    output_1[static_cast<uint>(_e615)] = static_cast<uint>(_e599);
    int _e620 = add_template_default_unsigned(2u, 3);
    type_7 _e622 = output;
    local_55 = _e622;
    uint _e628 = local_55.inner[1];
    local_55.inner[1] = _e628 + static_cast<uint>(base + 19u);
    uint _e632 = local_55.inner[0];
    local_56 = static_cast<uint>(_e632);
    uint _e636 = local_55.inner[1];
    output_1[static_cast<uint>(_e636)] = static_cast<uint>(_e620);
    int _e641 = conditional_template_default_int(1, 2);
    type_7 _e643 = output;
    local_57 = _e643;
    uint _e649 = local_57.inner[1];
    local_57.inner[1] = _e649 + static_cast<uint>(base + 20u);
    uint _e653 = local_57.inner[0];
    local_58 = static_cast<uint>(_e653);
    uint _e657 = local_57.inner[1];
    output_1[static_cast<uint>(_e657)] = static_cast<uint>(_e641);
    int _e662 = casted_template_default_int(1, 3);
    type_7 _e664 = output;
    local_59 = _e664;
    uint _e670 = local_59.inner[1];
    local_59.inner[1] = _e670 + static_cast<uint>(base + 21u);
    uint _e674 = local_59.inner[0];
    local_60 = static_cast<uint>(_e674);
    uint _e678 = local_59.inner[1];
    output_1[static_cast<uint>(_e678)] = static_cast<uint>(_e662);
    int _e682 = explicit_value_template_default_3_(7);
    type_7 _e684 = output;
    local_61 = _e684;
    uint _e690 = local_61.inner[1];
    local_61.inner[1] = _e690 + static_cast<uint>(base + 22u);
    uint _e694 = local_61.inner[0];
    local_62 = static_cast<uint>(_e694);
    uint _e698 = local_61.inner[1];
    output_1[static_cast<uint>(_e698)] = static_cast<uint>(_e682);
}
