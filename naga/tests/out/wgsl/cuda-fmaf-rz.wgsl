@group(0) @binding(0)
var<storage> input: array<u32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u32>;

fn gen__naga_fmaf_rz(left_bits: u32, right_bits: u32, addend_bits: u32) -> u32 {
    var stage: u32;
    var stage_1: u32;
    var stage_2: u32;
    var stage_3: u32;
    var stage_4: u32;
    var stage_5: u32;
    var stage_6: i32;
    var stage_7: i32;
    var stage_8: u32;
    var stage_9: i32;
    var stage_10: u32;
    var stage_11: u32;
    var stage_12: u32;
    var stage_13: u32;
    var stage_14: i32;
    var stage_15: i32;
    var stage_16: u32;
    var stage_17: u32;

    let _e12 = (left_bits & 2147483647u);
    let _e14 = (_e12 == 2139095040u);
    let _e15 = (_e12 == 0u);
    let _e16 = (right_bits & 2147483647u);
    let _e18 = (_e16 == 2139095040u);
    let _e19 = (_e16 == 0u);
    let _e20 = (addend_bits & 2147483647u);
    let _e22 = (_e20 == 2139095040u);
    let _e23 = (_e20 == 0u);
    if (((_e12 > 2139095040u) || (_e16 > 2139095040u)) || (_e20 > 2139095040u)) {
        return 2143289344u;
    }
    if ((_e15 && _e18) || (_e19 && _e14)) {
        return 2143289344u;
    }
    let _e30 = ((left_bits ^ right_bits) & 2147483648u);
    let _e31 = (addend_bits & 2147483648u);
    let _e32 = (_e30 != _e31);
    let _e33 = (_e14 || _e18);
    if (_e33 && (_e22 && _e32)) {
        return 2143289344u;
    }
    if _e33 {
        return (_e30 | 2139095040u);
    }
    if _e22 {
        return addend_bits;
    }
    let _e37 = (_e15 || _e19);
    if (_e37 && _e23) {
        return (_e30 & _e31);
    }
    if _e37 {
        return addend_bits;
    }
    let _e40 = (_e12 >> 23u);
    let _e41 = (_e40 != 0u);
    let _e44 = ((_e12 & 8388607u) | select(0u, 8388608u, _e41));
    let _e49 = (_e16 >> 23u);
    let _e50 = (_e49 != 0u);
    let _e53 = ((_e16 & 8388607u) | select(0u, 8388608u, _e50));
    let _e58 = (_e20 >> 23u);
    let _e59 = (_e58 != 0u);
    let _e62 = ((_e20 & 8388607u) | select(0u, 8388608u, _e59));
    let _e69 = (_e44 & 4095u);
    let _e70 = (_e44 >> 12u);
    let _e71 = (_e53 & 4095u);
    let _e72 = (_e53 >> 12u);
    let _e73 = (_e69 * _e71);
    let _e78 = (((_e69 * _e72) + (_e70 * _e71)) + (_e73 >> 12u));
    let _e81 = ((_e70 * _e72) + (_e78 >> 12u));
    stage = (((_e73 & 4095u) | ((_e78 & 4095u) << 12u)) | (_e81 << 24u));
    let _e92 = stage;
    stage_1 = (_e81 >> 8u);
    let _e94 = stage_1;
    let _e107 = i32(select((31u - countLeadingZeros((_e92 | 1u))), (63u - countLeadingZeros((_e94 | 1u))), (_e94 != 0u)));
    let _e109 = (50i - _e107);
    let _e119 = (u32(min(max(_e109, 0i), 31i)) & 31u);
    let _e143 = (_e109 < 32i);
    stage_2 = select(0u, (_e92 << _e119), _e143);
    let _e147 = stage_2;
    stage_3 = select((_e92 << (u32(min(max((_e109 - 32i), 0i), 31i)) & 31u)), ((_e94 << _e119) | select(0u, (_e92 >> (u32(min(max((32i - _e109), 0i), 31i)) & 31u)), (_e109 > 0i))), _e143);
    let _e149 = stage_3;
    let _e151 = (((i32(select(1u, _e40, _e41)) - 150i) + (i32(select(1u, _e49, _e50)) - 150i)) + _e107);
    let _e164 = i32(select((31u - countLeadingZeros((_e62 | 1u))), (63u - countLeadingZeros((0u | 1u))), (0u != 0u)));
    let _e165 = (50i - _e164);
    let _e175 = (u32(min(max(_e165, 0i), 31i)) & 31u);
    let _e199 = (_e165 < 32i);
    stage_4 = select(0u, (_e62 << _e175), _e199);
    let _e203 = stage_4;
    stage_5 = select((_e62 << (u32(min(max((_e165 - 32i), 0i), 31i)) & 31u)), ((0u << _e175) | select(0u, (_e62 >> (u32(min(max((32i - _e165), 0i), 31i)) & 31u)), (_e165 > 0i))), _e199);
    let _e205 = stage_5;
    let _e207 = select(((i32(select(1u, _e58, _e59)) - 150i) + _e164), _e151, _e23);
    let _e216 = ((_e151 < _e207) || ((_e151 == _e207) && ((_e149 < _e205) || ((_e149 == _e205) && (_e147 < _e203)))));
    let _e217 = select(_e147, _e203, _e216);
    let _e218 = select(_e149, _e205, _e216);
    let _e219 = select(_e203, _e147, _e216);
    let _e220 = select(_e205, _e149, _e216);
    stage_6 = select(_e151, _e207, _e216);
    let _e225 = stage_6;
    stage_7 = select(_e207, _e151, _e216);
    let _e227 = stage_7;
    stage_8 = select(_e30, _e31, _e216);
    let _e229 = stage_8;
    stage_9 = (_e225 - _e227);
    let _e232 = stage_9;
    let _e244 = (u32(min(max(_e232, 0i), 31i)) & 31u);
    let _e272 = (u32(min(max((_e232 - 32i), 0i), 31i)) & 31u);
    let _e281 = (_e232 < 32i);
    let _e287 = (_e232 < 64i);
    let _e290 = (0i - _e232);
    let _e300 = (u32(min(max(_e290, 0i), 31i)) & 31u);
    let _e324 = (_e290 < 32i);
    let _e327 = (_e232 <= 0i);
    stage_10 = select(select(u32(((_e220 | _e219) != 0u)), select(((_e220 >> _e272) | u32((((_e220 & ((1u << _e272) - 1u)) | _e219) != 0u))), (((_e219 >> _e244) | select(0u, (_e220 << (u32(min(max((32i - _e232), 0i), 31i)) & 31u)), (_e232 > 0i))) | u32(((_e219 & ((1u << _e244) - 1u)) != 0u))), _e281), _e287), select(0u, (_e219 << _e300), _e324), _e327);
    let _e331 = stage_10;
    stage_11 = select(select(0u, select(0u, (_e220 >> _e244), _e281), _e287), select((_e219 << (u32(min(max((_e290 - 32i), 0i), 31i)) & 31u)), ((_e220 << _e300) | select(0u, (_e219 >> (u32(min(max((32i - _e290), 0i), 31i)) & 31u)), (_e290 > 0i))), _e324), _e327);
    let _e333 = stage_11;
    let _e334 = (_e217 + _e331);
    stage_12 = select(_e334, (_e217 - _e331), _e32);
    let _e347 = stage_12;
    stage_13 = select(((_e218 + _e333) + u32((_e334 < _e217))), ((_e218 - _e333) - u32((_e217 < _e331))), _e32);
    let _e349 = stage_13;
    if ((_e347 | _e349) == 0u) {
        return 0u;
    }
    let _e365 = (_e225 - 50i);
    let _e370 = max(((i32(select((31u - countLeadingZeros((_e347 | 1u))), (63u - countLeadingZeros((_e349 | 1u))), (_e349 != 0u))) + _e365) - 23i), -149i);
    stage_14 = _e370;
    let _e375 = stage_14;
    stage_15 = ((_e370 - _e365) - 3i);
    let _e377 = stage_15;
    let _e389 = (u32(min(max(_e377, 0i), 31i)) & 31u);
    let _e417 = (u32(min(max((_e377 - 32i), 0i), 31i)) & 31u);
    let _e426 = (_e377 < 32i);
    let _e432 = (_e377 < 64i);
    let _e435 = (0i - _e377);
    let _e445 = (u32(min(max(_e435, 0i), 31i)) & 31u);
    let _e469 = (_e435 < 32i);
    let _e472 = (_e377 <= 0i);
    stage_16 = select(select(u32(((_e349 | _e347) != 0u)), select(((_e349 >> _e417) | u32((((_e349 & ((1u << _e417) - 1u)) | _e347) != 0u))), (((_e347 >> _e389) | select(0u, (_e349 << (u32(min(max((32i - _e377), 0i), 31i)) & 31u)), (_e377 > 0i))) | u32(((_e347 & ((1u << _e389) - 1u)) != 0u))), _e426), _e432), select(0u, (_e347 << _e445), _e469), _e472);
    let _e476 = stage_16;
    stage_17 = select(select(0u, select(0u, (_e349 >> _e389), _e426), _e432), select((_e347 << (u32(min(max((_e435 - 32i), 0i), 31i)) & 31u)), ((_e349 << _e445) | select(0u, (_e347 >> (u32(min(max((32i - _e435), 0i), 31i)) & 31u)), (_e435 > 0i))), _e469), _e472);
    let _e479 = (_e476 >> 3u);
    let _e481 = (_e375 + 150i);
    if (_e481 >= 255i) {
        return (_e229 | 2139095039u);
    }
    return (_e229 | ((select(0u, u32(max(_e481, 0i)), (_e479 >= 8388608u)) << 23u) | (_e479 & 8388607u)));
}

