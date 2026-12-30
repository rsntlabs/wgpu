#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct Record_cuda_record_0_ {
    int x;
    int y;
};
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
layout(std430) buffer type_2_block_0Compute { uint _group_0_binding_0_cs[]; };

layout(std430) readonly buffer type_3_block_1Compute { int _group_0_binding_1_cs[]; };


int kind(int value_2) {
    return 1;
}

int kind_1(uint value_3) {
    return 2;
}

int selected(int value_4) {
    return (10 + value_4);
}

uint default_value_unsigned() {
    return uint(7);
}

uint self_named_unsigned() {
    return uint(9);
}

int deduced_kind_int(int value_5) {
    int _e1 = kind(value_5);
    return _e1;
}

int deduced_kind_unsigned(uint value_6) {
    int _e1 = kind_1(value_6);
    return _e1;
}

uint converted_unsigned_int(int value_7) {
    return uint(value_7);
}

int converted_int_unsigned(uint value_8) {
    return int(value_8);
}

int selected_unsigned(uint value_9) {
    return (20 + int(value_9));
}

int selected_int(int value_10) {
    return (20 + value_10);
}

int frozen_cv_const_u0020_int() {
    int value_11 = 0;
    int local_58 = 0;
    value_11 = 7;
    local_58 = 4;
    int _e3 = local_58;
    return _e3;
}

int frozen_cv_int() {
    int value_12 = 0;
    int local_59 = 0;
    value_12 = 7;
    local_59 = 3;
    int _e3 = local_59;
    return _e3;
}

int vector_value_float3_() {
    float3_ value_13 = float3_(0.0, 0.0, 0.0);
    value_13.x = 1.0;
    value_13.y = 2.0;
    value_13.z = 3.0;
    float _e8 = value_13.z;
    return int(_e8);
}

int record_value_Record() {
    Record_cuda_record_0_ value_14 = Record_cuda_record_0_(0, 0);
    value_14.x = 4;
    value_14.y = 5;
    int _e7 = value_14.x;
    int _e8 = value_14.y;
    return (_e7 + _e8);
}

uint shape_value_dim3_() {
    dim3_ value_15 = dim3_(0u, 0u, 0u);
    value_15 = dim3_(1u, 1u, 1u);
    uint _e8 = value_15.y;
    uint _e10 = value_15.x;
    uint _e14 = value_15.z;
    return ((_e10 + (10u * _e8)) + (100u * _e14));
}

void null_value_decltype_u0028_nullptr_u0029_() {
    return;
}

