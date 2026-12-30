struct type_6 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input_1: array<i32>;
@group(0) @binding(1)
var<storage, read_write> output_1: array<i32>;
@group(0) @binding(2)
var<uniform> count: type_6;

@compute @workgroup_size(4, 1, 1)
fn incomplete_array_pointers(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var input: array<u32, 3>;
    var output: array<u32, 3>;
    var small: array<i32, 3>;
    var large: array<i32, 5>;
    var view: array<u32, 3>;
    var snapshot: array<u32, 3>;
    var large_view: array<u32, 3>;
    var local: u32;
    var local_1: u32;
    var local_2: array<u32, 3>;
    var selected: array<u32, 3>;
    var nullable: array<u32, 3>;
    var optional: i32;
    var roundtrip: array<u32, 3>;
    var pairs: array<array<i32, 2>, 2>;
    var local_3: u32;
    var row: array<u32, 3>;
    var row_view: array<u32, 3>;
    var elements: array<u32, 3>;
    var phase: u32;
    var local_4: u32;
    var local_5: u32;
    var local_6: array<u32, 3>;
    var view_1: array<u32, 3>;
    var index: u32;
    var local_7: u32;
    var local_8: i32;
    var view_2: array<u32, 3>;
    var index_1: u32;
    var local_9: u32;
    var local_10: i32;
    var local_11: u32;
    var view_3: array<u32, 3>;
    var index_2: u32;
    var local_12: u32;
    var local_13: i32;
    var view_4: array<u32, 3>;
    var index_3: u32;
    var local_14: u32;
    var local_15: i32;
    var view_5: array<u32, 3>;
    var index_4: u32;
    var local_16: u32;
    var local_17: i32;
    var local_18: u32;
    var view_6: array<u32, 3>;
    var index_5: u32;
    var local_19: u32;
    var local_20: i32;
    var view_7: array<u32, 3>;
    var index_6: u32;
    var local_21: u32;
    var local_22: i32;
    var view_8: array<u32, 3>;
    var index_7: u32;
    var local_23: u32;
    var local_24: i32;
    var view_9: array<u32, 3>;
    var index_8: u32;
    var local_25: u32;
    var local_26: i32;
    var view_10: array<u32, 3>;
    var index_9: u32;
    var local_27: u32;
    var local_28: i32;
    var local_29: array<u32, 3>;
    var local_30: u32;
    var local_31: u32;
    var local_32: u32;
    var local_33: array<u32, 3>;
    var local_34: u32;
    var local_35: u32;
    var local_36: i32;
    var local_37: array<u32, 3>;
    var local_38: array<u32, 3>;
    var local_39: u32;
    var local_40: u32;
    var local_41: i32;
    var local_42: u32;
    var local_43: array<u32, 3>;
    var local_44: u32;
    var local_45: u32;
    var local_46: i32;
    var local_47: array<u32, 3>;
    var local_48: array<u32, 3>;
    var local_49: u32;
    var local_50: u32;
    var local_51: i32;
    var local_52: array<u32, 3>;
    var local_53: u32;
    var local_54: u32;
    var local_55: array<u32, 3>;
    var local_56: u32;
    var local_57: u32;
    var local_58: array<u32, 3>;
    var local_59: u32;
    var local_60: u32;
    var local_61: array<u32, 3>;
    var local_62: u32;
    var local_63: u32;
    var local_64: array<u32, 3>;
    var local_65: u32;
    var local_66: u32;
    var local_67: u32;
    var local_68: array<u32, 3>;
    var local_69: u32;
    var local_70: u32;
    var local_71: u32;
    var local_72: array<u32, 3>;
    var local_73: u32;
    var local_74: u32;
    var local_75: i32;
    var local_76: array<u32, 3>;
    var local_77: u32;
    var local_78: u32;
    var local_79: u32;
    var local_80: array<u32, 3>;
    var local_81: u32;
    var local_82: u32;
    var local_83: i32;
    var local_84: array<u32, 3>;
    var local_85: u32;
    var local_86: u32;
    var local_87: u32;
    var local_88: array<u32, 3>;
    var local_89: u32;
    var local_90: u32;
    var local_91: i32;
    var local_92: array<u32, 3>;
    var local_93: u32;
    var local_94: u32;
    var local_95: u32;
    var local_96: array<u32, 3>;
    var local_97: u32;
    var local_98: u32;
    var local_99: u32;
    var local_100: array<u32, 3>;
    var local_101: u32;
    var local_102: u32;
    var local_103: i32;
    var local_104: array<u32, 3>;
    var local_105: u32;
    var local_106: u32;
    var local_107: u32;
    var local_108: array<u32, 3>;
    var local_109: array<u32, 3>;
    var local_110: u32;
    var local_111: u32;
    var local_112: u32;
    var local_113: array<u32, 3>;
    var local_114: u32;
    var local_115: u32;
    var local_116: u32;
    var local_117: array<u32, 3>;
    var local_118: u32;
    var local_119: u32;
    var local_120: u32;
    var local_121: array<u32, 3>;
    var local_122: u32;
    var local_123: array<u32, 3>;
    var local_124: u32;
    var local_125: u32;
    var local_126: u32;
    var local_127: array<u32, 3>;
    var local_128: u32;
    var local_129: u32;
    var local_130: i32;
    var local_131: array<u32, 3>;
    var local_132: u32;
    var local_133: u32;
    var local_134: u32;

    input = array<u32, 3>();
    input[0] = 2u;
    input[1] = 0u;
    output = array<u32, 3>();
    output[0] = 3u;
    output[1] = 0u;
    let count_1 = count.value;
    let index_10 = ((blockIdx.x * 4u) + threadIdx.x);
    if (index_10 >= count_1) {
        return;
    }
    let _e24 = input;
    local_29 = _e24;
    let _e27 = local_29[0];
    local_30 = u32(_e27);
    let _e31 = local_29[1];
    local_31 = u32(_e31);
    let _e35 = local_29[2];
    local_32 = u32(_e35);
    let _e40 = input_1[index_10];
    let value = (_e40 & 255i);
    small[0] = value;
    small[1] = (value + 1i);
    small[2] = (value + 2i);
    large[0] = (value + 3i);
    large[1] = (value + 4i);
    large[2] = (value + 5i);
    large[3] = (value + 6i);
    large[4] = (value + 7i);
    view = array<u32, 3>();
    view[0] = 4u;
    view[1] = 0u;
    let _e74 = view;
    index = u32();
    local_7 = u32();
    local_8 = i32();
    view_1 = _e74;
    index = u32(1i);
    let _e86 = view_1;
    let _e87 = index;
    local_7 = _e87;
    local_33 = _e86;
    let _e91 = local_33[0];
    let _e94 = local_33[1];
    local_34 = u32(_e94);
    let _e98 = local_33[2];
    local_35 = u32(_e98);
    switch u32(_e91) {
        case 4u: {
            let _e101 = local_7;
            let _e103 = small[_e101];
            local_36 = _e103;
        }
        default: {
            let _e105 = local_7;
            let _e107 = large[_e105];
            local_36 = _e107;
        }
    }
    let _e110 = local_36;
    local_8 = _e110;
    let before = local_8;
    let _e113 = view;
    snapshot = _e113;
    local_37 = array<u32, 3>();
    local_37[0] = 5u;
    local_37[1] = 0u;
    let _e121 = local_37;
    view = _e121;
    let _e122 = view;
    large_view = _e122;
    let _e124 = view;
    index_1 = u32();
    local_9 = u32();
    local_10 = i32();
    view_2 = _e124;
    index_1 = u32(3i);
    let _e136 = view_2;
    let _e137 = index_1;
    local_9 = _e137;
    local_38 = _e136;
    let _e141 = local_38[0];
    let _e144 = local_38[1];
    local_39 = u32(_e144);
    let _e148 = local_38[2];
    local_40 = u32(_e148);
    switch u32(_e141) {
        case 4u: {
            let _e151 = local_9;
            let _e153 = small[_e151];
            local_41 = _e153;
        }
        default: {
            let _e155 = local_9;
            let _e157 = large[_e155];
            local_41 = _e157;
        }
    }
    let _e160 = local_41;
    local_10 = _e160;
    let after = local_10;
    if ((index_10 & 1u) == 0u) {
        local_1 = 6u;
        local = 1u;
    } else {
        local_1 = 5u;
        local = 0u;
    }
    let _e176 = local_1;
    switch _e176 {
        case 5u: {
            local_11 = 5u;
        }
        default: {
            local_11 = 11u;
        }
    }
    let _e182 = local_11;
    switch _e182 {
        case 5u: {
            local_42 = 5u;
        }
        default: {
            local_42 = 13u;
        }
    }
    let _e188 = local_42;
    switch _e188 {
        case 5u: {
            let _e189 = view;
            local_2 = _e189;
        }
        default: {
            let _e192 = snapshot;
            local_2 = _e192;
        }
    }
    let _e195 = local_2;
    selected = _e195;
    let _e198 = selected;
    let _e200 = u32(1i);
    local_43 = _e198;
    let _e203 = local_43[0];
    let _e204 = u32(_e203);
    let _e206 = local_43[1];
    local_44 = u32(_e206);
    let _e210 = local_43[2];
    local_45 = u32(_e210);
    switch _e204 {
        case 4u: {
            let _e214 = small[_e200];
            local_46 = _e214;
        }
        default: {
            let _e217 = large[_e200];
            local_46 = _e217;
        }
    }
    let _e220 = local_46;
    let _e222 = (_e220 + 7i);
    switch _e204 {
        case 4u: {
            small[_e200] = _e222;
        }
        default: {
            large[_e200] = _e222;
        }
    }
    nullable = array<u32, 3>();
    nullable[0] = 1u;
    if ((index_10 % 3u) != 0u) {
        let _e233 = selected;
        nullable = _e233;
    }
    optional = -(1i);
    let _e239 = nullable;
    local_47 = _e239;
    let _e242 = local_47[0];
    if (_e242 != 1u) {
        let _e245 = nullable;
        index_2 = u32();
        local_12 = u32();
        local_13 = i32();
        view_3 = _e245;
        index_2 = u32(0i);
        let _e257 = view_3;
        let _e258 = index_2;
        local_12 = _e258;
        local_48 = _e257;
        let _e262 = local_48[0];
        let _e265 = local_48[1];
        local_49 = u32(_e265);
        let _e269 = local_48[2];
        local_50 = u32(_e269);
        local_51 = i32();
        switch u32(_e262) {
            case 4u: {
                let _e274 = local_12;
                let _e276 = small[_e274];
                local_51 = _e276;
            }
            case 5u: {
                let _e277 = local_12;
                let _e279 = large[_e277];
                local_51 = _e279;
            }
            default: {
            }
        }
        let _e280 = local_51;
        local_13 = _e280;
        let _e282 = local_13;
        optional = _e282;
    }
    let _e283 = selected;
    roundtrip = _e283;
    pairs[0][0] = (value + 8i);
    pairs[0][1] = (value + 9i);
    pairs[1][0] = (value + 10i);
    pairs[1][1] = (value + 11i);
    local_3 = u32(1i);
    row = array<u32, 3>();
    row[0] = 6u;
    row[1] = 0u;
    let _e309 = local_3;
    let _e311 = row[1];
    row[1] = (_e311 + _e309);
    let _e315 = row;
    row_view = _e315;
    let _e318 = row_view;
    index_3 = u32();
    local_14 = u32();
    local_15 = i32();
    view_4 = _e318;
    index_3 = u32(0i);
    let _e330 = view_4;
    let _e331 = index_3;
    local_14 = _e331;
    local_52 = _e330;
    let _e335 = local_52[0];
    local_53 = u32(_e335);
    let _e339 = local_52[1];
    let _e342 = local_52[2];
    local_54 = u32(_e342);
    let _e346 = local_14;
    let _e348 = pairs[u32(_e339)][_e346];
    local_15 = _e348;
    let row_first = local_15;
    let _e351 = row_view;
    index_4 = u32();
    local_16 = u32();
    local_17 = i32();
    view_5 = _e351;
    index_4 = u32(1i);
    let _e363 = view_5;
    let _e364 = index_4;
    local_16 = _e364;
    local_55 = _e363;
    let _e368 = local_55[0];
    local_56 = u32(_e368);
    let _e372 = local_55[1];
    let _e375 = local_55[2];
    local_57 = u32(_e375);
    let _e379 = local_16;
    let _e381 = pairs[u32(_e372)][_e379];
    local_17 = _e381;
    let row_second = local_17;
    let _e384 = row_view;
    local_58 = _e384;
    let _e387 = local_58[0];
    local_59 = u32(_e387);
    let _e391 = local_58[1];
    let _e394 = local_58[2];
    local_60 = u32(_e394);
    elements = array<u32, 3>();
    elements[0] = 7u;
    elements[1] = 0u;
    elements[2] = u32(_e391);
    let _e406 = elements[1];
    elements[1] = (_e406 + 1u);
    let _e410 = elements;
    local_61 = _e410;
    let _e413 = local_61[0];
    local_62 = u32(_e413);
    let _e417 = local_61[1];
    let _e418 = u32(_e417);
    let _e420 = local_61[2];
    let _e421 = u32(_e420);
    let _e424 = pairs[_e421][_e418];
    pairs[_e421][_e418] = (_e424 + 1i);
    {
        phase = u32(0i);
        loop {
            let _e432 = phase;
            if (_e432 < 3u) {
            } else {
                break;
            }
            let _e435 = phase;
            if ((_e435 & 1u) == 0u) {
                local_5 = 6u;
                local_4 = 1u;
            } else {
                local_5 = 8u;
                local_4 = 0u;
            }
            let _e449 = local_5;
            switch _e449 {
                case 6u: {
                    local_18 = 11u;
                }
                default: {
                    local_18 = 27u;
                }
            }
            let _e455 = local_18;
            switch _e455 {
                case 11u: {
                    local_63 = 13u;
                }
                default: {
                    local_63 = 32u;
                }
            }
            let _e461 = local_63;
            switch _e461 {
                case 13u: {
                    let _e463 = snapshot;
                    local_6 = _e463;
                }
                default: {
                    let _e466 = large_view;
                    local_6 = _e466;
                }
            }
            let _e469 = local_6;
            view = _e469;
            continuing {
                let _e470 = phase;
                phase = (_e470 + u32(1i));
            }
        }
    }
    let base = ((index_10 + 1u) * 12u);
    let _e479 = output;
    local_64 = _e479;
    let _e482 = local_64[0];
    local_65 = u32(_e482);
    let _e486 = local_64[1];
    local_66 = u32(_e486);
    let _e490 = local_64[2];
    local_67 = u32(_e490);
    output_1[base] = before;
    let _e495 = output;
    local_68 = _e495;
    let _e501 = local_68[0];
    local_69 = u32(_e501);
    let _e505 = local_68[1];
    local_70 = u32(_e505);
    let _e509 = local_68[2];
    local_71 = u32(_e509);
    output_1[u32((base + 1u))] = after;
    let _e514 = snapshot;
    index_5 = u32();
    local_19 = u32();
    local_20 = i32();
    view_6 = _e514;
    index_5 = u32(1i);
    let _e526 = view_6;
    let _e527 = index_5;
    local_19 = _e527;
    local_72 = _e526;
    let _e531 = local_72[0];
    let _e534 = local_72[1];
    local_73 = u32(_e534);
    let _e538 = local_72[2];
    local_74 = u32(_e538);
    switch u32(_e531) {
        case 4u: {
            let _e541 = local_19;
            let _e543 = small[_e541];
            local_75 = _e543;
        }
        default: {
            let _e545 = local_19;
            let _e547 = large[_e545];
            local_75 = _e547;
        }
    }
    let _e550 = local_75;
    local_20 = _e550;
    let _e552 = local_20;
    let _e553 = output;
    local_76 = _e553;
    let _e559 = local_76[0];
    local_77 = u32(_e559);
    let _e563 = local_76[1];
    local_78 = u32(_e563);
    let _e567 = local_76[2];
    local_79 = u32(_e567);
    output_1[u32((base + 2u))] = _e552;
    let _e572 = large_view;
    index_6 = u32();
    local_21 = u32();
    local_22 = i32();
    view_7 = _e572;
    index_6 = u32(1i);
    let _e584 = view_7;
    let _e585 = index_6;
    local_21 = _e585;
    local_80 = _e584;
    let _e589 = local_80[0];
    let _e592 = local_80[1];
    local_81 = u32(_e592);
    let _e596 = local_80[2];
    local_82 = u32(_e596);
    switch u32(_e589) {
        case 4u: {
            let _e599 = local_21;
            let _e601 = small[_e599];
            local_83 = _e601;
        }
        default: {
            let _e603 = local_21;
            let _e605 = large[_e603];
            local_83 = _e605;
        }
    }
    let _e608 = local_83;
    local_22 = _e608;
    let _e610 = local_22;
    let _e611 = output;
    local_84 = _e611;
    let _e617 = local_84[0];
    local_85 = u32(_e617);
    let _e621 = local_84[1];
    local_86 = u32(_e621);
    let _e625 = local_84[2];
    local_87 = u32(_e625);
    output_1[u32((base + 3u))] = _e610;
    let _e629 = selected;
    index_7 = u32();
    local_23 = u32();
    local_24 = i32();
    view_8 = _e629;
    index_7 = u32(1i);
    let _e641 = view_8;
    let _e642 = index_7;
    local_23 = _e642;
    local_88 = _e641;
    let _e646 = local_88[0];
    let _e649 = local_88[1];
    local_89 = u32(_e649);
    let _e653 = local_88[2];
    local_90 = u32(_e653);
    switch u32(_e646) {
        case 4u: {
            let _e656 = local_23;
            let _e658 = small[_e656];
            local_91 = _e658;
        }
        default: {
            let _e660 = local_23;
            let _e662 = large[_e660];
            local_91 = _e662;
        }
    }
    let _e665 = local_91;
    local_24 = _e665;
    let _e667 = local_24;
    let _e668 = output;
    local_92 = _e668;
    let _e674 = local_92[0];
    local_93 = u32(_e674);
    let _e678 = local_92[1];
    local_94 = u32(_e678);
    let _e682 = local_92[2];
    local_95 = u32(_e682);
    output_1[u32((base + 4u))] = _e667;
    let _e686 = optional;
    let _e687 = output;
    local_96 = _e687;
    let _e693 = local_96[0];
    local_97 = u32(_e693);
    let _e697 = local_96[1];
    local_98 = u32(_e697);
    let _e701 = local_96[2];
    local_99 = u32(_e701);
    output_1[u32((base + 5u))] = _e686;
    let _e706 = roundtrip;
    index_8 = u32();
    local_25 = u32();
    local_26 = i32();
    view_9 = _e706;
    index_8 = u32(0i);
    let _e718 = view_9;
    let _e719 = index_8;
    local_25 = _e719;
    local_100 = _e718;
    let _e723 = local_100[0];
    let _e726 = local_100[1];
    local_101 = u32(_e726);
    let _e730 = local_100[2];
    local_102 = u32(_e730);
    switch u32(_e723) {
        case 4u: {
            let _e733 = local_25;
            let _e735 = small[_e733];
            local_103 = _e735;
        }
        default: {
            let _e737 = local_25;
            let _e739 = large[_e737];
            local_103 = _e739;
        }
    }
    let _e742 = local_103;
    local_26 = _e742;
    let _e744 = local_26;
    let _e745 = output;
    local_104 = _e745;
    let _e751 = local_104[0];
    local_105 = u32(_e751);
    let _e755 = local_104[1];
    local_106 = u32(_e755);
    let _e759 = local_104[2];
    local_107 = u32(_e759);
    output_1[u32((base + 6u))] = _e744;
    let _e763 = nullable;
    local_108 = _e763;
    let _e766 = local_108[0];
    let _e769 = output;
    local_109 = _e769;
    let _e776 = local_109[0];
    local_110 = u32(_e776);
    let _e780 = local_109[1];
    local_111 = u32(_e780);
    let _e784 = local_109[2];
    local_112 = u32(_e784);
    output_1[u32((base + 7u))] = i32((_e766 != 1u));
    let _e788 = output;
    local_113 = _e788;
    let _e794 = local_113[0];
    local_114 = u32(_e794);
    let _e798 = local_113[1];
    local_115 = u32(_e798);
    let _e802 = local_113[2];
    local_116 = u32(_e802);
    output_1[u32((base + 8u))] = row_first;
    let _e806 = output;
    local_117 = _e806;
    let _e812 = local_117[0];
    local_118 = u32(_e812);
    let _e816 = local_117[1];
    local_119 = u32(_e816);
    let _e820 = local_117[2];
    local_120 = u32(_e820);
    output_1[u32((base + 9u))] = row_second;
    let _e824 = elements;
    local_121 = _e824;
    let _e827 = local_121[0];
    local_122 = u32(_e827);
    let _e831 = local_121[1];
    let _e834 = local_121[2];
    let _e838 = pairs[u32(_e834)][u32(_e831)];
    let _e839 = output;
    local_123 = _e839;
    let _e845 = local_123[0];
    local_124 = u32(_e845);
    let _e849 = local_123[1];
    local_125 = u32(_e849);
    let _e853 = local_123[2];
    local_126 = u32(_e853);
    output_1[u32((base + 10u))] = _e838;
    let _e857 = view;
    index_9 = u32();
    local_27 = u32();
    local_28 = i32();
    view_10 = _e857;
    index_9 = u32(1i);
    let _e869 = view_10;
    let _e870 = index_9;
    local_27 = _e870;
    local_127 = _e869;
    let _e874 = local_127[0];
    let _e877 = local_127[1];
    local_128 = u32(_e877);
    let _e881 = local_127[2];
    local_129 = u32(_e881);
    switch u32(_e874) {
        case 4u: {
            let _e884 = local_27;
            let _e886 = small[_e884];
            local_130 = _e886;
        }
        default: {
            let _e888 = local_27;
            let _e890 = large[_e888];
            local_130 = _e890;
        }
    }
    let _e893 = local_130;
    local_28 = _e893;
    let _e895 = local_28;
    let _e896 = output;
    local_131 = _e896;
    let _e902 = local_131[0];
    local_132 = u32(_e902);
    let _e906 = local_131[1];
    local_133 = u32(_e906);
    let _e910 = local_131[2];
    local_134 = u32(_e910);
    output_1[u32((base + 11u))] = _e895;
}