fn truncate_fused(first: f32, second: f32, third: f32) -> f32 {
    let _e6 = gen__naga_fmaf_rz(bitcast<u32>(first), bitcast<u32>(second), bitcast<u32>(third));
    return bitcast<f32>(_e6);
}

fn _fmaf_rz(first_1: bool, second_1: bool, third_1: bool) -> i32 {
    var local_3: i32;

    if first_1 {
        local_3 = 7i;
    } else {
        local_3 = 9i;
    }
    let _e6 = local_3;
    return _e6;
}

fn gen__naga_fabsf(input_bits: u32) -> u32 {
    let _e2 = (input_bits & 2147483647u);
    return select(_e2, 2143289344u, (_e2 > 2139095040u));
}

fn gen__naga_fmaf_rn(left_bits_1: u32, right_bits_1: u32, addend_bits_1: u32) -> u32 {
    var stage_18: u32;
    var stage_19: u32;
    var stage_20: u32;
    var stage_21: u32;
    var stage_22: u32;
    var stage_23: u32;
    var stage_24: i32;
    var stage_25: i32;
    var stage_26: u32;
    var stage_27: i32;
    var stage_28: u32;
    var stage_29: u32;
    var stage_30: u32;
    var stage_31: u32;
    var stage_32: i32;
    var stage_33: i32;
    var stage_34: u32;
    var stage_35: u32;

    let _e12 = (left_bits_1 & 2147483647u);
    let _e14 = (_e12 == 2139095040u);
    let _e15 = (_e12 == 0u);
    let _e16 = (right_bits_1 & 2147483647u);
    let _e18 = (_e16 == 2139095040u);
    let _e19 = (_e16 == 0u);
    let _e20 = (addend_bits_1 & 2147483647u);
    let _e22 = (_e20 == 2139095040u);
    let _e23 = (_e20 == 0u);
    if (((_e12 > 2139095040u) || (_e16 > 2139095040u)) || (_e20 > 2139095040u)) {
        return 2143289344u;
    }
    if ((_e15 && _e18) || (_e19 && _e14)) {
        return 2143289344u;
    }
    let _e30 = ((left_bits_1 ^ right_bits_1) & 2147483648u);
    let _e31 = (addend_bits_1 & 2147483648u);
    let _e32 = (_e30 != _e31);
    let _e33 = (_e14 || _e18);
    if (_e33 && (_e22 && _e32)) {
        return 2143289344u;
    }
    if _e33 {
        return (_e30 | 2139095040u);
    }
    if _e22 {
        return addend_bits_1;
    }
    let _e37 = (_e15 || _e19);
    if (_e37 && _e23) {
        return (_e30 & _e31);
    }
    if _e37 {
        return addend_bits_1;
    }
    let _e40 = (_e12 >> 23u);
    let _e41 = (_e40 != 0u);
    let _e44 = ((_e12 & 8388607u) | select(0u, 8388608u, _e41));
    let _e49 = (_e16 >> 23u);
    let _e50 = (_e49 != 0u);
    let _e53 = ((_e16 & 8388607u) | select(0u, 8388608u, _e50));
    let _e58 = (_e20 >> 23u);
    let _e59 = (_e58 != 0u);
    let _e62 = ((_e20 & 8388607u) | select(0u, 8388608u, _e59));
    let _e69 = (_e44 & 4095u);
    let _e70 = (_e44 >> 12u);
    let _e71 = (_e53 & 4095u);
    let _e72 = (_e53 >> 12u);
    let _e73 = (_e69 * _e71);
    let _e78 = (((_e69 * _e72) + (_e70 * _e71)) + (_e73 >> 12u));
    let _e81 = ((_e70 * _e72) + (_e78 >> 12u));
    stage_18 = (((_e73 & 4095u) | ((_e78 & 4095u) << 12u)) | (_e81 << 24u));
    let _e92 = stage_18;
    stage_19 = (_e81 >> 8u);
    let _e94 = stage_19;
    let _e107 = i32(select((31u - countLeadingZeros((_e92 | 1u))), (63u - countLeadingZeros((_e94 | 1u))), (_e94 != 0u)));
    let _e109 = (50i - _e107);
    let _e119 = (u32(min(max(_e109, 0i), 31i)) & 31u);
    let _e143 = (_e109 < 32i);
    stage_20 = select(0u, (_e92 << _e119), _e143);
    let _e147 = stage_20;
    stage_21 = select((_e92 << (u32(min(max((_e109 - 32i), 0i), 31i)) & 31u)), ((_e94 << _e119) | select(0u, (_e92 >> (u32(min(max((32i - _e109), 0i), 31i)) & 31u)), (_e109 > 0i))), _e143);
    let _e149 = stage_21;
    let _e151 = (((i32(select(1u, _e40, _e41)) - 150i) + (i32(select(1u, _e49, _e50)) - 150i)) + _e107);
    let _e164 = i32(select((31u - countLeadingZeros((_e62 | 1u))), (63u - countLeadingZeros((0u | 1u))), (0u != 0u)));
    let _e165 = (50i - _e164);
    let _e175 = (u32(min(max(_e165, 0i), 31i)) & 31u);
    let _e199 = (_e165 < 32i);
    stage_22 = select(0u, (_e62 << _e175), _e199);
    let _e203 = stage_22;
    stage_23 = select((_e62 << (u32(min(max((_e165 - 32i), 0i), 31i)) & 31u)), ((0u << _e175) | select(0u, (_e62 >> (u32(min(max((32i - _e165), 0i), 31i)) & 31u)), (_e165 > 0i))), _e199);
    let _e205 = stage_23;
    let _e207 = select(((i32(select(1u, _e58, _e59)) - 150i) + _e164), _e151, _e23);
    let _e216 = ((_e151 < _e207) || ((_e151 == _e207) && ((_e149 < _e205) || ((_e149 == _e205) && (_e147 < _e203)))));
    let _e217 = select(_e147, _e203, _e216);
    let _e218 = select(_e149, _e205, _e216);
    let _e219 = select(_e203, _e147, _e216);
    let _e220 = select(_e205, _e149, _e216);
    stage_24 = select(_e151, _e207, _e216);
    let _e225 = stage_24;
    stage_25 = select(_e207, _e151, _e216);
    let _e227 = stage_25;
    stage_26 = select(_e30, _e31, _e216);
    let _e229 = stage_26;
    stage_27 = (_e225 - _e227);
    let _e232 = stage_27;
    let _e244 = (u32(min(max(_e232, 0i), 31i)) & 31u);
    let _e272 = (u32(min(max((_e232 - 32i), 0i), 31i)) & 31u);
    let _e281 = (_e232 < 32i);
    let _e287 = (_e232 < 64i);
    let _e290 = (0i - _e232);
    let _e300 = (u32(min(max(_e290, 0i), 31i)) & 31u);
    let _e324 = (_e290 < 32i);
    let _e327 = (_e232 <= 0i);
    stage_28 = select(select(u32(((_e220 | _e219) != 0u)), select(((_e220 >> _e272) | u32((((_e220 & ((1u << _e272) - 1u)) | _e219) != 0u))), (((_e219 >> _e244) | select(0u, (_e220 << (u32(min(max((32i - _e232), 0i), 31i)) & 31u)), (_e232 > 0i))) | u32(((_e219 & ((1u << _e244) - 1u)) != 0u))), _e281), _e287), select(0u, (_e219 << _e300), _e324), _e327);
    let _e331 = stage_28;
    stage_29 = select(select(0u, select(0u, (_e220 >> _e244), _e281), _e287), select((_e219 << (u32(min(max((_e290 - 32i), 0i), 31i)) & 31u)), ((_e220 << _e300) | select(0u, (_e219 >> (u32(min(max((32i - _e290), 0i), 31i)) & 31u)), (_e290 > 0i))), _e324), _e327);
    let _e333 = stage_29;
    let _e334 = (_e217 + _e331);
    stage_30 = select(_e334, (_e217 - _e331), _e32);
    let _e347 = stage_30;
    stage_31 = select(((_e218 + _e333) + u32((_e334 < _e217))), ((_e218 - _e333) - u32((_e217 < _e331))), _e32);
    let _e349 = stage_31;
    if ((_e347 | _e349) == 0u) {
        return 0u;
    }
    let _e365 = (_e225 - 50i);
    let _e370 = max(((i32(select((31u - countLeadingZeros((_e347 | 1u))), (63u - countLeadingZeros((_e349 | 1u))), (_e349 != 0u))) + _e365) - 23i), -149i);
    stage_32 = _e370;
    let _e375 = stage_32;
    stage_33 = ((_e370 - _e365) - 3i);
    let _e377 = stage_33;
    let _e389 = (u32(min(max(_e377, 0i), 31i)) & 31u);
    let _e417 = (u32(min(max((_e377 - 32i), 0i), 31i)) & 31u);
    let _e426 = (_e377 < 32i);
    let _e432 = (_e377 < 64i);
    let _e435 = (0i - _e377);
    let _e445 = (u32(min(max(_e435, 0i), 31i)) & 31u);
    let _e469 = (_e435 < 32i);
    let _e472 = (_e377 <= 0i);
    stage_34 = select(select(u32(((_e349 | _e347) != 0u)), select(((_e349 >> _e417) | u32((((_e349 & ((1u << _e417) - 1u)) | _e347) != 0u))), (((_e347 >> _e389) | select(0u, (_e349 << (u32(min(max((32i - _e377), 0i), 31i)) & 31u)), (_e377 > 0i))) | u32(((_e347 & ((1u << _e389) - 1u)) != 0u))), _e426), _e432), select(0u, (_e347 << _e445), _e469), _e472);
    let _e476 = stage_34;
    stage_35 = select(select(0u, select(0u, (_e349 >> _e389), _e426), _e432), select((_e347 << (u32(min(max((_e435 - 32i), 0i), 31i)) & 31u)), ((_e349 << _e445) | select(0u, (_e347 >> (u32(min(max((32i - _e435), 0i), 31i)) & 31u)), (_e435 > 0i))), _e469), _e472);
    let _e481 = (_e476 >> 3u);
    let _e482 = (_e476 & 7u);
    let _e490 = (_e481 + u32(((_e482 > 4u) || ((_e482 == 4u) && ((_e481 & 1u) != 0u)))));
    let _e492 = (_e490 >= 16777216u);
    let _e494 = select(_e490, (_e490 >> 1u), _e492);
    let _e498 = ((_e375 + i32(_e492)) + 150i);
    if (_e498 >= 255i) {
        return (_e229 | 2139095040u);
    }
    return (_e229 | ((select(0u, u32(max(_e498, 0i)), (_e494 >= 8388608u)) << 23u) | (_e494 & 8388607u)));
}