void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    uint output_[2] = uint[2](0u, 0u);
    uint input_[2] = uint[2](0u, 0u);
    uint local = 0u;
    int value = 0;
    bool local_1 = false;
    bool local_2 = false;
    uint local_3 = 0u;
    uint input_1[2] = uint[2](0u, 0u);
    uint value_1[2] = uint[2](0u, 0u);
    uint local_4 = 0u;
    int local_5 = 0;
    int amount = 0;
    int old = 0;
    int amount_1 = 0;
    int old_1 = 0;
    int amount_2 = 0;
    int old_2 = 0;
    int amount_3 = 0;
    int old_3 = 0;
    int amount_4 = 0;
    int old_4 = 0;
    int amount_5 = 0;
    int old_5 = 0;
    uint local_6[2] = uint[2](0u, 0u);
    uint local_7 = 0u;
    uint local_8[2] = uint[2](0u, 0u);
    uint local_9 = 0u;
    uint local_10[2] = uint[2](0u, 0u);
    uint local_11 = 0u;
    uint local_12[2] = uint[2](0u, 0u);
    uint local_13 = 0u;
    uint local_14[2] = uint[2](0u, 0u);
    uint local_15 = 0u;
    uint local_16[2] = uint[2](0u, 0u);
    uint local_17 = 0u;
    uint local_18[2] = uint[2](0u, 0u);
    uint local_19 = 0u;
    uint local_20[2] = uint[2](0u, 0u);
    uint local_21 = 0u;
    uint local_22[2] = uint[2](0u, 0u);
    uint local_23 = 0u;
    uint local_24[2] = uint[2](0u, 0u);
    uint local_25 = 0u;
    uint local_26[2] = uint[2](0u, 0u);
    uint local_27 = 0u;
    uint local_28[2] = uint[2](0u, 0u);
    uint local_29 = 0u;
    uint local_30[2] = uint[2](0u, 0u);
    uint local_31 = 0u;
    uint local_32[2] = uint[2](0u, 0u);
    uint local_33 = 0u;
    uint local_34[2] = uint[2](0u, 0u);
    uint local_35 = 0u;
    uint local_36[2] = uint[2](0u, 0u);
    uint local_37 = 0u;
    uint local_38[2] = uint[2](0u, 0u);
    uint local_39 = 0u;
    uint local_40[2] = uint[2](0u, 0u);
    uint local_41 = 0u;
    uint local_42[2] = uint[2](0u, 0u);
    uint local_43 = 0u;
    uint local_44[2] = uint[2](0u, 0u);
    uint local_45 = 0u;
    uint local_46[2] = uint[2](0u, 0u);
    uint local_47 = 0u;
    uint local_48[2] = uint[2](0u, 0u);
    uint local_49 = 0u;
    uint local_50[2] = uint[2](0u, 0u);
    uint local_51 = 0u;
    uint local_52[2] = uint[2](0u, 0u);
    uint local_53 = 0u;
    uint local_54[2] = uint[2](0u, 0u);
    uint local_55 = 0u;
    uint local_56[2] = uint[2](0u, 0u);
    uint local_57 = 0u;
    output_ = uint[2](0u, 0u);
    output_[0] = 2u;
    output_[1] = 0u;
    input_ = uint[2](0u, 0u);
    input_[0] = 3u;
    input_[1] = 0u;
    uint lane = threadIdx.x;
    uint base = (4u + (lane * 24u));
    uint _e18 = default_value_unsigned();
    uint _e20[2] = output_;
    local_6 = _e20;
    uint _e23 = local_6[1];
    local_6[1] = (_e23 + base);
    uint _e27 = local_6[0];
    local_7 = uint(_e27);
    uint _e31 = local_6[1];
    _group_0_binding_0_cs[uint(_e31)] = _e18;
    uint _e35 = default_value_unsigned();
    uint _e36[2] = output_;
    local_8 = _e36;
    uint _e42 = local_8[1];
    local_8[1] = (_e42 + uint((base + 1u)));
    uint _e46 = local_8[0];
    local_9 = uint(_e46);
    uint _e50 = local_8[1];
    _group_0_binding_0_cs[uint(_e50)] = _e35;
    uint _e53 = default_value_unsigned();
    uint _e54[2] = output_;
    local_10 = _e54;
    uint _e60 = local_10[1];
    local_10[1] = (_e60 + uint((base + 2u)));
    uint _e64 = local_10[0];
    local_11 = uint(_e64);
    uint _e68 = local_10[1];
    _group_0_binding_0_cs[uint(_e68)] = _e53;
    uint _e71 = self_named_unsigned();
    uint _e72[2] = output_;
    local_12 = _e72;
    uint _e78 = local_12[1];
    local_12[1] = (_e78 + uint((base + 3u)));
    uint _e82 = local_12[0];
    local_13 = uint(_e82);
    uint _e86 = local_12[1];
    _group_0_binding_0_cs[uint(_e86)] = _e71;
    int _e90 = deduced_kind_int(1);
    uint _e92[2] = output_;
    local_14 = _e92;
    uint _e98 = local_14[1];
    local_14[1] = (_e98 + uint((base + 4u)));
    uint _e102 = local_14[0];
    local_15 = uint(_e102);
    uint _e106 = local_14[1];
    _group_0_binding_0_cs[uint(_e106)] = uint(_e90);
    int _e110 = deduced_kind_unsigned(1u);
    uint _e112[2] = output_;
    local_16 = _e112;
    uint _e118 = local_16[1];
    local_16[1] = (_e118 + uint((base + 5u)));
    uint _e122 = local_16[0];
    local_17 = uint(_e122);
    uint _e126 = local_16[1];
    _group_0_binding_0_cs[uint(_e126)] = uint(_e110);
    uint _e130 = converted_unsigned_int(3);
    int _e131 = kind_1(_e130);
    uint _e133[2] = output_;
    local_18 = _e133;
    uint _e139 = local_18[1];
    local_18[1] = (_e139 + uint((base + 6u)));
    uint _e143 = local_18[0];
    local_19 = uint(_e143);
    uint _e147 = local_18[1];
    _group_0_binding_0_cs[uint(_e147)] = uint(_e131);
    int _e151 = converted_int_unsigned(3u);
    int _e152 = kind(_e151);
    uint _e154[2] = output_;
    local_20 = _e154;
    uint _e160 = local_20[1];
    local_20[1] = (_e160 + uint((base + 7u)));
    uint _e164 = local_20[0];
    local_21 = uint(_e164);
    uint _e168 = local_20[1];
    _group_0_binding_0_cs[uint(_e168)] = uint(_e152);
    int _e172 = selected(1);
    uint _e174[2] = output_;
    local_22 = _e174;
    uint _e180 = local_22[1];
    local_22[1] = (_e180 + uint((base + 8u)));
    uint _e184 = local_22[0];
    local_23 = uint(_e184);
    uint _e188 = local_22[1];
    _group_0_binding_0_cs[uint(_e188)] = uint(_e172);
    int _e192 = selected_unsigned(1u);
    uint _e194[2] = output_;
    local_24 = _e194;
    uint _e200 = local_24[1];
    local_24[1] = (_e200 + uint((base + 9u)));
    uint _e204 = local_24[0];
    local_25 = uint(_e204);
    uint _e208 = local_24[1];
    _group_0_binding_0_cs[uint(_e208)] = uint(_e192);
    int _e212 = selected_int(1);
    uint _e214[2] = output_;
    local_26 = _e214;
    uint _e220 = local_26[1];
    local_26[1] = (_e220 + uint((base + 10u)));
    uint _e224 = local_26[0];
    local_27 = uint(_e224);
    uint _e228 = local_26[1];
    _group_0_binding_0_cs[uint(_e228)] = uint(_e212);
    int _e231 = frozen_cv_const_u0020_int();
    uint _e233[2] = output_;
    local_28 = _e233;
    uint _e239 = local_28[1];
    local_28[1] = (_e239 + uint((base + 11u)));
    uint _e243 = local_28[0];
    local_29 = uint(_e243);
    uint _e247 = local_28[1];
    _group_0_binding_0_cs[uint(_e247)] = uint(_e231);
    int _e250 = frozen_cv_int();
    uint _e252[2] = output_;
    local_30 = _e252;
    uint _e258 = local_30[1];
    local_30[1] = (_e258 + uint((base + 12u)));
    uint _e262 = local_30[0];
    local_31 = uint(_e262);
    uint _e266 = local_30[1];
    _group_0_binding_0_cs[uint(_e266)] = uint(_e250);
    int _e269 = vector_value_float3_();
    uint _e271[2] = output_;
    local_32 = _e271;
    uint _e277 = local_32[1];
    local_32[1] = (_e277 + uint((base + 13u)));
    uint _e281 = local_32[0];
    local_33 = uint(_e281);
    uint _e285 = local_32[1];
    _group_0_binding_0_cs[uint(_e285)] = uint(_e269);
    int _e288 = record_value_Record();
    uint _e290[2] = output_;
    local_34 = _e290;
    uint _e296 = local_34[1];
    local_34[1] = (_e296 + uint((base + 14u)));
    uint _e300 = local_34[0];
    local_35 = uint(_e300);
    uint _e304 = local_34[1];
    _group_0_binding_0_cs[uint(_e304)] = uint(_e288);
    uint _e307 = shape_value_dim3_();
    uint _e308[2] = output_;
    local_36 = _e308;
    uint _e314 = local_36[1];
    local_36[1] = (_e314 + uint((base + 15u)));
    uint _e318 = local_36[0];
    local_37 = uint(_e318);
    uint _e322 = local_36[1];
    _group_0_binding_0_cs[uint(_e322)] = _e307;
    null_value_decltype_u0028_nullptr_u0029_();
    uint _e327[2] = output_;
    local_38 = _e327;
    uint _e333 = local_38[1];
    local_38[1] = (_e333 + uint((base + 16u)));
    uint _e337 = local_38[0];
    local_39 = uint(_e337);
    uint _e341 = local_38[1];
    _group_0_binding_0_cs[uint(_e341)] = uint(true);
    uint _e345[2] = input_;
    local = uint(1);
    local_4 = 0u;
    local_5 = 0;
    input_1 = _e345;
    uint _e354 = local;
    uint _e356 = input_1[1];
    input_1[1] = (_e356 + _e354);
    uint _e360[2] = input_1;
    value_1 = _e360;
    uint _e363[2] = value_1;
    local_4 = uint(0);
    local_40 = _e363;
    uint _e368 = local_4;
    uint _e370 = local_40[1];
    local_40[1] = (_e370 + _e368);
    uint _e374 = local_40[0];
    local_41 = uint(_e374);
    uint _e378 = local_40[1];
    int _e382 = _group_0_binding_1_cs[uint(_e378)];
    local_5 = _e382;
    int _e384 = local_5;
    uint _e386[2] = output_;
    local_42 = _e386;
    uint _e392 = local_42[1];
    local_42[1] = (_e392 + uint((base + 17u)));
    uint _e396 = local_42[0];
    local_43 = uint(_e396);
    uint _e400 = local_42[1];
    _group_0_binding_0_cs[uint(_e400)] = uint(_e384);
    value = (int(lane) + 1);
    amount = 0;
    old = 0;
    amount = 2;
    int _e413 = value;
    old = _e413;
    int _e415 = amount;
    int _e416 = value;
    value = (_e416 + _e415);
    int _e418 = old;
    uint _e420[2] = output_;
    local_44 = _e420;
    uint _e426 = local_44[1];
    local_44[1] = (_e426 + uint((base + 18u)));
    uint _e430 = local_44[0];
    local_45 = uint(_e430);
    uint _e434 = local_44[1];
    _group_0_binding_0_cs[uint(_e434)] = uint(_e418);
    amount_1 = 0;
    old_1 = 0;
    amount_1 = 3;
    int _e443 = value;
    old_1 = _e443;
    int _e445 = amount_1;
    int _e446 = value;
    value = (_e446 + _e445);
    int _e448 = old_1;
    uint _e450[2] = output_;
    local_46 = _e450;
    uint _e456 = local_46[1];
    local_46[1] = (_e456 + uint((base + 19u)));
    uint _e460 = local_46[0];
    local_47 = uint(_e460);
    uint _e464 = local_46[1];
    _group_0_binding_0_cs[uint(_e464)] = uint(_e448);
    local_1 = false;
    if (false) {
        amount_2 = 0;
        old_2 = 0;
        amount_2 = 2;
        int _e475 = value;
        old_2 = _e475;
        int _e477 = amount_2;
        int _e478 = value;
        value = (_e478 + _e477);
        int _e480 = old_2;
        local_1 = (_e480 != 0);
    }
    local_2 = true;
    if (true) {
    } else {
        amount_3 = 0;
        old_3 = 0;
        amount_3 = 2;
        int _e491 = value;
        old_3 = _e491;
        int _e493 = amount_3;
        int _e494 = value;
        value = (_e494 + _e493);
        int _e496 = old_3;
        local_2 = (_e496 != 0);
    }
    amount_4 = 0;
    old_4 = 0;
    amount_4 = 2;
    int _e505 = value;
    old_4 = _e505;
    int _e507 = amount_4;
    int _e508 = value;
    value = (_e508 + _e507);
    int _e510 = value;
    uint _e512[2] = output_;
    local_48 = _e512;
    uint _e518 = local_48[1];
    local_48[1] = (_e518 + uint((base + 20u)));
    uint _e522 = local_48[0];
    local_49 = uint(_e522);
    uint _e526 = local_48[1];
    _group_0_binding_0_cs[uint(_e526)] = uint(_e510);
    uint _e529 = default_value_unsigned();
    int _e530 = kind_1(_e529);
    uint _e532[2] = output_;
    local_50 = _e532;
    uint _e538 = local_50[1];
    local_50[1] = (_e538 + uint((base + 21u)));
    uint _e542 = local_50[0];
    local_51 = uint(_e542);
    uint _e546 = local_50[1];
    _group_0_binding_0_cs[uint(_e546)] = uint(_e530);
    uint _e549[2] = input_;
    local_3 = uint(0);
    local_52 = _e549;
    uint _e554 = local_3;
    uint _e556 = local_52[1];
    local_52[1] = (_e556 + _e554);
    uint _e560 = local_52[0];
    local_53 = uint(_e560);
    uint _e564 = local_52[1];
    int _e567 = _group_0_binding_1_cs[uint(_e564)];
    amount_5 = 0;
    old_5 = 0;
    amount_5 = _e567;
    int _e573 = value;
    old_5 = _e573;
    int _e575 = amount_5;
    int _e576 = value;
    value = (_e576 + _e575);
    int _e578 = old_5;
    uint _e580[2] = output_;
    local_54 = _e580;
    uint _e586 = local_54[1];
    local_54[1] = (_e586 + uint((base + 22u)));
    uint _e590 = local_54[0];
    local_55 = uint(_e590);
    uint _e594 = local_54[1];
    _group_0_binding_0_cs[uint(_e594)] = uint(_e578);
    int _e597 = value;
    uint _e599[2] = output_;
    local_56 = _e599;
    uint _e605 = local_56[1];
    local_56[1] = (_e605 + uint((base + 23u)));
    uint _e609 = local_56[0];
    local_57 = uint(_e609);
    uint _e613 = local_56[1];
    _group_0_binding_0_cs[uint(_e613)] = uint(_e597);
}

