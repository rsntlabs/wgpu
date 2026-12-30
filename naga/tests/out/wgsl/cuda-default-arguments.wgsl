const Frozen_1: i32 = 3i;

@group(0) @binding(0)
var<storage, read_write> output_1: array<u32>;
@group(0) @binding(1)
var<storage> input_3: array<i32>;

fn add_default(value_1: i32, step_7: i32) -> i32 {
    return (value_1 + step_7);
}

fn combine_default(first: i32, second: i32) -> i32 {
    return ((first * 10i) + second);
}

fn converted_default(value_2: i32, enabled: bool, scale: f32) -> i32 {
    return ((value_2 + i32(enabled)) + i32(scale));
}

fn wrapped_default(value_3: u32) -> u32 {
    return value_3;
}

fn choose_default(value_4: i32, extra: i32) -> i32 {
    return ((100i + value_4) + extra);
}

fn choose_default_1(value_5: u32, extra_1: f32) -> i32 {
    return ((200i + i32(value_5)) + i32(extra_1));
}

fn choose_default_2(value_6: bool, extra_2: i32) -> i32 {
    return ((300i + i32(value_6)) + extra_2);
}

fn erased_default(result: i32) -> i32 {
    return result;
}

fn ranked_default(value_7: i32, extra_3: i32) -> i32 {
    return ((400i + value_7) + extra_3);
}

fn ranked_default_unsigned(value_8: u32) -> i32 {
    return (500i + i32(value_8));
}