fn gen__naga_fmaf_rd(left_bits_2: u32, right_bits_2: u32, addend_bits_2: u32) -> u32 {
    var stage_36: u32;
    var stage_37: u32;
    var stage_38: u32;
    var stage_39: u32;
    var stage_40: u32;
    var stage_41: u32;
    var stage_42: i32;
    var stage_43: i32;
    var stage_44: u32;
    var stage_45: i32;
    var stage_46: u32;
    var stage_47: u32;
    var stage_48: u32;
    var stage_49: u32;
    var stage_50: i32;
    var stage_51: i32;
    var stage_52: u32;
    var stage_53: u32;

    let _e12 = (left_bits_2 & 2147483647u);
    let _e14 = (_e12 == 2139095040u);
    let _e15 = (_e12 == 0u);
    let _e16 = (right_bits_2 & 2147483647u);
    let _e18 = (_e16 == 2139095040u);
    let _e19 = (_e16 == 0u);
    let _e20 = (addend_bits_2 & 2147483647u);
    let _e22 = (_e20 == 2139095040u);
    let _e23 = (_e20 == 0u);
    if (((_e12 > 2139095040u) || (_e16 > 2139095040u)) || (_e20 > 2139095040u)) {
        return 2143289344u;
    }
    if ((_e15 && _e18) || (_e19 && _e14)) {
        return 2143289344u;
    }
    let _e30 = ((left_bits_2 ^ right_bits_2) & 2147483648u);
    let _e31 = (addend_bits_2 & 2147483648u);
    let _e32 = (_e30 != _e31);
    let _e33 = (_e14 || _e18);
    if (_e33 && (_e22 && _e32)) {
        return 2143289344u;
    }
    if _e33 {
        return (_e30 | 2139095040u);
    }
    if _e22 {
        return addend_bits_2;
    }
    let _e37 = (_e15 || _e19);
    if (_e37 && _e23) {
        return (_e30 | _e31);
    }
    if _e37 {
        return addend_bits_2;
    }
    let _e40 = (_e12 >> 23u);
    let _e41 = (_e40 != 0u);
    let _e44 = ((_e12 & 8388607u) | select(0u, 8388608u, _e41));
    let _e49 = (_e16 >> 23u);
    let _e50 = (_e49 != 0u);
    let _e53 = ((_e16 & 8388607u) | select(0u, 8388608u, _e50));
    let _e58 = (_e20 >> 23u);
    let _e59 = (_e58 != 0u);
    let _e62 = ((_e20 & 8388607u) | select(0u, 8388608u, _e59));
    let _e69 = (_e44 & 4095u);
    let _e70 = (_e44 >> 12u);
    let _e71 = (_e53 & 4095u);
    let _e72 = (_e53 >> 12u);
    let _e73 = (_e69 * _e71);
    let _e78 = (((_e69 * _e72) + (_e70 * _e71)) + (_e73 >> 12u));
    let _e81 = ((_e70 * _e72) + (_e78 >> 12u));
    stage_36 = (((_e73 & 4095u) | ((_e78 & 4095u) << 12u)) | (_e81 << 24u));
    let _e92 = stage_36;
    stage_37 = (_e81 >> 8u);
    let _e94 = stage_37;
    let _e107 = i32(select((31u - countLeadingZeros((_e92 | 1u))), (63u - countLeadingZeros((_e94 | 1u))), (_e94 != 0u)));
    let _e109 = (50i - _e107);
    let _e119 = (u32(min(max(_e109, 0i), 31i)) & 31u);
    let _e143 = (_e109 < 32i);
    stage_38 = select(0u, (_e92 << _e119), _e143);
    let _e147 = stage_38;
    stage_39 = select((_e92 << (u32(min(max((_e109 - 32i), 0i), 31i)) & 31u)), ((_e94 << _e119) | select(0u, (_e92 >> (u32(min(max((32i - _e109), 0i), 31i)) & 31u)), (_e109 > 0i))), _e143);
    let _e149 = stage_39;
    let _e151 = (((i32(select(1u, _e40, _e41)) - 150i) + (i32(select(1u, _e49, _e50)) - 150i)) + _e107);
    let _e164 = i32(select((31u - countLeadingZeros((_e62 | 1u))), (63u - countLeadingZeros((0u | 1u))), (0u != 0u)));
    let _e165 = (50i - _e164);
    let _e175 = (u32(min(max(_e165, 0i), 31i)) & 31u);
    let _e199 = (_e165 < 32i);
    stage_40 = select(0u, (_e62 << _e175), _e199);
    let _e203 = stage_40;
    stage_41 = select((_e62 << (u32(min(max((_e165 - 32i), 0i), 31i)) & 31u)), ((0u << _e175) | select(0u, (_e62 >> (u32(min(max((32i - _e165), 0i), 31i)) & 31u)), (_e165 > 0i))), _e199);
    let _e205 = stage_41;
    let _e207 = select(((i32(select(1u, _e58, _e59)) - 150i) + _e164), _e151, _e23);
    let _e216 = ((_e151 < _e207) || ((_e151 == _e207) && ((_e149 < _e205) || ((_e149 == _e205) && (_e147 < _e203)))));
    let _e217 = select(_e147, _e203, _e216);
    let _e218 = select(_e149, _e205, _e216);
    let _e219 = select(_e203, _e147, _e216);
    let _e220 = select(_e205, _e149, _e216);
    stage_42 = select(_e151, _e207, _e216);
    let _e225 = stage_42;
    stage_43 = select(_e207, _e151, _e216);
    let _e227 = stage_43;
    stage_44 = select(_e30, _e31, _e216);
    let _e229 = stage_44;
    stage_45 = (_e225 - _e227);
    let _e232 = stage_45;
    let _e244 = (u32(min(max(_e232, 0i), 31i)) & 31u);
    let _e272 = (u32(min(max((_e232 - 32i), 0i), 31i)) & 31u);
    let _e281 = (_e232 < 32i);
    let _e287 = (_e232 < 64i);
    let _e290 = (0i - _e232);
    let _e300 = (u32(min(max(_e290, 0i), 31i)) & 31u);
    let _e324 = (_e290 < 32i);
    let _e327 = (_e232 <= 0i);
    stage_46 = select(select(u32(((_e220 | _e219) != 0u)), select(((_e220 >> _e272) | u32((((_e220 & ((1u << _e272) - 1u)) | _e219) != 0u))), (((_e219 >> _e244) | select(0u, (_e220 << (u32(min(max((32i - _e232), 0i), 31i)) & 31u)), (_e232 > 0i))) | u32(((_e219 & ((1u << _e244) - 1u)) != 0u))), _e281), _e287), select(0u, (_e219 << _e300), _e324), _e327);
    let _e331 = stage_46;
    stage_47 = select(select(0u, select(0u, (_e220 >> _e244), _e281), _e287), select((_e219 << (u32(min(max((_e290 - 32i), 0i), 31i)) & 31u)), ((_e220 << _e300) | select(0u, (_e219 >> (u32(min(max((32i - _e290), 0i), 31i)) & 31u)), (_e290 > 0i))), _e324), _e327);
    let _e333 = stage_47;
    let _e334 = (_e217 + _e331);
    stage_48 = select(_e334, (_e217 - _e331), _e32);
    let _e347 = stage_48;
    stage_49 = select(((_e218 + _e333) + u32((_e334 < _e217))), ((_e218 - _e333) - u32((_e217 < _e331))), _e32);
    let _e349 = stage_49;
    if ((_e347 | _e349) == 0u) {
        return 2147483648u;
    }
    let _e365 = (_e225 - 50i);
    let _e370 = max(((i32(select((31u - countLeadingZeros((_e347 | 1u))), (63u - countLeadingZeros((_e349 | 1u))), (_e349 != 0u))) + _e365) - 23i), -149i);
    stage_50 = _e370;
    let _e375 = stage_50;
    stage_51 = ((_e370 - _e365) - 3i);
    let _e377 = stage_51;
    let _e389 = (u32(min(max(_e377, 0i), 31i)) & 31u);
    let _e417 = (u32(min(max((_e377 - 32i), 0i), 31i)) & 31u);
    let _e426 = (_e377 < 32i);
    let _e432 = (_e377 < 64i);
    let _e435 = (0i - _e377);
    let _e445 = (u32(min(max(_e435, 0i), 31i)) & 31u);
    let _e469 = (_e435 < 32i);
    let _e472 = (_e377 <= 0i);
    stage_52 = select(select(u32(((_e349 | _e347) != 0u)), select(((_e349 >> _e417) | u32((((_e349 & ((1u << _e417) - 1u)) | _e347) != 0u))), (((_e347 >> _e389) | select(0u, (_e349 << (u32(min(max((32i - _e377), 0i), 31i)) & 31u)), (_e377 > 0i))) | u32(((_e347 & ((1u << _e389) - 1u)) != 0u))), _e426), _e432), select(0u, (_e347 << _e445), _e469), _e472);
    let _e476 = stage_52;
    stage_53 = select(select(0u, select(0u, (_e349 >> _e389), _e426), _e432), select((_e347 << (u32(min(max((_e435 - 32i), 0i), 31i)) & 31u)), ((_e349 << _e445) | select(0u, (_e347 >> (u32(min(max((32i - _e435), 0i), 31i)) & 31u)), (_e435 > 0i))), _e469), _e472);
    let _e479 = (_e229 != 0u);
    let _e486 = ((_e476 >> 3u) + u32((_e479 && ((_e476 & 7u) > 0u))));
    let _e488 = (_e486 >= 16777216u);
    let _e490 = select(_e486, (_e486 >> 1u), _e488);
    let _e494 = ((_e375 + i32(_e488)) + 150i);
    if (_e494 >= 255i) {
        return (_e229 | select(2139095039u, 2139095040u, _e479));
    }
    return (_e229 | ((select(0u, u32(max(_e494, 0i)), (_e490 >= 8388608u)) << 23u) | (_e490 & 8388607u)));
}

