struct Record_cuda_record_0_ {
    x: i32,
    y: i32,
}

struct float3_ {
    x: f32,
    y: f32,
    z: f32,
}

struct dim3_ {
    x: u32,
    y: u32,
    z: u32,
}

@group(0) @binding(0)
var<storage, read_write> output_1: array<u32>;
@group(0) @binding(1)
var<storage> input_2: array<i32>;

fn kind(value_2: i32) -> i32 {
    return 1i;
}

fn kind_1(value_3: u32) -> i32 {
    return 2i;
}

fn selected(value_4: i32) -> i32 {
    return (10i + value_4);
}

fn default_value_unsigned() -> u32 {
    return u32(7i);
}

fn self_named_unsigned() -> u32 {
    return u32(9i);
}

fn deduced_kind_int(value_5: i32) -> i32 {
    let _e1 = kind(value_5);
    return _e1;
}

fn deduced_kind_unsigned(value_6: u32) -> i32 {
    let _e1 = kind_1(value_6);
    return _e1;
}

fn converted_unsigned_int(value_7: i32) -> u32 {
    return u32(value_7);
}

fn converted_int_unsigned(value_8: u32) -> i32 {
    return i32(value_8);
}

fn selected_unsigned(value_9: u32) -> i32 {
    return (20i + i32(value_9));
}

fn selected_int(value_10: i32) -> i32 {
    return (20i + value_10);
}

fn frozen_cv_const_u0020_int() -> i32 {
    var value_11: i32;
    var local_58: i32;

    value_11 = 7i;
    local_58 = 4i;
    let _e3 = local_58;
    return _e3;
}

fn frozen_cv_int() -> i32 {
    var value_12: i32;
    var local_59: i32;

    value_12 = 7i;
    local_59 = 3i;
    let _e3 = local_59;
    return _e3;
}

fn vector_value_float3_() -> i32 {
    var value_13: float3_;

    value_13.x = 1f;
    value_13.y = 2f;
    value_13.z = 3f;
    let _e8 = value_13.z;
    return i32(_e8);
}

fn record_value_Record() -> i32 {
    var value_14: Record_cuda_record_0_;

    value_14.x = 4i;
    value_14.y = 5i;
    let _e7 = value_14.x;
    let _e8 = value_14.y;
    return (_e7 + _e8);
}

fn shape_value_dim3_() -> u32 {
    var value_15: dim3_;

    value_15 = dim3_(1u, 1u, 1u);
    let _e8 = value_15.y;
    let _e10 = value_15.x;
    let _e14 = value_15.z;
    return ((_e10 + (10u * _e8)) + (100u * _e14));
}

fn null_value_decltype_u0028_nullptr_u0029_() {
    return;
}

