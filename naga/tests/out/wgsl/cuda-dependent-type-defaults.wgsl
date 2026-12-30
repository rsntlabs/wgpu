struct R_cuda_record_0_ {
    x: i32,
    y: i32,
}

struct float3_ {
    x: f32,
    y: f32,
    z: f32,
}

struct int1_ {
    x: i32,
}

struct dim3_ {
    x: u32,
    y: u32,
    z: u32,
}

@group(0) @binding(0)
var<storage, read_write> output_1: array<u32>;
@group(0) @binding(1)
var<storage> input_9: array<i32>;

fn kind(value: i32) -> i32 {
    return 1i;
}

fn kind_1(value_1: u32) -> i32 {
    return 2i;
}

fn chain_unsigned_unsigned_const_u0020_unsigned() -> u32 {
    var value_2: u32;

    value_2 = 7u;
    let _e2 = value_2;
    return _e2;
}

fn selected_int_int(input_2: i32) -> i32 {
    let _e1 = kind(input_2);
    return _e1;
}

fn selected_unsigned_unsigned(input_3: u32) -> i32 {
    let _e1 = kind_1(input_3);
    return _e1;
}

fn cv_value_int_const_u0020_int() -> i32 {
    var value_3: i32;
    var local_52: i32;

    value_3 = 7i;
    local_52 = 4i;
    let _e3 = local_52;
    return _e3;
}

fn cv_value_int_int() -> i32 {
    var value_4: i32;
    var local_53: i32;

    value_4 = 7i;
    local_53 = 3i;
    let _e3 = local_53;
    return _e3;
}

fn merged_unsigned_unsigned(input_4: u32) -> u32 {
    return input_4;
}

fn vector3_float3_float3_(input_5: float3_) -> i32 {
    var input_6: float3_;
    var value_5: float3_;

    input_6 = input_5;
    let _e3 = input_6;
    value_5 = _e3;
    let _e5 = value_5.z;
    return i32(_e5);
}

fn vector1_int1_int1_(input_7: int1_) -> i32 {
    var input_8: int1_;
    var value_6: int1_;

    input_8 = input_7;
    let _e3 = input_8;
    value_6 = _e3;
    let _e5 = value_6.x;
    return _e5;
}

fn record_value_R_R() -> i32 {
    var value_7: R_cuda_record_0_;

    value_7.x = 4i;
    value_7.y = 5i;
    let _e7 = value_7.x;
    let _e8 = value_7.y;
    return (_e7 + _e8);
}

fn shape_dim3_dim3_() -> u32 {
    var value_8: dim3_;

    value_8 = dim3_(1u, 1u, 1u);
    let _e7 = value_8.x;
    let _e8 = value_8.y;
    let _e11 = value_8.z;
    return ((_e7 + _e8) + _e11);
}

fn null_value_decltype_u0028_nullptr_u0029_decltype_u0028_nullptr_u0029_() {
    return;
}