fn gen__naga_fmaf_ru(left_bits_3: u32, right_bits_3: u32, addend_bits_3: u32) -> u32 {
    var stage_54: u32;
    var stage_55: u32;
    var stage_56: u32;
    var stage_57: u32;
    var stage_58: u32;
    var stage_59: u32;
    var stage_60: i32;
    var stage_61: i32;
    var stage_62: u32;
    var stage_63: i32;
    var stage_64: u32;
    var stage_65: u32;
    var stage_66: u32;
    var stage_67: u32;
    var stage_68: i32;
    var stage_69: i32;
    var stage_70: u32;
    var stage_71: u32;

    let _e12 = (left_bits_3 & 2147483647u);
    let _e14 = (_e12 == 2139095040u);
    let _e15 = (_e12 == 0u);
    let _e16 = (right_bits_3 & 2147483647u);
    let _e18 = (_e16 == 2139095040u);
    let _e19 = (_e16 == 0u);
    let _e20 = (addend_bits_3 & 2147483647u);
    let _e22 = (_e20 == 2139095040u);
    let _e23 = (_e20 == 0u);
    if (((_e12 > 2139095040u) || (_e16 > 2139095040u)) || (_e20 > 2139095040u)) {
        return 2143289344u;
    }
    if ((_e15 && _e18) || (_e19 && _e14)) {
        return 2143289344u;
    }
    let _e30 = ((left_bits_3 ^ right_bits_3) & 2147483648u);
    let _e31 = (addend_bits_3 & 2147483648u);
    let _e32 = (_e30 != _e31);
    let _e33 = (_e14 || _e18);
    if (_e33 && (_e22 && _e32)) {
        return 2143289344u;
    }
    if _e33 {
        return (_e30 | 2139095040u);
    }
    if _e22 {
        return addend_bits_3;
    }
    let _e37 = (_e15 || _e19);
    if (_e37 && _e23) {
        return (_e30 & _e31);
    }
    if _e37 {
        return addend_bits_3;
    }
    let _e40 = (_e12 >> 23u);
    let _e41 = (_e40 != 0u);
    let _e44 = ((_e12 & 8388607u) | select(0u, 8388608u, _e41));
    let _e49 = (_e16 >> 23u);
    let _e50 = (_e49 != 0u);
    let _e53 = ((_e16 & 8388607u) | select(0u, 8388608u, _e50));
    let _e58 = (_e20 >> 23u);
    let _e59 = (_e58 != 0u);
    let _e62 = ((_e20 & 8388607u) | select(0u, 8388608u, _e59));
    let _e69 = (_e44 & 4095u);
    let _e70 = (_e44 >> 12u);
    let _e71 = (_e53 & 4095u);
    let _e72 = (_e53 >> 12u);
    let _e73 = (_e69 * _e71);
    let _e78 = (((_e69 * _e72) + (_e70 * _e71)) + (_e73 >> 12u));
    let _e81 = ((_e70 * _e72) + (_e78 >> 12u));
    stage_54 = (((_e73 & 4095u) | ((_e78 & 4095u) << 12u)) | (_e81 << 24u));
    let _e92 = stage_54;
    stage_55 = (_e81 >> 8u);
    let _e94 = stage_55;
    let _e107 = i32(select((31u - countLeadingZeros((_e92 | 1u))), (63u - countLeadingZeros((_e94 | 1u))), (_e94 != 0u)));
    let _e109 = (50i - _e107);
    let _e119 = (u32(min(max(_e109, 0i), 31i)) & 31u);
    let _e143 = (_e109 < 32i);
    stage_56 = select(0u, (_e92 << _e119), _e143);
    let _e147 = stage_56;
    stage_57 = select((_e92 << (u32(min(max((_e109 - 32i), 0i), 31i)) & 31u)), ((_e94 << _e119) | select(0u, (_e92 >> (u32(min(max((32i - _e109), 0i), 31i)) & 31u)), (_e109 > 0i))), _e143);
    let _e149 = stage_57;
    let _e151 = (((i32(select(1u, _e40, _e41)) - 150i) + (i32(select(1u, _e49, _e50)) - 150i)) + _e107);
    let _e164 = i32(select((31u - countLeadingZeros((_e62 | 1u))), (63u - countLeadingZeros((0u | 1u))), (0u != 0u)));
    let _e165 = (50i - _e164);
    let _e175 = (u32(min(max(_e165, 0i), 31i)) & 31u);
    let _e199 = (_e165 < 32i);
    stage_58 = select(0u, (_e62 << _e175), _e199);
    let _e203 = stage_58;
    stage_59 = select((_e62 << (u32(min(max((_e165 - 32i), 0i), 31i)) & 31u)), ((0u << _e175) | select(0u, (_e62 >> (u32(min(max((32i - _e165), 0i), 31i)) & 31u)), (_e165 > 0i))), _e199);
    let _e205 = stage_59;
    let _e207 = select(((i32(select(1u, _e58, _e59)) - 150i) + _e164), _e151, _e23);
    let _e216 = ((_e151 < _e207) || ((_e151 == _e207) && ((_e149 < _e205) || ((_e149 == _e205) && (_e147 < _e203)))));
    let _e217 = select(_e147, _e203, _e216);
    let _e218 = select(_e149, _e205, _e216);
    let _e219 = select(_e203, _e147, _e216);
    let _e220 = select(_e205, _e149, _e216);
    stage_60 = select(_e151, _e207, _e216);
    let _e225 = stage_60;
    stage_61 = select(_e207, _e151, _e216);
    let _e227 = stage_61;
    stage_62 = select(_e30, _e31, _e216);
    let _e229 = stage_62;
    stage_63 = (_e225 - _e227);
    let _e232 = stage_63;
    let _e244 = (u32(min(max(_e232, 0i), 31i)) & 31u);
    let _e272 = (u32(min(max((_e232 - 32i), 0i), 31i)) & 31u);
    let _e281 = (_e232 < 32i);
    let _e287 = (_e232 < 64i);
    let _e290 = (0i - _e232);
    let _e300 = (u32(min(max(_e290, 0i), 31i)) & 31u);
    let _e324 = (_e290 < 32i);
    let _e327 = (_e232 <= 0i);
    stage_64 = select(select(u32(((_e220 | _e219) != 0u)), select(((_e220 >> _e272) | u32((((_e220 & ((1u << _e272) - 1u)) | _e219) != 0u))), (((_e219 >> _e244) | select(0u, (_e220 << (u32(min(max((32i - _e232), 0i), 31i)) & 31u)), (_e232 > 0i))) | u32(((_e219 & ((1u << _e244) - 1u)) != 0u))), _e281), _e287), select(0u, (_e219 << _e300), _e324), _e327);
    let _e331 = stage_64;
    stage_65 = select(select(0u, select(0u, (_e220 >> _e244), _e281), _e287), select((_e219 << (u32(min(max((_e290 - 32i), 0i), 31i)) & 31u)), ((_e220 << _e300) | select(0u, (_e219 >> (u32(min(max((32i - _e290), 0i), 31i)) & 31u)), (_e290 > 0i))), _e324), _e327);
    let _e333 = stage_65;
    let _e334 = (_e217 + _e331);
    stage_66 = select(_e334, (_e217 - _e331), _e32);
    let _e347 = stage_66;
    stage_67 = select(((_e218 + _e333) + u32((_e334 < _e217))), ((_e218 - _e333) - u32((_e217 < _e331))), _e32);
    let _e349 = stage_67;
    if ((_e347 | _e349) == 0u) {
        return 0u;
    }
    let _e365 = (_e225 - 50i);
    let _e370 = max(((i32(select((31u - countLeadingZeros((_e347 | 1u))), (63u - countLeadingZeros((_e349 | 1u))), (_e349 != 0u))) + _e365) - 23i), -149i);
    stage_68 = _e370;
    let _e375 = stage_68;
    stage_69 = ((_e370 - _e365) - 3i);
    let _e377 = stage_69;
    let _e389 = (u32(min(max(_e377, 0i), 31i)) & 31u);
    let _e417 = (u32(min(max((_e377 - 32i), 0i), 31i)) & 31u);
    let _e426 = (_e377 < 32i);
    let _e432 = (_e377 < 64i);
    let _e435 = (0i - _e377);
    let _e445 = (u32(min(max(_e435, 0i), 31i)) & 31u);
    let _e469 = (_e435 < 32i);
    let _e472 = (_e377 <= 0i);
    stage_70 = select(select(u32(((_e349 | _e347) != 0u)), select(((_e349 >> _e417) | u32((((_e349 & ((1u << _e417) - 1u)) | _e347) != 0u))), (((_e347 >> _e389) | select(0u, (_e349 << (u32(min(max((32i - _e377), 0i), 31i)) & 31u)), (_e377 > 0i))) | u32(((_e347 & ((1u << _e389) - 1u)) != 0u))), _e426), _e432), select(0u, (_e347 << _e445), _e469), _e472);
    let _e476 = stage_70;
    stage_71 = select(select(0u, select(0u, (_e349 >> _e389), _e426), _e432), select((_e347 << (u32(min(max((_e435 - 32i), 0i), 31i)) & 31u)), ((_e349 << _e445) | select(0u, (_e347 >> (u32(min(max((32i - _e435), 0i), 31i)) & 31u)), (_e435 > 0i))), _e469), _e472);
    let _e479 = (_e229 == 0u);
    let _e486 = ((_e476 >> 3u) + u32((_e479 && ((_e476 & 7u) > 0u))));
    let _e488 = (_e486 >= 16777216u);
    let _e490 = select(_e486, (_e486 >> 1u), _e488);
    let _e494 = ((_e375 + i32(_e488)) + 150i);
    if (_e494 >= 255i) {
        return (_e229 | select(2139095039u, 2139095040u, _e479));
    }
    return (_e229 | ((select(0u, u32(max(_e494, 0i)), (_e490 >= 8388608u)) << 23u) | (_e490 & 8388607u)));
}

