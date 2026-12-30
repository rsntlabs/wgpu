static const int Frozen_1 = int(3);

RWByteAddressBuffer output_1 : register(u0);
ByteAddressBuffer input_3 : register(t1);

int add_default(int value_1, int step_7)
{
    return asint(asuint(value_1) + asuint(step_7));
}

int combine_default(int first, int second)
{
    return asint(asuint(asint(asuint(first) * asuint(int(10)))) + asuint(second));
}

int naga_f2i32(float value) {
    return int(clamp(value, -2147483600.0, 2147483500.0));
}

int converted_default(int value_2, bool enabled, float scale)
{
    return asint(asuint(asint(asuint(value_2) + asuint(int(enabled)))) + asuint(naga_f2i32(scale)));
}

uint wrapped_default(uint value_3)
{
    return value_3;
}

int choose_default(int value_4, int extra)
{
    return asint(asuint(asint(asuint(int(100)) + asuint(value_4))) + asuint(extra));
}

int choose_default_1(uint value_5, float extra_1)
{
    return asint(asuint(asint(asuint(int(200)) + asuint(int(value_5)))) + asuint(naga_f2i32(extra_1)));
}

int choose_default_2(bool value_6, int extra_2)
{
    return asint(asuint(asint(asuint(int(300)) + asuint(int(value_6)))) + asuint(extra_2));
}

int erased_default(int result)
{
    return result;
}

int ranked_default(int value_7, int extra_3)
{
    return asint(asuint(asint(asuint(int(400)) + asuint(value_7))) + asuint(extra_3));
}

