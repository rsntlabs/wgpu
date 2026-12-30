struct dim3_ {
    x: u32,
    y: u32,
    z: u32,
}

struct Packet_cuda_record_0_ {
    values: array<i32, 3>,
    marker: i32,
}

struct type_7 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input_1: array<array<i32, 3>>;
@group(0) @binding(1)
var<storage, read_write> output_1: array<u32>;
@group(0) @binding(2)
var<uniform> count: type_7;

@compute @workgroup_size(4, 1, 1)
fn array_aliases(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var input: array<u32, 2>;
    var output: array<u32, 2>;
    var row: array<i32, 3>;
    var local: u32;
    var frozen: array<i32, 3>;
    var local_1: u32;
    var matrix: array<array<i32, 3>, 2>;
    var local_2: u32;
    var local_3: u32;
    var packet: Packet_cuda_record_0_;
    var local_4: u32;
    var shapes: array<dim3_, 2>;
    var local_5: array<dim3_, 2>;
    var local_6: u32;
    var inferred: array<array<i32, 3>, 2>;
    var local_7: u32;
    var local_8: u32;
    var local_9: u32;
    var selected: array<u32, 2>;
    var local_10: u32;
    var values: array<u32, 2>;
    var local_11: u32;
    var local_12: u32;
    var local_13: i32;
    var local_14: i32;
    var rows: array<u32, 2>;
    var local_15: u32;
    var local_16: u32;
    var local_17: u32;
    var local_18: u32;
    var local_19: i32;
    var local_20: i32;
    var rows_1: array<u32, 2>;
    var local_21: u32;
    var local_22: u32;
    var local_23: u32;
    var local_24: u32;
    var local_25: i32;
    var local_26: i32;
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
    var local_63: array<u32, 2>;
    var local_64: u32;
    var local_65: array<u32, 2>;
    var local_66: u32;
    var local_67: array<u32, 2>;
    var local_68: u32;
    var local_69: array<u32, 2>;
    var local_70: u32;
    var local_71: array<u32, 2>;
    var local_72: u32;
    var local_73: array<u32, 2>;
    var local_74: u32;
    var local_75: array<u32, 2>;
    var local_76: u32;
    var local_77: array<u32, 2>;
    var local_78: u32;
    var local_79: array<u32, 2>;
    var local_80: u32;
    var local_81: array<u32, 2>;
    var local_82: u32;
    var local_83: array<u32, 2>;
    var local_84: u32;
    var local_85: array<u32, 2>;
    var local_86: u32;
    var local_87: array<u32, 2>;
    var local_88: u32;
    var local_89: array<u32, 2>;
    var local_90: u32;
    var local_91: array<u32, 2>;
    var local_92: u32;
    var local_93: array<u32, 2>;
    var local_94: u32;
    var local_95: array<u32, 2>;
    var local_96: u32;
    var local_97: array<u32, 2>;
    var local_98: u32;
    var local_99: array<u32, 2>;
    var local_100: u32;
    var local_101: array<u32, 2>;
    var local_102: u32;
    var local_103: array<u32, 2>;
    var local_104: u32;
    var local_105: array<u32, 2>;
    var local_106: u32;
    var local_107: array<u32, 2>;
    var local_108: u32;
    var local_109: array<u32, 2>;
    var local_110: u32;

    input = array<u32, 2>();
    input[0] = 2u;
    input[1] = 0u;
    output = array<u32, 2>();
    output[0] = 3u;
    output[1] = 0u;
    let count_1 = count.value;
    let index = ((blockIdx.x * 4u) + threadIdx.x);
    if (index >= count_1) {
        return;
    }
    let _e24 = input;
    let _e27 = input;
    local_27 = _e24;
    let _e32 = local_27[1];
    local_27[1] = (_e32 + index);
    let _e36 = local_27[0];
    local_28 = u32(_e36);
    let _e40 = local_27[1];
    let _e45 = input_1[u32(_e40)][u32(0i)];
    local_29 = _e27;
    let _e48 = local_29[1];
    local_29[1] = (_e48 + index);
    let _e52 = local_29[0];
    local_30 = u32(_e52);
    let _e56 = local_29[1];
    let _e60 = input_1[u32(_e56)][u32(1i)];
    let _e62 = input;
    local_31 = _e62;
    let _e67 = local_31[1];
    local_31[1] = (_e67 + index);
    let _e71 = local_31[0];
    local_32 = u32(_e71);
    let _e75 = local_31[1];
    let _e79 = input_1[u32(_e75)][u32(2i)];
    let value = (((_e45 ^ _e60) ^ _e79) & 255i);
    row[0] = value;
    row[1] = (value + 1i);
    local = 2u;
    loop {
        let _e90 = local;
        if (_e90 >= 3u) {
            break;
        }
        row[_e90] = i32();
        continuing {
            let _e95 = local;
            local = (_e95 + 1u);
        }
    }
    frozen[0] = (value + 7i);
    frozen[1] = (value + 8i);
    local_1 = 2u;
    loop {
        let _e107 = local_1;
        if (_e107 >= 3u) {
            break;
        }
        frozen[_e107] = i32();
        continuing {
            let _e112 = local_1;
            local_1 = (_e112 + 1u);
        }
    }
    matrix[0][0] = (value + 2i);
    local_2 = 1u;
    loop {
        let _e122 = local_2;
        if (_e122 >= 3u) {
            break;
        }
        matrix[0][_e122] = i32();
        continuing {
            let _e127 = local_2;
            local_2 = (_e127 + 1u);
        }
    }
    matrix[1][0] = (value + 3i);
    matrix[1][1] = (value + 4i);
    local_3 = 2u;
    loop {
        let _e139 = local_3;
        if (_e139 >= 3u) {
            break;
        }
        matrix[1][_e139] = i32();
        continuing {
            let _e144 = local_3;
            local_3 = (_e144 + 1u);
        }
    }
    packet.values[0] = (value + 5i);
    packet.values[1] = (value + 6i);
    local_4 = 2u;
    loop {
        let _e157 = local_4;
        if (_e157 >= 3u) {
            break;
        }
        packet.values[_e157] = i32();
        continuing {
            let _e162 = local_4;
            local_4 = (_e162 + 1u);
        }
    }
    packet.marker = (value + 7i);
    local_6 = 0u;
    loop {
        let _e174 = local_6;
        if (_e174 >= 2u) {
            break;
        }
        local_5[_e174] = dim3_(1u, 1u, 1u);
        continuing {
            let _e179 = local_6;
            local_6 = (_e179 + 1u);
        }
    }
    let _e183 = local_5;
    shapes = _e183;
    inferred[0][0] = (value + 10i);
    local_7 = 1u;
    loop {
        let _e192 = local_7;
        if (_e192 >= 3u) {
            break;
        }
        inferred[0][_e192] = i32();
        continuing {
            let _e197 = local_7;
            local_7 = (_e197 + 1u);
        }
    }
    inferred[1][0] = (value + 11i);
    inferred[1][1] = (value + 12i);
    local_8 = 2u;
    loop {
        let _e209 = local_8;
        if (_e209 >= 3u) {
            break;
        }
        inferred[1][_e209] = i32();
        continuing {
            let _e214 = local_8;
            local_8 = (_e214 + 1u);
        }
    }
    local_11 = u32();
    local_12 = u32();
    local_13 = i32();
    local_14 = i32();
    values = array<u32, 2>();
    values[0] = 4u;
    values[1] = 0u;
    let _e232 = values;
    local_11 = u32(1i);
    local_33 = _e232;
    let _e237 = local_11;
    let _e239 = local_33[1];
    local_33[1] = (_e239 + _e237);
    let _e243 = local_33[0];
    local_34 = u32(_e243);
    let _e247 = local_33[1];
    let _e248 = u32(_e247);
    let _e250 = row[_e248];
    local_13 = _e250;
    let _e252 = local_13;
    row[_e248] = (_e252 + 4i);
    let _e256 = values;
    local_12 = u32(1i);
    local_35 = _e256;
    let _e261 = local_12;
    let _e263 = local_35[1];
    local_35[1] = (_e263 + _e261);
    let _e267 = local_35[0];
    local_36 = u32(_e267);
    let _e271 = local_35[1];
    let _e274 = row[u32(_e271)];
    local_14 = _e274;
    let changed = local_14;
    local_9 = u32(0i);
    selected = array<u32, 2>();
    selected[0] = 5u;
    selected[1] = 0u;
    let _e286 = local_9;
    let _e288 = selected[1];
    selected[1] = (_e288 + _e286);
    let _e293 = selected[1];
    selected[1] = (_e293 + 1u);
    let _e299 = selected;
    local_10 = u32(0i);
    local_37 = _e299;
    let _e306 = local_10;
    let _e308 = local_37[1];
    local_37[1] = (_e308 + _e306);
    let _e312 = local_37[0];
    local_38 = u32(_e312);
    let _e316 = local_37[1];
    matrix[u32(_e316)][u32(2i)] = (value + 13i);
    local_15 = u32();
    local_16 = u32();
    local_17 = u32();
    local_18 = u32();
    local_19 = i32();
    local_20 = i32();
    rows = array<u32, 2>();
    rows[0] = 5u;
    rows[1] = 0u;
    let _e339 = rows;
    local_15 = u32(0i);
    local_16 = u32(0i);
    let _e346 = rows;
    local_17 = u32(1i);
    local_18 = u32(2i);
    local_39 = _e339;
    let _e354 = local_15;
    let _e356 = local_39[1];
    local_39[1] = (_e356 + _e354);
    let _e360 = local_39[0];
    local_40 = u32(_e360);
    let _e364 = local_39[1];
    let _e367 = local_16;
    let _e369 = matrix[u32(_e364)][_e367];
    local_19 = _e369;
    let _e371 = local_19;
    local_41 = _e346;
    let _e373 = local_17;
    let _e375 = local_41[1];
    local_41[1] = (_e375 + _e373);
    let _e379 = local_41[0];
    local_42 = u32(_e379);
    let _e383 = local_41[1];
    let _e386 = local_18;
    let _e388 = matrix[u32(_e383)][_e386];
    local_20 = _e388;
    let _e390 = local_20;
    let total = (_e371 + _e390);
    local_21 = u32();
    local_22 = u32();
    local_23 = u32();
    local_24 = u32();
    local_25 = i32();
    local_26 = i32();
    rows_1 = array<u32, 2>();
    rows_1[0] = 5u;
    rows_1[1] = 0u;
    let _e411 = rows_1;
    local_21 = u32(1i);
    local_22 = u32(0i);
    let _e418 = rows_1;
    local_23 = u32(1i);
    local_24 = u32(1i);
    local_43 = _e411;
    let _e426 = local_21;
    let _e428 = local_43[1];
    local_43[1] = (_e428 + _e426);
    let _e432 = local_43[0];
    local_44 = u32(_e432);
    let _e436 = local_43[1];
    let _e439 = local_22;
    let _e441 = matrix[u32(_e436)][_e439];
    local_25 = _e441;
    let _e443 = local_25;
    local_45 = _e418;
    let _e445 = local_23;
    let _e447 = local_45[1];
    local_45[1] = (_e447 + _e445);
    let _e451 = local_45[0];
    local_46 = u32(_e451);
    let _e455 = local_45[1];
    let _e458 = local_24;
    let _e460 = matrix[u32(_e455)][_e458];
    local_26 = _e460;
    let _e462 = local_26;
    let outer = (_e443 + _e462);
    let marker = (value + 9i);
    let base = ((index + 1u) * 32u);
    let _e472 = row[0i];
    let _e475 = output;
    local_47 = _e475;
    let _e478 = local_47[1];
    local_47[1] = (_e478 + base);
    let _e482 = local_47[0];
    local_48 = u32(_e482);
    let _e486 = local_47[1];
    output_1[u32(_e486)] = u32(_e472);
    let _e492 = row[1i];
    let _e494 = output;
    local_49 = _e494;
    let _e500 = local_49[1];
    local_49[1] = (_e500 + u32((base + 1u)));
    let _e504 = local_49[0];
    local_50 = u32(_e504);
    let _e508 = local_49[1];
    output_1[u32(_e508)] = u32(_e492);
    let _e513 = row[2i];
    let _e515 = output;
    local_51 = _e515;
    let _e521 = local_51[1];
    local_51[1] = (_e521 + u32((base + 2u)));
    let _e525 = local_51[0];
    local_52 = u32(_e525);
    let _e529 = local_51[1];
    output_1[u32(_e529)] = u32(_e513);
    let _e533 = output;
    local_53 = _e533;
    let _e539 = local_53[1];
    local_53[1] = (_e539 + u32((base + 3u)));
    let _e543 = local_53[0];
    local_54 = u32(_e543);
    let _e547 = local_53[1];
    output_1[u32(_e547)] = u32(changed);
    let _e552 = frozen[0i];
    let _e554 = output;
    local_55 = _e554;
    let _e560 = local_55[1];
    local_55[1] = (_e560 + u32((base + 4u)));
    let _e564 = local_55[0];
    local_56 = u32(_e564);
    let _e568 = local_55[1];
    output_1[u32(_e568)] = u32(_e552);
    let _e573 = frozen[1i];
    let _e575 = output;
    local_57 = _e575;
    let _e581 = local_57[1];
    local_57[1] = (_e581 + u32((base + 5u)));
    let _e585 = local_57[0];
    local_58 = u32(_e585);
    let _e589 = local_57[1];
    output_1[u32(_e589)] = u32(_e573);
    let _e594 = frozen[2i];
    let _e596 = output;
    local_59 = _e596;
    let _e602 = local_59[1];
    local_59[1] = (_e602 + u32((base + 6u)));
    let _e606 = local_59[0];
    local_60 = u32(_e606);
    let _e610 = local_59[1];
    output_1[u32(_e610)] = u32(_e594);
    let _e617 = matrix[0i][0i];
    let _e619 = output;
    local_61 = _e619;
    let _e625 = local_61[1];
    local_61[1] = (_e625 + u32((base + 7u)));
    let _e629 = local_61[0];
    local_62 = u32(_e629);
    let _e633 = local_61[1];
    output_1[u32(_e633)] = u32(_e617);
    let _e640 = matrix[0i][1i];
    let _e642 = output;
    local_63 = _e642;
    let _e648 = local_63[1];
    local_63[1] = (_e648 + u32((base + 8u)));
    let _e652 = local_63[0];
    local_64 = u32(_e652);
    let _e656 = local_63[1];
    output_1[u32(_e656)] = u32(_e640);
    let _e663 = matrix[0i][2i];
    let _e665 = output;
    local_65 = _e665;
    let _e671 = local_65[1];
    local_65[1] = (_e671 + u32((base + 9u)));
    let _e675 = local_65[0];
    local_66 = u32(_e675);
    let _e679 = local_65[1];
    output_1[u32(_e679)] = u32(_e663);
    let _e686 = matrix[1i][0i];
    let _e688 = output;
    local_67 = _e688;
    let _e694 = local_67[1];
    local_67[1] = (_e694 + u32((base + 10u)));
    let _e698 = local_67[0];
    local_68 = u32(_e698);
    let _e702 = local_67[1];
    output_1[u32(_e702)] = u32(_e686);
    let _e709 = matrix[1i][1i];
    let _e711 = output;
    local_69 = _e711;
    let _e717 = local_69[1];
    local_69[1] = (_e717 + u32((base + 11u)));
    let _e721 = local_69[0];
    local_70 = u32(_e721);
    let _e725 = local_69[1];
    output_1[u32(_e725)] = u32(_e709);
    let _e732 = matrix[1i][2i];
    let _e734 = output;
    local_71 = _e734;
    let _e740 = local_71[1];
    local_71[1] = (_e740 + u32((base + 12u)));
    let _e744 = local_71[0];
    local_72 = u32(_e744);
    let _e748 = local_71[1];
    output_1[u32(_e748)] = u32(_e732);
    let _e752 = output;
    local_73 = _e752;
    let _e758 = local_73[1];
    local_73[1] = (_e758 + u32((base + 13u)));
    let _e762 = local_73[0];
    local_74 = u32(_e762);
    let _e766 = local_73[1];
    output_1[u32(_e766)] = u32(total);
    let _e770 = output;
    local_75 = _e770;
    let _e776 = local_75[1];
    local_75[1] = (_e776 + u32((base + 14u)));
    let _e780 = local_75[0];
    local_76 = u32(_e780);
    let _e784 = local_75[1];
    output_1[u32(_e784)] = u32(outer);
    let _e790 = packet.values[0i];
    let _e792 = output;
    local_77 = _e792;
    let _e798 = local_77[1];
    local_77[1] = (_e798 + u32((base + 15u)));
    let _e802 = local_77[0];
    local_78 = u32(_e802);
    let _e806 = local_77[1];
    output_1[u32(_e806)] = u32(_e790);
    let _e812 = packet.values[1i];
    let _e814 = output;
    local_79 = _e814;
    let _e820 = local_79[1];
    local_79[1] = (_e820 + u32((base + 16u)));
    let _e824 = local_79[0];
    local_80 = u32(_e824);
    let _e828 = local_79[1];
    output_1[u32(_e828)] = u32(_e812);
    let _e834 = packet.values[2i];
    let _e836 = output;
    local_81 = _e836;
    let _e842 = local_81[1];
    local_81[1] = (_e842 + u32((base + 17u)));
    let _e846 = local_81[0];
    local_82 = u32(_e846);
    let _e850 = local_81[1];
    output_1[u32(_e850)] = u32(_e834);
    let _e854 = packet.marker;
    let _e856 = output;
    local_83 = _e856;
    let _e862 = local_83[1];
    local_83[1] = (_e862 + u32((base + 18u)));
    let _e866 = local_83[0];
    local_84 = u32(_e866);
    let _e870 = local_83[1];
    output_1[u32(_e870)] = u32(_e854);
    let _e876 = shapes[0i].x;
    let _e877 = output;
    local_85 = _e877;
    let _e883 = local_85[1];
    local_85[1] = (_e883 + u32((base + 19u)));
    let _e887 = local_85[0];
    local_86 = u32(_e887);
    let _e891 = local_85[1];
    output_1[u32(_e891)] = _e876;
    let _e897 = shapes[0i].y;
    let _e898 = output;
    local_87 = _e898;
    let _e904 = local_87[1];
    local_87[1] = (_e904 + u32((base + 20u)));
    let _e908 = local_87[0];
    local_88 = u32(_e908);
    let _e912 = local_87[1];
    output_1[u32(_e912)] = _e897;
    let _e918 = shapes[0i].z;
    let _e919 = output;
    local_89 = _e919;
    let _e925 = local_89[1];
    local_89[1] = (_e925 + u32((base + 21u)));
    let _e929 = local_89[0];
    local_90 = u32(_e929);
    let _e933 = local_89[1];
    output_1[u32(_e933)] = _e918;
    let _e939 = shapes[1i].x;
    let _e940 = output;
    local_91 = _e940;
    let _e946 = local_91[1];
    local_91[1] = (_e946 + u32((base + 22u)));
    let _e950 = local_91[0];
    local_92 = u32(_e950);
    let _e954 = local_91[1];
    output_1[u32(_e954)] = _e939;
    let _e960 = shapes[1i].y;
    let _e961 = output;
    local_93 = _e961;
    let _e967 = local_93[1];
    local_93[1] = (_e967 + u32((base + 23u)));
    let _e971 = local_93[0];
    local_94 = u32(_e971);
    let _e975 = local_93[1];
    output_1[u32(_e975)] = _e960;
    let _e981 = shapes[1i].z;
    let _e982 = output;
    local_95 = _e982;
    let _e988 = local_95[1];
    local_95[1] = (_e988 + u32((base + 24u)));
    let _e992 = local_95[0];
    local_96 = u32(_e992);
    let _e996 = local_95[1];
    output_1[u32(_e996)] = _e981;
    let _e1003 = inferred[0i][0i];
    let _e1005 = output;
    local_97 = _e1005;
    let _e1011 = local_97[1];
    local_97[1] = (_e1011 + u32((base + 25u)));
    let _e1015 = local_97[0];
    local_98 = u32(_e1015);
    let _e1019 = local_97[1];
    output_1[u32(_e1019)] = u32(_e1003);
    let _e1026 = inferred[0i][1i];
    let _e1028 = output;
    local_99 = _e1028;
    let _e1034 = local_99[1];
    local_99[1] = (_e1034 + u32((base + 26u)));
    let _e1038 = local_99[0];
    local_100 = u32(_e1038);
    let _e1042 = local_99[1];
    output_1[u32(_e1042)] = u32(_e1026);
    let _e1049 = inferred[0i][2i];
    let _e1051 = output;
    local_101 = _e1051;
    let _e1057 = local_101[1];
    local_101[1] = (_e1057 + u32((base + 27u)));
    let _e1061 = local_101[0];
    local_102 = u32(_e1061);
    let _e1065 = local_101[1];
    output_1[u32(_e1065)] = u32(_e1049);
    let _e1072 = inferred[1i][0i];
    let _e1074 = output;
    local_103 = _e1074;
    let _e1080 = local_103[1];
    local_103[1] = (_e1080 + u32((base + 28u)));
    let _e1084 = local_103[0];
    local_104 = u32(_e1084);
    let _e1088 = local_103[1];
    output_1[u32(_e1088)] = u32(_e1072);
    let _e1095 = inferred[1i][1i];
    let _e1097 = output;
    local_105 = _e1097;
    let _e1103 = local_105[1];
    local_105[1] = (_e1103 + u32((base + 29u)));
    let _e1107 = local_105[0];
    local_106 = u32(_e1107);
    let _e1111 = local_105[1];
    output_1[u32(_e1111)] = u32(_e1095);
    let _e1118 = inferred[1i][2i];
    let _e1120 = output;
    local_107 = _e1120;
    let _e1126 = local_107[1];
    local_107[1] = (_e1126 + u32((base + 30u)));
    let _e1130 = local_107[0];
    local_108 = u32(_e1130);
    let _e1134 = local_107[1];
    output_1[u32(_e1134)] = u32(_e1118);
    let _e1138 = output;
    local_109 = _e1138;
    let _e1144 = local_109[1];
    local_109[1] = (_e1144 + u32((base + 31u)));
    let _e1148 = local_109[0];
    local_110 = u32(_e1148);
    let _e1152 = local_109[1];
    output_1[u32(_e1152)] = u32(marker);
}
