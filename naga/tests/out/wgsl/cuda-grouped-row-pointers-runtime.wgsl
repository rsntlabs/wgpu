struct type_5 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input_1: array<array<i32, 3>>;
@group(0) @binding(1)
var<storage, read_write> output_1: array<u32>;
@group(0) @binding(2)
var<uniform> count: type_5;

@compute @workgroup_size(4, 1, 1)
fn grouped_row_pointers_runtime(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var input: array<u32, 2>;
    var output: array<u32, 2>;
    var local: array<u32, 2>;
    var readonly_: array<u32, 2>;
    var local_1: array<u32, 2>;
    var local_2: u32;
    var a: array<array<i32, 3>, 2>;
    var b: array<array<i32, 3>, 2>;
    var row: array<u32, 2>;
    var local_3: array<u32, 2>;
    var saved: array<u32, 2>;
    var local_4: array<u32, 2>;
    var local_5: array<u32, 2>;
    var local_6: u32;
    var local_7: array<u32, 2>;
    var local_8: u32;
    var local_9: array<u32, 2>;
    var local_10: u32;
    var cursor: u32;
    var local_11: array<u32, 2>;
    var local_12: u32;
    var local_13: array<u32, 2>;
    var local_14: u32;
    var local_15: array<u32, 2>;
    var local_16: u32;
    var local_17: array<u32, 2>;
    var local_18: array<u32, 2>;
    var local_19: u32;
    var local_20: array<u32, 2>;
    var local_21: u32;
    var local_22: u32;
    var chosen: array<u32, 2>;
    var local_23: array<u32, 2>;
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
    var local_35: bool;
    var local_36: array<u32, 2>;
    var local_37: u32;
    var local_38: array<u32, 2>;
    var local_39: u32;
    var local_40: u32;
    var local_41: array<u32, 2>;
    var local_42: u32;
    var local_43: u32;
    var local_44: array<u32, 2>;
    var local_45: array<u32, 2>;
    var local_46: u32;
    var local_47: u32;
    var local_48: i32;
    var local_49: array<u32, 2>;
    var local_50: u32;
    var local_51: u32;
    var local_52: array<u32, 2>;
    var local_53: u32;
    var local_54: u32;
    var local_55: i32;
    var local_56: array<u32, 2>;
    var local_57: u32;
    var local_58: u32;
    var local_59: array<u32, 2>;
    var local_60: array<u32, 2>;
    var local_61: u32;
    var local_62: u32;
    var local_63: i32;
    var local_64: array<u32, 2>;
    var local_65: u32;
    var local_66: u32;
    var local_67: array<u32, 2>;
    var local_68: u32;
    var local_69: u32;
    var local_70: array<u32, 2>;
    var local_71: u32;
    var local_72: u32;
    var local_73: i32;
    var local_74: array<u32, 2>;
    var local_75: u32;
    var local_76: u32;
    var local_77: u32;
    var local_78: array<u32, 2>;
    var local_79: u32;
    var local_80: u32;
    var local_81: array<u32, 2>;
    var local_82: u32;
    var local_83: u32;
    var local_84: array<u32, 2>;
    var local_85: u32;
    var local_86: u32;
    var local_87: array<u32, 2>;
    var local_88: u32;
    var local_89: u32;
    var local_90: array<u32, 2>;
    var local_91: u32;
    var local_92: u32;
    var local_93: array<u32, 2>;
    var local_94: array<u32, 2>;
    var local_95: array<u32, 2>;
    var local_96: u32;
    var local_97: u32;
    var local_98: array<u32, 2>;
    var local_99: u32;
    var local_100: u32;
    var local_101: i32;
    var local_102: array<u32, 2>;
    var local_103: u32;
    var local_104: u32;

    input = array<u32, 2>();
    input[0] = 2u;
    input[1] = 0u;
    output = array<u32, 2>();
    output[0] = 3u;
    output[1] = 0u;
    let count_1 = count.value;
    let lane = ((blockIdx.x * 4u) + threadIdx.x);
    if (lane >= count_1) {
        return;
    }
    let _e24 = input;
    local = _e24;
    let _e26 = local;
    readonly_ = _e26;
    let _e29 = readonly_[1];
    readonly_[1] = (_e29 + lane);
    let _e33 = readonly_;
    local_1 = _e33;
    local_2 = u32(0i);
    let _e40 = local_1;
    local_41 = _e40;
    let _e42 = local_2;
    let _e44 = local_41[1];
    local_41[1] = (_e44 + _e42);
    let _e48 = local_41[0];
    local_42 = u32(_e48);
    let _e52 = local_41[1];
    local_43 = u32(_e52);
    let _e55 = local_43;
    let seed = input_1[_e55][u32(0i)];
    a[0][0] = seed;
    a[0][1] = (seed + 1i);
    a[0][2] = (seed + 2i);
    a[1][0] = (seed + 3i);
    a[1][1] = (seed + 4i);
    a[1][2] = (seed + 5i);
    b[0][0] = (seed + 10i);
    b[0][1] = (seed + 11i);
    b[0][2] = (seed + 12i);
    b[1][0] = (seed + 13i);
    b[1][1] = (seed + 14i);
    b[1][2] = (seed + 15i);
    row = array<u32, 2>();
    row[0] = 4u;
    row[1] = 0u;
    let _e107 = row;
    local_3 = _e107;
    let _e109 = local_3;
    saved = _e109;
    local_44 = array<u32, 2>();
    local_44[0] = 5u;
    local_44[1] = 0u;
    let _e117 = local_44;
    row = _e117;
    let base = (4u + (lane * 16u));
    let _e123 = saved;
    local_5 = _e123;
    local_6 = u32(1i);
    let _e129 = u32(2i);
    let _e130 = local_5;
    local_45 = _e130;
    let _e132 = local_6;
    let _e134 = local_45[1];
    local_45[1] = (_e134 + _e132);
    let _e138 = local_45[0];
    local_46 = u32(_e138);
    let _e142 = local_45[1];
    local_47 = u32(_e142);
    local_48 = i32();
    let _e147 = local_46;
    switch _e147 {
        case 4u: {
            let _e148 = local_47;
            let _e151 = a[_e148][_e129];
            local_48 = _e151;
        }
        case 5u: {
            let _e152 = local_47;
            let _e155 = b[_e152][_e129];
            local_48 = _e155;
        }
        default: {
        }
    }
    let _e156 = local_48;
    let _e159 = output;
    local_4 = _e159;
    let _e161 = local_4;
    local_49 = _e161;
    let _e164 = local_49[1];
    local_49[1] = (_e164 + base);
    let _e168 = local_49[0];
    local_50 = u32(_e168);
    let _e172 = local_49[1];
    local_51 = u32(_e172);
    let _e175 = local_51;
    output_1[_e175] = u32(_e156);
    let _e178 = row;
    local_9 = _e178;
    local_10 = u32(1i);
    let _e184 = u32(2i);
    let _e185 = local_9;
    local_52 = _e185;
    let _e187 = local_10;
    let _e189 = local_52[1];
    local_52[1] = (_e189 + _e187);
    let _e193 = local_52[0];
    local_53 = u32(_e193);
    let _e197 = local_52[1];
    local_54 = u32(_e197);
    local_55 = i32();
    let _e202 = local_53;
    switch _e202 {
        case 4u: {
            let _e203 = local_54;
            let _e206 = a[_e203][_e184];
            local_55 = _e206;
        }
        case 5u: {
            let _e207 = local_54;
            let _e210 = b[_e207][_e184];
            local_55 = _e210;
        }
        default: {
        }
    }
    let _e211 = local_55;
    let _e213 = output;
    local_7 = _e213;
    local_8 = u32((base + 1u));
    let _e219 = local_7;
    local_56 = _e219;
    let _e221 = local_8;
    let _e223 = local_56[1];
    local_56[1] = (_e223 + _e221);
    let _e227 = local_56[0];
    local_57 = u32(_e227);
    let _e231 = local_56[1];
    local_58 = u32(_e231);
    let _e234 = local_58;
    output_1[_e234] = u32(_e211);
    cursor = 0u;
    let _e238 = cursor;
    cursor = (_e238 + u32(1i));
    local_59 = array<u32, 2>();
    local_59[0] = 4u;
    local_59[1] = 0u;
    let _e249 = local_59[1];
    local_59[1] = (_e249 + _e238);
    let _e252 = local_59;
    row = _e252;
    let _e253 = row;
    local_13 = _e253;
    local_14 = u32(0i);
    let _e259 = u32(2i);
    let _e260 = local_13;
    local_60 = _e260;
    let _e262 = local_14;
    let _e264 = local_60[1];
    local_60[1] = (_e264 + _e262);
    let _e268 = local_60[0];
    local_61 = u32(_e268);
    let _e272 = local_60[1];
    local_62 = u32(_e272);
    local_63 = i32();
    let _e277 = local_61;
    switch _e277 {
        case 4u: {
            let _e278 = local_62;
            let _e281 = a[_e278][_e259];
            local_63 = _e281;
        }
        case 5u: {
            let _e282 = local_62;
            let _e285 = b[_e282][_e259];
            local_63 = _e285;
        }
        default: {
        }
    }
    let _e286 = local_63;
    let _e288 = output;
    local_11 = _e288;
    local_12 = u32((base + 2u));
    let _e294 = local_11;
    local_64 = _e294;
    let _e296 = local_12;
    let _e298 = local_64[1];
    local_64[1] = (_e298 + _e296);
    let _e302 = local_64[0];
    local_65 = u32(_e302);
    let _e306 = local_64[1];
    local_66 = u32(_e306);
    let _e309 = local_66;
    output_1[_e309] = u32(_e286);
    let _e311 = cursor;
    let _e312 = output;
    local_15 = _e312;
    local_16 = u32((base + 3u));
    let _e318 = local_15;
    local_67 = _e318;
    let _e320 = local_16;
    let _e322 = local_67[1];
    local_67[1] = (_e322 + _e320);
    let _e326 = local_67[0];
    local_68 = u32(_e326);
    let _e330 = local_67[1];
    local_69 = u32(_e330);
    let _e333 = local_69;
    output_1[_e333] = _e311;
    let _e335 = row;
    local_17 = _e335;
    let _e338 = row[1];
    row[1] = (_e338 + 1u);
    let _e342 = row;
    local_20 = _e342;
    local_21 = u32(0i);
    let _e348 = u32(0i);
    let _e349 = local_20;
    local_70 = _e349;
    let _e351 = local_21;
    let _e353 = local_70[1];
    local_70[1] = (_e353 + _e351);
    let _e357 = local_70[0];
    local_71 = u32(_e357);
    let _e361 = local_70[1];
    local_72 = u32(_e361);
    local_73 = i32();
    let _e366 = local_71;
    switch _e366 {
        case 4u: {
            let _e367 = local_72;
            let _e370 = a[_e367][_e348];
            local_73 = _e370;
        }
        case 5u: {
            let _e371 = local_72;
            let _e374 = b[_e371][_e348];
            local_73 = _e374;
        }
        default: {
        }
    }
    let _e375 = local_73;
    let _e377 = output;
    local_18 = _e377;
    local_19 = u32((base + 4u));
    let _e383 = local_18;
    local_74 = _e383;
    let _e385 = local_19;
    let _e387 = local_74[1];
    local_74[1] = (_e387 + _e385);
    let _e391 = local_74[0];
    local_75 = u32(_e391);
    let _e395 = local_74[1];
    local_76 = u32(_e395);
    let _e398 = local_76;
    output_1[_e398] = u32(_e375);
    if ((lane & 1u) != 0u) {
        local_22 = 5u;
    } else {
        local_22 = 8u;
    }
    let _e409 = local_22;
    switch _e409 {
        case 5u: {
            local_40 = 5u;
        }
        default: {
            local_40 = 7u;
        }
    }
    let _e415 = local_40;
    switch _e415 {
        case 5u: {
            local_77 = 5u;
        }
        default: {
            local_77 = 7u;
        }
    }
    let _e421 = local_77;
    switch _e421 {
        case 5u: {
            chosen = array<u32, 2>();
            chosen[0] = 4u;
            chosen[1] = 0u;
        }
        default: {
            chosen = array<u32, 2>();
            chosen[0] = 5u;
            chosen[1] = 0u;
        }
    }
    let _e436 = i32((70u + lane));
    let _e438 = chosen;
    local_23 = _e438;
    let _e441 = u32(1i);
    let _e442 = local_23;
    local_78 = _e442;
    let _e445 = local_78[0];
    local_79 = u32(_e445);
    let _e449 = local_78[1];
    local_80 = u32(_e449);
    let _e452 = local_79;
    switch _e452 {
        case 4u: {
            let _e453 = local_80;
            a[_e453][_e441] = _e436;
        }
        default: {
            let _e456 = local_80;
            b[_e456][_e441] = _e436;
        }
    }
    let _e463 = a[0i][1i];
    let _e465 = output;
    local_24 = _e465;
    local_25 = u32((base + 5u));
    let _e471 = local_24;
    local_81 = _e471;
    let _e473 = local_25;
    let _e475 = local_81[1];
    local_81[1] = (_e475 + _e473);
    let _e479 = local_81[0];
    local_82 = u32(_e479);
    let _e483 = local_81[1];
    local_83 = u32(_e483);
    let _e486 = local_83;
    output_1[_e486] = u32(_e463);
    let _e492 = b[0i][1i];
    let _e494 = output;
    local_26 = _e494;
    local_27 = u32((base + 6u));
    let _e500 = local_26;
    local_84 = _e500;
    let _e502 = local_27;
    let _e504 = local_84[1];
    local_84[1] = (_e504 + _e502);
    let _e508 = local_84[0];
    local_85 = u32(_e508);
    let _e512 = local_84[1];
    local_86 = u32(_e512);
    let _e515 = local_86;
    output_1[_e515] = u32(_e492);
    let _e517 = readonly_;
    local_30 = _e517;
    local_31 = u32(0i);
    let _e524 = local_30;
    local_87 = _e524;
    let _e526 = local_31;
    let _e528 = local_87[1];
    local_87[1] = (_e528 + _e526);
    let _e532 = local_87[0];
    local_88 = u32(_e532);
    let _e536 = local_87[1];
    local_89 = u32(_e536);
    let _e539 = local_89;
    let _e542 = input_1[_e539][u32(2i)];
    let _e544 = output;
    local_28 = _e544;
    local_29 = u32((base + 7u));
    let _e550 = local_28;
    local_90 = _e550;
    let _e552 = local_29;
    let _e554 = local_90[1];
    local_90[1] = (_e554 + _e552);
    let _e558 = local_90[0];
    local_91 = u32(_e558);
    let _e562 = local_90[1];
    local_92 = u32(_e562);
    let _e565 = local_92;
    output_1[_e565] = u32(_e542);
    local_93 = array<u32, 2>();
    local_93[0] = 1u;
    let _e571 = local_93;
    row = _e571;
    let _e572 = row;
    local_34 = _e572;
    let _e574 = local_34;
    local_94 = _e574;
    let _e577 = local_94[0];
    local_35 = (_e577 == 1u);
    let _e581 = local_35;
    let _e583 = output;
    local_32 = _e583;
    local_33 = u32((base + 8u));
    let _e589 = local_32;
    local_95 = _e589;
    let _e591 = local_33;
    let _e593 = local_95[1];
    local_95[1] = (_e593 + _e591);
    let _e597 = local_95[0];
    local_96 = u32(_e597);
    let _e601 = local_95[1];
    local_97 = u32(_e601);
    let _e604 = local_97;
    output_1[_e604] = u32(_e581);
    let _e606 = saved;
    local_38 = _e606;
    local_39 = u32(0i);
    let _e612 = u32(0i);
    let _e613 = local_38;
    local_98 = _e613;
    let _e615 = local_39;
    let _e617 = local_98[1];
    local_98[1] = (_e617 + _e615);
    let _e621 = local_98[0];
    local_99 = u32(_e621);
    let _e625 = local_98[1];
    local_100 = u32(_e625);
    local_101 = i32();
    let _e630 = local_99;
    switch _e630 {
        case 4u: {
            let _e631 = local_100;
            let _e634 = a[_e631][_e612];
            local_101 = _e634;
        }
        case 5u: {
            let _e635 = local_100;
            let _e638 = b[_e635][_e612];
            local_101 = _e638;
        }
        default: {
        }
    }
    let _e639 = local_101;
    let _e641 = output;
    local_36 = _e641;
    local_37 = u32((base + 9u));
    let _e647 = local_36;
    local_102 = _e647;
    let _e649 = local_37;
    let _e651 = local_102[1];
    local_102[1] = (_e651 + _e649);
    let _e655 = local_102[0];
    local_103 = u32(_e655);
    let _e659 = local_102[1];
    local_104 = u32(_e659);
    let _e662 = local_104;
    output_1[_e662] = u32(_e639);
}
