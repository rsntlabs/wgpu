@group(0) @binding(0)
var<storage, read_write> output: array<atomic<u32>>;

@compute @workgroup_size(1, 1, 1)
fn kernel() {
    var local: u32;
    var local_1: u32;
    var local_2: u32;
    var local_3: u32;
    var local_4: u32;
    var local_5: u32;
    var local_6: u32;
    var local_7: u32;
    var local_8: u32;
    var local_9: u32;
    var local_10: u32;
    var local_11: u32;
    var local_12: u32;
    var local_13: u32;
    var local_14: u32;
    var local_15: u32;
    var local_16: u32;
    var local_17: u32;
    var local_18: u32;
    var local_19: u32;
    var local_20: u32;
    var local_21: u32;
    var local_22: u32;
    var local_23: u32;
    var local_24: u32;
    var local_25: u32;
    var local_26: u32;
    var local_27: u32;
    var local_28: u32;
    var local_29: u32;
    var local_30: u32;
    var local_31: u32;
    var index: u32;
    var local_32: u32;
    var local_33: u32;
    var local_34: u32;
    var local_35: u32;
    var local_36: u32;
    var local_37: u32;
    var local_38: u32;
    var local_39: u32;
    var local_40: u32;
    var local_41: u32;
    var local_42: u32;
    var local_43: u32;
    var local_44: u32;
    var local_45: u32;
    var local_46: u32;
    var local_47: u32;
    var local_48: u32;
    var local_49: u32;
    var local_50: u32;
    var local_51: u32;
    var local_52: u32;
    var local_53: u32;
    var local_54: u32;
    var local_55: u32;
    var local_56: u32;
    var local_57: u32;
    var local_58: u32;
    var local_59: u32;
    var local_60: u32;
    var local_61: u32;
    var local_62: u32;
    var local_63: u32;
    var local_64: u32;
    var local_65: u32;
    var local_66: u32;
    var local_67: u32;

    local = 0u;
    let _e2 = local;
    let _e4 = u32(0u);
    let _e8 = atomicAdd((&output[_e4]), 0u);
    local_1 = _e8;
    loop {
        let _e10 = local_1;
        loop {
            let _e16 = atomicCompareExchangeWeak((&output[_e4]), _e10, select((_e10 + 1u), 0u, (_e10 >= _e2)));
            local_44 = _e16.old_value;
            if (_e16.exchanged || (_e16.old_value != _e10)) {
                break;
            }
        }
        let _e23 = local_44;
        local_1 = _e23;
        if (_e23 == _e10) {
            break;
        }
    }
    let _e25 = local_1;
    atomicStore((&output[u32(16i)]), _e25);
    let _e30 = u32(1i);
    local_2 = u32(1.75f);
    let _e34 = local_2;
    let _e37 = atomicAdd((&output[_e30]), 0u);
    local_3 = _e37;
    loop {
        let _e39 = local_3;
        loop {
            let _e45 = atomicCompareExchangeWeak((&output[_e30]), _e39, select((_e39 + 1u), 0u, (_e39 >= _e34)));
            local_45 = _e45.old_value;
            if (_e45.exchanged || (_e45.old_value != _e39)) {
                break;
            }
        }
        let _e52 = local_45;
        local_3 = _e52;
        if (_e52 == _e39) {
            break;
        }
    }
    let _e54 = local_3;
    atomicStore((&output[u32(17i)]), _e54);
    let _e59 = u32(2i);
    local_4 = 1u;
    let _e62 = local_4;
    let _e65 = atomicAdd((&output[_e59]), 0u);
    local_5 = _e65;
    loop {
        let _e67 = local_5;
        loop {
            let _e73 = atomicCompareExchangeWeak((&output[_e59]), _e67, select((_e67 + 1u), 0u, (_e67 >= _e62)));
            local_46 = _e73.old_value;
            if (_e73.exchanged || (_e73.old_value != _e67)) {
                break;
            }
        }
        let _e80 = local_46;
        local_5 = _e80;
        if (_e80 == _e67) {
            break;
        }
    }
    let _e82 = local_5;
    atomicStore((&output[u32(18i)]), _e82);
    let _e87 = u32(3i);
    local_6 = 1u;
    let _e90 = local_6;
    let _e93 = atomicAdd((&output[_e87]), 0u);
    local_7 = _e93;
    loop {
        let _e95 = local_7;
        loop {
            let _e101 = atomicCompareExchangeWeak((&output[_e87]), _e95, select((_e95 + 1u), 0u, (_e95 >= _e90)));
            local_47 = _e101.old_value;
            if (_e101.exchanged || (_e101.old_value != _e95)) {
                break;
            }
        }
        let _e108 = local_47;
        local_7 = _e108;
        if (_e108 == _e95) {
            break;
        }
    }
    let _e110 = local_7;
    atomicStore((&output[u32(19i)]), _e110);
    let _e115 = u32(4i);
    local_8 = u32(-(1i));
    let _e120 = local_8;
    let _e123 = atomicAdd((&output[_e115]), 0u);
    local_9 = _e123;
    loop {
        let _e125 = local_9;
        loop {
            let _e131 = atomicCompareExchangeWeak((&output[_e115]), _e125, select((_e125 + 1u), 0u, (_e125 >= _e120)));
            local_48 = _e131.old_value;
            if (_e131.exchanged || (_e131.old_value != _e125)) {
                break;
            }
        }
        let _e138 = local_48;
        local_9 = _e138;
        if (_e138 == _e125) {
            break;
        }
    }
    let _e140 = local_9;
    atomicStore((&output[u32(20i)]), _e140);
    let _e145 = u32(5i);
    local_10 = 4294967295u;
    let _e148 = local_10;
    let _e151 = atomicAdd((&output[_e145]), 0u);
    local_11 = _e151;
    loop {
        let _e153 = local_11;
        loop {
            let _e159 = atomicCompareExchangeWeak((&output[_e145]), _e153, select((_e153 + 1u), 0u, (_e153 >= _e148)));
            local_49 = _e159.old_value;
            if (_e159.exchanged || (_e159.old_value != _e153)) {
                break;
            }
        }
        let _e166 = local_49;
        local_11 = _e166;
        if (_e166 == _e153) {
            break;
        }
    }
    let _e168 = local_11;
    atomicStore((&output[u32(21i)]), _e168);
    let _e173 = u32(6i);
    local_12 = 2147483648u;
    let _e176 = local_12;
    let _e179 = atomicAdd((&output[_e173]), 0u);
    local_13 = _e179;
    loop {
        let _e181 = local_13;
        loop {
            let _e187 = atomicCompareExchangeWeak((&output[_e173]), _e181, select((_e181 + 1u), 0u, (_e181 >= _e176)));
            local_50 = _e187.old_value;
            if (_e187.exchanged || (_e187.old_value != _e181)) {
                break;
            }
        }
        let _e194 = local_50;
        local_13 = _e194;
        if (_e194 == _e181) {
            break;
        }
    }
    let _e196 = local_13;
    atomicStore((&output[u32(22i)]), _e196);
    let _e201 = u32(7i);
    local_14 = 2147483648u;
    let _e204 = local_14;
    let _e207 = atomicAdd((&output[_e201]), 0u);
    local_15 = _e207;
    loop {
        let _e209 = local_15;
        loop {
            let _e215 = atomicCompareExchangeWeak((&output[_e201]), _e209, select((_e209 + 1u), 0u, (_e209 >= _e204)));
            local_51 = _e215.old_value;
            if (_e215.exchanged || (_e215.old_value != _e209)) {
                break;
            }
        }
        let _e222 = local_51;
        local_15 = _e222;
        if (_e222 == _e209) {
            break;
        }
    }
    let _e224 = local_15;
    atomicStore((&output[u32(23i)]), _e224);
    let _e229 = u32(8i);
    local_16 = 0u;
    let _e232 = local_16;
    let _e235 = atomicAdd((&output[_e229]), 0u);
    local_17 = _e235;
    loop {
        let _e237 = local_17;
        loop {
            let _e245 = atomicCompareExchangeWeak((&output[_e229]), _e237, select((_e237 - 1u), _e232, ((_e237 == 0u) || (_e237 > _e232))));
            local_52 = _e245.old_value;
            if (_e245.exchanged || (_e245.old_value != _e237)) {
                break;
            }
        }
        let _e252 = local_52;
        local_17 = _e252;
        if (_e252 == _e237) {
            break;
        }
    }
    let _e254 = local_17;
    atomicStore((&output[u32(24i)]), _e254);
    let _e259 = u32(9i);
    local_18 = u32(1.75f);
    let _e263 = local_18;
    let _e266 = atomicAdd((&output[_e259]), 0u);
    local_19 = _e266;
    loop {
        let _e268 = local_19;
        loop {
            let _e276 = atomicCompareExchangeWeak((&output[_e259]), _e268, select((_e268 - 1u), _e263, ((_e268 == 0u) || (_e268 > _e263))));
            local_53 = _e276.old_value;
            if (_e276.exchanged || (_e276.old_value != _e268)) {
                break;
            }
        }
        let _e283 = local_53;
        local_19 = _e283;
        if (_e283 == _e268) {
            break;
        }
    }
    let _e285 = local_19;
    atomicStore((&output[u32(25i)]), _e285);
    let _e290 = u32(10i);
    local_20 = 1u;
    let _e293 = local_20;
    let _e296 = atomicAdd((&output[_e290]), 0u);
    local_21 = _e296;
    loop {
        let _e298 = local_21;
        loop {
            let _e306 = atomicCompareExchangeWeak((&output[_e290]), _e298, select((_e298 - 1u), _e293, ((_e298 == 0u) || (_e298 > _e293))));
            local_54 = _e306.old_value;
            if (_e306.exchanged || (_e306.old_value != _e298)) {
                break;
            }
        }
        let _e313 = local_54;
        local_21 = _e313;
        if (_e313 == _e298) {
            break;
        }
    }
    let _e315 = local_21;
    atomicStore((&output[u32(26i)]), _e315);
    let _e320 = u32(11i);
    local_22 = 1u;
    let _e323 = local_22;
    let _e326 = atomicAdd((&output[_e320]), 0u);
    local_23 = _e326;
    loop {
        let _e328 = local_23;
        loop {
            let _e336 = atomicCompareExchangeWeak((&output[_e320]), _e328, select((_e328 - 1u), _e323, ((_e328 == 0u) || (_e328 > _e323))));
            local_55 = _e336.old_value;
            if (_e336.exchanged || (_e336.old_value != _e328)) {
                break;
            }
        }
        let _e343 = local_55;
        local_23 = _e343;
        if (_e343 == _e328) {
            break;
        }
    }
    let _e345 = local_23;
    atomicStore((&output[u32(27i)]), _e345);
    let _e350 = u32(12i);
    local_24 = u32(-(1i));
    let _e355 = local_24;
    let _e358 = atomicAdd((&output[_e350]), 0u);
    local_25 = _e358;
    loop {
        let _e360 = local_25;
        loop {
            let _e368 = atomicCompareExchangeWeak((&output[_e350]), _e360, select((_e360 - 1u), _e355, ((_e360 == 0u) || (_e360 > _e355))));
            local_56 = _e368.old_value;
            if (_e368.exchanged || (_e368.old_value != _e360)) {
                break;
            }
        }
        let _e375 = local_56;
        local_25 = _e375;
        if (_e375 == _e360) {
            break;
        }
    }
    let _e377 = local_25;
    atomicStore((&output[u32(28i)]), _e377);
    let _e382 = u32(13i);
    local_26 = 4294967295u;
    let _e385 = local_26;
    let _e388 = atomicAdd((&output[_e382]), 0u);
    local_27 = _e388;
    loop {
        let _e390 = local_27;
        loop {
            let _e398 = atomicCompareExchangeWeak((&output[_e382]), _e390, select((_e390 - 1u), _e385, ((_e390 == 0u) || (_e390 > _e385))));
            local_57 = _e398.old_value;
            if (_e398.exchanged || (_e398.old_value != _e390)) {
                break;
            }
        }
        let _e405 = local_57;
        local_27 = _e405;
        if (_e405 == _e390) {
            break;
        }
    }
    let _e407 = local_27;
    atomicStore((&output[u32(29i)]), _e407);
    let _e412 = u32(14i);
    local_28 = 1u;
    let _e415 = local_28;
    let _e418 = atomicAdd((&output[_e412]), 0u);
    local_29 = _e418;
    loop {
        let _e420 = local_29;
        loop {
            let _e428 = atomicCompareExchangeWeak((&output[_e412]), _e420, select((_e420 - 1u), _e415, ((_e420 == 0u) || (_e420 > _e415))));
            local_58 = _e428.old_value;
            if (_e428.exchanged || (_e428.old_value != _e420)) {
                break;
            }
        }
        let _e435 = local_58;
        local_29 = _e435;
        if (_e435 == _e420) {
            break;
        }
    }
    let _e437 = local_29;
    atomicStore((&output[u32(30i)]), _e437);
    let _e442 = u32(15i);
    local_30 = 2147483648u;
    let _e445 = local_30;
    let _e448 = atomicAdd((&output[_e442]), 0u);
    local_31 = _e448;
    loop {
        let _e450 = local_31;
        loop {
            let _e458 = atomicCompareExchangeWeak((&output[_e442]), _e450, select((_e450 - 1u), _e445, ((_e450 == 0u) || (_e450 > _e445))));
            local_59 = _e458.old_value;
            if (_e458.exchanged || (_e458.old_value != _e450)) {
                break;
            }
        }
        let _e465 = local_59;
        local_31 = _e465;
        if (_e465 == _e450) {
            break;
        }
    }
    let _e467 = local_31;
    atomicStore((&output[u32(31i)]), _e467);
    {
        index = u32(0i);
        loop {
            let _e474 = index;
            if (_e474 < 16u) {
            } else {
                break;
            }
            let _e477 = index;
            let _e479 = atomicLoad((&output[_e477]));
            let _e480 = index;
            atomicStore((&output[u32((32u + _e480))]), _e479);
            continuing {
                let _e485 = index;
                index = (_e485 + u32(1i));
            }
        }
    }
    local_32 = 1u;
    let _e491 = local_32;
    let _e493 = u32(0u);
    let _e496 = atomicAdd((&output[_e493]), 0u);
    local_33 = _e496;
    loop {
        let _e498 = local_33;
        loop {
            let _e504 = atomicCompareExchangeWeak((&output[_e493]), _e498, select((_e498 + 1u), 0u, (_e498 >= _e491)));
            local_60 = _e504.old_value;
            if (_e504.exchanged || (_e504.old_value != _e498)) {
                break;
            }
        }
        let _e511 = local_60;
        local_33 = _e511;
        if (_e511 == _e498) {
            break;
        }
    }
    let _e514 = u32(8i);
    local_34 = 1u;
    let _e517 = local_34;
    let _e520 = atomicAdd((&output[_e514]), 0u);
    local_35 = _e520;
    loop {
        let _e522 = local_35;
        loop {
            let _e530 = atomicCompareExchangeWeak((&output[_e514]), _e522, select((_e522 - 1u), _e517, ((_e522 == 0u) || (_e522 > _e517))));
            local_61 = _e530.old_value;
            if (_e530.exchanged || (_e530.old_value != _e522)) {
                break;
            }
        }
        let _e537 = local_61;
        local_35 = _e537;
        if (_e537 == _e522) {
            break;
        }
    }
    let _e542 = atomicLoad((&output[u32(0i)]));
    atomicStore((&output[u32(48i)]), _e542);
    let _e549 = atomicLoad((&output[u32(8i)]));
    atomicStore((&output[u32(49i)]), _e549);
    atomicStore((&output[u32(50i)]), 2u);
    let _e558 = u32(50i);
    let _e560 = u32(50i);
    let _e562 = atomicLoad((&output[_e560]));
    atomicStore((&output[_e560]), (_e562 + u32(1i)));
    let _e569 = atomicAdd((&output[_e558]), 0u);
    local_36 = _e569;
    loop {
        let _e571 = local_36;
        loop {
            let _e577 = atomicCompareExchangeWeak((&output[_e558]), _e571, select((_e571 + 1u), 0u, (_e571 >= _e562)));
            local_62 = _e577.old_value;
            if (_e577.exchanged || (_e577.old_value != _e571)) {
                break;
            }
        }
        let _e584 = local_62;
        local_36 = _e584;
        if (_e584 == _e571) {
            break;
        }
    }
    let _e586 = local_36;
    atomicStore((&output[u32(51i)]), _e586);
    let _e593 = atomicLoad((&output[u32(50i)]));
    atomicStore((&output[u32(52i)]), _e593);
    let _e598 = u32(50i);
    let _e600 = u32(50i);
    let _e602 = atomicLoad((&output[_e600]));
    atomicStore((&output[_e600]), (_e602 + u32(1i)));
    let _e609 = atomicAdd((&output[_e598]), 0u);
    local_37 = _e609;
    loop {
        let _e611 = local_37;
        loop {
            let _e619 = atomicCompareExchangeWeak((&output[_e598]), _e611, select((_e611 - 1u), _e602, ((_e611 == 0u) || (_e611 > _e602))));
            local_63 = _e619.old_value;
            if (_e619.exchanged || (_e619.old_value != _e611)) {
                break;
            }
        }
        let _e626 = local_63;
        local_37 = _e626;
        if (_e626 == _e611) {
            break;
        }
    }
    let _e628 = local_37;
    atomicStore((&output[u32(53i)]), _e628);
    let _e635 = atomicLoad((&output[u32(50i)]));
    atomicStore((&output[u32(54i)]), _e635);
    atomicStore((&output[u32(50i)]), 2u);
    let _e644 = u32(50i);
    let _e646 = u32(50i);
    local_38 = 3u;
    let _e649 = local_38;
    let _e652 = atomicAdd((&output[_e646]), 0u);
    local_39 = _e652;
    loop {
        let _e654 = local_39;
        loop {
            let _e660 = atomicCompareExchangeWeak((&output[_e646]), _e654, select((_e654 + 1u), 0u, (_e654 >= _e649)));
            local_64 = _e660.old_value;
            if (_e660.exchanged || (_e660.old_value != _e654)) {
                break;
            }
        }
        let _e667 = local_64;
        local_39 = _e667;
        if (_e667 == _e654) {
            break;
        }
    }
    let _e669 = local_39;
    let _e672 = atomicAdd((&output[_e644]), 0u);
    local_40 = _e672;
    loop {
        let _e674 = local_40;
        loop {
            let _e682 = atomicCompareExchangeWeak((&output[_e644]), _e674, select((_e674 - 1u), _e669, ((_e674 == 0u) || (_e674 > _e669))));
            local_65 = _e682.old_value;
            if (_e682.exchanged || (_e682.old_value != _e674)) {
                break;
            }
        }
        let _e689 = local_65;
        local_40 = _e689;
        if (_e689 == _e674) {
            break;
        }
    }
    let _e691 = local_40;
    atomicStore((&output[u32(55i)]), _e691);
    let _e698 = atomicLoad((&output[u32(50i)]));
    atomicStore((&output[u32(56i)]), _e698);
    let _e703 = u32(50i);
    let _e705 = u32(50i);
    local_41 = 3u;
    let _e708 = local_41;
    let _e711 = atomicAdd((&output[_e705]), 0u);
    local_42 = _e711;
    loop {
        let _e713 = local_42;
        loop {
            let _e721 = atomicCompareExchangeWeak((&output[_e705]), _e713, select((_e713 - 1u), _e708, ((_e713 == 0u) || (_e713 > _e708))));
            local_66 = _e721.old_value;
            if (_e721.exchanged || (_e721.old_value != _e713)) {
                break;
            }
        }
        let _e728 = local_66;
        local_42 = _e728;
        if (_e728 == _e713) {
            break;
        }
    }
    let _e730 = local_42;
    let _e733 = atomicAdd((&output[_e703]), 0u);
    local_43 = _e733;
    loop {
        let _e735 = local_43;
        loop {
            let _e741 = atomicCompareExchangeWeak((&output[_e703]), _e735, select((_e735 + 1u), 0u, (_e735 >= _e730)));
            local_67 = _e741.old_value;
            if (_e741.exchanged || (_e741.old_value != _e735)) {
                break;
            }
        }
        let _e748 = local_67;
        local_43 = _e748;
        if (_e748 == _e735) {
            break;
        }
    }
    let _e750 = local_43;
    atomicStore((&output[u32(57i)]), _e750);
    let _e757 = atomicLoad((&output[u32(50i)]));
    atomicStore((&output[u32(58i)]), _e757);
}