@compute @workgroup_size(4, 1, 1)
fn dependent_type_defaults(@builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var output: array<u32, 2>;
    var input: array<u32, 2>;
    var vector: float3_;
    var one: int1_;
    var local: i32;
    var state: i32;
    var local_1: bool;
    var local_2: bool;
    var index: i32;
    var input_1: array<u32, 2>;
    var pointer: array<u32, 2>;
    var local_3: i32;
    var amount: i32;
    var copy: i32;
    var old: i32;
    var amount_1: u32;
    var copy_1: u32;
    var old_1: i32;
    var amount_2: i32;
    var copy_2: i32;
    var old_2: i32;
    var amount_3: i32;
    var copy_3: i32;
    var old_3: i32;
    var amount_4: i32;
    var copy_4: i32;
    var old_4: i32;
    var local_4: array<u32, 2>;
    var local_5: u32;
    var local_6: array<u32, 2>;
    var local_7: u32;
    var local_8: array<u32, 2>;
    var local_9: u32;
    var local_10: array<u32, 2>;
    var local_11: u32;
    var local_12: array<u32, 2>;
    var local_13: u32;
    var local_14: array<u32, 2>;
    var local_15: u32;
    var local_16: array<u32, 2>;
    var local_17: u32;
    var local_18: array<u32, 2>;
    var local_19: u32;
    var local_20: array<u32, 2>;
    var local_21: u32;
    var local_22: array<u32, 2>;
    var local_23: u32;
    var local_24: array<u32, 2>;
    var local_25: u32;
    var local_26: array<u32, 2>;
    var local_27: u32;
    var local_28: array<u32, 2>;
    var local_29: u32;
    var local_30: array<u32, 2>;
    var local_31: u32;
    var local_32: u32;
    var local_33: array<u32, 2>;
    var local_34: u32;
    var local_35: u32;
    var local_36: array<u32, 2>;
    var local_37: u32;
    var local_38: array<u32, 2>;
    var local_39: u32;
    var local_40: array<u32, 2>;
    var local_41: u32;
    var local_42: array<u32, 2>;
    var local_43: u32;
    var local_44: array<u32, 2>;
    var local_45: u32;
    var local_46: array<u32, 2>;
    var local_47: u32;
    var local_48: array<u32, 2>;
    var local_49: u32;
    var local_50: array<u32, 2>;
    var local_51: u32;

    output = array<u32, 2>();
    output[0] = 2u;
    output[1] = 0u;
    input = array<u32, 2>();
    input[0] = 3u;
    input[1] = 0u;
    let lane = threadIdx.x;
    let base = (4u + (lane * 20u));
    let _e18 = chain_unsigned_unsigned_const_u0020_unsigned();
    let _e20 = output;
    local_4 = _e20;
    let _e23 = local_4[1];
    local_4[1] = (_e23 + base);
    let _e27 = local_4[0];
    local_5 = u32(_e27);
    let _e31 = local_4[1];
    output_1[u32(_e31)] = _e18;
    let _e35 = chain_unsigned_unsigned_const_u0020_unsigned();
    let _e36 = output;
    local_6 = _e36;
    let _e42 = local_6[1];
    local_6[1] = (_e42 + u32((base + 1u)));
    let _e46 = local_6[0];
    local_7 = u32(_e46);
    let _e50 = local_6[1];
    output_1[u32(_e50)] = _e35;
    let _e53 = chain_unsigned_unsigned_const_u0020_unsigned();
    let _e54 = output;
    local_8 = _e54;
    let _e60 = local_8[1];
    local_8[1] = (_e60 + u32((base + 2u)));
    let _e64 = local_8[0];
    local_9 = u32(_e64);
    let _e68 = local_8[1];
    output_1[u32(_e68)] = _e53;
    let _e72 = selected_int_int(1i);
    let _e74 = output;
    local_10 = _e74;
    let _e80 = local_10[1];
    local_10[1] = (_e80 + u32((base + 3u)));
    let _e84 = local_10[0];
    local_11 = u32(_e84);
    let _e88 = local_10[1];
    output_1[u32(_e88)] = u32(_e72);
    let _e92 = selected_unsigned_unsigned(1u);
    let _e94 = output;
    local_12 = _e94;
    let _e100 = local_12[1];
    local_12[1] = (_e100 + u32((base + 4u)));
    let _e104 = local_12[0];
    local_13 = u32(_e104);
    let _e108 = local_12[1];
    output_1[u32(_e108)] = u32(_e92);
    let _e111 = cv_value_int_const_u0020_int();
    let _e113 = output;
    local_14 = _e113;
    let _e119 = local_14[1];
    local_14[1] = (_e119 + u32((base + 5u)));
    let _e123 = local_14[0];
    local_15 = u32(_e123);
    let _e127 = local_14[1];
    output_1[u32(_e127)] = u32(_e111);
    let _e130 = cv_value_int_int();
    let _e132 = output;
    local_16 = _e132;
    let _e138 = local_16[1];
    local_16[1] = (_e138 + u32((base + 6u)));
    let _e142 = local_16[0];
    local_17 = u32(_e142);
    let _e146 = local_16[1];
    output_1[u32(_e146)] = u32(_e130);
    let _e150 = merged_unsigned_unsigned(8u);
    let _e151 = output;
    local_18 = _e151;
    let _e157 = local_18[1];
    local_18[1] = (_e157 + u32((base + 7u)));
    let _e161 = local_18[0];
    local_19 = u32(_e161);
    let _e165 = local_18[1];
    output_1[u32(_e165)] = _e150;
    vector.x = f32(1i);
    vector.y = f32(2i);
    vector.z = f32(3i);
    one.x = 7i;
    let _e181 = vector;
    let _e182 = vector3_float3_float3_(_e181);
    let _e184 = output;
    local_20 = _e184;
    let _e190 = local_20[1];
    local_20[1] = (_e190 + u32((base + 8u)));
    let _e194 = local_20[0];
    local_21 = u32(_e194);
    let _e198 = local_20[1];
    output_1[u32(_e198)] = u32(_e182);
    let _e201 = one;
    let _e202 = vector1_int1_int1_(_e201);
    let _e204 = output;
    local_22 = _e204;
    let _e210 = local_22[1];
    local_22[1] = (_e210 + u32((base + 9u)));
    let _e214 = local_22[0];
    local_23 = u32(_e214);
    let _e218 = local_22[1];
    output_1[u32(_e218)] = u32(_e202);
    let _e221 = record_value_R_R();
    let _e223 = output;
    local_24 = _e223;
    let _e229 = local_24[1];
    local_24[1] = (_e229 + u32((base + 10u)));
    let _e233 = local_24[0];
    local_25 = u32(_e233);
    let _e237 = local_24[1];
    output_1[u32(_e237)] = u32(_e221);
    let _e240 = shape_dim3_dim3_();
    let _e241 = output;
    local_26 = _e241;
    let _e247 = local_26[1];
    local_26[1] = (_e247 + u32((base + 11u)));
    let _e251 = local_26[0];
    local_27 = u32(_e251);
    let _e255 = local_26[1];
    output_1[u32(_e255)] = _e240;
    null_value_decltype_u0028_nullptr_u0029_decltype_u0028_nullptr_u0029_();
    let _e260 = output;
    local_28 = _e260;
    let _e266 = local_28[1];
    local_28[1] = (_e266 + u32((base + 12u)));
    let _e270 = local_28[0];
    local_29 = u32(_e270);
    let _e274 = local_28[1];
    output_1[u32(_e274)] = u32(true);
    local = 0i;
    local_3 = i32();
    input_1 = array<u32, 2>();
    input_1[0] = 4u;
    input_1[1] = 0u;
    let _e288 = input_1;
    pointer = _e288;
    let _e291 = pointer;
    local_30 = _e291;
    let _e294 = local_30[0];
    local_31 = u32(_e294);
    let _e298 = local_30[1];
    local_32 = u32(_e298);
    local = 9i;
    let _e302 = pointer;
    local_33 = _e302;
    let _e305 = local_33[0];
    local_34 = u32(_e305);
    let _e309 = local_33[1];
    local_35 = u32(_e309);
    let _e312 = local;
    local_3 = _e312;
    let _e314 = local_3;
    let _e316 = output;
    local_36 = _e316;
    let _e322 = local_36[1];
    local_36[1] = (_e322 + u32((base + 13u)));
    let _e326 = local_36[0];
    local_37 = u32(_e326);
    let _e330 = local_36[1];
    output_1[u32(_e330)] = u32(_e314);
    let _e333 = local;
    let _e335 = output;
    local_38 = _e335;
    let _e341 = local_38[1];
    local_38[1] = (_e341 + u32((base + 14u)));
    let _e345 = local_38[0];
    local_39 = u32(_e345);
    let _e349 = local_38[1];
    output_1[u32(_e349)] = u32(_e333);
    state = (i32(lane) + 1i);
    amount = i32();
    copy = i32();
    old = i32();
    amount = 2i;
    let _e364 = amount;
    copy = _e364;
    let _e366 = state;
    old = _e366;
    let _e368 = copy;
    let _e369 = state;
    state = (_e369 + _e368);
    let _e371 = old;
    let _e373 = output;
    local_40 = _e373;
    let _e379 = local_40[1];
    local_40[1] = (_e379 + u32((base + 15u)));
    let _e383 = local_40[0];
    local_41 = u32(_e383);
    let _e387 = local_40[1];
    output_1[u32(_e387)] = u32(_e371);
    amount_1 = u32();
    copy_1 = u32();
    old_1 = i32();
    amount_1 = 3u;
    let _e398 = amount_1;
    copy_1 = _e398;
    let _e400 = state;
    old_1 = _e400;
    let _e402 = copy_1;
    let _e404 = state;
    state = (_e404 + i32(_e402));
    let _e406 = old_1;
    let _e408 = output;
    local_42 = _e408;
    let _e414 = local_42[1];
    local_42[1] = (_e414 + u32((base + 16u)));
    let _e418 = local_42[0];
    local_43 = u32(_e418);
    let _e422 = local_42[1];
    output_1[u32(_e422)] = u32(_e406);
    local_1 = false;
    if false {
        amount_2 = i32();
        copy_2 = i32();
        old_2 = i32();
        amount_2 = 99i;
        let _e435 = amount_2;
        copy_2 = _e435;
        let _e437 = state;
        old_2 = _e437;
        let _e439 = copy_2;
        let _e440 = state;
        state = (_e440 + _e439);
        let _e442 = old_2;
        local_1 = (_e442 != 0i);
    }
    local_2 = true;
    if true {
    } else {
        amount_3 = i32();
        copy_3 = i32();
        old_3 = i32();
        amount_3 = 99i;
        let _e455 = amount_3;
        copy_3 = _e455;
        let _e457 = state;
        old_3 = _e457;
        let _e459 = copy_3;
        let _e460 = state;
        state = (_e460 + _e459);
        let _e462 = old_3;
        local_2 = (_e462 != 0i);
    }
    index = 0i;
    let _e468 = input;
    let _e469 = index;
    index = (_e469 + 1i);
    local_44 = _e468;
    let _e475 = local_44[1];
    local_44[1] = (_e475 + u32(_e469));
    let _e479 = local_44[0];
    local_45 = u32(_e479);
    let _e483 = local_44[1];
    let _e487 = input_9[u32(_e483)];
    amount_4 = i32();
    copy_4 = i32();
    old_4 = i32();
    amount_4 = _e487;
    let _e495 = amount_4;
    copy_4 = _e495;
    let _e497 = state;
    old_4 = _e497;
    let _e499 = copy_4;
    let _e500 = state;
    state = (_e500 + _e499);
    let _e502 = state;
    let _e504 = output;
    local_46 = _e504;
    let _e510 = local_46[1];
    local_46[1] = (_e510 + u32((base + 17u)));
    let _e514 = local_46[0];
    local_47 = u32(_e514);
    let _e518 = local_46[1];
    output_1[u32(_e518)] = u32(_e502);
    let _e521 = index;
    let _e523 = output;
    local_48 = _e523;
    let _e529 = local_48[1];
    local_48[1] = (_e529 + u32((base + 18u)));
    let _e533 = local_48[0];
    local_49 = u32(_e533);
    let _e537 = local_48[1];
    output_1[u32(_e537)] = u32(_e521);
    let _e541 = merged_unsigned_unsigned(1u);
    let _e542 = kind_1(_e541);
    let _e544 = output;
    local_50 = _e544;
    let _e550 = local_50[1];
    local_50[1] = (_e550 + u32((base + 19u)));
    let _e554 = local_50[0];
    local_51 = u32(_e554);
    let _e558 = local_50[1];
    output_1[u32(_e558)] = u32(_e542);
}
