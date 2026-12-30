static const int Frozen_1 = int(3);

RWByteAddressBuffer output_1 : register(u0);
ByteAddressBuffer input_3 : register(t1);

int choose_template_default(bool value_3, int bias_1)
{
    return asint(asuint(asint(asuint(int(400)) + asuint(int(value_3)))) + asuint(bias_1));
}

int tied_template_default(int value_4, int bias_2)
{
    return asint(asuint(asint(asuint(int(400)) + asuint(value_4))) + asuint(bias_2));
}

int inner_template_default(int value_5, int extra)
{
    return asint(asuint(value_5) + asuint(extra));
}

int add_template_default_int(int renamed, int other)
{
    return asint(asuint(renamed) + asuint(other));
}

int naga_f2i32(float value) {
    return int(clamp(value, -2147483600.0, 2147483500.0));
}

int converted_template_default_int(int value_6, int bias_3, bool enabled, float scale)
{
    return asint(asuint(asint(asuint(asint(asuint(value_6) + asuint(bias_3))) + asuint(int(enabled)))) + asuint(naga_f2i32(scale)));
}

uint wrapped_template_default_int(uint value_7)
{
    return value_7;
}

int choose_template_default_int(int value_8, int bias_4)
{
    return asint(asuint(asint(asuint(int(300)) + asuint(value_8))) + asuint(bias_4));
}

int choose_template_default_bool(bool value_9, int bias_5)
{
    return asint(asuint(asint(asuint(int(300)) + asuint(int(value_9)))) + asuint(bias_5));
}

int tied_template_default_unsigned(uint value_10, int bias_6)
{
    return asint(asuint(asint(asuint(int(500)) + asuint(int(value_10)))) + asuint(bias_6));
}

int erased_template_default_5_(int result)
{
    return asint(asuint(result) + asuint(int(5)));
}

int add_template_default_unsigned(uint renamed_1, int other_1)
{
    return asint(asuint(int(renamed_1)) + asuint(other_1));
}

int conditional_template_default_int(int value_11, int count)
{
    return asint(asuint(value_11) + asuint(count));
}

int casted_template_default_int(int value_12, int count_1)
{
    return asint(asuint(value_12) + asuint(count_1));
}

int explicit_value_template_default_3_(int bias_7)
{
    const int _e2 = inner_template_default(bias_7, int(2));
    return asint(asuint(_e2) + asuint(int(3)));
}

typedef uint ret_ZeroValuearray2_uint_[2];
ret_ZeroValuearray2_uint_ ZeroValuearray2_uint_() {
    return (uint[2])0;
}

int ZeroValueint() {
    return (int)0;
}

uint ZeroValueuint() {
    return (uint)0;
}