int ranked_default_unsigned(uint value_8)
{
    return asint(asuint(int(500)) + asuint(int(value_8)));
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
void default_arguments(uint3 threadIdx : SV_GroupThreadID)
{
    uint output[2] = (uint[2])0;
    uint input[2] = (uint[2])0;
    int value = (int)0;
    int Frozen = (int)0;
    int index = (int)0;
    bool local = (bool)0;
    bool local_1 = (bool)0;
    int local_2 = (int)0;
    int step_ = (int)0;
    int old = (int)0;
    int step_1 = (int)0;
    int old_1 = (int)0;
    uint input_1[2] = (uint[2])0;
    int index_1 = (int)0;
    uint local_3 = (uint)0;
    int local_4 = (int)0;
    uint input_2[2] = (uint[2])0;
    int index_2 = (int)0;
    uint local_5 = (uint)0;
    int local_6 = (int)0;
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
    uint local_7[2] = (uint[2])0;
    uint local_8 = (uint)0;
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

    output = ZeroValuearray2_uint_();
    output[0] = 2u;
    output[1] = 0u;
    input = ZeroValuearray2_uint_();
    input[0] = 3u;
    input[1] = 0u;
    uint lane = threadIdx.x;
    uint base = (4u + (lane * 20u));
    value = asint(asuint(int(lane)) + asuint(int(1)));
    Frozen = int(99);
    int _e24 = value;
    const int _e26 = add_default(_e24, int(3));
    uint _e29[2] = output;
    local_7 = _e29;
    uint _e32 = local_7[1];
    local_7[1] = (_e32 + base);
    uint _e36 = local_7[0];
    local_8 = uint(_e36);
    uint _e40 = local_7[1];
    output_1.Store(uint(_e40)*4, asuint(uint(_e26)));
    int _e44 = value;
    const int _e46 = add_default(_e44, int(9));
    uint _e48[2] = output;
    local_9 = _e48;
    uint _e54 = local_9[1];
    local_9[1] = (_e54 + uint((base + 1u)));
    uint _e58 = local_9[0];
    local_10 = uint(_e58);
    uint _e62 = local_9[1];
    output_1.Store(uint(_e62)*4, asuint(uint(_e46)));
    const int _e67 = combine_default(int(2), int(1));
    uint _e69[2] = output;
    local_11 = _e69;
    uint _e75 = local_11[1];
    local_11[1] = (_e75 + uint((base + 2u)));
    uint _e79 = local_11[0];
    local_12 = uint(_e79);
    uint _e83 = local_11[1];
    output_1.Store(uint(_e83)*4, asuint(uint(_e67)));
    const int _e88 = combine_default(int(4), int(1));
    uint _e90[2] = output;
    local_13 = _e90;
    uint _e96 = local_13[1];
    local_13[1] = (_e96 + uint((base + 3u)));
    uint _e100 = local_13[0];
    local_14 = uint(_e100);
    uint _e104 = local_13[1];
    output_1.Store(uint(_e104)*4, asuint(uint(_e88)));
    const int _e109 = combine_default(int(4), int(5));
    uint _e111[2] = output;
    local_15 = _e111;
    uint _e117 = local_15[1];
    local_15[1] = (_e117 + uint((base + 4u)));
    uint _e121 = local_15[0];
    local_16 = uint(_e121);
    uint _e125 = local_15[1];
    output_1.Store(uint(_e125)*4, asuint(uint(_e109)));
    const int _e131 = converted_default(int(3), true, 2.0);
    uint _e133[2] = output;
    local_17 = _e133;
    uint _e139 = local_17[1];
    local_17[1] = (_e139 + uint((base + 5u)));
    uint _e143 = local_17[0];
    local_18 = uint(_e143);
    uint _e147 = local_17[1];
    output_1.Store(uint(_e147)*4, asuint(uint(_e131)));
    const uint _e151 = wrapped_default(4294967295u);
    uint _e152[2] = output;
    local_19 = _e152;
    uint _e158 = local_19[1];
    local_19[1] = (_e158 + uint((base + 6u)));
    uint _e162 = local_19[0];
    local_20 = uint(_e162);
    uint _e166 = local_19[1];
    output_1.Store(uint(_e166)*4, asuint(_e151));
    const int _e171 = choose_default(int(1), int(1));
    uint _e173[2] = output;
    local_21 = _e173;
    uint _e179 = local_21[1];
    local_21[1] = (_e179 + uint((base + 7u)));
    uint _e183 = local_21[0];
    local_22 = uint(_e183);
    uint _e187 = local_21[1];
    output_1.Store(uint(_e187)*4, asuint(uint(_e171)));
    const int _e192 = choose_default_1(1u, 2.0);
    uint _e194[2] = output;
    local_23 = _e194;
    uint _e200 = local_23[1];
    local_23[1] = (_e200 + uint((base + 8u)));
    uint _e204 = local_23[0];
    local_24 = uint(_e204);
    uint _e208 = local_23[1];
    output_1.Store(uint(_e208)*4, asuint(uint(_e192)));
    const int _e213 = choose_default_2(true, int(3));
    uint _e215[2] = output;
    local_25 = _e215;
    uint _e221 = local_25[1];
    local_25[1] = (_e221 + uint((base + 9u)));
    uint _e225 = local_25[0];
    local_26 = uint(_e225);
    uint _e229 = local_25[1];
    output_1.Store(uint(_e229)*4, asuint(uint(_e213)));
    step_ = ZeroValueint();
    old = ZeroValueint();
    step_ = int(2);
    int _e238 = value;
    old = _e238;
    int _e240 = step_;
    int _e241 = value;
    value = asint(asuint(_e241) + asuint(_e240));
    int _e243 = old;
    uint _e245[2] = output;
    local_27 = _e245;
    uint _e251 = local_27[1];
    local_27[1] = (_e251 + uint((base + 10u)));
    uint _e255 = local_27[0];
    local_28 = uint(_e255);
    uint _e259 = local_27[1];
    output_1.Store(uint(_e259)*4, asuint(uint(_e243)));
    step_1 = ZeroValueint();
    old_1 = ZeroValueint();
    step_1 = int(5);
    int _e268 = value;
    old_1 = _e268;
    int _e270 = step_1;
    int _e271 = value;
    value = asint(asuint(_e271) + asuint(_e270));
    int _e273 = old_1;
    uint _e275[2] = output;
    local_29 = _e275;
    uint _e281 = local_29[1];
    local_29[1] = (_e281 + uint((base + 11u)));
    uint _e285 = local_29[0];
    local_30 = uint(_e285);
    uint _e289 = local_29[1];
    output_1.Store(uint(_e289)*4, asuint(uint(_e273)));
    uint _e293[2] = input;
    index_1 = ZeroValueint();
    local_3 = ZeroValueuint();
    local_4 = ZeroValueint();
    input_1 = _e293;
    index_1 = int(1);
    uint _e304[2] = input_1;
    int _e305 = index_1;
    local_3 = uint(_e305);
    local_31 = _e304;
    uint _e309 = local_3;
    uint _e311 = local_31[1];
    local_31[1] = (_e311 + _e309);
    uint _e315 = local_31[0];
    local_32 = uint(_e315);
    uint _e319 = local_31[1];
    int _e323 = asint(input_3.Load(uint(_e319)*4));
    local_4 = _e323;
    int _e325 = local_4;
    uint _e327[2] = output;
    local_33 = _e327;
    uint _e333 = local_33[1];
    local_33[1] = (_e333 + uint((base + 12u)));
    uint _e337 = local_33[0];
    local_34 = uint(_e337);
    uint _e341 = local_33[1];
    output_1.Store(uint(_e341)*4, asuint(uint(_e325)));
    const int _e345 = erased_default(int(7));
    uint _e347[2] = output;
    local_35 = _e347;
    uint _e353 = local_35[1];
    local_35[1] = (_e353 + uint((base + 13u)));
    uint _e357 = local_35[0];
    local_36 = uint(_e357);
    uint _e361 = local_35[1];
    output_1.Store(uint(_e361)*4, asuint(uint(_e345)));
    index = int(0);
    uint _e366[2] = input;
    int _e367 = index;
    index = asint(asuint(_e367) + asuint(int(1)));
    index_2 = ZeroValueint();
    local_5 = ZeroValueuint();
    local_6 = ZeroValueint();
    input_2 = _e366;
    uint _e379 = input_2[1];
    input_2[1] = (_e379 + uint(_e367));
    index_2 = int(1);
    uint _e385[2] = input_2;
    int _e386 = index_2;
    local_5 = uint(_e386);
    local_37 = _e385;
    uint _e390 = local_5;
    uint _e392 = local_37[1];
    local_37[1] = (_e392 + _e390);
    uint _e396 = local_37[0];
    local_38 = uint(_e396);
    uint _e400 = local_37[1];
    int _e403 = asint(input_3.Load(uint(_e400)*4));
    local_6 = _e403;
    int _e405 = local_6;
    uint _e407[2] = output;
    local_39 = _e407;
    uint _e413 = local_39[1];
    local_39[1] = (_e413 + uint((base + 14u)));
    uint _e417 = local_39[0];
    local_40 = uint(_e417);
    uint _e421 = local_39[1];
    output_1.Store(uint(_e421)*4, asuint(uint(_e405)));
    local = false;
    if (false) {
        step_2 = ZeroValueint();
        old_2 = ZeroValueint();
        step_2 = int(2);
        int _e432 = value;
        old_2 = _e432;
        int _e434 = step_2;
        int _e435 = value;
        value = asint(asuint(_e435) + asuint(_e434));
        int _e437 = old_2;
        local = (_e437 != int(0));
    }
    local_1 = true;
    if (true) {
    } else {
        step_3 = ZeroValueint();
        old_3 = ZeroValueint();
        step_3 = int(2);
        int _e448 = value;
        old_3 = _e448;
        int _e450 = step_3;
        int _e451 = value;
        value = asint(asuint(_e451) + asuint(_e450));
        int _e453 = old_3;
        local_1 = (_e453 != int(0));
    }
    if (((lane & 1u) == 0u)) {
        step_4 = ZeroValueint();
        old_4 = ZeroValueint();
        step_4 = int(2);
        int _e466 = value;
        old_4 = _e466;
        int _e468 = step_4;
        int _e469 = value;
        value = asint(asuint(_e469) + asuint(_e468));
        int _e471 = old_4;
        local_2 = _e471;
    } else {
        step_5 = ZeroValueint();
        old_5 = ZeroValueint();
        step_5 = int(3);
        int _e479 = value;
        old_5 = _e479;
        int _e481 = step_5;
        int _e482 = value;
        value = asint(asuint(_e482) + asuint(_e481));
        int _e484 = old_5;
        local_2 = _e484;
    }
    step_6 = ZeroValueint();
    old_6 = ZeroValueint();
    step_6 = int(2);
    int _e492 = value;
    old_6 = _e492;
    int _e494 = step_6;
    int _e495 = value;
    value = asint(asuint(_e495) + asuint(_e494));
    int _e497 = value;
    uint _e499[2] = output;
    local_41 = _e499;
    uint _e505 = local_41[1];
    local_41[1] = (_e505 + uint((base + 15u)));
    uint _e509 = local_41[0];
    local_42 = uint(_e509);
    uint _e513 = local_41[1];
    output_1.Store(uint(_e513)*4, asuint(uint(_e497)));
    int _e516 = index;
    uint _e518[2] = output;
    local_43 = _e518;
    uint _e524 = local_43[1];
    local_43[1] = (_e524 + uint((base + 16u)));
    uint _e528 = local_43[0];
    local_44 = uint(_e528);
    uint _e532 = local_43[1];
    output_1.Store(uint(_e532)*4, asuint(uint(_e516)));
    const int _e537 = add_default(int(0), int(3));
    uint _e539[2] = output;
    local_45 = _e539;
    uint _e545 = local_45[1];
    local_45[1] = (_e545 + uint((base + 17u)));
    uint _e549 = local_45[0];
    local_46 = uint(_e549);
    uint _e553 = local_45[1];
    output_1.Store(uint(_e553)*4, asuint(uint(_e537)));
    const int _e558 = ranked_default(int(1), int(2));
    uint _e560[2] = output;
    local_47 = _e560;
    uint _e566 = local_47[1];
    local_47[1] = (_e566 + uint((base + 18u)));
    uint _e570 = local_47[0];
    local_48 = uint(_e570);
    uint _e574 = local_47[1];
    output_1.Store(uint(_e574)*4, asuint(uint(_e558)));
    const int _e578 = ranked_default_unsigned(1u);
    uint _e580[2] = output;
    local_49 = _e580;
    uint _e586 = local_49[1];
    local_49[1] = (_e586 + uint((base + 19u)));
    uint _e590 = local_49[0];
    local_50 = uint(_e590);
    uint _e594 = local_49[1];
    output_1.Store(uint(_e594)*4, asuint(uint(_e578)));
}