@compute @workgroup_size(4, 1, 1)
fn default_arguments(@builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var output: array<u32, 2>;
    var input: array<u32, 2>;
    var value: i32;
    var Frozen: i32;
    var index: i32;
    var local: bool;
    var local_1: bool;
    var local_2: i32;
    var step_: i32;
    var old: i32;
    var step_1: i32;
    var old_1: i32;
    var input_1: array<u32, 2>;
    var index_1: i32;
    var local_3: u32;
    var local_4: i32;
    var input_2: array<u32, 2>;
    var index_2: i32;
    var local_5: u32;
    var local_6: i32;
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
    var local_7: array<u32, 2>;
    var local_8: u32;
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

    output = array<u32, 2>();
    output[0] = 2u;
    output[1] = 0u;
    input = array<u32, 2>();
    input[0] = 3u;
    input[1] = 0u;
    let lane = threadIdx.x;
    let base = (4u + (lane * 20u));
    value = (i32(lane) + 1i);
    Frozen = 99i;
    let _e24 = value;
    let _e26 = add_default(_e24, 3i);
    let _e29 = output;
    local_7 = _e29;
    let _e32 = local_7[1];
    local_7[1] = (_e32 + base);
    let _e36 = local_7[0];
    local_8 = u32(_e36);
    let _e40 = local_7[1];
    output_1[u32(_e40)] = u32(_e26);
    let _e44 = value;
    let _e46 = add_default(_e44, 9i);
    let _e48 = output;
    local_9 = _e48;
    let _e54 = local_9[1];
    local_9[1] = (_e54 + u32((base + 1u)));
    let _e58 = local_9[0];
    local_10 = u32(_e58);
    let _e62 = local_9[1];
    output_1[u32(_e62)] = u32(_e46);
    let _e67 = combine_default(2i, 1i);
    let _e69 = output;
    local_11 = _e69;
    let _e75 = local_11[1];
    local_11[1] = (_e75 + u32((base + 2u)));
    let _e79 = local_11[0];
    local_12 = u32(_e79);
    let _e83 = local_11[1];
    output_1[u32(_e83)] = u32(_e67);
    let _e88 = combine_default(4i, 1i);
    let _e90 = output;
    local_13 = _e90;
    let _e96 = local_13[1];
    local_13[1] = (_e96 + u32((base + 3u)));
    let _e100 = local_13[0];
    local_14 = u32(_e100);
    let _e104 = local_13[1];
    output_1[u32(_e104)] = u32(_e88);
    let _e109 = combine_default(4i, 5i);
    let _e111 = output;
    local_15 = _e111;
    let _e117 = local_15[1];
    local_15[1] = (_e117 + u32((base + 4u)));
    let _e121 = local_15[0];
    local_16 = u32(_e121);
    let _e125 = local_15[1];
    output_1[u32(_e125)] = u32(_e109);
    let _e131 = converted_default(3i, true, 2f);
    let _e133 = output;
    local_17 = _e133;
    let _e139 = local_17[1];
    local_17[1] = (_e139 + u32((base + 5u)));
    let _e143 = local_17[0];
    local_18 = u32(_e143);
    let _e147 = local_17[1];
    output_1[u32(_e147)] = u32(_e131);
    let _e151 = wrapped_default(4294967295u);
    let _e152 = output;
    local_19 = _e152;
    let _e158 = local_19[1];
    local_19[1] = (_e158 + u32((base + 6u)));
    let _e162 = local_19[0];
    local_20 = u32(_e162);
    let _e166 = local_19[1];
    output_1[u32(_e166)] = _e151;
    let _e171 = choose_default(1i, 1i);
    let _e173 = output;
    local_21 = _e173;
    let _e179 = local_21[1];
    local_21[1] = (_e179 + u32((base + 7u)));
    let _e183 = local_21[0];
    local_22 = u32(_e183);
    let _e187 = local_21[1];
    output_1[u32(_e187)] = u32(_e171);
    let _e192 = choose_default_1(1u, 2f);
    let _e194 = output;
    local_23 = _e194;
    let _e200 = local_23[1];
    local_23[1] = (_e200 + u32((base + 8u)));
    let _e204 = local_23[0];
    local_24 = u32(_e204);
    let _e208 = local_23[1];
    output_1[u32(_e208)] = u32(_e192);
    let _e213 = choose_default_2(true, 3i);
    let _e215 = output;
    local_25 = _e215;
    let _e221 = local_25[1];
    local_25[1] = (_e221 + u32((base + 9u)));
    let _e225 = local_25[0];
    local_26 = u32(_e225);
    let _e229 = local_25[1];
    output_1[u32(_e229)] = u32(_e213);
    step_ = i32();
    old = i32();
    step_ = 2i;
    let _e238 = value;
    old = _e238;
    let _e240 = step_;
    let _e241 = value;
    value = (_e241 + _e240);
    let _e243 = old;
    let _e245 = output;
    local_27 = _e245;
    let _e251 = local_27[1];
    local_27[1] = (_e251 + u32((base + 10u)));
    let _e255 = local_27[0];
    local_28 = u32(_e255);
    let _e259 = local_27[1];
    output_1[u32(_e259)] = u32(_e243);
    step_1 = i32();
    old_1 = i32();
    step_1 = 5i;
    let _e268 = value;
    old_1 = _e268;
    let _e270 = step_1;
    let _e271 = value;
    value = (_e271 + _e270);
    let _e273 = old_1;
    let _e275 = output;
    local_29 = _e275;
    let _e281 = local_29[1];
    local_29[1] = (_e281 + u32((base + 11u)));
    let _e285 = local_29[0];
    local_30 = u32(_e285);
    let _e289 = local_29[1];
    output_1[u32(_e289)] = u32(_e273);
    let _e293 = input;
    index_1 = i32();
    local_3 = u32();
    local_4 = i32();
    input_1 = _e293;
    index_1 = 1i;
    let _e304 = input_1;
    let _e305 = index_1;
    local_3 = u32(_e305);
    local_31 = _e304;
    let _e309 = local_3;
    let _e311 = local_31[1];
    local_31[1] = (_e311 + _e309);
    let _e315 = local_31[0];
    local_32 = u32(_e315);
    let _e319 = local_31[1];
    let _e323 = input_3[u32(_e319)];
    local_4 = _e323;
    let _e325 = local_4;
    let _e327 = output;
    local_33 = _e327;
    let _e333 = local_33[1];
    local_33[1] = (_e333 + u32((base + 12u)));
    let _e337 = local_33[0];
    local_34 = u32(_e337);
    let _e341 = local_33[1];
    output_1[u32(_e341)] = u32(_e325);
    let _e345 = erased_default(7i);
    let _e347 = output;
    local_35 = _e347;
    let _e353 = local_35[1];
    local_35[1] = (_e353 + u32((base + 13u)));
    let _e357 = local_35[0];
    local_36 = u32(_e357);
    let _e361 = local_35[1];
    output_1[u32(_e361)] = u32(_e345);
    index = 0i;
    let _e366 = input;
    let _e367 = index;
    index = (_e367 + 1i);
    index_2 = i32();
    local_5 = u32();
    local_6 = i32();
    input_2 = _e366;
    let _e379 = input_2[1];
    input_2[1] = (_e379 + u32(_e367));
    index_2 = 1i;
    let _e385 = input_2;
    let _e386 = index_2;
    local_5 = u32(_e386);
    local_37 = _e385;
    let _e390 = local_5;
    let _e392 = local_37[1];
    local_37[1] = (_e392 + _e390);
    let _e396 = local_37[0];
    local_38 = u32(_e396);
    let _e400 = local_37[1];
    let _e403 = input_3[u32(_e400)];
    local_6 = _e403;
    let _e405 = local_6;
    let _e407 = output;
    local_39 = _e407;
    let _e413 = local_39[1];
    local_39[1] = (_e413 + u32((base + 14u)));
    let _e417 = local_39[0];
    local_40 = u32(_e417);
    let _e421 = local_39[1];
    output_1[u32(_e421)] = u32(_e405);
    local = false;
    if false {
        step_2 = i32();
        old_2 = i32();
        step_2 = 2i;
        let _e432 = value;
        old_2 = _e432;
        let _e434 = step_2;
        let _e435 = value;
        value = (_e435 + _e434);
        let _e437 = old_2;
        local = (_e437 != 0i);
    }
    local_1 = true;
    if true {
    } else {
        step_3 = i32();
        old_3 = i32();
        step_3 = 2i;
        let _e448 = value;
        old_3 = _e448;
        let _e450 = step_3;
        let _e451 = value;
        value = (_e451 + _e450);
        let _e453 = old_3;
        local_1 = (_e453 != 0i);
    }
    if ((lane & 1u) == 0u) {
        step_4 = i32();
        old_4 = i32();
        step_4 = 2i;
        let _e466 = value;
        old_4 = _e466;
        let _e468 = step_4;
        let _e469 = value;
        value = (_e469 + _e468);
        let _e471 = old_4;
        local_2 = _e471;
    } else {
        step_5 = i32();
        old_5 = i32();
        step_5 = 3i;
        let _e479 = value;
        old_5 = _e479;
        let _e481 = step_5;
        let _e482 = value;
        value = (_e482 + _e481);
        let _e484 = old_5;
        local_2 = _e484;
    }
    step_6 = i32();
    old_6 = i32();
    step_6 = 2i;
    let _e492 = value;
    old_6 = _e492;
    let _e494 = step_6;
    let _e495 = value;
    value = (_e495 + _e494);
    let _e497 = value;
    let _e499 = output;
    local_41 = _e499;
    let _e505 = local_41[1];
    local_41[1] = (_e505 + u32((base + 15u)));
    let _e509 = local_41[0];
    local_42 = u32(_e509);
    let _e513 = local_41[1];
    output_1[u32(_e513)] = u32(_e497);
    let _e516 = index;
    let _e518 = output;
    local_43 = _e518;
    let _e524 = local_43[1];
    local_43[1] = (_e524 + u32((base + 16u)));
    let _e528 = local_43[0];
    local_44 = u32(_e528);
    let _e532 = local_43[1];
    output_1[u32(_e532)] = u32(_e516);
    let _e537 = add_default(0i, 3i);
    let _e539 = output;
    local_45 = _e539;
    let _e545 = local_45[1];
    local_45[1] = (_e545 + u32((base + 17u)));
    let _e549 = local_45[0];
    local_46 = u32(_e549);
    let _e553 = local_45[1];
    output_1[u32(_e553)] = u32(_e537);
    let _e558 = ranked_default(1i, 2i);
    let _e560 = output;
    local_47 = _e560;
    let _e566 = local_47[1];
    local_47[1] = (_e566 + u32((base + 18u)));
    let _e570 = local_47[0];
    local_48 = u32(_e570);
    let _e574 = local_47[1];
    output_1[u32(_e574)] = u32(_e558);
    let _e578 = ranked_default_unsigned(1u);
    let _e580 = output;
    local_49 = _e580;
    let _e586 = local_49[1];
    local_49[1] = (_e586 + u32((base + 19u)));
    let _e590 = local_49[0];
    local_50 = u32(_e590);
    let _e594 = local_49[1];
    output_1[u32(_e594)] = u32(_e578);
}
