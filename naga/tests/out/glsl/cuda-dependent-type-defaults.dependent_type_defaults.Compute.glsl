#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct R_cuda_record_0_ {
    int x;
    int y;
};
struct float3_ {
    float x;
    float y;
    float z;
};
struct int1_ {
    int x;
};
struct dim3_ {
    uint x;
    uint y;
    uint z;
};
layout(std430) buffer type_2_block_0Compute { uint _group_0_binding_0_cs[]; };

layout(std430) readonly buffer type_3_block_1Compute { int _group_0_binding_1_cs[]; };


int kind(int value) {
    return 1;
}

int kind_1(uint value_1) {
    return 2;
}

uint chain_unsigned_unsigned_const_u0020_unsigned() {
    uint value_2 = 0u;
    value_2 = 7u;
    uint _e2 = value_2;
    return _e2;
}

int selected_int_int(int input_2) {
    int _e1 = kind(input_2);
    return _e1;
}

int selected_unsigned_unsigned(uint input_3) {
    int _e1 = kind_1(input_3);
    return _e1;
}

int cv_value_int_const_u0020_int() {
    int value_3 = 0;
    int local_52 = 0;
    value_3 = 7;
    local_52 = 4;
    int _e3 = local_52;
    return _e3;
}

int cv_value_int_int() {
    int value_4 = 0;
    int local_53 = 0;
    value_4 = 7;
    local_53 = 3;
    int _e3 = local_53;
    return _e3;
}

uint merged_unsigned_unsigned(uint input_4) {
    return input_4;
}

int vector3_float3_float3_(float3_ input_5) {
    float3_ input_6 = float3_(0.0, 0.0, 0.0);
    float3_ value_5 = float3_(0.0, 0.0, 0.0);
    input_6 = input_5;
    float3_ _e3 = input_6;
    value_5 = _e3;
    float _e5 = value_5.z;
    return int(_e5);
}

int vector1_int1_int1_(int1_ input_7) {
    int1_ input_8 = int1_(0);
    int1_ value_6 = int1_(0);
    input_8 = input_7;
    int1_ _e3 = input_8;
    value_6 = _e3;
    int _e5 = value_6.x;
    return _e5;
}

int record_value_R_R() {
    R_cuda_record_0_ value_7 = R_cuda_record_0_(0, 0);
    value_7.x = 4;
    value_7.y = 5;
    int _e7 = value_7.x;
    int _e8 = value_7.y;
    return (_e7 + _e8);
}

uint shape_dim3_dim3_() {
    dim3_ value_8 = dim3_(0u, 0u, 0u);
    value_8 = dim3_(1u, 1u, 1u);
    uint _e7 = value_8.x;
    uint _e8 = value_8.y;
    uint _e11 = value_8.z;
    return ((_e7 + _e8) + _e11);
}

void null_value_decltype_u0028_nullptr_u0029_decltype_u0028_nullptr_u0029_() {
    return;
}