[numthreads(4, 1, 1)]
void template_default_arguments(uint3 threadIdx : SV_GroupThreadID)
{
    uint output[2] = (uint[2])0;
    uint input[2] = (uint[2])0;
    int value = (int)0;
    int Frozen = (int)0;
    int index = (int)0;
    bool local = (bool)0;
    bool local_1 = (bool)0;
    int local_2 = (int)0;
    uint value_1[2] = (uint[2])0;
    int local_3 = (int)0;
    uint value_2[2] = (uint[2])0;
    int bias = (int)0;
    int local_4 = (int)0;
    int step_ = (int)0;
    int old = (int)0;
    int step_1 = (int)0;
    int old_1 = (int)0;
    uint input_1[2] = (uint[2])0;
    int index_1 = (int)0;
    uint local_5 = (uint)0;
    int local_6 = (int)0;
    uint input_2[2] = (uint[2])0;
    int index_2 = (int)0;
    uint local_7 = (uint)0;
    int local_8 = (int)0;
    int step_2 = (int)0;
    int old_2 = (int)0;
    int step_3 = (int)0;
    int old_3 = (int)0;
    int step_4 = (int)0;
    int old_4 = (int)0;
    int step_5 = (int)0;
    int old_5 = (int)0;
    int step_6 = (int)0;
    int old_6 = (int)0;
    uint local_9[2] = (uint[2])0;
    uint local_10 = (uint)0;
    uint local_11[2] = (uint[2])0;
    uint local_12 = (uint)0;
    uint local_13[2] = (uint[2])0;
    uint local_14 = (uint)0;
    uint local_15[2] = (uint[2])0;
    uint local_16 = (uint)0;
    uint local_17[2] = (uint[2])0;
    uint local_18 = (uint)0;
    uint local_19[2] = (uint[2])0;
    uint local_20 = (uint)0;
    uint local_21[2] = (uint[2])0;
    uint local_22 = (uint)0;
    uint local_23[2] = (uint[2])0;
    uint local_24 = (uint)0;
    uint local_25[2] = (uint[2])0;
    uint local_26 = (uint)0;
    uint local_27[2] = (uint[2])0;
    uint local_28 = (uint)0;
    uint local_29[2] = (uint[2])0;
    uint local_30 = (uint)0;
    uint local_31[2] = (uint[2])0;
    uint local_32 = (uint)0;
    uint local_33[2] = (uint[2])0;
    uint local_34 = (uint)0;
    uint local_35[2] = (uint[2])0;
    uint local_36 = (uint)0;
    uint local_37[2] = (uint[2])0;
    uint local_38 = (uint)0;
    uint local_39[2] = (uint[2])0;
    uint local_40 = (uint)0;
    uint local_41[2] = (uint[2])0;
    uint local_42 = (uint)0;
    uint local_43[2] = (uint[2])0;
    uint local_44 = (uint)0;
    uint local_45[2] = (uint[2])0;
    uint local_46 = (uint)0;
    uint local_47[2] = (uint[2])0;
    uint local_48 = (uint)0;
    uint local_49[2] = (uint[2])0;
    uint local_50 = (uint)0;
    uint local_51[2] = (uint[2])0;
    uint local_52 = (uint)0;
    uint local_53[2] = (uint[2])0;
    uint local_54 = (uint)0;
    uint local_55[2] = (uint[2])0;
    uint local_56 = (uint)0;
    uint local_57[2] = (uint[2])0;
    uint local_58 = (uint)0;
    uint local_59[2] = (uint[2])0;
    uint local_60 = (uint)0;
    uint local_61[2] = (uint[2])0;
    uint local_62 = (uint)0;

    output = ZeroValuearray2_uint_();
    output[0] = 2u;
    output[1] = 0u;
    input = ZeroValuearray2_uint_();
    input[0] = 3u;
    input[1] = 0u;
    uint lane = threadIdx.x;
    uint base = (4u + (lane * 23u));
    value = asint(asuint(int(lane)) + asuint(int(1)));
    Frozen = int(99);
    int _e24 = value;
    const int _e26 = add_template_default_int(_e24, int(3));
    uint _e29[2] = output;
    local_9 = _e29;
    uint _e32 = local_9[1];
    local_9[1] = (_e32 + base);
    uint _e36 = local_9[0];
    local_10 = uint(_e36);
    uint _e40 = local_9[1];
    output_1.Store(uint(_e40)*4, asuint(uint(_e26)));
    int _e44 = value;
    const int _e46 = add_template_default_int(_e44, int(9));
    uint _e48[2] = output;
    local_11 = _e48;
    uint _e54 = local_11[1];
    local_11[1] = (_e54 + uint((base + 1u)));
    uint _e58 = local_11[0];
    local_12 = uint(_e58);
    uint _e62 = local_11[1];
    output_1.Store(uint(_e62)*4, asuint(uint(_e46)));
    int _e65 = value;
    const int _e69 = converted_template_default_int(_e65, int(3), true, 2.0);
    uint _e71[2] = output;
    local_13 = _e71;
    uint _e77 = local_13[1];
    local_13[1] = (_e77 + uint((base + 2u)));
    uint _e81 = local_13[0];
    local_14 = uint(_e81);
    uint _e85 = local_13[1];
    output_1.Store(uint(_e85)*4, asuint(uint(_e69)));
    const uint _e89 = wrapped_template_default_int(4294967295u);
    uint _e90[2] = output;
    local_15 = _e90;
    uint _e96 = local_15[1];
    local_15[1] = (_e96 + uint((base + 3u)));
    uint _e100 = local_15[0];
    local_16 = uint(_e100);
    uint _e104 = local_15[1];
    output_1.Store(uint(_e104)*4, asuint(_e89));
    const int _e109 = choose_template_default(true, int(4));
    uint _e111[2] = output;
    local_17 = _e111;
    uint _e117 = local_17[1];
    local_17[1] = (_e117 + uint((base + 4u)));
    uint _e121 = local_17[0];
    local_18 = uint(_e121);
    uint _e125 = local_17[1];
    output_1.Store(uint(_e125)*4, asuint(uint(_e109)));
    const int _e130 = choose_template_default_int(int(1), int(3));
    uint _e132[2] = output;
    local_19 = _e132;
    uint _e138 = local_19[1];
    local_19[1] = (_e138 + uint((base + 5u)));
    uint _e142 = local_19[0];
    local_20 = uint(_e142);
    uint _e146 = local_19[1];
    output_1.Store(uint(_e146)*4, asuint(uint(_e130)));
    const int _e151 = choose_template_default_bool(true, int(3));
    uint _e153[2] = output;
    local_21 = _e153;
    uint _e159 = local_21[1];
    local_21[1] = (_e159 + uint((base + 6u)));
    uint _e163 = local_21[0];
    local_22 = uint(_e163);
    uint _e167 = local_21[1];
    output_1.Store(uint(_e167)*4, asuint(uint(_e151)));
    uint _e171[2] = input;
    local_3 = ZeroValueint();
    value_1 = _e171;
    uint _e176[2] = value_1;
    local_23 = _e176;
    uint _e179 = local_23[0];
    local_24 = uint(_e179);
    uint _e183 = local_23[1];
    int _e187 = asint(input_3.Load(uint(_e183)*4));
    local_3 = _e187;
    int _e189 = local_3;
    uint _e193[2] = output;
    local_25 = _e193;
    uint _e199 = local_25[1];
    local_25[1] = (_e199 + uint((base + 7u)));
    uint _e203 = local_25[0];
    local_26 = uint(_e203);
    uint _e207 = local_25[1];
    output_1.Store(uint(_e207)*4, asuint(uint(asint(asuint(int(200)) + asuint(_e189)))));
    uint _e210[2] = input;
    bias = ZeroValueint();
    local_4 = ZeroValueint();
    value_2 = _e210;
    bias = int(4);
    uint _e219[2] = value_2;
    local_27 = _e219;
    uint _e222 = local_27[0];
    local_28 = uint(_e222);
    uint _e226 = local_27[1];
    int _e229 = asint(input_3.Load(uint(_e226)*4));
    local_4 = _e229;
    int _e231 = local_4;
    int _e234 = bias;
    uint _e237[2] = output;
    local_29 = _e237;
    uint _e243 = local_29[1];
    local_29[1] = (_e243 + uint((base + 8u)));
    uint _e247 = local_29[0];
    local_30 = uint(_e247);
    uint _e251 = local_29[1];
    output_1.Store(uint(_e251)*4, asuint(uint(asint(asuint(asint(asuint(int(200)) + asuint(_e231))) + asuint(_e234)))));
    const int _e256 = tied_template_default(int(1), int(2));
    uint _e258[2] = output;
    local_31 = _e258;
    uint _e264 = local_31[1];
    local_31[1] = (_e264 + uint((base + 9u)));
    uint _e268 = local_31[0];
    local_32 = uint(_e268);
    uint _e272 = local_31[1];
    output_1.Store(uint(_e272)*4, asuint(uint(_e256)));
    const int _e277 = tied_template_default_unsigned(1u, int(3));
    uint _e279[2] = output;
    local_33 = _e279;
    uint _e285 = local_33[1];
    local_33[1] = (_e285 + uint((base + 10u)));
    uint _e289 = local_33[0];
    local_34 = uint(_e289);
    uint _e293 = local_33[1];
    output_1.Store(uint(_e293)*4, asuint(uint(_e277)));
    step_ = ZeroValueint();
    old = ZeroValueint();
    step_ = int(2);
    int _e302 = value;
    old = _e302;
    int _e304 = step_;
    int _e305 = value;
    value = asint(asuint(_e305) + asuint(_e304));
    int _e307 = old;
    uint _e309[2] = output;
    local_35 = _e309;
    uint _e315 = local_35[1];
    local_35[1] = (_e315 + uint((base + 11u)));
    uint _e319 = local_35[0];
    local_36 = uint(_e319);
    uint _e323 = local_35[1];
    output_1.Store(uint(_e323)*4, asuint(uint(_e307)));
    step_1 = ZeroValueint();
    old_1 = ZeroValueint();
    step_1 = int(5);
    int _e332 = value;
    old_1 = _e332;
    int _e334 = step_1;
    int _e335 = value;
    value = asint(asuint(_e335) + asuint(_e334));
    int _e337 = old_1;
    uint _e339[2] = output;
    local_37 = _e339;
    uint _e345 = local_37[1];
    local_37[1] = (_e345 + uint((base + 12u)));
    uint _e349 = local_37[0];
    local_38 = uint(_e349);
    uint _e353 = local_37[1];
    output_1.Store(uint(_e353)*4, asuint(uint(_e337)));
    uint _e356[2] = input;
    index_1 = ZeroValueint();
    local_5 = ZeroValueuint();
    local_6 = ZeroValueint();
    input_1 = _e356;
    index_1 = int(1);
    uint _e367[2] = input_1;
    int _e368 = index_1;
    local_5 = uint(_e368);
    local_39 = _e367;
    uint _e372 = local_5;
    uint _e374 = local_39[1];
    local_39[1] = (_e374 + _e372);
    uint _e378 = local_39[0];
    local_40 = uint(_e378);
    uint _e382 = local_39[1];
    int _e385 = asint(input_3.Load(uint(_e382)*4));
    local_6 = _e385;
    int _e387 = local_6;
    uint _e389[2] = output;
    local_41 = _e389;
    uint _e395 = local_41[1];
    local_41[1] = (_e395 + uint((base + 13u)));
    uint _e399 = local_41[0];
    local_42 = uint(_e399);
    uint _e403 = local_41[1];
    output_1.Store(uint(_e403)*4, asuint(uint(_e387)));
    const int _e407 = erased_template_default_5_(int(7));
    uint _e409[2] = output;
    local_43 = _e409;
    uint _e415 = local_43[1];
    local_43[1] = (_e415 + uint((base + 14u)));
    uint _e419 = local_43[0];
    local_44 = uint(_e419);
    uint _e423 = local_43[1];
    output_1.Store(uint(_e423)*4, asuint(uint(_e407)));
    index = int(0);
    uint _e428[2] = input;
    int _e429 = index;
    index = asint(asuint(_e429) + asuint(int(1)));
    index_2 = ZeroValueint();
    local_7 = ZeroValueuint();
    local_8 = ZeroValueint();
    input_2 = _e428;
    uint _e441 = input_2[1];
    input_2[1] = (_e441 + uint(_e429));
    index_2 = int(1);
    uint _e447[2] = input_2;
    int _e448 = index_2;
    local_7 = uint(_e448);
    local_45 = _e447;
    uint _e452 = local_7;
    uint _e454 = local_45[1];
    local_45[1] = (_e454 + _e452);
    uint _e458 = local_45[0];
    local_46 = uint(_e458);
    uint _e462 = local_45[1];
    int _e465 = asint(input_3.Load(uint(_e462)*4));
    local_8 = _e465;
    int _e467 = local_8;
    uint _e469[2] = output;
    local_47 = _e469;
    uint _e475 = local_47[1];
    local_47[1] = (_e475 + uint((base + 15u)));
    uint _e479 = local_47[0];
    local_48 = uint(_e479);
    uint _e483 = local_47[1];
    output_1.Store(uint(_e483)*4, asuint(uint(_e467)));
    local = false;
    if (false) {
        step_2 = ZeroValueint();
        old_2 = ZeroValueint();
        step_2 = int(2);
        int _e494 = value;
        old_2 = _e494;
        int _e496 = step_2;
        int _e497 = value;
        value = asint(asuint(_e497) + asuint(_e496));
        int _e499 = old_2;
        local = (_e499 != int(0));
    }
    local_1 = true;
    if (true) {
    } else {
        step_3 = ZeroValueint();
        old_3 = ZeroValueint();
        step_3 = int(2);
        int _e510 = value;
        old_3 = _e510;
        int _e512 = step_3;
        int _e513 = value;
        value = asint(asuint(_e513) + asuint(_e512));
        int _e515 = old_3;
        local_1 = (_e515 != int(0));
    }
    if (((lane & 1u) == 0u)) {
        step_4 = ZeroValueint();
        old_4 = ZeroValueint();
        step_4 = int(2);
        int _e528 = value;
        old_4 = _e528;
        int _e530 = step_4;
        int _e531 = value;
        value = asint(asuint(_e531) + asuint(_e530));
        int _e533 = old_4;
        local_2 = _e533;
    } else {
        step_5 = ZeroValueint();
        old_5 = ZeroValueint();
        step_5 = int(3);
        int _e541 = value;
        old_5 = _e541;
        int _e543 = step_5;
        int _e544 = value;
        value = asint(asuint(_e544) + asuint(_e543));
        int _e546 = old_5;
        local_2 = _e546;
    }
    step_6 = ZeroValueint();
    old_6 = ZeroValueint();
    step_6 = int(2);
    int _e554 = value;
    old_6 = _e554;
    int _e556 = step_6;
    int _e557 = value;
    value = asint(asuint(_e557) + asuint(_e556));
    int _e559 = value;
    uint _e561[2] = output;
    local_49 = _e561;
    uint _e567 = local_49[1];
    local_49[1] = (_e567 + uint((base + 16u)));
    uint _e571 = local_49[0];
    local_50 = uint(_e571);
    uint _e575 = local_49[1];
    output_1.Store(uint(_e575)*4, asuint(uint(_e559)));
    int _e578 = index;
    uint _e580[2] = output;
    local_51 = _e580;
    uint _e586 = local_51[1];
    local_51[1] = (_e586 + uint((base + 17u)));
    uint _e590 = local_51[0];
    local_52 = uint(_e590);
    uint _e594 = local_51[1];
    output_1.Store(uint(_e594)*4, asuint(uint(_e578)));
    const int _e599 = add_template_default_int(int(0), int(3));
    uint _e601[2] = output;
    local_53 = _e601;
    uint _e607 = local_53[1];
    local_53[1] = (_e607 + uint((base + 18u)));
    uint _e611 = local_53[0];
    local_54 = uint(_e611);
    uint _e615 = local_53[1];
    output_1.Store(uint(_e615)*4, asuint(uint(_e599)));
    const int _e620 = add_template_default_unsigned(2u, int(3));
    uint _e622[2] = output;
    local_55 = _e622;
    uint _e628 = local_55[1];
    local_55[1] = (_e628 + uint((base + 19u)));
    uint _e632 = local_55[0];
    local_56 = uint(_e632);
    uint _e636 = local_55[1];
    output_1.Store(uint(_e636)*4, asuint(uint(_e620)));
    const int _e641 = conditional_template_default_int(int(1), int(2));
    uint _e643[2] = output;
    local_57 = _e643;
    uint _e649 = local_57[1];
    local_57[1] = (_e649 + uint((base + 20u)));
    uint _e653 = local_57[0];
    local_58 = uint(_e653);
    uint _e657 = local_57[1];
    output_1.Store(uint(_e657)*4, asuint(uint(_e641)));
    const int _e662 = casted_template_default_int(int(1), int(3));
    uint _e664[2] = output;
    local_59 = _e664;
    uint _e670 = local_59[1];
    local_59[1] = (_e670 + uint((base + 21u)));
    uint _e674 = local_59[0];
    local_60 = uint(_e674);
    uint _e678 = local_59[1];
    output_1.Store(uint(_e678)*4, asuint(uint(_e662)));
    const int _e682 = explicit_value_template_default_3_(int(7));
    uint _e684[2] = output;
    local_61 = _e684;
    uint _e690 = local_61[1];
    local_61[1] = (_e690 + uint((base + 22u)));
    uint _e694 = local_61[0];
    local_62 = uint(_e694);
    uint _e698 = local_61[1];
    output_1.Store(uint(_e698)*4, asuint(uint(_e682)));
}
