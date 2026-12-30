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

int add_default(
    int value_1,
    int step_7
) {
    return as_type<int>(as_type<uint>(value_1) + as_type<uint>(step_7));
}

int combine_default(
    int first,
    int second
) {
    return as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(first) * as_type<uint>(10))) + as_type<uint>(second));
}

int naga_f2i32(float value) {
    return static_cast<int>(metal::clamp(value, -2147483600.0, 2147483500.0));
}

int converted_default(
    int value_2,
    bool enabled,
    float scale
) {
    return as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(value_2) + as_type<uint>(static_cast<int>(enabled)))) + as_type<uint>(naga_f2i32(scale)));
}

uint wrapped_default(
    uint value_3
) {
    return value_3;
}

int choose_default(
    int value_4,
    int extra
) {
    return as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(100) + as_type<uint>(value_4))) + as_type<uint>(extra));
}

int choose_default_1(
    uint value_5,
    float extra_1
) {
    return as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(200) + as_type<uint>(static_cast<int>(value_5)))) + as_type<uint>(naga_f2i32(extra_1)));
}

int choose_default_2(
    bool value_6,
    int extra_2
) {
    return as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(300) + as_type<uint>(static_cast<int>(value_6)))) + as_type<uint>(extra_2));
}

int erased_default(
    int result
) {
    return result;
}

int ranked_default(
    int value_7,
    int extra_3
) {
    return as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(400) + as_type<uint>(value_7))) + as_type<uint>(extra_3));
}

int ranked_default_unsigned(
    uint value_8
) {
    return as_type<int>(as_type<uint>(500) + as_type<uint>(static_cast<int>(value_8)));
}