void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    uint output_[2] = uint[2](0u, 0u);
    uint input_[2] = uint[2](0u, 0u);
    float3_ vector = float3_(0.0, 0.0, 0.0);
    int1_ one = int1_(0);
    int local = 0;
    int state = 0;
    bool local_1 = false;
    bool local_2 = false;
    int index = 0;
    uint input_1[2] = uint[2](0u, 0u);
    uint pointer[2] = uint[2](0u, 0u);
    int local_3 = 0;
    int amount = 0;
    int copy = 0;
    int old = 0;
    uint amount_1 = 0u;
    uint copy_1 = 0u;
    int old_1 = 0;
    int amount_2 = 0;
    int copy_2 = 0;
    int old_2 = 0;
    int amount_3 = 0;
    int copy_3 = 0;
    int old_3 = 0;
    int amount_4 = 0;
    int copy_4 = 0;
    int old_4 = 0;
    uint local_4[2] = uint[2](0u, 0u);
    uint local_5 = 0u;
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
    uint local_32 = 0u;
    uint local_33[2] = uint[2](0u, 0u);
    uint local_34 = 0u;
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
    output_ = uint[2](0u, 0u);
    output_[0] = 2u;
    output_[1] = 0u;
    input_ = uint[2](0u, 0u);
    input_[0] = 3u;
    input_[1] = 0u;
    uint lane = threadIdx.x;
    uint base = (4u + (lane * 20u));
    uint _e18 = chain_unsigned_unsigned_const_u0020_unsigned();
    uint _e20[2] = output_;
    local_4 = _e20;
    uint _e23 = local_4[1];
    local_4[1] = (_e23 + base);
    uint _e27 = local_4[0];
    local_5 = uint(_e27);
    uint _e31 = local_4[1];
    _group_0_binding_0_cs[uint(_e31)] = _e18;
    uint _e35 = chain_unsigned_unsigned_const_u0020_unsigned();
    uint _e36[2] = output_;
    local_6 = _e36;
    uint _e42 = local_6[1];
    local_6[1] = (_e42 + uint((base + 1u)));
    uint _e46 = local_6[0];
    local_7 = uint(_e46);
    uint _e50 = local_6[1];
    _group_0_binding_0_cs[uint(_e50)] = _e35;
    uint _e53 = chain_unsigned_unsigned_const_u0020_unsigned();
    uint _e54[2] = output_;
    local_8 = _e54;
    uint _e60 = local_8[1];
    local_8[1] = (_e60 + uint((base + 2u)));
    uint _e64 = local_8[0];
    local_9 = uint(_e64);
    uint _e68 = local_8[1];
    _group_0_binding_0_cs[uint(_e68)] = _e53;
    int _e72 = selected_int_int(1);
    uint _e74[2] = output_;
    local_10 = _e74;
    uint _e80 = local_10[1];
    local_10[1] = (_e80 + uint((base + 3u)));
    uint _e84 = local_10[0];
    local_11 = uint(_e84);
    uint _e88 = local_10[1];
    _group_0_binding_0_cs[uint(_e88)] = uint(_e72);
    int _e92 = selected_unsigned_unsigned(1u);
    uint _e94[2] = output_;
    local_12 = _e94;
    uint _e100 = local_12[1];
    local_12[1] = (_e100 + uint((base + 4u)));
    uint _e104 = local_12[0];
    local_13 = uint(_e104);
    uint _e108 = local_12[1];
    _group_0_binding_0_cs[uint(_e108)] = uint(_e92);
    int _e111 = cv_value_int_const_u0020_int();
    uint _e113[2] = output_;
    local_14 = _e113;
    uint _e119 = local_14[1];
    local_14[1] = (_e119 + uint((base + 5u)));
    uint _e123 = local_14[0];
    local_15 = uint(_e123);
    uint _e127 = local_14[1];
    _group_0_binding_0_cs[uint(_e127)] = uint(_e111);
    int _e130 = cv_value_int_int();
    uint _e132[2] = output_;
    local_16 = _e132;
    uint _e138 = local_16[1];
    local_16[1] = (_e138 + uint((base + 6u)));
    uint _e142 = local_16[0];
    local_17 = uint(_e142);
    uint _e146 = local_16[1];
    _group_0_binding_0_cs[uint(_e146)] = uint(_e130);
    uint _e150 = merged_unsigned_unsigned(8u);
    uint _e151[2] = output_;
    local_18 = _e151;
    uint _e157 = local_18[1];
    local_18[1] = (_e157 + uint((base + 7u)));
    uint _e161 = local_18[0];
    local_19 = uint(_e161);
    uint _e165 = local_18[1];
    _group_0_binding_0_cs[uint(_e165)] = _e150;
    vector.x = float(1);
    vector.y = float(2);
    vector.z = float(3);
    one.x = 7;
    float3_ _e181 = vector;
    int _e182 = vector3_float3_float3_(_e181);
    uint _e184[2] = output_;
    local_20 = _e184;
    uint _e190 = local_20[1];
    local_20[1] = (_e190 + uint((base + 8u)));
    uint _e194 = local_20[0];
    local_21 = uint(_e194);
    uint _e198 = local_20[1];
    _group_0_binding_0_cs[uint(_e198)] = uint(_e182);
    int1_ _e201 = one;
    int _e202 = vector1_int1_int1_(_e201);
    uint _e204[2] = output_;
    local_22 = _e204;
    uint _e210 = local_22[1];
    local_22[1] = (_e210 + uint((base + 9u)));
    uint _e214 = local_22[0];
    local_23 = uint(_e214);
    uint _e218 = local_22[1];
    _group_0_binding_0_cs[uint(_e218)] = uint(_e202);
    int _e221 = record_value_R_R();
    uint _e223[2] = output_;
    local_24 = _e223;
    uint _e229 = local_24[1];
    local_24[1] = (_e229 + uint((base + 10u)));
    uint _e233 = local_24[0];
    local_25 = uint(_e233);
    uint _e237 = local_24[1];
    _group_0_binding_0_cs[uint(_e237)] = uint(_e221);
    uint _e240 = shape_dim3_dim3_();
    uint _e241[2] = output_;
    local_26 = _e241;
    uint _e247 = local_26[1];
    local_26[1] = (_e247 + uint((base + 11u)));
    uint _e251 = local_26[0];
    local_27 = uint(_e251);
    uint _e255 = local_26[1];
    _group_0_binding_0_cs[uint(_e255)] = _e240;
    null_value_decltype_u0028_nullptr_u0029_decltype_u0028_nullptr_u0029_();
    uint _e260[2] = output_;
    local_28 = _e260;
    uint _e266 = local_28[1];
    local_28[1] = (_e266 + uint((base + 12u)));
    uint _e270 = local_28[0];
    local_29 = uint(_e270);
    uint _e274 = local_28[1];
    _group_0_binding_0_cs[uint(_e274)] = uint(true);
    local = 0;
    local_3 = 0;
    input_1 = uint[2](0u, 0u);
    input_1[0] = 4u;
    input_1[1] = 0u;
    uint _e288[2] = input_1;
    pointer = _e288;
    uint _e291[2] = pointer;
    local_30 = _e291;
    uint _e294 = local_30[0];
    local_31 = uint(_e294);
    uint _e298 = local_30[1];
    local_32 = uint(_e298);
    local = 9;
    uint _e302[2] = pointer;
    local_33 = _e302;
    uint _e305 = local_33[0];
    local_34 = uint(_e305);
    uint _e309 = local_33[1];
    local_35 = uint(_e309);
    int _e312 = local;
    local_3 = _e312;
    int _e314 = local_3;
    uint _e316[2] = output_;
    local_36 = _e316;
    uint _e322 = local_36[1];
    local_36[1] = (_e322 + uint((base + 13u)));
    uint _e326 = local_36[0];
    local_37 = uint(_e326);
    uint _e330 = local_36[1];
    _group_0_binding_0_cs[uint(_e330)] = uint(_e314);
    int _e333 = local;
    uint _e335[2] = output_;
    local_38 = _e335;
    uint _e341 = local_38[1];
    local_38[1] = (_e341 + uint((base + 14u)));
    uint _e345 = local_38[0];
    local_39 = uint(_e345);
    uint _e349 = local_38[1];
    _group_0_binding_0_cs[uint(_e349)] = uint(_e333);
    state = (int(lane) + 1);
    amount = 0;
    copy = 0;
    old = 0;
    amount = 2;
    int _e364 = amount;
    copy = _e364;
    int _e366 = state;
    old = _e366;
    int _e368 = copy;
    int _e369 = state;
    state = (_e369 + _e368);
    int _e371 = old;
    uint _e373[2] = output_;
    local_40 = _e373;
    uint _e379 = local_40[1];
    local_40[1] = (_e379 + uint((base + 15u)));
    uint _e383 = local_40[0];
    local_41 = uint(_e383);
    uint _e387 = local_40[1];
    _group_0_binding_0_cs[uint(_e387)] = uint(_e371);
    amount_1 = 0u;
    copy_1 = 0u;
    old_1 = 0;
    amount_1 = 3u;
    uint _e398 = amount_1;
    copy_1 = _e398;
    int _e400 = state;
    old_1 = _e400;
    uint _e402 = copy_1;
    int _e404 = state;
    state = (_e404 + int(_e402));
    int _e406 = old_1;
    uint _e408[2] = output_;
    local_42 = _e408;
    uint _e414 = local_42[1];
    local_42[1] = (_e414 + uint((base + 16u)));
    uint _e418 = local_42[0];
    local_43 = uint(_e418);
    uint _e422 = local_42[1];
    _group_0_binding_0_cs[uint(_e422)] = uint(_e406);
    local_1 = false;
    if (false) {
        amount_2 = 0;
        copy_2 = 0;
        old_2 = 0;
        amount_2 = 99;
        int _e435 = amount_2;
        copy_2 = _e435;
        int _e437 = state;
        old_2 = _e437;
        int _e439 = copy_2;
        int _e440 = state;
        state = (_e440 + _e439);
        int _e442 = old_2;
        local_1 = (_e442 != 0);
    }
    local_2 = true;
    if (true) {
    } else {
        amount_3 = 0;
        copy_3 = 0;
        old_3 = 0;
        amount_3 = 99;
        int _e455 = amount_3;
        copy_3 = _e455;
        int _e457 = state;
        old_3 = _e457;
        int _e459 = copy_3;
        int _e460 = state;
        state = (_e460 + _e459);
        int _e462 = old_3;
        local_2 = (_e462 != 0);
    }
    index = 0;
    uint _e468[2] = input_;
    int _e469 = index;
    index = (_e469 + 1);
    local_44 = _e468;
    uint _e475 = local_44[1];
    local_44[1] = (_e475 + uint(_e469));
    uint _e479 = local_44[0];
    local_45 = uint(_e479);
    uint _e483 = local_44[1];
    int _e487 = _group_0_binding_1_cs[uint(_e483)];
    amount_4 = 0;
    copy_4 = 0;
    old_4 = 0;
    amount_4 = _e487;
    int _e495 = amount_4;
    copy_4 = _e495;
    int _e497 = state;
    old_4 = _e497;
    int _e499 = copy_4;
    int _e500 = state;
    state = (_e500 + _e499);
    int _e502 = state;
    uint _e504[2] = output_;
    local_46 = _e504;
    uint _e510 = local_46[1];
    local_46[1] = (_e510 + uint((base + 17u)));
    uint _e514 = local_46[0];
    local_47 = uint(_e514);
    uint _e518 = local_46[1];
    _group_0_binding_0_cs[uint(_e518)] = uint(_e502);
    int _e521 = index;
    uint _e523[2] = output_;
    local_48 = _e523;
    uint _e529 = local_48[1];
    local_48[1] = (_e529 + uint((base + 18u)));
    uint _e533 = local_48[0];
    local_49 = uint(_e533);
    uint _e537 = local_48[1];
    _group_0_binding_0_cs[uint(_e537)] = uint(_e521);
    uint _e541 = merged_unsigned_unsigned(1u);
    int _e542 = kind_1(_e541);
    uint _e544[2] = output_;
    local_50 = _e544;
    uint _e550 = local_50[1];
    local_50[1] = (_e550 + uint((base + 19u)));
    uint _e554 = local_50[0];
    local_51 = uint(_e554);
    uint _e558 = local_50[1];
    _group_0_binding_0_cs[uint(_e558)] = uint(_e542);
}