@compute @workgroup_size(32, 1, 1)
fn fused_round_zero(@builtin(local_invocation_id) threadIdx: vec3<u32>, @builtin(workgroup_id) blockIdx: vec3<u32>) {
    var cursor: i32;
    var local: bool;
    var local_1: bool;
    var local_2: f32;
    var directed_cursor: i32;
    var pair_first: vec2<f32>;
    var pair_second: vec2<f32>;
    var pair_third: vec2<f32>;
    var pair_rn: vec2<f32>;
    var pair_rz: vec2<f32>;
    var pair_rd: vec2<f32>;
    var pair_ru: vec2<f32>;
    var value: vec2<f32>;
    var value_1: vec2<f32>;
    var value_2: vec2<f32>;
    var value_3: vec2<f32>;
    var value_4: vec2<f32>;
    var value_5: vec2<f32>;
    var value_6: vec2<f32>;
    var value_7: vec2<f32>;
    var value_8: vec2<f32>;
    var value_9: vec2<f32>;
    var value_10: vec2<f32>;
    var value_11: vec2<f32>;

    let index = (threadIdx.x + (blockIdx.x * 32u));
    if (index >= 4096u) {
        return;
    }
    let base = (4u + (index * 34u));
    let _e18 = input[u32((index * 3u))];
    let first_2 = bitcast<f32>(_e18);
    let _e26 = input[u32(((index * 3u) + 1u))];
    let second_2 = bitcast<f32>(_e26);
    let _e34 = input[u32(((index * 3u) + 2u))];
    let third_2 = bitcast<f32>(_e34);
    let _e39 = gen__naga_fmaf_rz(bitcast<u32>(first_2), bitcast<u32>(second_2), bitcast<u32>(third_2));
    output[base] = bitcast<u32>(bitcast<f32>(_e39));
    let _e44 = truncate_fused(first_2, second_2, third_2);
    output[u32((base + 1u))] = bitcast<u32>(_e44);
    cursor = 0i;
    let _e54 = cursor;
    cursor = (_e54 + 1i);
    let _e61 = input[u32(((index * 3u) + u32(_e54)))];
    let _e65 = cursor;
    cursor = (_e65 + 1i);
    let _e72 = input[u32(((index * 3u) + u32(_e65)))];
    let _e76 = cursor;
    cursor = (_e76 + 1i);
    let _e83 = input[u32(((index * 3u) + u32(_e76)))];
    let _e85 = truncate_fused(bitcast<f32>(_e61), bitcast<f32>(_e72), bitcast<f32>(_e83));
    output[u32((base + 2u))] = bitcast<u32>(_e85);
    local = false;
    if false {
        let _e93 = cursor;
        cursor = (_e93 + 1i);
        let _e100 = gen__naga_fmaf_rz(bitcast<u32>(f32(_e93)), bitcast<u32>(first_2), bitcast<u32>(second_2));
        let _e103 = gen__naga_fabsf(bitcast<u32>(bitcast<f32>(_e100)));
        local = (_e103 != 0u);
    }
    local_1 = true;
    if true {
    } else {
        let _e108 = cursor;
        cursor = (_e108 + 1i);
        let _e115 = gen__naga_fmaf_rz(bitcast<u32>(first_2), bitcast<u32>(f32(_e108)), bitcast<u32>(second_2));
        let _e118 = gen__naga_fabsf(bitcast<u32>(bitcast<f32>(_e115)));
        local_1 = (_e118 != 0u);
    }
    let _e121 = cursor;
    output[u32((base + 3u))] = u32(_e121);
    let _e135 = gen__naga_fmaf_rz(bitcast<u32>(-(0f)), bitcast<u32>(1f), bitcast<u32>(-(0f)));
    output[u32((base + 4u))] = bitcast<u32>(bitcast<f32>(_e135));
    let _e149 = gen__naga_fmaf_rz(bitcast<u32>(-(0f)), bitcast<u32>(1f), bitcast<u32>(0f));
    output[u32((base + 5u))] = bitcast<u32>(bitcast<f32>(_e149));
    let _e162 = truncate_fused(f32(2i), f32(3u), f32(4i));
    output[u32((base + 6u))] = bitcast<u32>(_e162);
    let _e171 = _fmaf_rz(true, false, true);
    output[u32((base + 7u))] = u32(_e171);
    if true {
        let _e181 = gen__naga_fmaf_rz(bitcast<u32>(first_2), bitcast<u32>(second_2), bitcast<u32>(third_2));
        local_2 = bitcast<f32>(_e181);
    } else {
        let _e184 = cursor;
        cursor = (_e184 + 1i);
        let _e191 = gen__naga_fmaf_rz(bitcast<u32>(f32(_e184)), bitcast<u32>(first_2), bitcast<u32>(second_2));
        local_2 = bitcast<f32>(_e191);
    }
    let _e195 = local_2;
    output[u32((base + 8u))] = bitcast<u32>(_e195);
    let _e204 = gen__naga_fmaf_rn(bitcast<u32>(first_2), bitcast<u32>(second_2), bitcast<u32>(third_2));
    output[u32((base + 9u))] = bitcast<u32>(bitcast<f32>(_e204));
    directed_cursor = 0i;
    let _e215 = directed_cursor;
    directed_cursor = (_e215 + 1i);
    let _e222 = input[u32(((index * 3u) + u32(_e215)))];
    let _e226 = directed_cursor;
    directed_cursor = (_e226 + 1i);
    let _e233 = input[u32(((index * 3u) + u32(_e226)))];
    let _e237 = directed_cursor;
    directed_cursor = (_e237 + 1i);
    let _e244 = input[u32(((index * 3u) + u32(_e237)))];
    let _e249 = gen__naga_fmaf_rd(bitcast<u32>(bitcast<f32>(_e222)), bitcast<u32>(bitcast<f32>(_e233)), bitcast<u32>(bitcast<f32>(_e244)));
    output[u32((base + 10u))] = bitcast<u32>(bitcast<f32>(_e249));
    let _e256 = directed_cursor;
    output[u32((base + 11u))] = u32(_e256);
    directed_cursor = 0i;
    let _e265 = directed_cursor;
    directed_cursor = (_e265 + 1i);
    let _e272 = input[u32(((index * 3u) + u32(_e265)))];
    let _e276 = directed_cursor;
    directed_cursor = (_e276 + 1i);
    let _e283 = input[u32(((index * 3u) + u32(_e276)))];
    let _e287 = directed_cursor;
    directed_cursor = (_e287 + 1i);
    let _e294 = input[u32(((index * 3u) + u32(_e287)))];
    let _e299 = gen__naga_fmaf_ru(bitcast<u32>(bitcast<f32>(_e272)), bitcast<u32>(bitcast<f32>(_e283)), bitcast<u32>(bitcast<f32>(_e294)));
    output[u32((base + 12u))] = bitcast<u32>(bitcast<f32>(_e299));
    let _e306 = directed_cursor;
    output[u32((base + 13u))] = u32(_e306);
    directed_cursor = 0i;
    let _e315 = directed_cursor;
    directed_cursor = (_e315 + 1i);
    let _e322 = input[u32(((index * 3u) + u32(_e315)))];
    let _e326 = directed_cursor;
    directed_cursor = (_e326 + 1i);
    let _e333 = input[u32(((index * 3u) + u32(_e326)))];
    let _e337 = directed_cursor;
    directed_cursor = (_e337 + 1i);
    let _e344 = input[u32(((index * 3u) + u32(_e337)))];
    let _e349 = gen__naga_fmaf_rn(bitcast<u32>(bitcast<f32>(_e322)), bitcast<u32>(bitcast<f32>(_e333)), bitcast<u32>(bitcast<f32>(_e344)));
    output[u32((base + 14u))] = bitcast<u32>(bitcast<f32>(_e349));
    let _e356 = directed_cursor;
    output[u32((base + 15u))] = u32(_e356);
    directed_cursor = 0i;
    let _e365 = directed_cursor;
    directed_cursor = (_e365 + 1i);
    let _e372 = input[u32(((index * 3u) + u32(_e365)))];
    let _e376 = directed_cursor;
    directed_cursor = (_e376 + 1i);
    let _e383 = input[u32(((index * 3u) + u32(_e376)))];
    let _e387 = directed_cursor;
    directed_cursor = (_e387 + 1i);
    let _e394 = input[u32(((index * 3u) + u32(_e387)))];
    let _e399 = gen__naga_fmaf_rz(bitcast<u32>(bitcast<f32>(_e372)), bitcast<u32>(bitcast<f32>(_e383)), bitcast<u32>(bitcast<f32>(_e394)));
    output[u32((base + 16u))] = bitcast<u32>(bitcast<f32>(_e399));
    let _e406 = directed_cursor;
    output[u32((base + 17u))] = u32(_e406);
    directed_cursor = 0i;
    let _e415 = directed_cursor;
    directed_cursor = (_e415 + 1i);
    let _e422 = input[u32(((index * 3u) + u32(_e415)))];
    let _e426 = directed_cursor;
    directed_cursor = (_e426 + 1i);
    let _e433 = input[u32(((index * 3u) + u32(_e426)))];
    let _e437 = directed_cursor;
    directed_cursor = (_e437 + 1i);
    let _e444 = input[u32(((index * 3u) + u32(_e437)))];
    let _e449 = gen__naga_fmaf_rd(bitcast<u32>(bitcast<f32>(_e422)), bitcast<u32>(bitcast<f32>(_e433)), bitcast<u32>(bitcast<f32>(_e444)));
    output[u32((base + 18u))] = bitcast<u32>(bitcast<f32>(_e449));
    let _e456 = directed_cursor;
    output[u32((base + 19u))] = u32(_e456);
    directed_cursor = 0i;
    let _e465 = directed_cursor;
    directed_cursor = (_e465 + 1i);
    let _e472 = input[u32(((index * 3u) + u32(_e465)))];
    let _e476 = directed_cursor;
    directed_cursor = (_e476 + 1i);
    let _e483 = input[u32(((index * 3u) + u32(_e476)))];
    let _e487 = directed_cursor;
    directed_cursor = (_e487 + 1i);
    let _e494 = input[u32(((index * 3u) + u32(_e487)))];
    let _e499 = gen__naga_fmaf_ru(bitcast<u32>(bitcast<f32>(_e472)), bitcast<u32>(bitcast<f32>(_e483)), bitcast<u32>(bitcast<f32>(_e494)));
    output[u32((base + 20u))] = bitcast<u32>(bitcast<f32>(_e499));
    let _e506 = directed_cursor;
    output[u32((base + 21u))] = u32(_e506);
    let other = (index ^ 1u);
    let _e518 = input[u32((other * 3u))];
    pair_first = vec2<f32>(first_2, bitcast<f32>(_e518));
    let _e528 = input[u32(((other * 3u) + 1u))];
    pair_second = vec2<f32>(second_2, bitcast<f32>(_e528));
    let _e538 = input[u32(((other * 3u) + 2u))];
    pair_third = vec2<f32>(third_2, bitcast<f32>(_e538));
    directed_cursor = 0i;
    let _e543 = pair_first;
    value = vec2<f32>();
    value = _e543;
    let _e547 = directed_cursor;
    directed_cursor = (_e547 + 1i);
    let _e550 = value;
    let _e551 = pair_second;
    value_1 = vec2<f32>();
    value_1 = _e551;
    let _e555 = directed_cursor;
    directed_cursor = (_e555 + 1i);
    let _e558 = value_1;
    let _e559 = pair_third;
    value_2 = vec2<f32>();
    value_2 = _e559;
    let _e563 = directed_cursor;
    directed_cursor = (_e563 + 1i);
    let _e566 = value_2;
    let _e573 = gen__naga_fmaf_rn(bitcast<u32>(_e550.x), bitcast<u32>(_e558.x), bitcast<u32>(_e566.x));
    let _e581 = gen__naga_fmaf_rn(bitcast<u32>(_e550.y), bitcast<u32>(_e558.y), bitcast<u32>(_e566.y));
    pair_rn = vec2<f32>(bitcast<f32>(_e573), bitcast<f32>(_e581));
    let _e586 = pair_rn.x;
    output[u32((base + 22u))] = bitcast<u32>(_e586);
    let _e593 = pair_rn.y;
    output[u32((base + 23u))] = bitcast<u32>(_e593);
    let _e599 = directed_cursor;
    output[u32((base + 24u))] = u32(_e599);
    directed_cursor = 0i;
    let _e606 = pair_first;
    value_3 = vec2<f32>();
    value_3 = _e606;
    let _e610 = directed_cursor;
    directed_cursor = (_e610 + 1i);
    let _e613 = value_3;
    let _e614 = pair_second;
    value_4 = vec2<f32>();
    value_4 = _e614;
    let _e618 = directed_cursor;
    directed_cursor = (_e618 + 1i);
    let _e621 = value_4;
    let _e622 = pair_third;
    value_5 = vec2<f32>();
    value_5 = _e622;
    let _e626 = directed_cursor;
    directed_cursor = (_e626 + 1i);
    let _e629 = value_5;
    let _e636 = gen__naga_fmaf_rz(bitcast<u32>(_e613.x), bitcast<u32>(_e621.x), bitcast<u32>(_e629.x));
    let _e644 = gen__naga_fmaf_rz(bitcast<u32>(_e613.y), bitcast<u32>(_e621.y), bitcast<u32>(_e629.y));
    pair_rz = vec2<f32>(bitcast<f32>(_e636), bitcast<f32>(_e644));
    let _e649 = pair_rz.x;
    output[u32((base + 25u))] = bitcast<u32>(_e649);
    let _e656 = pair_rz.y;
    output[u32((base + 26u))] = bitcast<u32>(_e656);
    let _e662 = directed_cursor;
    output[u32((base + 27u))] = u32(_e662);
    directed_cursor = 0i;
    let _e669 = pair_first;
    value_6 = vec2<f32>();
    value_6 = _e669;
    let _e673 = directed_cursor;
    directed_cursor = (_e673 + 1i);
    let _e676 = value_6;
    let _e677 = pair_second;
    value_7 = vec2<f32>();
    value_7 = _e677;
    let _e681 = directed_cursor;
    directed_cursor = (_e681 + 1i);
    let _e684 = value_7;
    let _e685 = pair_third;
    value_8 = vec2<f32>();
    value_8 = _e685;
    let _e689 = directed_cursor;
    directed_cursor = (_e689 + 1i);
    let _e692 = value_8;
    let _e699 = gen__naga_fmaf_rd(bitcast<u32>(_e676.x), bitcast<u32>(_e684.x), bitcast<u32>(_e692.x));
    let _e707 = gen__naga_fmaf_rd(bitcast<u32>(_e676.y), bitcast<u32>(_e684.y), bitcast<u32>(_e692.y));
    pair_rd = vec2<f32>(bitcast<f32>(_e699), bitcast<f32>(_e707));
    let _e712 = pair_rd.x;
    output[u32((base + 28u))] = bitcast<u32>(_e712);
    let _e719 = pair_rd.y;
    output[u32((base + 29u))] = bitcast<u32>(_e719);
    let _e725 = directed_cursor;
    output[u32((base + 30u))] = u32(_e725);
    directed_cursor = 0i;
    let _e732 = pair_first;
    value_9 = vec2<f32>();
    value_9 = _e732;
    let _e736 = directed_cursor;
    directed_cursor = (_e736 + 1i);
    let _e739 = value_9;
    let _e740 = pair_second;
    value_10 = vec2<f32>();
    value_10 = _e740;
    let _e744 = directed_cursor;
    directed_cursor = (_e744 + 1i);
    let _e747 = value_10;
    let _e748 = pair_third;
    value_11 = vec2<f32>();
    value_11 = _e748;
    let _e752 = directed_cursor;
    directed_cursor = (_e752 + 1i);
    let _e755 = value_11;
    let _e762 = gen__naga_fmaf_ru(bitcast<u32>(_e739.x), bitcast<u32>(_e747.x), bitcast<u32>(_e755.x));
    let _e770 = gen__naga_fmaf_ru(bitcast<u32>(_e739.y), bitcast<u32>(_e747.y), bitcast<u32>(_e755.y));
    pair_ru = vec2<f32>(bitcast<f32>(_e762), bitcast<f32>(_e770));
    let _e775 = pair_ru.x;
    output[u32((base + 31u))] = bitcast<u32>(_e775);
    let _e782 = pair_ru.y;
    output[u32((base + 32u))] = bitcast<u32>(_e782);
    let _e788 = directed_cursor;
    output[u32((base + 33u))] = u32(_e788);
}
