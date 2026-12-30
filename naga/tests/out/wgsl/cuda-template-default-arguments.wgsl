const Frozen_1: i32 = 3i;

@group(0) @binding(0)
var<storage, read_write> output_1: array<u32>;
@group(0) @binding(1)
var<storage> input_3: array<i32>;

fn choose_template_default(value_3: bool, bias_1: i32) -> i32 {
    return ((400i + i32(value_3)) + bias_1);
}

fn tied_template_default(value_4: i32, bias_2: i32) -> i32 {
    return ((400i + value_4) + bias_2);
}

fn inner_template_default(value_5: i32, extra: i32) -> i32 {
    return (value_5 + extra);
}

fn add_template_default_int(renamed: i32, other: i32) -> i32 {
    return (renamed + other);
}

fn converted_template_default_int(value_6: i32, bias_3: i32, enabled: bool, scale: f32) -> i32 {
    return (((value_6 + bias_3) + i32(enabled)) + i32(scale));
}

fn wrapped_template_default_int(value_7: u32) -> u32 {
    return value_7;
}

fn choose_template_default_int(value_8: i32, bias_4: i32) -> i32 {
    return ((300i + value_8) + bias_4);
}

fn choose_template_default_bool(value_9: bool, bias_5: i32) -> i32 {
    return ((300i + i32(value_9)) + bias_5);
}

fn tied_template_default_unsigned(value_10: u32, bias_6: i32) -> i32 {
    return ((500i + i32(value_10)) + bias_6);
}

fn erased_template_default_5_(result: i32) -> i32 {
    return (result + 5i);
}

fn add_template_default_unsigned(renamed_1: u32, other_1: i32) -> i32 {
    return (i32(renamed_1) + other_1);
}

fn conditional_template_default_int(value_11: i32, count: i32) -> i32 {
    return (value_11 + count);
}

fn casted_template_default_int(value_12: i32, count_1: i32) -> i32 {
    return (value_12 + count_1);
}

fn explicit_value_template_default_3_(bias_7: i32) -> i32 {
    let _e2 = inner_template_default(bias_7, 2i);
    return (_e2 + 3i);
}

