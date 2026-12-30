@group(0) @binding(0)
var<storage, read_write> out_1: array<i32>;

@compute @workgroup_size(1, 1, 1)
fn pointer_assignments() {
    var out: array<u32, 2>;
    var first: array<i32, 4>;
    var second: array<i32, 4>;
    var local: u32;
    var pointer: array<u32, 2>;
    var copy: array<u32, 2>;
    var local_1: u32;
    var local_2: u32;
    var local_3: u32;
    var local_4: u32;
    var local_5: u32;
    var local_6: u32;
    var local_7: u32;
    var selected: array<u32, 2>;
    var local_8: u32;
    var local_9: u32;
    var local_10: u32;
    var local_11: u32;
    var local_12: u32;
    var local_13: u32;
    var iteration: i32;
    var local_14: u32;
    var local_15: u32;
    var local_16: u32;
    var local_17: u32;
    var local_18: u32;
    var local_19: u32;
    var local_20: u32;
    var end: array<u32, 2>;
    var local_21: u32;
    var local_22: u32;
    var local_23: array<u32, 2>;
    var local_24: u32;
    var local_25: u32;
    var local_26: array<u32, 2>;
    var local_27: u32;
    var local_28: array<u32, 2>;
    var local_29: array<u32, 2>;
    var local_30: i32;
    var local_31: array<u32, 2>;
    var local_32: u32;
    var local_33: array<u32, 2>;
    var local_34: i32;
    var local_35: array<u32, 2>;
    var local_36: u32;
    var local_37: array<u32, 2>;
    var local_38: i32;
    var local_39: array<u32, 2>;
    var local_40: u32;
    var local_41: array<u32, 2>;
    var local_42: array<u32, 2>;
    var local_43: array<u32, 2>;
    var local_44: i32;
    var local_45: array<u32, 2>;
    var local_46: u32;
    var local_47: array<u32, 2>;
    var local_48: array<u32, 2>;
    var local_49: i32;
    var local_50: array<u32, 2>;
    var local_51: i32;
    var local_52: array<u32, 2>;
    var local_53: u32;
    var local_54: array<u32, 2>;
    var local_55: i32;
    var local_56: array<u32, 2>;
    var local_57: u32;
    var local_58: array<u32, 2>;
    var local_59: i32;
    var local_60: array<u32, 2>;
    var local_61: u32;
    var local_62: array<u32, 2>;
    var local_63: u32;
    var local_64: array<u32, 2>;
    var local_65: u32;
    var local_66: array<u32, 2>;
    var local_67: array<u32, 2>;
    var local_68: i32;
    var local_69: array<u32, 2>;
    var local_70: u32;
    var local_71: array<u32, 2>;
    var local_72: array<u32, 2>;
    var local_73: array<u32, 2>;
    var local_74: i32;
    var local_75: array<u32, 2>;
    var local_76: u32;
    var local_77: array<u32, 2>;
    var local_78: array<u32, 2>;
    var local_79: i32;
    var local_80: array<u32, 2>;
    var local_81: u32;
    var local_82: array<u32, 2>;
    var local_83: i32;
    var local_84: array<u32, 2>;
    var local_85: u32;
    var local_86: array<u32, 2>;
    var local_87: i32;
    var local_88: array<u32, 2>;
    var local_89: u32;
    var local_90: array<u32, 2>;
    var local_91: array<u32, 2>;
    var local_92: i32;
    var local_93: array<u32, 2>;
    var local_94: u32;
    var local_95: array<u32, 2>;
    var local_96: i32;
    var local_97: array<u32, 2>;
    var local_98: u32;

    out = array<u32, 2>();
    out[0] = 2u;
    out[1] = 0u;
    first[0] = 2i;
    first[1] = 3i;
    first[2] = 5i;
    first[3] = 7i;
    second[0] = 11i;
    second[1] = 13i;
    second[2] = 17i;
    second[3] = 19i;
    let _e25 = out;
    local = u32(30i);
    local_26 = _e25;
    let _e30 = local;
    let _e32 = local_26[1];
    local_26[1] = (_e32 + _e30);
    let _e36 = local_26[0];
    local_27 = u32(_e36);
    let _e40 = local_26[1];
    let _e44 = out_1[u32(_e40)];
    let choose = (_e44 != 0i);
    pointer = array<u32, 2>();
    pointer[0] = 3u;
    pointer[1] = 0u;
    let _e54 = pointer;
    copy = _e54;
    let _e56 = pointer;
    local_1 = u32(1i);
    local_28 = array<u32, 2>();
    local_28[0] = 4u;
    local_28[1] = 0u;
    let _e66 = local_1;
    let _e68 = local_28[1];
    local_28[1] = (_e68 + _e66);
    let _e71 = local_28;
    pointer = _e71;
    let _e72 = pointer;
    local_29 = _e72;
    let _e75 = local_29[0];
    let _e78 = local_29[1];
    let _e79 = u32(_e78);
    switch u32(_e75) {
        case 3u: {
            let _e81 = first[_e79];
            local_30 = _e81;
        }
        default: {
            let _e84 = second[_e79];
            local_30 = _e84;
        }
    }
    let _e87 = local_30;
    let _e88 = out;
    local_2 = u32(0i);
    local_31 = _e88;
    let _e93 = local_2;
    let _e95 = local_31[1];
    local_31[1] = (_e95 + _e93);
    let _e99 = local_31[0];
    local_32 = u32(_e99);
    let _e103 = local_31[1];
    out_1[u32(_e103)] = _e87;
    let _e107 = copy;
    local_33 = _e107;
    let _e110 = local_33[0];
    let _e113 = local_33[1];
    let _e114 = u32(_e113);
    switch u32(_e110) {
        case 3u: {
            let _e116 = first[_e114];
            local_34 = _e116;
        }
        default: {
            let _e119 = second[_e114];
            local_34 = _e119;
        }
    }
    let _e122 = local_34;
    let _e123 = out;
    local_3 = u32(1i);
    local_35 = _e123;
    let _e128 = local_3;
    let _e130 = local_35[1];
    local_35[1] = (_e130 + _e128);
    let _e134 = local_35[0];
    local_36 = u32(_e134);
    let _e138 = local_35[1];
    out_1[u32(_e138)] = _e122;
    local_37 = _e56;
    let _e143 = local_37[0];
    let _e146 = local_37[1];
    let _e147 = u32(_e146);
    switch u32(_e143) {
        case 3u: {
            let _e149 = first[_e147];
            local_38 = _e149;
        }
        default: {
            let _e152 = second[_e147];
            local_38 = _e152;
        }
    }
    let _e155 = local_38;
    let _e156 = out;
    local_4 = u32(2i);
    local_39 = _e156;
    let _e161 = local_4;
    let _e163 = local_39[1];
    local_39[1] = (_e163 + _e161);
    let _e167 = local_39[0];
    local_40 = u32(_e167);
    let _e171 = local_39[1];
    out_1[u32(_e171)] = _e155;
    if choose {
        local_5 = u32(2i);
        local_41 = array<u32, 2>();
        local_41[0] = 3u;
        local_41[1] = 0u;
        let _e183 = local_5;
        let _e185 = local_41[1];
        local_41[1] = (_e185 + _e183);
        let _e188 = local_41;
        pointer = _e188;
    } else {
        local_6 = u32(2i);
        local_42 = array<u32, 2>();
        local_42[0] = 4u;
        local_42[1] = 0u;
        let _e198 = local_6;
        let _e200 = local_42[1];
        local_42[1] = (_e200 + _e198);
        let _e203 = local_42;
        pointer = _e203;
    }
    let _e204 = pointer;
    local_43 = _e204;
    let _e207 = local_43[0];
    let _e210 = local_43[1];
    let _e211 = u32(_e210);
    switch u32(_e207) {
        case 3u: {
            let _e213 = first[_e211];
            local_44 = _e213;
        }
        default: {
            let _e216 = second[_e211];
            local_44 = _e216;
        }
    }
    let _e219 = local_44;
    let _e220 = out;
    local_7 = u32(3i);
    local_45 = _e220;
    let _e225 = local_7;
    let _e227 = local_45[1];
    local_45[1] = (_e227 + _e225);
    let _e231 = local_45[0];
    local_46 = u32(_e231);
    let _e235 = local_45[1];
    out_1[u32(_e235)] = _e219;
    let _e238 = pointer;
    selected = _e238;
    local_8 = u32(1i);
    local_47 = array<u32, 2>();
    local_47[0] = 3u;
    local_47[1] = 0u;
    let _e249 = local_8;
    let _e251 = local_47[1];
    local_47[1] = (_e251 + _e249);
    let _e254 = local_47;
    pointer = _e254;
    let _e256 = selected;
    local_48 = _e256;
    let _e259 = local_48[0];
    let _e260 = u32(_e259);
    let _e262 = local_48[1];
    let _e263 = u32(_e262);
    switch _e260 {
        case 3u: {
            let _e265 = first[_e263];
            local_49 = _e265;
        }
        default: {
            let _e268 = second[_e263];
            local_49 = _e268;
        }
    }
    let _e271 = local_49;
    let _e273 = (_e271 + 20i);
    switch _e260 {
        case 3u: {
            first[_e263] = _e273;
        }
        default: {
            second[_e263] = _e273;
        }
    }
    let _e276 = pointer;
    local_50 = _e276;
    let _e279 = local_50[0];
    let _e282 = local_50[1];
    let _e283 = u32(_e282);
    switch u32(_e279) {
        case 3u: {
            let _e285 = first[_e283];
            local_51 = _e285;
        }
        default: {
            let _e288 = second[_e283];
            local_51 = _e288;
        }
    }
    let _e291 = local_51;
    let _e292 = out;
    local_9 = u32(4i);
    local_52 = _e292;
    let _e297 = local_9;
    let _e299 = local_52[1];
    local_52[1] = (_e299 + _e297);
    let _e303 = local_52[0];
    local_53 = u32(_e303);
    let _e307 = local_52[1];
    out_1[u32(_e307)] = _e291;
    let _e310 = selected;
    local_54 = _e310;
    let _e313 = local_54[0];
    let _e316 = local_54[1];
    let _e317 = u32(_e316);
    switch u32(_e313) {
        case 3u: {
            let _e319 = first[_e317];
            local_55 = _e319;
        }
        default: {
            let _e322 = second[_e317];
            local_55 = _e322;
        }
    }
    let _e325 = local_55;
    let _e326 = out;
    local_10 = u32(5i);
    local_56 = _e326;
    let _e331 = local_10;
    let _e333 = local_56[1];
    local_56[1] = (_e333 + _e331);
    let _e337 = local_56[0];
    local_57 = u32(_e337);
    let _e341 = local_56[1];
    out_1[u32(_e341)] = _e325;
    let _e344 = copy;
    local_58 = _e344;
    let _e347 = local_58[0];
    let _e350 = local_58[1];
    let _e351 = u32(_e350);
    switch u32(_e347) {
        case 3u: {
            let _e353 = first[_e351];
            local_59 = _e353;
        }
        default: {
            let _e356 = second[_e351];
            local_59 = _e356;
        }
    }
    let _e359 = local_59;
    let _e360 = out;
    local_11 = u32(6i);
    local_60 = _e360;
    let _e365 = local_11;
    let _e367 = local_60[1];
    local_60[1] = (_e367 + _e365);
    let _e371 = local_60[0];
    local_61 = u32(_e371);
    let _e375 = local_60[1];
    out_1[u32(_e375)] = _e359;
    let _e380 = first[2i];
    let _e381 = out;
    local_12 = u32(7i);
    local_62 = _e381;
    let _e386 = local_12;
    let _e388 = local_62[1];
    local_62[1] = (_e388 + _e386);
    let _e392 = local_62[0];
    local_63 = u32(_e392);
    let _e396 = local_62[1];
    out_1[u32(_e396)] = _e380;
    let _e401 = second[2i];
    let _e402 = out;
    local_13 = u32(8i);
    local_64 = _e402;
    let _e407 = local_13;
    let _e409 = local_64[1];
    local_64[1] = (_e409 + _e407);
    let _e413 = local_64[0];
    local_65 = u32(_e413);
    let _e417 = local_64[1];
    out_1[u32(_e417)] = _e401;
    local_66 = array<u32, 2>();
    local_66[0] = 3u;
    local_66[1] = 0u;
    let _e426 = local_66;
    pointer = _e426;
    {
        iteration = 0i;
        loop {
            let _e429 = iteration;
            if (_e429 < 3i) {
            } else {
                break;
            }
            let _e432 = pointer;
            local_67 = _e432;
            let _e435 = local_67[0];
            let _e438 = local_67[1];
            let _e439 = u32(_e438);
            switch u32(_e435) {
                case 3u: {
                    let _e441 = first[_e439];
                    local_68 = _e441;
                }
                default: {
                    let _e444 = second[_e439];
                    local_68 = _e444;
                }
            }
            let _e447 = local_68;
            let _e448 = out;
            let _e449 = iteration;
            local_69 = _e448;
            let _e455 = local_69[1];
            local_69[1] = (_e455 + u32((9i + _e449)));
            let _e459 = local_69[0];
            local_70 = u32(_e459);
            let _e463 = local_69[1];
            out_1[u32(_e463)] = _e447;
            let _e466 = iteration;
            if (_e466 == 0i) {
                local_14 = u32(1i);
                local_71 = array<u32, 2>();
                local_71[0] = 4u;
                local_71[1] = 0u;
                let _e478 = local_14;
                let _e480 = local_71[1];
                local_71[1] = (_e480 + _e478);
                let _e483 = local_71;
                pointer = _e483;
            } else {
                local_15 = u32(3i);
                local_72 = array<u32, 2>();
                local_72[0] = 3u;
                local_72[1] = 0u;
                let _e493 = local_15;
                let _e495 = local_72[1];
                local_72[1] = (_e495 + _e493);
                let _e498 = local_72;
                pointer = _e498;
            }
            continuing {
                let _e499 = iteration;
                iteration = (_e499 + 1i);
            }
        }
    }
    let _e502 = pointer;
    local_73 = _e502;
    let _e505 = local_73[0];
    let _e508 = local_73[1];
    let _e509 = u32(_e508);
    switch u32(_e505) {
        case 3u: {
            let _e511 = first[_e509];
            local_74 = _e511;
        }
        default: {
            let _e514 = second[_e509];
            local_74 = _e514;
        }
    }
    let _e517 = local_74;
    let _e518 = out;
    local_16 = u32(12i);
    local_75 = _e518;
    let _e523 = local_16;
    let _e525 = local_75[1];
    local_75[1] = (_e525 + _e523);
    let _e529 = local_75[0];
    local_76 = u32(_e529);
    let _e533 = local_75[1];
    out_1[u32(_e533)] = _e517;
    let _e536 = copy;
    pointer = _e536;
    let _e537 = pointer;
    local_17 = u32(1i);
    let _e542 = local_17;
    let _e544 = local_77[1];
    local_77[1] = (_e544 + _e542);
    pointer = _e537;
    let _e547 = pointer;
    local_78 = _e547;
    let _e550 = local_78[0];
    let _e553 = local_78[1];
    let _e554 = u32(_e553);
    switch u32(_e550) {
        case 3u: {
            let _e556 = first[_e554];
            local_79 = _e556;
        }
        default: {
            let _e559 = second[_e554];
            local_79 = _e559;
        }
    }
    let _e562 = local_79;
    let _e563 = out;
    local_18 = u32(13i);
    local_80 = _e563;
    let _e568 = local_18;
    let _e570 = local_80[1];
    local_80[1] = (_e570 + _e568);
    let _e574 = local_80[0];
    local_81 = u32(_e574);
    let _e578 = local_80[1];
    out_1[u32(_e578)] = _e562;
    let _e581 = copy;
    pointer = _e581;
    let _e582 = pointer;
    copy = _e582;
    let _e583 = copy;
    local_82 = _e583;
    let _e586 = local_82[0];
    let _e589 = local_82[1];
    let _e590 = u32(_e589);
    switch u32(_e586) {
        case 3u: {
            let _e592 = first[_e590];
            local_83 = _e592;
        }
        default: {
            let _e595 = second[_e590];
            local_83 = _e595;
        }
    }
    let _e598 = local_83;
    let _e599 = out;
    local_19 = u32(14i);
    local_84 = _e599;
    let _e604 = local_19;
    let _e606 = local_84[1];
    local_84[1] = (_e606 + _e604);
    let _e610 = local_84[0];
    local_85 = u32(_e610);
    let _e614 = local_84[1];
    out_1[u32(_e614)] = _e598;
    local_20 = u32(4i);
    end = array<u32, 2>();
    end[0] = 3u;
    end[1] = 0u;
    let _e626 = local_20;
    let _e628 = end[1];
    end[1] = (_e628 + _e626);
    let _e632 = end;
    pointer = _e632;
    let _e633 = pointer;
    local_22 = u32(1i);
    local_86 = _e633;
    let _e638 = local_22;
    let _e640 = local_86[1];
    local_86[1] = (_e640 - _e638);
    let _e644 = local_86[0];
    let _e647 = local_86[1];
    let _e648 = u32(_e647);
    switch u32(_e644) {
        case 3u: {
            let _e650 = first[_e648];
            local_87 = _e650;
        }
        default: {
            let _e653 = second[_e648];
            local_87 = _e653;
        }
    }
    let _e656 = local_87;
    let _e657 = out;
    local_21 = u32(15i);
    local_88 = _e657;
    let _e662 = local_21;
    let _e664 = local_88[1];
    local_88[1] = (_e664 + _e662);
    let _e668 = local_88[0];
    local_89 = u32(_e668);
    let _e672 = local_88[1];
    out_1[u32(_e672)] = _e656;
    local_90 = array<u32, 2>();
    local_90[0] = 4u;
    local_90[1] = 0u;
    let _e681 = local_90;
    pointer = _e681;
    let _e682 = pointer;
    local_23 = _e682;
    let _e685 = pointer[1];
    pointer[1] = (_e685 + 1u);
    let _e689 = pointer;
    local_91 = _e689;
    let _e692 = local_91[0];
    let _e695 = local_91[1];
    let _e696 = u32(_e695);
    switch u32(_e692) {
        case 3u: {
            let _e698 = first[_e696];
            local_92 = _e698;
        }
        default: {
            let _e701 = second[_e696];
            local_92 = _e701;
        }
    }
    let _e704 = local_92;
    let _e705 = out;
    local_24 = u32(16i);
    local_93 = _e705;
    let _e710 = local_24;
    let _e712 = local_93[1];
    local_93[1] = (_e712 + _e710);
    let _e716 = local_93[0];
    local_94 = u32(_e716);
    let _e720 = local_93[1];
    out_1[u32(_e720)] = _e704;
    let _e723 = copy;
    local_95 = _e723;
    let _e726 = local_95[0];
    let _e729 = local_95[1];
    let _e730 = u32(_e729);
    switch u32(_e726) {
        case 3u: {
            let _e732 = first[_e730];
            local_96 = _e732;
        }
        default: {
            let _e735 = second[_e730];
            local_96 = _e735;
        }
    }
    let _e738 = local_96;
    let _e739 = out;
    local_25 = u32(17i);
    local_97 = _e739;
    let _e744 = local_25;
    let _e746 = local_97[1];
    local_97[1] = (_e746 + _e744);
    let _e750 = local_97[0];
    local_98 = u32(_e750);
    let _e754 = local_97[1];
    out_1[u32(_e754)] = _e738;
}