@compute @workgroup_size(4, 1, 1)
fn default_template_arguments(@builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var output: array<u32, 2>;
    var input: array<u32, 2>;
    var local: u32;
    var value: i32;
    var local_1: bool;
    var local_2: bool;
    var local_3: u32;
    var input_1: array<u32, 2>;
    var value_1: array<u32, 2>;
    var local_4: u32;
    var local_5: i32;
    var amount: i32;
    var old: i32;
    var amount_1: i32;
    var old_1: i32;
    var amount_2: i32;
    var old_2: i32;
    var amount_3: i32;
    var old_3: i32;
    var amount_4: i32;
    var old_4: i32;
    var amount_5: i32;
    var old_5: i32;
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
    var local_32: array<u32, 2>;
    var local_33: u32;
    var local_34: array<u32, 2>;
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
    var local_52: array<u32, 2>;
    var local_53: u32;
    var local_54: array<u32, 2>;
    var local_55: u32;
    var local_56: array<u32, 2>;
    var local_57: u32;

    output = array<u32, 2>();
    output[0] = 2u;
    output[1] = 0u;
    input = array<u32, 2>();
    input[0] = 3u;
    input[1] = 0u;
    let lane = threadIdx.x;
    let base = (4u + (lane * 24u));
    let _e18 = default_value_unsigned();
    let _e20 = output;
    local_6 = _e20;
    let _e23 = local_6[1];
    local_6[1] = (_e23 + base);
    let _e27 = local_6[0];
    local_7 = u32(_e27);
    let _e31 = local_6[1];
    output_1[u32(_e31)] = _e18;
    let _e35 = default_value_unsigned();
    let _e36 = output;
    local_8 = _e36;
    let _e42 = local_8[1];
    local_8[1] = (_e42 + u32((base + 1u)));
    let _e46 = local_8[0];
    local_9 = u32(_e46);
    let _e50 = local_8[1];
    output_1[u32(_e50)] = _e35;
    let _e53 = default_value_unsigned();
    let _e54 = output;
    local_10 = _e54;
    let _e60 = local_10[1];
    local_10[1] = (_e60 + u32((base + 2u)));
    let _e64 = local_10[0];
    local_11 = u32(_e64);
    let _e68 = local_10[1];
    output_1[u32(_e68)] = _e53;
    let _e71 = self_named_unsigned();
    let _e72 = output;
    local_12 = _e72;
    let _e78 = local_12[1];
    local_12[1] = (_e78 + u32((base + 3u)));
    let _e82 = local_12[0];
    local_13 = u32(_e82);
    let _e86 = local_12[1];
    output_1[u32(_e86)] = _e71;
    let _e90 = deduced_kind_int(1i);
    let _e92 = output;
    local_14 = _e92;
    let _e98 = local_14[1];
    local_14[1] = (_e98 + u32((base + 4u)));
    let _e102 = local_14[0];
    local_15 = u32(_e102);
    let _e106 = local_14[1];
    output_1[u32(_e106)] = u32(_e90);
    let _e110 = deduced_kind_unsigned(1u);
    let _e112 = output;
    local_16 = _e112;
    let _e118 = local_16[1];
    local_16[1] = (_e118 + u32((base + 5u)));
    let _e122 = local_16[0];
    local_17 = u32(_e122);
    let _e126 = local_16[1];
    output_1[u32(_e126)] = u32(_e110);
    let _e130 = converted_unsigned_int(3i);
    let _e131 = kind_1(_e130);
    let _e133 = output;
    local_18 = _e133;
    let _e139 = local_18[1];
    local_18[1] = (_e139 + u32((base + 6u)));
    let _e143 = local_18[0];
    local_19 = u32(_e143);
    let _e147 = local_18[1];
    output_1[u32(_e147)] = u32(_e131);
    let _e151 = converted_int_unsigned(3u);
    let _e152 = kind(_e151);
    let _e154 = output;
    local_20 = _e154;
    let _e160 = local_20[1];
    local_20[1] = (_e160 + u32((base + 7u)));
    let _e164 = local_20[0];
    local_21 = u32(_e164);
    let _e168 = local_20[1];
    output_1[u32(_e168)] = u32(_e152);
    let _e172 = selected(1i);
    let _e174 = output;
    local_22 = _e174;
    let _e180 = local_22[1];
    local_22[1] = (_e180 + u32((base + 8u)));
    let _e184 = local_22[0];
    local_23 = u32(_e184);
    let _e188 = local_22[1];
    output_1[u32(_e188)] = u32(_e172);
    let _e192 = selected_unsigned(1u);
    let _e194 = output;
    local_24 = _e194;
    let _e200 = local_24[1];
    local_24[1] = (_e200 + u32((base + 9u)));
    let _e204 = local_24[0];
    local_25 = u32(_e204);
    let _e208 = local_24[1];
    output_1[u32(_e208)] = u32(_e192);
    let _e212 = selected_int(1i);
    let _e214 = output;
    local_26 = _e214;
    let _e220 = local_26[1];
    local_26[1] = (_e220 + u32((base + 10u)));
    let _e224 = local_26[0];
    local_27 = u32(_e224);
    let _e228 = local_26[1];
    output_1[u32(_e228)] = u32(_e212);
    let _e231 = frozen_cv_const_u0020_int();
    let _e233 = output;
    local_28 = _e233;
    let _e239 = local_28[1];
    local_28[1] = (_e239 + u32((base + 11u)));
    let _e243 = local_28[0];
    local_29 = u32(_e243);
    let _e247 = local_28[1];
    output_1[u32(_e247)] = u32(_e231);
    let _e250 = frozen_cv_int();
    let _e252 = output;
    local_30 = _e252;
    let _e258 = local_30[1];
    local_30[1] = (_e258 + u32((base + 12u)));
    let _e262 = local_30[0];
    local_31 = u32(_e262);
    let _e266 = local_30[1];
    output_1[u32(_e266)] = u32(_e250);
    let _e269 = vector_value_float3_();
    let _e271 = output;
    local_32 = _e271;
    let _e277 = local_32[1];
    local_32[1] = (_e277 + u32((base + 13u)));
    let _e281 = local_32[0];
    local_33 = u32(_e281);
    let _e285 = local_32[1];
    output_1[u32(_e285)] = u32(_e269);
    let _e288 = record_value_Record();
    let _e290 = output;
    local_34 = _e290;
    let _e296 = local_34[1];
    local_34[1] = (_e296 + u32((base + 14u)));
    let _e300 = local_34[0];
    local_35 = u32(_e300);
    let _e304 = local_34[1];
    output_1[u32(_e304)] = u32(_e288);
    let _e307 = shape_value_dim3_();
    let _e308 = output;
    local_36 = _e308;
    let _e314 = local_36[1];
    local_36[1] = (_e314 + u32((base + 15u)));
    let _e318 = local_36[0];
    local_37 = u32(_e318);
    let _e322 = local_36[1];
    output_1[u32(_e322)] = _e307;
    null_value_decltype_u0028_nullptr_u0029_();
    let _e327 = output;
    local_38 = _e327;
    let _e333 = local_38[1];
    local_38[1] = (_e333 + u32((base + 16u)));
    let _e337 = local_38[0];
    local_39 = u32(_e337);
    let _e341 = local_38[1];
    output_1[u32(_e341)] = u32(true);
    let _e345 = input;
    local = u32(1i);
    local_4 = u32();
    local_5 = i32();
    input_1 = _e345;
    let _e354 = local;
    let _e356 = input_1[1];
    input_1[1] = (_e356 + _e354);
    let _e360 = input_1;
    value_1 = _e360;
    let _e363 = value_1;
    local_4 = u32(0i);
    local_40 = _e363;
    let _e368 = local_4;
    let _e370 = local_40[1];
    local_40[1] = (_e370 + _e368);
    let _e374 = local_40[0];
    local_41 = u32(_e374);
    let _e378 = local_40[1];
    let _e382 = input_2[u32(_e378)];
    local_5 = _e382;
    let _e384 = local_5;
    let _e386 = output;
    local_42 = _e386;
    let _e392 = local_42[1];
    local_42[1] = (_e392 + u32((base + 17u)));
    let _e396 = local_42[0];
    local_43 = u32(_e396);
    let _e400 = local_42[1];
    output_1[u32(_e400)] = u32(_e384);
    value = (i32(lane) + 1i);
    amount = i32();
    old = i32();
    amount = 2i;
    let _e413 = value;
    old = _e413;
    let _e415 = amount;
    let _e416 = value;
    value = (_e416 + _e415);
    let _e418 = old;
    let _e420 = output;
    local_44 = _e420;
    let _e426 = local_44[1];
    local_44[1] = (_e426 + u32((base + 18u)));
    let _e430 = local_44[0];
    local_45 = u32(_e430);
    let _e434 = local_44[1];
    output_1[u32(_e434)] = u32(_e418);
    amount_1 = i32();
    old_1 = i32();
    amount_1 = 3i;
    let _e443 = value;
    old_1 = _e443;
    let _e445 = amount_1;
    let _e446 = value;
    value = (_e446 + _e445);
    let _e448 = old_1;
    let _e450 = output;
    local_46 = _e450;
    let _e456 = local_46[1];
    local_46[1] = (_e456 + u32((base + 19u)));
    let _e460 = local_46[0];
    local_47 = u32(_e460);
    let _e464 = local_46[1];
    output_1[u32(_e464)] = u32(_e448);
    local_1 = false;
    if false {
        amount_2 = i32();
        old_2 = i32();
        amount_2 = 2i;
        let _e475 = value;
        old_2 = _e475;
        let _e477 = amount_2;
        let _e478 = value;
        value = (_e478 + _e477);
        let _e480 = old_2;
        local_1 = (_e480 != 0i);
    }
    local_2 = true;
    if true {
    } else {
        amount_3 = i32();
        old_3 = i32();
        amount_3 = 2i;
        let _e491 = value;
        old_3 = _e491;
        let _e493 = amount_3;
        let _e494 = value;
        value = (_e494 + _e493);
        let _e496 = old_3;
        local_2 = (_e496 != 0i);
    }
    amount_4 = i32();
    old_4 = i32();
    amount_4 = 2i;
    let _e505 = value;
    old_4 = _e505;
    let _e507 = amount_4;
    let _e508 = value;
    value = (_e508 + _e507);
    let _e510 = value;
    let _e512 = output;
    local_48 = _e512;
    let _e518 = local_48[1];
    local_48[1] = (_e518 + u32((base + 20u)));
    let _e522 = local_48[0];
    local_49 = u32(_e522);
    let _e526 = local_48[1];
    output_1[u32(_e526)] = u32(_e510);
    let _e529 = default_value_unsigned();
    let _e530 = kind_1(_e529);
    let _e532 = output;
    local_50 = _e532;
    let _e538 = local_50[1];
    local_50[1] = (_e538 + u32((base + 21u)));
    let _e542 = local_50[0];
    local_51 = u32(_e542);
    let _e546 = local_50[1];
    output_1[u32(_e546)] = u32(_e530);
    let _e549 = input;
    local_3 = u32(0i);
    local_52 = _e549;
    let _e554 = local_3;
    let _e556 = local_52[1];
    local_52[1] = (_e556 + _e554);
    let _e560 = local_52[0];
    local_53 = u32(_e560);
    let _e564 = local_52[1];
    let _e567 = input_2[u32(_e564)];
    amount_5 = i32();
    old_5 = i32();
    amount_5 = _e567;
    let _e573 = value;
    old_5 = _e573;
    let _e575 = amount_5;
    let _e576 = value;
    value = (_e576 + _e575);
    let _e578 = old_5;
    let _e580 = output;
    local_54 = _e580;
    let _e586 = local_54[1];
    local_54[1] = (_e586 + u32((base + 22u)));
    let _e590 = local_54[0];
    local_55 = u32(_e590);
    let _e594 = local_54[1];
    output_1[u32(_e594)] = u32(_e578);
    let _e597 = value;
    let _e599 = output;
    local_56 = _e599;
    let _e605 = local_56[1];
    local_56[1] = (_e605 + u32((base + 23u)));
    let _e609 = local_56[0];
    local_57 = u32(_e609);
    let _e613 = local_56[1];
    output_1[u32(_e613)] = u32(_e597);
}