@compute @workgroup_size(4, 1, 1)
fn template_default_arguments(@builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var output: array<u32, 2>;
    var input: array<u32, 2>;
    var value: i32;
    var Frozen: i32;
    var index: i32;
    var local: bool;
    var local_1: bool;
    var local_2: i32;
    var value_1: array<u32, 2>;
    var local_3: i32;
    var value_2: array<u32, 2>;
    var bias: i32;
    var local_4: i32;
    var step_: i32;
    var old: i32;
    var step_1: i32;
    var old_1: i32;
    var input_1: array<u32, 2>;
    var index_1: i32;
    var local_5: u32;
    var local_6: i32;
    var input_2: array<u32, 2>;
    var index_2: i32;
    var local_7: u32;
    var local_8: i32;
    var step_2: i32;
    var old_2: i32;
    var step_3: i32;
    var old_3: i32;
    var step_4: i32;
    var old_4: i32;
    var step_5: i32;
    var old_5: i32;
    var step_6: i32;
    var old_6: i32;
    var local_9: array<u32, 2>;
    var local_10: u32;
    var local_11: array<u32, 2>;
    var local_12: u32;
    var local_13: array<u32, 2>;
    var local_14: u32;
    var local_15: array<u32, 2>;
    var local_16: u32;
    var local_17: array<u32, 2>;
    var local_18: u32;
    var local_19: array<u32, 2>;
    var local_20: u32;
    var local_21: array<u32, 2>;
    var local_22: u32;
    var local_23: array<u32, 2>;
    var local_24: u32;
    var local_25: array<u32, 2>;
    var local_26: u32;
    var local_27: array<u32, 2>;
    var local_28: u32;
    var local_29: array<u32, 2>;
    var local_30: u32;
    var local_31: array<u32, 2>;
    var local_32: u32;
    var local_33: array<u32, 2>;
    var local_34: u32;
    var local_35: array<u32, 2>;
    var local_36: u32;
    var local_37: array<u32, 2>;
    var local_38: u32;
    var local_39: array<u32, 2>;
    var local_40: u32;
    var local_41: array<u32, 2>;
    var local_42: u32;
    var local_43: array<u32, 2>;
    var local_44: u32;
    var local_45: array<u32, 2>;
    var local_46: u32;
    var local_47: array<u32, 2>;
    var local_48: u32;
    var local_49: array<u32, 2>;
    var local_50: u32;
    var local_51: array<u32, 2>;
    var local_52: u32;
    var local_53: array<u32, 2>;
    var local_54: u32;
    var local_55: array<u32, 2>;
    var local_56: u32;
    var local_57: array<u32, 2>;
    var local_58: u32;
    var local_59: array<u32, 2>;
    var local_60: u32;
    var local_61: array<u32, 2>;
    var local_62: u32;

    output = array<u32, 2>();
    output[0] = 2u;
    output[1] = 0u;
    input = array<u32, 2>();
    input[0] = 3u;
    input[1] = 0u;
    let lane = threadIdx.x;
    let base = (4u + (lane * 23u));
    value = (i32(lane) + 1i);
    Frozen = 99i;
    let _e24 = value;
    let _e26 = add_template_default_int(_e24, 3i);
    let _e29 = output;
    local_9 = _e29;
    let _e32 = local_9[1];
    local_9[1] = (_e32 + base);
    let _e36 = local_9[0];
    local_10 = u32(_e36);
    let _e40 = local_9[1];
    output_1[u32(_e40)] = u32(_e26);
    let _e44 = value;
    let _e46 = add_template_default_int(_e44, 9i);
    let _e48 = output;
    local_11 = _e48;
    let _e54 = local_11[1];
    local_11[1] = (_e54 + u32((base + 1u)));
    let _e58 = local_11[0];
    local_12 = u32(_e58);
    let _e62 = local_11[1];
    output_1[u32(_e62)] = u32(_e46);
    let _e65 = value;
    let _e69 = converted_template_default_int(_e65, 3i, true, 2f);
    let _e71 = output;
    local_13 = _e71;
    let _e77 = local_13[1];
    local_13[1] = (_e77 + u32((base + 2u)));
    let _e81 = local_13[0];
    local_14 = u32(_e81);
    let _e85 = local_13[1];
    output_1[u32(_e85)] = u32(_e69);
    let _e89 = wrapped_template_default_int(4294967295u);
    let _e90 = output;
    local_15 = _e90;
    let _e96 = local_15[1];
    local_15[1] = (_e96 + u32((base + 3u)));
    let _e100 = local_15[0];
    local_16 = u32(_e100);
    let _e104 = local_15[1];
    output_1[u32(_e104)] = _e89;
    let _e109 = choose_template_default(true, 4i);
    let _e111 = output;
    local_17 = _e111;
    let _e117 = local_17[1];
    local_17[1] = (_e117 + u32((base + 4u)));
    let _e121 = local_17[0];
    local_18 = u32(_e121);
    let _e125 = local_17[1];
    output_1[u32(_e125)] = u32(_e109);
    let _e130 = choose_template_default_int(1i, 3i);
    let _e132 = output;
    local_19 = _e132;
    let _e138 = local_19[1];
    local_19[1] = (_e138 + u32((base + 5u)));
    let _e142 = local_19[0];
    local_20 = u32(_e142);
    let _e146 = local_19[1];
    output_1[u32(_e146)] = u32(_e130);
    let _e151 = choose_template_default_bool(true, 3i);
    let _e153 = output;
    local_21 = _e153;
    let _e159 = local_21[1];
    local_21[1] = (_e159 + u32((base + 6u)));
    let _e163 = local_21[0];
    local_22 = u32(_e163);
    let _e167 = local_21[1];
    output_1[u32(_e167)] = u32(_e151);
    let _e171 = input;
    local_3 = i32();
    value_1 = _e171;
    let _e176 = value_1;
    local_23 = _e176;
    let _e179 = local_23[0];
    local_24 = u32(_e179);
    let _e183 = local_23[1];
    let _e187 = input_3[u32(_e183)];
    local_3 = _e187;
    let _e189 = local_3;
    let _e193 = output;
    local_25 = _e193;
    let _e199 = local_25[1];
    local_25[1] = (_e199 + u32((base + 7u)));
    let _e203 = local_25[0];
    local_26 = u32(_e203);
    let _e207 = local_25[1];
    output_1[u32(_e207)] = u32((200i + _e189));
    let _e210 = input;
    bias = i32();
    local_4 = i32();
    value_2 = _e210;
    bias = 4i;
    let _e219 = value_2;
    local_27 = _e219;
    let _e222 = local_27[0];
    local_28 = u32(_e222);
    let _e226 = local_27[1];
    let _e229 = input_3[u32(_e226)];
    local_4 = _e229;
    let _e231 = local_4;
    let _e234 = bias;
    let _e237 = output;
    local_29 = _e237;
    let _e243 = local_29[1];
    local_29[1] = (_e243 + u32((base + 8u)));
    let _e247 = local_29[0];
    local_30 = u32(_e247);
    let _e251 = local_29[1];
    output_1[u32(_e251)] = u32(((200i + _e231) + _e234));
    let _e256 = tied_template_default(1i, 2i);
    let _e258 = output;
    local_31 = _e258;
    let _e264 = local_31[1];
    local_31[1] = (_e264 + u32((base + 9u)));
    let _e268 = local_31[0];
    local_32 = u32(_e268);
    let _e272 = local_31[1];
    output_1[u32(_e272)] = u32(_e256);
    let _e277 = tied_template_default_unsigned(1u, 3i);
    let _e279 = output;
    local_33 = _e279;
    let _e285 = local_33[1];
    local_33[1] = (_e285 + u32((base + 10u)));
    let _e289 = local_33[0];
    local_34 = u32(_e289);
    let _e293 = local_33[1];
    output_1[u32(_e293)] = u32(_e277);
    step_ = i32();
    old = i32();
    step_ = 2i;
    let _e302 = value;
    old = _e302;
    let _e304 = step_;
    let _e305 = value;
    value = (_e305 + _e304);
    let _e307 = old;
    let _e309 = output;
    local_35 = _e309;
    let _e315 = local_35[1];
    local_35[1] = (_e315 + u32((base + 11u)));
    let _e319 = local_35[0];
    local_36 = u32(_e319);
    let _e323 = local_35[1];
    output_1[u32(_e323)] = u32(_e307);
    step_1 = i32();
    old_1 = i32();
    step_1 = 5i;
    let _e332 = value;
    old_1 = _e332;
    let _e334 = step_1;
    let _e335 = value;
    value = (_e335 + _e334);
    let _e337 = old_1;
    let _e339 = output;
    local_37 = _e339;
    let _e345 = local_37[1];
    local_37[1] = (_e345 + u32((base + 12u)));
    let _e349 = local_37[0];
    local_38 = u32(_e349);
    let _e353 = local_37[1];
    output_1[u32(_e353)] = u32(_e337);
    let _e356 = input;
    index_1 = i32();
    local_5 = u32();
    local_6 = i32();
    input_1 = _e356;
    index_1 = 1i;
    let _e367 = input_1;
    let _e368 = index_1;
    local_5 = u32(_e368);
    local_39 = _e367;
    let _e372 = local_5;
    let _e374 = local_39[1];
    local_39[1] = (_e374 + _e372);
    let _e378 = local_39[0];
    local_40 = u32(_e378);
    let _e382 = local_39[1];
    let _e385 = input_3[u32(_e382)];
    local_6 = _e385;
    let _e387 = local_6;
    let _e389 = output;
    local_41 = _e389;
    let _e395 = local_41[1];
    local_41[1] = (_e395 + u32((base + 13u)));
    let _e399 = local_41[0];
    local_42 = u32(_e399);
    let _e403 = local_41[1];
    output_1[u32(_e403)] = u32(_e387);
    let _e407 = erased_template_default_5_(7i);
    let _e409 = output;
    local_43 = _e409;
    let _e415 = local_43[1];
    local_43[1] = (_e415 + u32((base + 14u)));
    let _e419 = local_43[0];
    local_44 = u32(_e419);
    let _e423 = local_43[1];
    output_1[u32(_e423)] = u32(_e407);
    index = 0i;
    let _e428 = input;
    let _e429 = index;
    index = (_e429 + 1i);
    index_2 = i32();
    local_7 = u32();
    local_8 = i32();
    input_2 = _e428;
    let _e441 = input_2[1];
    input_2[1] = (_e441 + u32(_e429));
    index_2 = 1i;
    let _e447 = input_2;
    let _e448 = index_2;
    local_7 = u32(_e448);
    local_45 = _e447;
    let _e452 = local_7;
    let _e454 = local_45[1];
    local_45[1] = (_e454 + _e452);
    let _e458 = local_45[0];
    local_46 = u32(_e458);
    let _e462 = local_45[1];
    let _e465 = input_3[u32(_e462)];
    local_8 = _e465;
    let _e467 = local_8;
    let _e469 = output;
    local_47 = _e469;
    let _e475 = local_47[1];
    local_47[1] = (_e475 + u32((base + 15u)));
    let _e479 = local_47[0];
    local_48 = u32(_e479);
    let _e483 = local_47[1];
    output_1[u32(_e483)] = u32(_e467);
    local = false;
    if false {
        step_2 = i32();
        old_2 = i32();
        step_2 = 2i;
        let _e494 = value;
        old_2 = _e494;
        let _e496 = step_2;
        let _e497 = value;
        value = (_e497 + _e496);
        let _e499 = old_2;
        local = (_e499 != 0i);
    }
    local_1 = true;
    if true {
    } else {
        step_3 = i32();
        old_3 = i32();
        step_3 = 2i;
        let _e510 = value;
        old_3 = _e510;
        let _e512 = step_3;
        let _e513 = value;
        value = (_e513 + _e512);
        let _e515 = old_3;
        local_1 = (_e515 != 0i);
    }
    if ((lane & 1u) == 0u) {
        step_4 = i32();
        old_4 = i32();
        step_4 = 2i;
        let _e528 = value;
        old_4 = _e528;
        let _e530 = step_4;
        let _e531 = value;
        value = (_e531 + _e530);
        let _e533 = old_4;
        local_2 = _e533;
    } else {
        step_5 = i32();
        old_5 = i32();
        step_5 = 3i;
        let _e541 = value;
        old_5 = _e541;
        let _e543 = step_5;
        let _e544 = value;
        value = (_e544 + _e543);
        let _e546 = old_5;
        local_2 = _e546;
    }
    step_6 = i32();
    old_6 = i32();
    step_6 = 2i;
    let _e554 = value;
    old_6 = _e554;
    let _e556 = step_6;
    let _e557 = value;
    value = (_e557 + _e556);
    let _e559 = value;
    let _e561 = output;
    local_49 = _e561;
    let _e567 = local_49[1];
    local_49[1] = (_e567 + u32((base + 16u)));
    let _e571 = local_49[0];
    local_50 = u32(_e571);
    let _e575 = local_49[1];
    output_1[u32(_e575)] = u32(_e559);
    let _e578 = index;
    let _e580 = output;
    local_51 = _e580;
    let _e586 = local_51[1];
    local_51[1] = (_e586 + u32((base + 17u)));
    let _e590 = local_51[0];
    local_52 = u32(_e590);
    let _e594 = local_51[1];
    output_1[u32(_e594)] = u32(_e578);
    let _e599 = add_template_default_int(0i, 3i);
    let _e601 = output;
    local_53 = _e601;
    let _e607 = local_53[1];
    local_53[1] = (_e607 + u32((base + 18u)));
    let _e611 = local_53[0];
    local_54 = u32(_e611);
    let _e615 = local_53[1];
    output_1[u32(_e615)] = u32(_e599);
    let _e620 = add_template_default_unsigned(2u, 3i);
    let _e622 = output;
    local_55 = _e622;
    let _e628 = local_55[1];
    local_55[1] = (_e628 + u32((base + 19u)));
    let _e632 = local_55[0];
    local_56 = u32(_e632);
    let _e636 = local_55[1];
    output_1[u32(_e636)] = u32(_e620);
    let _e641 = conditional_template_default_int(1i, 2i);
    let _e643 = output;
    local_57 = _e643;
    let _e649 = local_57[1];
    local_57[1] = (_e649 + u32((base + 20u)));
    let _e653 = local_57[0];
    local_58 = u32(_e653);
    let _e657 = local_57[1];
    output_1[u32(_e657)] = u32(_e641);
    let _e662 = casted_template_default_int(1i, 3i);
    let _e664 = output;
    local_59 = _e664;
    let _e670 = local_59[1];
    local_59[1] = (_e670 + u32((base + 21u)));
    let _e674 = local_59[0];
    local_60 = u32(_e674);
    let _e678 = local_59[1];
    output_1[u32(_e678)] = u32(_e662);
    let _e682 = explicit_value_template_default_3_(7i);
    let _e684 = output;
    local_61 = _e684;
    let _e690 = local_61[1];
    local_61[1] = (_e690 + u32((base + 22u)));
    let _e694 = local_61[0];
    local_62 = u32(_e694);
    let _e698 = local_61[1];
    output_1[u32(_e698)] = u32(_e682);
}
