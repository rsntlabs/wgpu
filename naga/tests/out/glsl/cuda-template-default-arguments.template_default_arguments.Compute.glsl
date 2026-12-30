#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

const int Frozen_1 = 3;

layout(std430) buffer type_4_block_0Compute { uint _group_0_binding_0_cs[]; };

layout(std430) readonly buffer type_5_block_1Compute { int _group_0_binding_1_cs[]; };


int choose_template_default(bool value_3, int bias_1) {
    return ((400 + int(value_3)) + bias_1);
}

int tied_template_default(int value_4, int bias_2) {
    return ((400 + value_4) + bias_2);
}

int inner_template_default(int value_5, int extra) {
    return (value_5 + extra);
}

int add_template_default_int(int renamed, int other) {
    return (renamed + other);
}

int converted_template_default_int(int value_6, int bias_3, bool enabled, float scale) {
    return (((value_6 + bias_3) + int(enabled)) + int(scale));
}

uint wrapped_template_default_int(uint value_7) {
    return value_7;
}

int choose_template_default_int(int value_8, int bias_4) {
    return ((300 + value_8) + bias_4);
}

int choose_template_default_bool(bool value_9, int bias_5) {
    return ((300 + int(value_9)) + bias_5);
}

int tied_template_default_unsigned(uint value_10, int bias_6) {
    return ((500 + int(value_10)) + bias_6);
}

int erased_template_default_5_(int result) {
    return (result + 5);
}

int add_template_default_unsigned(uint renamed_1, int other_1) {
    return (int(renamed_1) + other_1);
}

int conditional_template_default_int(int value_11, int count) {
    return (value_11 + count);
}

int casted_template_default_int(int value_12, int count_1) {
    return (value_12 + count_1);
}

int explicit_value_template_default_3_(int bias_7) {
    int _e2 = inner_template_default(bias_7, 2);
    return (_e2 + 3);
}

