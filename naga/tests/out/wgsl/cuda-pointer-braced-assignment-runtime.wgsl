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
fn pointer_braced_assignment(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var input: array<u32, 2>;
    var output: array<u32, 2>;
    var a: array<i32, 3>;
    var b: array<i32, 3>;
    var p: array<u32, 2>;
    var q: array<u32, 2>;
    var saved: array<u32, 2>;
    var local: u32;
    var local_1: u32;
    var order: u32;
    var local_2: u32;
    var local_3: u32;
    var local_4: u32;
    var local_5: u32;
    var local_6: u32;
    var local_7: u32;
    var local_8: array<u32, 2>;
    var chosen: array<u32, 2>;
    var local_9: u32;
    var local_10: u32;
    var row: array<u32, 2>;
    var cursor: u32;
    var local_11: u32;
    var readonly_: array<u32, 2>;
    var local_12: u32;
    var local_13: u32;
    var value: array<u32, 2>;
    var local_14: u32;
    var local_15: i32;
    var local_16: array<u32, 2>;
    var local_17: u32;
    var local_18: array<u32, 2>;
    var local_19: array<u32, 2>;
    var local_20: array<u32, 2>;
    var local_21: u32;
    var local_22: array<u32, 2>;
    var local_23: array<u32, 2>;
    var local_24: array<u32, 2>;
    var local_25: u32;
    var local_26: array<u32, 2>;
    var local_27: array<u32, 2>;
    var local_28: array<u32, 2>;
    var local_29: u32;
    var local_30: array<u32, 2>;
    var local_31: array<u32, 2>;
    var local_32: array<u32, 2>;
    var local_33: i32;
    var local_34: array<u32, 2>;
    var local_35: u32;
    var local_36: array<u32, 2>;
    var local_37: i32;
    var local_38: array<u32, 2>;
    var local_39: u32;
    var local_40: array<u32, 2>;
    var local_41: array<u32, 2>;
    var local_42: u32;
    var local_43: array<u32, 2>;
    var local_44: i32;
    var local_45: array<u32, 2>;
    var local_46: u32;
    var local_47: array<u32, 2>;
    var local_48: u32;
    var local_49: u32;
    var local_50: array<u32, 2>;
    var local_51: array<u32, 2>;
    var local_52: i32;
    var local_53: array<u32, 2>;
    var local_54: u32;
    var local_55: array<u32, 2>;
    var local_56: i32;
    var local_57: array<u32, 2>;
    var local_58: u32;
    var local_59: array<u32, 2>;
    var local_60: u32;
    var local_61: array<u32, 2>;
    var local_62: u32;
    var local_63: array<u32, 2>;
    var local_64: u32;
    var local_65: array<u32, 2>;
    var local_66: u32;
    var local_67: array<u32, 2>;
    var local_68: u32;
    var local_69: array<u32, 2>;
    var local_70: u32;
    var local_71: array<u32, 2>;
    var local_72: array<u32, 2>;
    var local_73: array<u32, 2>;
    var local_74: u32;
    var local_75: array<u32, 2>;
    var local_76: i32;
    var local_77: array<u32, 2>;
    var local_78: u32;
    var local_79: array<u32, 2>;
    var local_80: i32;
    var local_81: array<u32, 2>;
    var local_82: u32;
    var local_83: array<u32, 2>;
    var local_84: array<u32, 2>;
    var local_85: i32;
    var local_86: array<u32, 2>;
    var local_87: u32;
    var local_88: array<u32, 2>;
    var local_89: u32;
    var local_90: array<u32, 2>;
    var local_91: i32;
    var local_92: array<u32, 2>;
    var local_93: u32;
    var local_94: array<u32, 2>;
    var local_95: i32;
    var local_96: array<u32, 2>;
    var local_97: u32;
    var local_98: array<u32, 2>;
    var local_99: array<u32, 2>;
    var local_100: array<u32, 2>;
    var local_101: u32;
    var local_102: array<u32, 2>;
    var local_103: array<u32, 2>;
    var local_104: i32;
    var local_105: array<u32, 2>;
    var local_106: u32;
    var local_107: array<u32, 2>;
    var local_108: i32;
    var local_109: array<u32, 2>;
    var local_110: u32;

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
    local_16 = _e24;
    let _e29 = local_16[1];
    local_16[1] = (_e29 + lane);
    let _e33 = local_16[0];
    local_17 = u32(_e33);
    let _e37 = local_16[1];
    let _e42 = input_1[u32(_e37)][u32(0i)];
    let seed = u32(_e42);
    let base = (4u + (lane * 28u));
    a[0] = i32(seed);
    a[1] = i32((seed + 1u));
    a[2] = i32((seed + 2u));
    b[0] = i32((seed + 10u));
    b[1] = i32((seed + 11u));
    b[2] = i32((seed + 12u));
    p = array<u32, 2>();
    p[0] = 4u;
    p[1] = 0u;
    q = array<u32, 2>();
    q[0] = 5u;
    q[1] = 0u;
    local_18 = array<u32, 2>();
    local_18[0] = 1u;
    let _e88 = local_18;
    p = _e88;
    let _e90 = p;
    local_19 = _e90;
    let _e93 = local_19[0];
    let _e98 = output;
    local_20 = _e98;
    let _e101 = local_20[1];
    local_20[1] = (_e101 + base);
    let _e105 = local_20[0];
    local_21 = u32(_e105);
    let _e109 = local_20[1];
    output_1[u32(_e109)] = u32((_e93 == 1u));
    local_22 = array<u32, 2>();
    local_22[0] = 1u;
    let _e117 = local_22;
    p = _e117;
    let _e118 = p;
    local_23 = _e118;
    let _e121 = local_23[0];
    let _e125 = output;
    local_24 = _e125;
    let _e131 = local_24[1];
    local_24[1] = (_e131 + u32((base + 1u)));
    let _e135 = local_24[0];
    local_25 = u32(_e135);
    let _e139 = local_24[1];
    output_1[u32(_e139)] = u32((_e121 == 1u));
    local_26 = array<u32, 2>();
    local_26[0] = 1u;
    let _e146 = local_26;
    p = _e146;
    let _e147 = p;
    local_27 = _e147;
    let _e150 = local_27[0];
    let _e154 = output;
    local_28 = _e154;
    let _e160 = local_28[1];
    local_28[1] = (_e160 + u32((base + 2u)));
    let _e164 = local_28[0];
    local_29 = u32(_e164);
    let _e168 = local_28[1];
    output_1[u32(_e168)] = u32((_e150 == 1u));
    local_30 = array<u32, 2>();
    local_30[0] = 4u;
    local_30[1] = 0u;
    let _e177 = local_30;
    p = _e177;
    saved = array<u32, 2>();
    saved[0] = 1u;
    let _e182 = p;
    saved = _e182;
    local_31 = array<u32, 2>();
    local_31[0] = 5u;
    local_31[1] = 0u;
    let _e190 = local_31;
    p = _e190;
    let _e191 = saved;
    local = u32(1i);
    local_32 = _e191;
    let _e196 = local;
    let _e198 = local_32[1];
    local_32[1] = (_e198 + _e196);
    let _e202 = local_32[0];
    let _e205 = local_32[1];
    let _e206 = u32(_e205);
    local_33 = i32();
    switch u32(_e202) {
        case 5u: {
            let _e210 = b[_e206];
            local_33 = _e210;
        }
        case 4u: {
            let _e212 = a[_e206];
            local_33 = _e212;
        }
        default: {
        }
    }
    let _e213 = local_33;
    let _e215 = output;
    local_34 = _e215;
    let _e221 = local_34[1];
    local_34[1] = (_e221 + u32((base + 3u)));
    let _e225 = local_34[0];
    local_35 = u32(_e225);
    let _e229 = local_34[1];
    output_1[u32(_e229)] = u32(_e213);
    let _e232 = p;
    local_1 = u32(1i);
    local_36 = _e232;
    let _e237 = local_1;
    let _e239 = local_36[1];
    local_36[1] = (_e239 + _e237);
    let _e243 = local_36[0];
    let _e246 = local_36[1];
    let _e247 = u32(_e246);
    local_37 = i32();
    switch u32(_e243) {
        case 5u: {
            let _e251 = b[_e247];
            local_37 = _e251;
        }
        case 4u: {
            let _e253 = a[_e247];
            local_37 = _e253;
        }
        default: {
        }
    }
    let _e254 = local_37;
    let _e256 = output;
    local_38 = _e256;
    let _e262 = local_38[1];
    local_38[1] = (_e262 + u32((base + 4u)));
    let _e266 = local_38[0];
    local_39 = u32(_e266);
    let _e270 = local_38[1];
    output_1[u32(_e270)] = u32(_e254);
    order = 0u;
    let _e275 = order;
    order = ((_e275 * 10u) + 2u);
    local_2 = u32(1i);
    let _e283 = order;
    order = ((_e283 * 10u) + 1u);
    local_40 = array<u32, 2>();
    local_40[0] = 4u;
    local_40[1] = 0u;
    let _e294 = local_2;
    let _e296 = local_40[1];
    local_40[1] = (_e296 + _e294);
    let _e299 = local_40;
    p = _e299;
    let _e300 = order;
    let _e301 = output;
    local_41 = _e301;
    let _e307 = local_41[1];
    local_41[1] = (_e307 + u32((base + 5u)));
    let _e311 = local_41[0];
    local_42 = u32(_e311);
    let _e315 = local_41[1];
    output_1[u32(_e315)] = _e300;
    let _e318 = p;
    local_43 = _e318;
    let _e321 = local_43[0];
    let _e324 = local_43[1];
    let _e325 = u32(_e324);
    local_44 = i32();
    switch u32(_e321) {
        case 5u: {
            let _e329 = b[_e325];
            local_44 = _e329;
        }
        case 4u: {
            let _e331 = a[_e325];
            local_44 = _e331;
        }
        default: {
        }
    }
    let _e332 = local_44;
    let _e334 = output;
    local_45 = _e334;
    let _e340 = local_45[1];
    local_45[1] = (_e340 + u32((base + 6u)));
    let _e344 = local_45[0];
    local_46 = u32(_e344);
    let _e348 = local_45[1];
    output_1[u32(_e348)] = u32(_e332);
    let flag = ((lane & 1u) != 0u);
    local_5 = u32(2i);
    if flag {
        local_4 = 5u;
        local_3 = 1u;
    } else {
        local_4 = 7u;
        local_3 = 0u;
    }
    let _e367 = local_4;
    switch _e367 {
        case 5u: {
            local_12 = 6u;
        }
        default: {
            local_12 = 19u;
        }
    }
    local_47 = array<u32, 2>();
    local_47[0] = 4u;
    local_47[1] = 0u;
    let _e378 = local_5;
    let _e380 = local_47[1];
    local_47[1] = (_e380 + _e378);
    let _e384 = local_12;
    switch _e384 {
        case 6u: {
            local_48 = 6u;
        }
        default: {
            local_48 = 22u;
        }
    }
    let _e390 = local_48;
    switch _e390 {
        case 6u: {
            let _e391 = local_47;
            p = _e391;
        }
        default: {
            let _e392 = local_47;
            q = _e392;
        }
    }
    if flag {
        local_7 = 5u;
        local_6 = 1u;
    } else {
        local_7 = 7u;
        local_6 = 0u;
    }
    let _e403 = local_7;
    switch _e403 {
        case 5u: {
            local_13 = 6u;
        }
        default: {
            local_13 = 19u;
        }
    }
    let _e409 = local_13;
    switch _e409 {
        case 6u: {
            local_49 = 6u;
        }
        default: {
            local_49 = 22u;
        }
    }
    let _e415 = local_49;
    switch _e415 {
        case 6u: {
            let _e416 = p;
            local_8 = _e416;
        }
        default: {
            let _e419 = q;
            local_8 = _e419;
        }
    }
    let _e422 = local_8;
    chosen = _e422;
    let _e426 = i32((70u + lane));
    let _e428 = chosen;
    local_50 = _e428;
    let _e431 = local_50[0];
    let _e434 = local_50[1];
    let _e435 = u32(_e434);
    switch u32(_e431) {
        case 5u: {
            b[_e435] = _e426;
        }
        case 4u: {
            a[_e435] = _e426;
        }
        default: {
        }
    }
    let _e438 = p;
    local_51 = _e438;
    let _e441 = local_51[0];
    let _e444 = local_51[1];
    let _e445 = u32(_e444);
    local_52 = i32();
    switch u32(_e441) {
        case 5u: {
            let _e449 = b[_e445];
            local_52 = _e449;
        }
        case 4u: {
            let _e451 = a[_e445];
            local_52 = _e451;
        }
        default: {
        }
    }
    let _e452 = local_52;
    let _e454 = output;
    local_53 = _e454;
    let _e460 = local_53[1];
    local_53[1] = (_e460 + u32((base + 7u)));
    let _e464 = local_53[0];
    local_54 = u32(_e464);
    let _e468 = local_53[1];
    output_1[u32(_e468)] = u32(_e452);
    let _e472 = q;
    local_55 = _e472;
    let _e475 = local_55[0];
    let _e478 = local_55[1];
    let _e479 = u32(_e478);
    switch u32(_e475) {
        case 5u: {
            let _e481 = b[_e479];
            local_56 = _e481;
        }
        default: {
            let _e484 = a[_e479];
            local_56 = _e484;
        }
    }
    let _e487 = local_56;
    let _e489 = output;
    local_57 = _e489;
    let _e495 = local_57[1];
    local_57[1] = (_e495 + u32((base + 8u)));
    let _e499 = local_57[0];
    local_58 = u32(_e499);
    let _e503 = local_57[1];
    output_1[u32(_e503)] = u32(_e487);
    let _e508 = a[0i];
    let _e510 = output;
    local_59 = _e510;
    let _e516 = local_59[1];
    local_59[1] = (_e516 + u32((base + 9u)));
    let _e520 = local_59[0];
    local_60 = u32(_e520);
    let _e524 = local_59[1];
    output_1[u32(_e524)] = u32(_e508);
    let _e529 = a[1i];
    let _e531 = output;
    local_61 = _e531;
    let _e537 = local_61[1];
    local_61[1] = (_e537 + u32((base + 10u)));
    let _e541 = local_61[0];
    local_62 = u32(_e541);
    let _e545 = local_61[1];
    output_1[u32(_e545)] = u32(_e529);
    let _e550 = a[2i];
    let _e552 = output;
    local_63 = _e552;
    let _e558 = local_63[1];
    local_63[1] = (_e558 + u32((base + 11u)));
    let _e562 = local_63[0];
    local_64 = u32(_e562);
    let _e566 = local_63[1];
    output_1[u32(_e566)] = u32(_e550);
    let _e571 = b[0i];
    let _e573 = output;
    local_65 = _e573;
    let _e579 = local_65[1];
    local_65[1] = (_e579 + u32((base + 12u)));
    let _e583 = local_65[0];
    local_66 = u32(_e583);
    let _e587 = local_65[1];
    output_1[u32(_e587)] = u32(_e571);
    let _e592 = b[1i];
    let _e594 = output;
    local_67 = _e594;
    let _e600 = local_67[1];
    local_67[1] = (_e600 + u32((base + 13u)));
    let _e604 = local_67[0];
    local_68 = u32(_e604);
    let _e608 = local_67[1];
    output_1[u32(_e608)] = u32(_e592);
    let _e613 = b[2i];
    let _e615 = output;
    local_69 = _e615;
    let _e621 = local_69[1];
    local_69[1] = (_e621 + u32((base + 14u)));
    let _e625 = local_69[0];
    local_70 = u32(_e625);
    let _e629 = local_69[1];
    output_1[u32(_e629)] = u32(_e613);
    let _e634 = i32((90u + lane));
    local_9 = u32(1i);
    local_71 = array<u32, 2>();
    local_71[0] = 5u;
    local_71[1] = 0u;
    let _e644 = local_9;
    let _e646 = local_71[1];
    local_71[1] = (_e646 + _e644);
    let _e649 = local_71;
    p = _e649;
    let _e650 = p;
    local_72 = _e650;
    let _e653 = local_72[0];
    let _e656 = local_72[1];
    let _e657 = u32(_e656);
    switch u32(_e653) {
        case 5u: {
            b[_e657] = _e634;
        }
        case 4u: {
            a[_e657] = _e634;
        }
        default: {
        }
    }
    let _e662 = b[1i];
    let _e664 = output;
    local_73 = _e664;
    let _e670 = local_73[1];
    local_73[1] = (_e670 + u32((base + 15u)));
    let _e674 = local_73[0];
    local_74 = u32(_e674);
    let _e678 = local_73[1];
    output_1[u32(_e678)] = u32(_e662);
    let _e681 = p;
    local_75 = _e681;
    let _e684 = local_75[0];
    let _e687 = local_75[1];
    let _e688 = u32(_e687);
    local_76 = i32();
    switch u32(_e684) {
        case 5u: {
            let _e692 = b[_e688];
            local_76 = _e692;
        }
        case 4u: {
            let _e694 = a[_e688];
            local_76 = _e694;
        }
        default: {
        }
    }
    let _e695 = local_76;
    let _e697 = output;
    local_77 = _e697;
    let _e703 = local_77[1];
    local_77[1] = (_e703 + u32((base + 16u)));
    let _e707 = local_77[0];
    local_78 = u32(_e707);
    let _e711 = local_77[1];
    output_1[u32(_e711)] = u32(_e695);
    let _e714 = saved;
    local_10 = u32(1i);
    local_79 = _e714;
    let _e719 = local_10;
    let _e721 = local_79[1];
    local_79[1] = (_e721 + _e719);
    let _e725 = local_79[0];
    let _e728 = local_79[1];
    let _e729 = u32(_e728);
    local_80 = i32();
    switch u32(_e725) {
        case 5u: {
            let _e733 = b[_e729];
            local_80 = _e733;
        }
        case 4u: {
            let _e735 = a[_e729];
            local_80 = _e735;
        }
        default: {
        }
    }
    let _e736 = local_80;
    let _e738 = output;
    local_81 = _e738;
    let _e744 = local_81[1];
    local_81[1] = (_e744 + u32((base + 17u)));
    let _e748 = local_81[0];
    local_82 = u32(_e748);
    let _e752 = local_81[1];
    output_1[u32(_e752)] = u32(_e736);
    row = array<u32, 2>();
    row[0] = 1u;
    cursor = lane;
    let _e760 = input;
    let _e761 = cursor;
    cursor = (_e761 + u32(1i));
    let _e767 = local_83[1];
    local_83[1] = (_e767 + _e761);
    row = _e760;
    let _e771 = row;
    local_11 = u32(0i);
    local_84 = _e771;
    let _e778 = local_11;
    let _e780 = local_84[1];
    local_84[1] = (_e780 + _e778);
    let _e784 = local_84[0];
    let _e787 = local_84[1];
    local_85 = i32();
    switch u32(_e784) {
        case 2u: {
            let _e793 = input_1[u32(_e787)][u32(2i)];
            local_85 = _e793;
        }
        default: {
        }
    }
    let _e794 = local_85;
    let _e796 = output;
    local_86 = _e796;
    let _e802 = local_86[1];
    local_86[1] = (_e802 + u32((base + 18u)));
    let _e806 = local_86[0];
    local_87 = u32(_e806);
    let _e810 = local_86[1];
    output_1[u32(_e810)] = u32(_e794);
    let _e813 = cursor;
    let _e814 = output;
    local_88 = _e814;
    let _e820 = local_88[1];
    local_88[1] = (_e820 + u32((base + 19u)));
    let _e824 = local_88[0];
    local_89 = u32(_e824);
    let _e828 = local_88[1];
    output_1[u32(_e828)] = _e813;
    readonly_ = array<u32, 2>();
    readonly_[0] = 1u;
    let _e835 = saved;
    readonly_ = _e835;
    let _e837 = readonly_;
    local_90 = _e837;
    let _e840 = local_90[0];
    let _e843 = local_90[1];
    let _e844 = u32(_e843);
    local_91 = i32();
    switch u32(_e840) {
        case 5u: {
            let _e848 = b[_e844];
            local_91 = _e848;
        }
        case 4u: {
            let _e850 = a[_e844];
            local_91 = _e850;
        }
        default: {
        }
    }
    let _e851 = local_91;
    let _e853 = output;
    local_92 = _e853;
    let _e859 = local_92[1];
    local_92[1] = (_e859 + u32((base + 20u)));
    let _e863 = local_92[0];
    local_93 = u32(_e863);
    let _e867 = local_92[1];
    output_1[u32(_e867)] = u32(_e851);
    let _e870 = chosen;
    local_94 = _e870;
    let _e873 = local_94[0];
    let _e876 = local_94[1];
    let _e877 = u32(_e876);
    local_95 = i32();
    switch u32(_e873) {
        case 5u: {
            let _e881 = b[_e877];
            local_95 = _e881;
        }
        case 4u: {
            let _e883 = a[_e877];
            local_95 = _e883;
        }
        default: {
        }
    }
    let _e884 = local_95;
    let _e886 = output;
    local_96 = _e886;
    let _e892 = local_96[1];
    local_96[1] = (_e892 + u32((base + 21u)));
    let _e896 = local_96[0];
    local_97 = u32(_e896);
    let _e900 = local_96[1];
    output_1[u32(_e900)] = u32(_e884);
    local_98 = array<u32, 2>();
    local_98[0] = 1u;
    let _e907 = local_98;
    p = _e907;
    let _e908 = p;
    local_99 = _e908;
    let _e911 = local_99[0];
    let _e915 = output;
    local_100 = _e915;
    let _e921 = local_100[1];
    local_100[1] = (_e921 + u32((base + 22u)));
    let _e925 = local_100[0];
    local_101 = u32(_e925);
    let _e929 = local_100[1];
    output_1[u32(_e929)] = u32((_e911 == 1u));
    let _e932 = saved;
    local_14 = u32();
    local_15 = i32();
    value = _e932;
    let _e939 = value;
    local_14 = u32(1i);
    let _e944 = local_14;
    let _e946 = local_102[1];
    local_102[1] = (_e946 + _e944);
    value = _e939;
    let _e949 = value;
    local_103 = _e949;
    let _e952 = local_103[0];
    let _e955 = local_103[1];
    let _e956 = u32(_e955);
    local_104 = i32();
    switch u32(_e952) {
        case 5u: {
            let _e960 = b[_e956];
            local_104 = _e960;
        }
        case 4u: {
            let _e962 = a[_e956];
            local_104 = _e962;
        }
        default: {
        }
    }
    let _e963 = local_104;
    local_15 = _e963;
    let _e965 = local_15;
    let _e967 = output;
    local_105 = _e967;
    let _e973 = local_105[1];
    local_105[1] = (_e973 + u32((base + 23u)));
    let _e977 = local_105[0];
    local_106 = u32(_e977);
    let _e981 = local_105[1];
    output_1[u32(_e981)] = u32(_e965);
    let _e984 = saved;
    local_107 = _e984;
    let _e987 = local_107[0];
    let _e990 = local_107[1];
    let _e991 = u32(_e990);
    local_108 = i32();
    switch u32(_e987) {
        case 5u: {
            let _e995 = b[_e991];
            local_108 = _e995;
        }
        case 4u: {
            let _e997 = a[_e991];
            local_108 = _e997;
        }
        default: {
        }
    }
    let _e998 = local_108;
    let _e1000 = output;
    local_109 = _e1000;
    let _e1006 = local_109[1];
    local_109[1] = (_e1006 + u32((base + 24u)));
    let _e1010 = local_109[0];
    local_110 = u32(_e1010);
    let _e1014 = local_109[1];
    output_1[u32(_e1014)] = u32(_e998);
}