struct default_argumentsInput {
};
kernel void default_arguments(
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
    int step = {};
    int old = {};
    int step_1 = {};
    int old_1 = {};
    type_7 input_1 = {};
    int index_1 = {};
    uint local_3 = {};
    int local_4 = {};
    type_7 input_2 = {};
    int index_2 = {};
    uint local_5 = {};
    int local_6 = {};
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
    type_7 local_7 = {};
    uint local_8 = {};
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
    output = type_7 {};
    output.inner[0] = 2u;
    output.inner[1] = 0u;
    input = type_7 {};
    input.inner[0] = 3u;
    input.inner[1] = 0u;
    uint lane = threadIdx.x;
    uint base = 4u + (lane * 20u);
    value = as_type<int>(as_type<uint>(static_cast<int>(lane)) + as_type<uint>(1));
    Frozen = 99;
    int _e24 = value;
    int _e26 = add_default(_e24, 3);
    type_7 _e29 = output;
    local_7 = _e29;
    uint _e32 = local_7.inner[1];
    local_7.inner[1] = _e32 + base;
    uint _e36 = local_7.inner[0];
    local_8 = static_cast<uint>(_e36);
    uint _e40 = local_7.inner[1];
    output_1[static_cast<uint>(_e40)] = static_cast<uint>(_e26);
    int _e44 = value;
    int _e46 = add_default(_e44, 9);
    type_7 _e48 = output;
    local_9 = _e48;
    uint _e54 = local_9.inner[1];
    local_9.inner[1] = _e54 + static_cast<uint>(base + 1u);
    uint _e58 = local_9.inner[0];
    local_10 = static_cast<uint>(_e58);
    uint _e62 = local_9.inner[1];
    output_1[static_cast<uint>(_e62)] = static_cast<uint>(_e46);
    int _e67 = combine_default(2, 1);
    type_7 _e69 = output;
    local_11 = _e69;
    uint _e75 = local_11.inner[1];
    local_11.inner[1] = _e75 + static_cast<uint>(base + 2u);
    uint _e79 = local_11.inner[0];
    local_12 = static_cast<uint>(_e79);
    uint _e83 = local_11.inner[1];
    output_1[static_cast<uint>(_e83)] = static_cast<uint>(_e67);
    int _e88 = combine_default(4, 1);
    type_7 _e90 = output;
    local_13 = _e90;
    uint _e96 = local_13.inner[1];
    local_13.inner[1] = _e96 + static_cast<uint>(base + 3u);
    uint _e100 = local_13.inner[0];
    local_14 = static_cast<uint>(_e100);
    uint _e104 = local_13.inner[1];
    output_1[static_cast<uint>(_e104)] = static_cast<uint>(_e88);
    int _e109 = combine_default(4, 5);
    type_7 _e111 = output;
    local_15 = _e111;
    uint _e117 = local_15.inner[1];
    local_15.inner[1] = _e117 + static_cast<uint>(base + 4u);
    uint _e121 = local_15.inner[0];
    local_16 = static_cast<uint>(_e121);
    uint _e125 = local_15.inner[1];
    output_1[static_cast<uint>(_e125)] = static_cast<uint>(_e109);
    int _e131 = converted_default(3, true, 2.0);
    type_7 _e133 = output;
    local_17 = _e133;
    uint _e139 = local_17.inner[1];
    local_17.inner[1] = _e139 + static_cast<uint>(base + 5u);
    uint _e143 = local_17.inner[0];
    local_18 = static_cast<uint>(_e143);
    uint _e147 = local_17.inner[1];
    output_1[static_cast<uint>(_e147)] = static_cast<uint>(_e131);
    uint _e151 = wrapped_default(4294967295u);
    type_7 _e152 = output;
    local_19 = _e152;
    uint _e158 = local_19.inner[1];
    local_19.inner[1] = _e158 + static_cast<uint>(base + 6u);
    uint _e162 = local_19.inner[0];
    local_20 = static_cast<uint>(_e162);
    uint _e166 = local_19.inner[1];
    output_1[static_cast<uint>(_e166)] = _e151;
    int _e171 = choose_default(1, 1);
    type_7 _e173 = output;
    local_21 = _e173;
    uint _e179 = local_21.inner[1];
    local_21.inner[1] = _e179 + static_cast<uint>(base + 7u);
    uint _e183 = local_21.inner[0];
    local_22 = static_cast<uint>(_e183);
    uint _e187 = local_21.inner[1];
    output_1[static_cast<uint>(_e187)] = static_cast<uint>(_e171);
    int _e192 = choose_default_1(1u, 2.0);
    type_7 _e194 = output;
    local_23 = _e194;
    uint _e200 = local_23.inner[1];
    local_23.inner[1] = _e200 + static_cast<uint>(base + 8u);
    uint _e204 = local_23.inner[0];
    local_24 = static_cast<uint>(_e204);
    uint _e208 = local_23.inner[1];
    output_1[static_cast<uint>(_e208)] = static_cast<uint>(_e192);
    int _e213 = choose_default_2(true, 3);
    type_7 _e215 = output;
    local_25 = _e215;
    uint _e221 = local_25.inner[1];
    local_25.inner[1] = _e221 + static_cast<uint>(base + 9u);
    uint _e225 = local_25.inner[0];
    local_26 = static_cast<uint>(_e225);
    uint _e229 = local_25.inner[1];
    output_1[static_cast<uint>(_e229)] = static_cast<uint>(_e213);
    step = int {};
    old = int {};
    step = 2;
    int _e238 = value;
    old = _e238;
    int _e240 = step;
    int _e241 = value;
    value = as_type<int>(as_type<uint>(_e241) + as_type<uint>(_e240));
    int _e243 = old;
    type_7 _e245 = output;
    local_27 = _e245;
    uint _e251 = local_27.inner[1];
    local_27.inner[1] = _e251 + static_cast<uint>(base + 10u);
    uint _e255 = local_27.inner[0];
    local_28 = static_cast<uint>(_e255);
    uint _e259 = local_27.inner[1];
    output_1[static_cast<uint>(_e259)] = static_cast<uint>(_e243);
    step_1 = int {};
    old_1 = int {};
    step_1 = 5;
    int _e268 = value;
    old_1 = _e268;
    int _e270 = step_1;
    int _e271 = value;
    value = as_type<int>(as_type<uint>(_e271) + as_type<uint>(_e270));
    int _e273 = old_1;
    type_7 _e275 = output;
    local_29 = _e275;
    uint _e281 = local_29.inner[1];
    local_29.inner[1] = _e281 + static_cast<uint>(base + 11u);
    uint _e285 = local_29.inner[0];
    local_30 = static_cast<uint>(_e285);
    uint _e289 = local_29.inner[1];
    output_1[static_cast<uint>(_e289)] = static_cast<uint>(_e273);
    type_7 _e293 = input;
    index_1 = int {};
    local_3 = uint {};
    local_4 = int {};
    input_1 = _e293;
    index_1 = 1;
    type_7 _e304 = input_1;
    int _e305 = index_1;
    local_3 = static_cast<uint>(_e305);
    local_31 = _e304;
    uint _e309 = local_3;
    uint _e311 = local_31.inner[1];
    local_31.inner[1] = _e311 + _e309;
    uint _e315 = local_31.inner[0];
    local_32 = static_cast<uint>(_e315);
    uint _e319 = local_31.inner[1];
    int _e323 = input_3[static_cast<uint>(_e319)];
    local_4 = _e323;
    int _e325 = local_4;
    type_7 _e327 = output;
    local_33 = _e327;
    uint _e333 = local_33.inner[1];
    local_33.inner[1] = _e333 + static_cast<uint>(base + 12u);
    uint _e337 = local_33.inner[0];
    local_34 = static_cast<uint>(_e337);
    uint _e341 = local_33.inner[1];
    output_1[static_cast<uint>(_e341)] = static_cast<uint>(_e325);
    int _e345 = erased_default(7);
    type_7 _e347 = output;
    local_35 = _e347;
    uint _e353 = local_35.inner[1];
    local_35.inner[1] = _e353 + static_cast<uint>(base + 13u);
    uint _e357 = local_35.inner[0];
    local_36 = static_cast<uint>(_e357);
    uint _e361 = local_35.inner[1];
    output_1[static_cast<uint>(_e361)] = static_cast<uint>(_e345);
    index = 0;
    type_7 _e366 = input;
    int _e367 = index;
    index = as_type<int>(as_type<uint>(_e367) + as_type<uint>(1));
    index_2 = int {};
    local_5 = uint {};
    local_6 = int {};
    input_2 = _e366;
    uint _e379 = input_2.inner[1];
    input_2.inner[1] = _e379 + static_cast<uint>(_e367);
    index_2 = 1;
    type_7 _e385 = input_2;
    int _e386 = index_2;
    local_5 = static_cast<uint>(_e386);
    local_37 = _e385;
    uint _e390 = local_5;
    uint _e392 = local_37.inner[1];
    local_37.inner[1] = _e392 + _e390;
    uint _e396 = local_37.inner[0];
    local_38 = static_cast<uint>(_e396);
    uint _e400 = local_37.inner[1];
    int _e403 = input_3[static_cast<uint>(_e400)];
    local_6 = _e403;
    int _e405 = local_6;
    type_7 _e407 = output;
    local_39 = _e407;
    uint _e413 = local_39.inner[1];
    local_39.inner[1] = _e413 + static_cast<uint>(base + 14u);
    uint _e417 = local_39.inner[0];
    local_40 = static_cast<uint>(_e417);
    uint _e421 = local_39.inner[1];
    output_1[static_cast<uint>(_e421)] = static_cast<uint>(_e405);
    local = false;
    if (false) {
        step_2 = int {};
        old_2 = int {};
        step_2 = 2;
        int _e432 = value;
        old_2 = _e432;
        int _e434 = step_2;
        int _e435 = value;
        value = as_type<int>(as_type<uint>(_e435) + as_type<uint>(_e434));
        int _e437 = old_2;
        local = _e437 != 0;
    }
    local_1 = true;
    if (true) {
    } else {
        step_3 = int {};
        old_3 = int {};
        step_3 = 2;
        int _e448 = value;
        old_3 = _e448;
        int _e450 = step_3;
        int _e451 = value;
        value = as_type<int>(as_type<uint>(_e451) + as_type<uint>(_e450));
        int _e453 = old_3;
        local_1 = _e453 != 0;
    }
    if ((lane & 1u) == 0u) {
        step_4 = int {};
        old_4 = int {};
        step_4 = 2;
        int _e466 = value;
        old_4 = _e466;
        int _e468 = step_4;
        int _e469 = value;
        value = as_type<int>(as_type<uint>(_e469) + as_type<uint>(_e468));
        int _e471 = old_4;
        local_2 = _e471;
    } else {
        step_5 = int {};
        old_5 = int {};
        step_5 = 3;
        int _e479 = value;
        old_5 = _e479;
        int _e481 = step_5;
        int _e482 = value;
        value = as_type<int>(as_type<uint>(_e482) + as_type<uint>(_e481));
        int _e484 = old_5;
        local_2 = _e484;
    }
    step_6 = int {};
    old_6 = int {};
    step_6 = 2;
    int _e492 = value;
    old_6 = _e492;
    int _e494 = step_6;
    int _e495 = value;
    value = as_type<int>(as_type<uint>(_e495) + as_type<uint>(_e494));
    int _e497 = value;
    type_7 _e499 = output;
    local_41 = _e499;
    uint _e505 = local_41.inner[1];
    local_41.inner[1] = _e505 + static_cast<uint>(base + 15u);
    uint _e509 = local_41.inner[0];
    local_42 = static_cast<uint>(_e509);
    uint _e513 = local_41.inner[1];
    output_1[static_cast<uint>(_e513)] = static_cast<uint>(_e497);
    int _e516 = index;
    type_7 _e518 = output;
    local_43 = _e518;
    uint _e524 = local_43.inner[1];
    local_43.inner[1] = _e524 + static_cast<uint>(base + 16u);
    uint _e528 = local_43.inner[0];
    local_44 = static_cast<uint>(_e528);
    uint _e532 = local_43.inner[1];
    output_1[static_cast<uint>(_e532)] = static_cast<uint>(_e516);
    int _e537 = add_default(0, 3);
    type_7 _e539 = output;
    local_45 = _e539;
    uint _e545 = local_45.inner[1];
    local_45.inner[1] = _e545 + static_cast<uint>(base + 17u);
    uint _e549 = local_45.inner[0];
    local_46 = static_cast<uint>(_e549);
    uint _e553 = local_45.inner[1];
    output_1[static_cast<uint>(_e553)] = static_cast<uint>(_e537);
    int _e558 = ranked_default(1, 2);
    type_7 _e560 = output;
    local_47 = _e560;
    uint _e566 = local_47.inner[1];
    local_47.inner[1] = _e566 + static_cast<uint>(base + 18u);
    uint _e570 = local_47.inner[0];
    local_48 = static_cast<uint>(_e570);
    uint _e574 = local_47.inner[1];
    output_1[static_cast<uint>(_e574)] = static_cast<uint>(_e558);
    int _e578 = ranked_default_unsigned(1u);
    type_7 _e580 = output;
    local_49 = _e580;
    uint _e586 = local_49.inner[1];
    local_49.inner[1] = _e586 + static_cast<uint>(base + 19u);
    uint _e590 = local_49.inner[0];
    local_50 = static_cast<uint>(_e590);
    uint _e594 = local_49.inner[1];
    output_1[static_cast<uint>(_e594)] = static_cast<uint>(_e578);
}