void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    uint output_[2] = uint[2](0u, 0u);
    uint input_[2] = uint[2](0u, 0u);
    int value = 0;
    int Frozen = 0;
    int index = 0;
    bool local = false;
    bool local_1 = false;
    int local_2 = 0;
    uint value_1[2] = uint[2](0u, 0u);
    int local_3 = 0;
    uint value_2[2] = uint[2](0u, 0u);
    int bias = 0;
    int local_4 = 0;
    int step_ = 0;
    int old = 0;
    int step_1 = 0;
    int old_1 = 0;
    uint input_1[2] = uint[2](0u, 0u);
    int index_1 = 0;
    uint local_5 = 0u;
    int local_6 = 0;
    uint input_2[2] = uint[2](0u, 0u);
    int index_2 = 0;
    uint local_7 = 0u;
    int local_8 = 0;
    int step_2 = 0;
    int old_2 = 0;
    int step_3 = 0;
    int old_3 = 0;
    int step_4 = 0;
    int old_4 = 0;
    int step_5 = 0;
    int old_5 = 0;
    int step_6 = 0;
    int old_6 = 0;
    uint local_9[2] = uint[2](0u, 0u);
    uint local_10 = 0u;
    uint local_11[2] = uint[2](0u, 0u);
    uint local_12 = 0u;
    uint local_13[2] = uint[2](0u, 0u);
    uint local_14 = 0u;
    uint local_15[2] = uint[2](0u, 0u);
    uint local_16 = 0u;
    uint local_17[2] = uint[2](0u, 0u);
    uint local_18 = 0u;
    uint local_19[2] = uint[2](0u, 0u);
    uint local_20 = 0u;
    uint local_21[2] = uint[2](0u, 0u);
    uint local_22 = 0u;
    uint local_23[2] = uint[2](0u, 0u);
    uint local_24 = 0u;
    uint local_25[2] = uint[2](0u, 0u);
    uint local_26 = 0u;
    uint local_27[2] = uint[2](0u, 0u);
    uint local_28 = 0u;
    uint local_29[2] = uint[2](0u, 0u);
    uint local_30 = 0u;
    uint local_31[2] = uint[2](0u, 0u);
    uint local_32 = 0u;
    uint local_33[2] = uint[2](0u, 0u);
    uint local_34 = 0u;
    uint local_35[2] = uint[2](0u, 0u);
    uint local_36 = 0u;
    uint local_37[2] = uint[2](0u, 0u);
    uint local_38 = 0u;
    uint local_39[2] = uint[2](0u, 0u);
    uint local_40 = 0u;
    uint local_41[2] = uint[2](0u, 0u);
    uint local_42 = 0u;
    uint local_43[2] = uint[2](0u, 0u);
    uint local_44 = 0u;
    uint local_45[2] = uint[2](0u, 0u);
    uint local_46 = 0u;
    uint local_47[2] = uint[2](0u, 0u);
    uint local_48 = 0u;
    uint local_49[2] = uint[2](0u, 0u);
    uint local_50 = 0u;
    uint local_51[2] = uint[2](0u, 0u);
    uint local_52 = 0u;
    uint local_53[2] = uint[2](0u, 0u);
    uint local_54 = 0u;
    uint local_55[2] = uint[2](0u, 0u);
    uint local_56 = 0u;
    uint local_57[2] = uint[2](0u, 0u);
    uint local_58 = 0u;
    uint local_59[2] = uint[2](0u, 0u);
    uint local_60 = 0u;
    uint local_61[2] = uint[2](0u, 0u);
    uint local_62 = 0u;
    output_ = uint[2](0u, 0u);
    output_[0] = 2u;
    output_[1] = 0u;
    input_ = uint[2](0u, 0u);
    input_[0] = 3u;
    input_[1] = 0u;
    uint lane = threadIdx.x;
    uint base = (4u + (lane * 23u));
    value = (int(lane) + 1);
    Frozen = 99;
    int _e24 = value;
    int _e26 = add_template_default_int(_e24, 3);
    uint _e29[2] = output_;
    local_9 = _e29;
    uint _e32 = local_9[1];
    local_9[1] = (_e32 + base);
    uint _e36 = local_9[0];
    local_10 = uint(_e36);
    uint _e40 = local_9[1];
    _group_0_binding_0_cs[uint(_e40)] = uint(_e26);
    int _e44 = value;
    int _e46 = add_template_default_int(_e44, 9);
    uint _e48[2] = output_;
    local_11 = _e48;
    uint _e54 = local_11[1];
    local_11[1] = (_e54 + uint((base + 1u)));
    uint _e58 = local_11[0];
    local_12 = uint(_e58);
    uint _e62 = local_11[1];
    _group_0_binding_0_cs[uint(_e62)] = uint(_e46);
    int _e65 = value;
    int _e69 = converted_template_default_int(_e65, 3, true, 2.0);
    uint _e71[2] = output_;
    local_13 = _e71;
    uint _e77 = local_13[1];
    local_13[1] = (_e77 + uint((base + 2u)));
    uint _e81 = local_13[0];
    local_14 = uint(_e81);
    uint _e85 = local_13[1];
    _group_0_binding_0_cs[uint(_e85)] = uint(_e69);
    uint _e89 = wrapped_template_default_int(4294967295u);
    uint _e90[2] = output_;
    local_15 = _e90;
    uint _e96 = local_15[1];
    local_15[1] = (_e96 + uint((base + 3u)));
    uint _e100 = local_15[0];
    local_16 = uint(_e100);
    uint _e104 = local_15[1];
    _group_0_binding_0_cs[uint(_e104)] = _e89;
    int _e109 = choose_template_default(true, 4);
    uint _e111[2] = output_;
    local_17 = _e111;
    uint _e117 = local_17[1];
    local_17[1] = (_e117 + uint((base + 4u)));
    uint _e121 = local_17[0];
    local_18 = uint(_e121);
    uint _e125 = local_17[1];
    _group_0_binding_0_cs[uint(_e125)] = uint(_e109);
    int _e130 = choose_template_default_int(1, 3);
    uint _e132[2] = output_;
    local_19 = _e132;
    uint _e138 = local_19[1];
    local_19[1] = (_e138 + uint((base + 5u)));
    uint _e142 = local_19[0];
    local_20 = uint(_e142);
    uint _e146 = local_19[1];
    _group_0_binding_0_cs[uint(_e146)] = uint(_e130);
    int _e151 = choose_template_default_bool(true, 3);
    uint _e153[2] = output_;
    local_21 = _e153;
    uint _e159 = local_21[1];
    local_21[1] = (_e159 + uint((base + 6u)));
    uint _e163 = local_21[0];
    local_22 = uint(_e163);
    uint _e167 = local_21[1];
    _group_0_binding_0_cs[uint(_e167)] = uint(_e151);
    uint _e171[2] = input_;
    local_3 = 0;
    value_1 = _e171;
    uint _e176[2] = value_1;
    local_23 = _e176;
    uint _e179 = local_23[0];
    local_24 = uint(_e179);
    uint _e183 = local_23[1];
    int _e187 = _group_0_binding_1_cs[uint(_e183)];
    local_3 = _e187;
    int _e189 = local_3;
    uint _e193[2] = output_;
    local_25 = _e193;
    uint _e199 = local_25[1];
    local_25[1] = (_e199 + uint((base + 7u)));
    uint _e203 = local_25[0];
    local_26 = uint(_e203);
    uint _e207 = local_25[1];
    _group_0_binding_0_cs[uint(_e207)] = uint((200 + _e189));
    uint _e210[2] = input_;
    bias = 0;
    local_4 = 0;
    value_2 = _e210;
    bias = 4;
    uint _e219[2] = value_2;
    local_27 = _e219;
    uint _e222 = local_27[0];
    local_28 = uint(_e222);
    uint _e226 = local_27[1];
    int _e229 = _group_0_binding_1_cs[uint(_e226)];
    local_4 = _e229;
    int _e231 = local_4;
    int _e234 = bias;
    uint _e237[2] = output_;
    local_29 = _e237;
    uint _e243 = local_29[1];
    local_29[1] = (_e243 + uint((base + 8u)));
    uint _e247 = local_29[0];
    local_30 = uint(_e247);
    uint _e251 = local_29[1];
    _group_0_binding_0_cs[uint(_e251)] = uint(((200 + _e231) + _e234));
    int _e256 = tied_template_default(1, 2);
    uint _e258[2] = output_;
    local_31 = _e258;
    uint _e264 = local_31[1];
    local_31[1] = (_e264 + uint((base + 9u)));
    uint _e268 = local_31[0];
    local_32 = uint(_e268);
    uint _e272 = local_31[1];
    _group_0_binding_0_cs[uint(_e272)] = uint(_e256);
    int _e277 = tied_template_default_unsigned(1u, 3);
    uint _e279[2] = output_;
    local_33 = _e279;
    uint _e285 = local_33[1];
    local_33[1] = (_e285 + uint((base + 10u)));
    uint _e289 = local_33[0];
    local_34 = uint(_e289);
    uint _e293 = local_33[1];
    _group_0_binding_0_cs[uint(_e293)] = uint(_e277);
    step_ = 0;
    old = 0;
    step_ = 2;
    int _e302 = value;
    old = _e302;
    int _e304 = step_;
    int _e305 = value;
    value = (_e305 + _e304);
    int _e307 = old;
    uint _e309[2] = output_;
    local_35 = _e309;
    uint _e315 = local_35[1];
    local_35[1] = (_e315 + uint((base + 11u)));
    uint _e319 = local_35[0];
    local_36 = uint(_e319);
    uint _e323 = local_35[1];
    _group_0_binding_0_cs[uint(_e323)] = uint(_e307);
    step_1 = 0;
    old_1 = 0;
    step_1 = 5;
    int _e332 = value;
    old_1 = _e332;
    int _e334 = step_1;
    int _e335 = value;
    value = (_e335 + _e334);
    int _e337 = old_1;
    uint _e339[2] = output_;
    local_37 = _e339;
    uint _e345 = local_37[1];
    local_37[1] = (_e345 + uint((base + 12u)));
    uint _e349 = local_37[0];
    local_38 = uint(_e349);
    uint _e353 = local_37[1];
    _group_0_binding_0_cs[uint(_e353)] = uint(_e337);
    uint _e356[2] = input_;
    index_1 = 0;
    local_5 = 0u;
    local_6 = 0;
    input_1 = _e356;
    index_1 = 1;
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
    int _e385 = _group_0_binding_1_cs[uint(_e382)];
    local_6 = _e385;
    int _e387 = local_6;
    uint _e389[2] = output_;
    local_41 = _e389;
    uint _e395 = local_41[1];
    local_41[1] = (_e395 + uint((base + 13u)));
    uint _e399 = local_41[0];
    local_42 = uint(_e399);
    uint _e403 = local_41[1];
    _group_0_binding_0_cs[uint(_e403)] = uint(_e387);
    int _e407 = erased_template_default_5_(7);
    uint _e409[2] = output_;
    local_43 = _e409;
    uint _e415 = local_43[1];
    local_43[1] = (_e415 + uint((base + 14u)));
    uint _e419 = local_43[0];
    local_44 = uint(_e419);
    uint _e423 = local_43[1];
    _group_0_binding_0_cs[uint(_e423)] = uint(_e407);
    index = 0;
    uint _e428[2] = input_;
    int _e429 = index;
    index = (_e429 + 1);
    index_2 = 0;
    local_7 = 0u;
    local_8 = 0;
    input_2 = _e428;
    uint _e441 = input_2[1];
    input_2[1] = (_e441 + uint(_e429));
    index_2 = 1;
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
    int _e465 = _group_0_binding_1_cs[uint(_e462)];
    local_8 = _e465;
    int _e467 = local_8;
    uint _e469[2] = output_;
    local_47 = _e469;
    uint _e475 = local_47[1];
    local_47[1] = (_e475 + uint((base + 15u)));
    uint _e479 = local_47[0];
    local_48 = uint(_e479);
    uint _e483 = local_47[1];
    _group_0_binding_0_cs[uint(_e483)] = uint(_e467);
    local = false;
    if (false) {
        step_2 = 0;
        old_2 = 0;
        step_2 = 2;
        int _e494 = value;
        old_2 = _e494;
        int _e496 = step_2;
        int _e497 = value;
        value = (_e497 + _e496);
        int _e499 = old_2;
        local = (_e499 != 0);
    }
    local_1 = true;
    if (true) {
    } else {
        step_3 = 0;
        old_3 = 0;
        step_3 = 2;
        int _e510 = value;
        old_3 = _e510;
        int _e512 = step_3;
        int _e513 = value;
        value = (_e513 + _e512);
        int _e515 = old_3;
        local_1 = (_e515 != 0);
    }
    if (((lane & 1u) == 0u)) {
        step_4 = 0;
        old_4 = 0;
        step_4 = 2;
        int _e528 = value;
        old_4 = _e528;
        int _e530 = step_4;
        int _e531 = value;
        value = (_e531 + _e530);
        int _e533 = old_4;
        local_2 = _e533;
    } else {
        step_5 = 0;
        old_5 = 0;
        step_5 = 3;
        int _e541 = value;
        old_5 = _e541;
        int _e543 = step_5;
        int _e544 = value;
        value = (_e544 + _e543);
        int _e546 = old_5;
        local_2 = _e546;
    }
    step_6 = 0;
    old_6 = 0;
    step_6 = 2;
    int _e554 = value;
    old_6 = _e554;
    int _e556 = step_6;
    int _e557 = value;
    value = (_e557 + _e556);
    int _e559 = value;
    uint _e561[2] = output_;
    local_49 = _e561;
    uint _e567 = local_49[1];
    local_49[1] = (_e567 + uint((base + 16u)));
    uint _e571 = local_49[0];
    local_50 = uint(_e571);
    uint _e575 = local_49[1];
    _group_0_binding_0_cs[uint(_e575)] = uint(_e559);
    int _e578 = index;
    uint _e580[2] = output_;
    local_51 = _e580;
    uint _e586 = local_51[1];
    local_51[1] = (_e586 + uint((base + 17u)));
    uint _e590 = local_51[0];
    local_52 = uint(_e590);
    uint _e594 = local_51[1];
    _group_0_binding_0_cs[uint(_e594)] = uint(_e578);
    int _e599 = add_template_default_int(0, 3);
    uint _e601[2] = output_;
    local_53 = _e601;
    uint _e607 = local_53[1];
    local_53[1] = (_e607 + uint((base + 18u)));
    uint _e611 = local_53[0];
    local_54 = uint(_e611);
    uint _e615 = local_53[1];
    _group_0_binding_0_cs[uint(_e615)] = uint(_e599);
    int _e620 = add_template_default_unsigned(2u, 3);
    uint _e622[2] = output_;
    local_55 = _e622;
    uint _e628 = local_55[1];
    local_55[1] = (_e628 + uint((base + 19u)));
    uint _e632 = local_55[0];
    local_56 = uint(_e632);
    uint _e636 = local_55[1];
    _group_0_binding_0_cs[uint(_e636)] = uint(_e620);
    int _e641 = conditional_template_default_int(1, 2);
    uint _e643[2] = output_;
    local_57 = _e643;
    uint _e649 = local_57[1];
    local_57[1] = (_e649 + uint((base + 20u)));
    uint _e653 = local_57[0];
    local_58 = uint(_e653);
    uint _e657 = local_57[1];
    _group_0_binding_0_cs[uint(_e657)] = uint(_e641);
    int _e662 = casted_template_default_int(1, 3);
    uint _e664[2] = output_;
    local_59 = _e664;
    uint _e670 = local_59[1];
    local_59[1] = (_e670 + uint((base + 21u)));
    uint _e674 = local_59[0];
    local_60 = uint(_e674);
    uint _e678 = local_59[1];
    _group_0_binding_0_cs[uint(_e678)] = uint(_e662);
    int _e682 = explicit_value_template_default_3_(7);
    uint _e684[2] = output_;
    local_61 = _e684;
    uint _e690 = local_61[1];
    local_61[1] = (_e690 + uint((base + 22u)));
    uint _e694 = local_61[0];
    local_62 = uint(_e694);
    uint _e698 = local_61[1];
    _group_0_binding_0_cs[uint(_e698)] = uint(_e682);
}

