#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 32, local_size_y = 1, local_size_z = 1) in;

layout(std430) readonly buffer type_5_block_0Compute { uint _group_0_binding_0_cs[]; };

layout(std430) buffer type_5_block_1Compute { uint _group_0_binding_1_cs[]; };


uint _naga_fmaf_rz(uint left_bits, uint right_bits, uint addend_bits) {
    uint stage = 0u;
    uint stage_1 = 0u;
    uint stage_2 = 0u;
    uint stage_3 = 0u;
    uint stage_4 = 0u;
    uint stage_5 = 0u;
    int stage_6 = 0;
    int stage_7 = 0;
    uint stage_8 = 0u;
    int stage_9 = 0;
    uint stage_10 = 0u;
    uint stage_11 = 0u;
    uint stage_12 = 0u;
    uint stage_13 = 0u;
    int stage_14 = 0;
    int stage_15 = 0;
    uint stage_16 = 0u;
    uint stage_17 = 0u;
    uint _e12 = (left_bits & 2147483647u);
    bool _e14 = (_e12 == 2139095040u);
    bool _e15 = (_e12 == 0u);
    uint _e16 = (right_bits & 2147483647u);
    bool _e18 = (_e16 == 2139095040u);
    bool _e19 = (_e16 == 0u);
    uint _e20 = (addend_bits & 2147483647u);
    bool _e22 = (_e20 == 2139095040u);
    bool _e23 = (_e20 == 0u);
    if ((((_e12 > 2139095040u) || (_e16 > 2139095040u)) || (_e20 > 2139095040u))) {
        return 2143289344u;
    }
    if (((_e15 && _e18) || (_e19 && _e14))) {
        return 2143289344u;
    }
    uint _e30 = ((left_bits ^ right_bits) & 2147483648u);
    uint _e31 = (addend_bits & 2147483648u);
    bool _e32 = (_e30 != _e31);
    bool _e33 = (_e14 || _e18);
    if ((_e33 && (_e22 && _e32))) {
        return 2143289344u;
    }
    if (_e33) {
        return (_e30 | 2139095040u);
    }
    if (_e22) {
        return addend_bits;
    }
    bool _e37 = (_e15 || _e19);
    if ((_e37 && _e23)) {
        return (_e30 & _e31);
    }
    if (_e37) {
        return addend_bits;
    }
    uint _e40 = (_e12 >> 23u);
    bool _e41 = (_e40 != 0u);
    uint _e44 = ((_e12 & 8388607u) | (_e41 ? 8388608u : 0u));
    uint _e49 = (_e16 >> 23u);
    bool _e50 = (_e49 != 0u);
    uint _e53 = ((_e16 & 8388607u) | (_e50 ? 8388608u : 0u));
    uint _e58 = (_e20 >> 23u);
    bool _e59 = (_e58 != 0u);
    uint _e62 = ((_e20 & 8388607u) | (_e59 ? 8388608u : 0u));
    uint _e69 = (_e44 & 4095u);
    uint _e70 = (_e44 >> 12u);
    uint _e71 = (_e53 & 4095u);
    uint _e72 = (_e53 >> 12u);
    uint _e73 = (_e69 * _e71);
    uint _e78 = (((_e69 * _e72) + (_e70 * _e71)) + (_e73 >> 12u));
    uint _e81 = ((_e70 * _e72) + (_e78 >> 12u));
    stage = (((_e73 & 4095u) | ((_e78 & 4095u) << 12u)) | (_e81 << 24u));
    uint _e92 = stage;
    stage_1 = (_e81 >> 8u);
    uint _e94 = stage_1;
    int _e107 = int(((_e94 != 0u) ? (63u - uint(31 - findMSB((_e94 | 1u)))) : (31u - uint(31 - findMSB((_e92 | 1u))))));
    int _e109 = (50 - _e107);
    uint _e119 = (uint(min(max(_e109, 0), 31)) & 31u);
    bool _e143 = (_e109 < 32);
    stage_2 = (_e143 ? (_e92 << _e119) : 0u);
    uint _e147 = stage_2;
    stage_3 = (_e143 ? ((_e94 << _e119) | ((_e109 > 0) ? (_e92 >> (uint(min(max((32 - _e109), 0), 31)) & 31u)) : 0u)) : (_e92 << (uint(min(max((_e109 - 32), 0), 31)) & 31u)));
    uint _e149 = stage_3;
    int _e151 = (((int((_e41 ? _e40 : 1u)) - 150) + (int((_e50 ? _e49 : 1u)) - 150)) + _e107);
    int _e164 = int(((0u != 0u) ? (63u - uint(31 - findMSB((0u | 1u)))) : (31u - uint(31 - findMSB((_e62 | 1u))))));
    int _e165 = (50 - _e164);
    uint _e175 = (uint(min(max(_e165, 0), 31)) & 31u);
    bool _e199 = (_e165 < 32);
    stage_4 = (_e199 ? (_e62 << _e175) : 0u);
    uint _e203 = stage_4;
    stage_5 = (_e199 ? ((0u << _e175) | ((_e165 > 0) ? (_e62 >> (uint(min(max((32 - _e165), 0), 31)) & 31u)) : 0u)) : (_e62 << (uint(min(max((_e165 - 32), 0), 31)) & 31u)));
    uint _e205 = stage_5;
    int _e207 = (_e23 ? _e151 : ((int((_e59 ? _e58 : 1u)) - 150) + _e164));
    bool _e216 = ((_e151 < _e207) || ((_e151 == _e207) && ((_e149 < _e205) || ((_e149 == _e205) && (_e147 < _e203)))));
    uint _e217 = (_e216 ? _e203 : _e147);
    uint _e218 = (_e216 ? _e205 : _e149);
    uint _e219 = (_e216 ? _e147 : _e203);
    uint _e220 = (_e216 ? _e149 : _e205);
    stage_6 = (_e216 ? _e207 : _e151);
    int _e225 = stage_6;
    stage_7 = (_e216 ? _e151 : _e207);
    int _e227 = stage_7;
    stage_8 = (_e216 ? _e31 : _e30);
    uint _e229 = stage_8;
    stage_9 = (_e225 - _e227);
    int _e232 = stage_9;
    uint _e244 = (uint(min(max(_e232, 0), 31)) & 31u);
    uint _e272 = (uint(min(max((_e232 - 32), 0), 31)) & 31u);
    bool _e281 = (_e232 < 32);
    bool _e287 = (_e232 < 64);
    int _e290 = (0 - _e232);
    uint _e300 = (uint(min(max(_e290, 0), 31)) & 31u);
    bool _e324 = (_e290 < 32);
    bool _e327 = (_e232 <= 0);
    stage_10 = (_e327 ? (_e324 ? (_e219 << _e300) : 0u) : (_e287 ? (_e281 ? (((_e219 >> _e244) | ((_e232 > 0) ? (_e220 << (uint(min(max((32 - _e232), 0), 31)) & 31u)) : 0u)) | uint(((_e219 & ((1u << _e244) - 1u)) != 0u))) : ((_e220 >> _e272) | uint((((_e220 & ((1u << _e272) - 1u)) | _e219) != 0u)))) : uint(((_e220 | _e219) != 0u))));
    uint _e331 = stage_10;
    stage_11 = (_e327 ? (_e324 ? ((_e220 << _e300) | ((_e290 > 0) ? (_e219 >> (uint(min(max((32 - _e290), 0), 31)) & 31u)) : 0u)) : (_e219 << (uint(min(max((_e290 - 32), 0), 31)) & 31u))) : (_e287 ? (_e281 ? (_e220 >> _e244) : 0u) : 0u));
    uint _e333 = stage_11;
    uint _e334 = (_e217 + _e331);
    stage_12 = (_e32 ? (_e217 - _e331) : _e334);
    uint _e347 = stage_12;
    stage_13 = (_e32 ? ((_e218 - _e333) - uint((_e217 < _e331))) : ((_e218 + _e333) + uint((_e334 < _e217))));
    uint _e349 = stage_13;
    if (((_e347 | _e349) == 0u)) {
        return 0u;
    }
    int _e365 = (_e225 - 50);
    int _e370 = max(((int(((_e349 != 0u) ? (63u - uint(31 - findMSB((_e349 | 1u)))) : (31u - uint(31 - findMSB((_e347 | 1u)))))) + _e365) - 23), -149);
    stage_14 = _e370;
    int _e375 = stage_14;
    stage_15 = ((_e370 - _e365) - 3);
    int _e377 = stage_15;
    uint _e389 = (uint(min(max(_e377, 0), 31)) & 31u);
    uint _e417 = (uint(min(max((_e377 - 32), 0), 31)) & 31u);
    bool _e426 = (_e377 < 32);
    bool _e432 = (_e377 < 64);
    int _e435 = (0 - _e377);
    uint _e445 = (uint(min(max(_e435, 0), 31)) & 31u);
    bool _e469 = (_e435 < 32);
    bool _e472 = (_e377 <= 0);
    stage_16 = (_e472 ? (_e469 ? (_e347 << _e445) : 0u) : (_e432 ? (_e426 ? (((_e347 >> _e389) | ((_e377 > 0) ? (_e349 << (uint(min(max((32 - _e377), 0), 31)) & 31u)) : 0u)) | uint(((_e347 & ((1u << _e389) - 1u)) != 0u))) : ((_e349 >> _e417) | uint((((_e349 & ((1u << _e417) - 1u)) | _e347) != 0u)))) : uint(((_e349 | _e347) != 0u))));
    uint _e476 = stage_16;
    stage_17 = (_e472 ? (_e469 ? ((_e349 << _e445) | ((_e435 > 0) ? (_e347 >> (uint(min(max((32 - _e435), 0), 31)) & 31u)) : 0u)) : (_e347 << (uint(min(max((_e435 - 32), 0), 31)) & 31u))) : (_e432 ? (_e426 ? (_e349 >> _e389) : 0u) : 0u));
    uint _e479 = (_e476 >> 3u);
    int _e481 = (_e375 + 150);
    if ((_e481 >= 255)) {
        return (_e229 | 2139095039u);
    }
    return (_e229 | ((((_e479 >= 8388608u) ? uint(max(_e481, 0)) : 0u) << 23u) | (_e479 & 8388607u)));
}

float truncate_fused(float first, float second, float third) {
    uint _e6 = _naga_fmaf_rz(floatBitsToUint(first), floatBitsToUint(second), floatBitsToUint(third));
    return uintBitsToFloat(_e6);
}

int _fmaf_rz(bool first_1, bool second_1, bool third_1) {
    int local_3 = 0;
    if (first_1) {
        local_3 = 7;
    } else {
        local_3 = 9;
    }
    int _e6 = local_3;
    return _e6;
}

uint _naga_fabsf(uint input_bits) {
    uint _e2 = (input_bits & 2147483647u);
    return ((_e2 > 2139095040u) ? 2143289344u : _e2);
}

uint _naga_fmaf_rn(uint left_bits_1, uint right_bits_1, uint addend_bits_1) {
    uint stage_18 = 0u;
    uint stage_19 = 0u;
    uint stage_20 = 0u;
    uint stage_21 = 0u;
    uint stage_22 = 0u;
    uint stage_23 = 0u;
    int stage_24 = 0;
    int stage_25 = 0;
    uint stage_26 = 0u;
    int stage_27 = 0;
    uint stage_28 = 0u;
    uint stage_29 = 0u;
    uint stage_30 = 0u;
    uint stage_31 = 0u;
    int stage_32 = 0;
    int stage_33 = 0;
    uint stage_34 = 0u;
    uint stage_35 = 0u;
    uint _e12 = (left_bits_1 & 2147483647u);
    bool _e14 = (_e12 == 2139095040u);
    bool _e15 = (_e12 == 0u);
    uint _e16 = (right_bits_1 & 2147483647u);
    bool _e18 = (_e16 == 2139095040u);
    bool _e19 = (_e16 == 0u);
    uint _e20 = (addend_bits_1 & 2147483647u);
    bool _e22 = (_e20 == 2139095040u);
    bool _e23 = (_e20 == 0u);
    if ((((_e12 > 2139095040u) || (_e16 > 2139095040u)) || (_e20 > 2139095040u))) {
        return 2143289344u;
    }
    if (((_e15 && _e18) || (_e19 && _e14))) {
        return 2143289344u;
    }
    uint _e30 = ((left_bits_1 ^ right_bits_1) & 2147483648u);
    uint _e31 = (addend_bits_1 & 2147483648u);
    bool _e32 = (_e30 != _e31);
    bool _e33 = (_e14 || _e18);
    if ((_e33 && (_e22 && _e32))) {
        return 2143289344u;
    }
    if (_e33) {
        return (_e30 | 2139095040u);
    }
    if (_e22) {
        return addend_bits_1;
    }
    bool _e37 = (_e15 || _e19);
    if ((_e37 && _e23)) {
        return (_e30 & _e31);
    }
    if (_e37) {
        return addend_bits_1;
    }
    uint _e40 = (_e12 >> 23u);
    bool _e41 = (_e40 != 0u);
    uint _e44 = ((_e12 & 8388607u) | (_e41 ? 8388608u : 0u));
    uint _e49 = (_e16 >> 23u);
    bool _e50 = (_e49 != 0u);
    uint _e53 = ((_e16 & 8388607u) | (_e50 ? 8388608u : 0u));
    uint _e58 = (_e20 >> 23u);
    bool _e59 = (_e58 != 0u);
    uint _e62 = ((_e20 & 8388607u) | (_e59 ? 8388608u : 0u));
    uint _e69 = (_e44 & 4095u);
    uint _e70 = (_e44 >> 12u);
    uint _e71 = (_e53 & 4095u);
    uint _e72 = (_e53 >> 12u);
    uint _e73 = (_e69 * _e71);
    uint _e78 = (((_e69 * _e72) + (_e70 * _e71)) + (_e73 >> 12u));
    uint _e81 = ((_e70 * _e72) + (_e78 >> 12u));
    stage_18 = (((_e73 & 4095u) | ((_e78 & 4095u) << 12u)) | (_e81 << 24u));
    uint _e92 = stage_18;
    stage_19 = (_e81 >> 8u);
    uint _e94 = stage_19;
    int _e107 = int(((_e94 != 0u) ? (63u - uint(31 - findMSB((_e94 | 1u)))) : (31u - uint(31 - findMSB((_e92 | 1u))))));
    int _e109 = (50 - _e107);
    uint _e119 = (uint(min(max(_e109, 0), 31)) & 31u);
    bool _e143 = (_e109 < 32);
    stage_20 = (_e143 ? (_e92 << _e119) : 0u);
    uint _e147 = stage_20;
    stage_21 = (_e143 ? ((_e94 << _e119) | ((_e109 > 0) ? (_e92 >> (uint(min(max((32 - _e109), 0), 31)) & 31u)) : 0u)) : (_e92 << (uint(min(max((_e109 - 32), 0), 31)) & 31u)));
    uint _e149 = stage_21;
    int _e151 = (((int((_e41 ? _e40 : 1u)) - 150) + (int((_e50 ? _e49 : 1u)) - 150)) + _e107);
    int _e164 = int(((0u != 0u) ? (63u - uint(31 - findMSB((0u | 1u)))) : (31u - uint(31 - findMSB((_e62 | 1u))))));
    int _e165 = (50 - _e164);
    uint _e175 = (uint(min(max(_e165, 0), 31)) & 31u);
    bool _e199 = (_e165 < 32);
    stage_22 = (_e199 ? (_e62 << _e175) : 0u);
    uint _e203 = stage_22;
    stage_23 = (_e199 ? ((0u << _e175) | ((_e165 > 0) ? (_e62 >> (uint(min(max((32 - _e165), 0), 31)) & 31u)) : 0u)) : (_e62 << (uint(min(max((_e165 - 32), 0), 31)) & 31u)));
    uint _e205 = stage_23;
    int _e207 = (_e23 ? _e151 : ((int((_e59 ? _e58 : 1u)) - 150) + _e164));
    bool _e216 = ((_e151 < _e207) || ((_e151 == _e207) && ((_e149 < _e205) || ((_e149 == _e205) && (_e147 < _e203)))));
    uint _e217 = (_e216 ? _e203 : _e147);
    uint _e218 = (_e216 ? _e205 : _e149);
    uint _e219 = (_e216 ? _e147 : _e203);
    uint _e220 = (_e216 ? _e149 : _e205);
    stage_24 = (_e216 ? _e207 : _e151);
    int _e225 = stage_24;
    stage_25 = (_e216 ? _e151 : _e207);
    int _e227 = stage_25;
    stage_26 = (_e216 ? _e31 : _e30);
    uint _e229 = stage_26;
    stage_27 = (_e225 - _e227);
    int _e232 = stage_27;
    uint _e244 = (uint(min(max(_e232, 0), 31)) & 31u);
    uint _e272 = (uint(min(max((_e232 - 32), 0), 31)) & 31u);
    bool _e281 = (_e232 < 32);
    bool _e287 = (_e232 < 64);
    int _e290 = (0 - _e232);
    uint _e300 = (uint(min(max(_e290, 0), 31)) & 31u);
    bool _e324 = (_e290 < 32);
    bool _e327 = (_e232 <= 0);
    stage_28 = (_e327 ? (_e324 ? (_e219 << _e300) : 0u) : (_e287 ? (_e281 ? (((_e219 >> _e244) | ((_e232 > 0) ? (_e220 << (uint(min(max((32 - _e232), 0), 31)) & 31u)) : 0u)) | uint(((_e219 & ((1u << _e244) - 1u)) != 0u))) : ((_e220 >> _e272) | uint((((_e220 & ((1u << _e272) - 1u)) | _e219) != 0u)))) : uint(((_e220 | _e219) != 0u))));
    uint _e331 = stage_28;
    stage_29 = (_e327 ? (_e324 ? ((_e220 << _e300) | ((_e290 > 0) ? (_e219 >> (uint(min(max((32 - _e290), 0), 31)) & 31u)) : 0u)) : (_e219 << (uint(min(max((_e290 - 32), 0), 31)) & 31u))) : (_e287 ? (_e281 ? (_e220 >> _e244) : 0u) : 0u));
    uint _e333 = stage_29;
    uint _e334 = (_e217 + _e331);
    stage_30 = (_e32 ? (_e217 - _e331) : _e334);
    uint _e347 = stage_30;
    stage_31 = (_e32 ? ((_e218 - _e333) - uint((_e217 < _e331))) : ((_e218 + _e333) + uint((_e334 < _e217))));
    uint _e349 = stage_31;
    if (((_e347 | _e349) == 0u)) {
        return 0u;
    }
    int _e365 = (_e225 - 50);
    int _e370 = max(((int(((_e349 != 0u) ? (63u - uint(31 - findMSB((_e349 | 1u)))) : (31u - uint(31 - findMSB((_e347 | 1u)))))) + _e365) - 23), -149);
    stage_32 = _e370;
    int _e375 = stage_32;
    stage_33 = ((_e370 - _e365) - 3);
    int _e377 = stage_33;
    uint _e389 = (uint(min(max(_e377, 0), 31)) & 31u);
    uint _e417 = (uint(min(max((_e377 - 32), 0), 31)) & 31u);
    bool _e426 = (_e377 < 32);
    bool _e432 = (_e377 < 64);
    int _e435 = (0 - _e377);
    uint _e445 = (uint(min(max(_e435, 0), 31)) & 31u);
    bool _e469 = (_e435 < 32);
    bool _e472 = (_e377 <= 0);
    stage_34 = (_e472 ? (_e469 ? (_e347 << _e445) : 0u) : (_e432 ? (_e426 ? (((_e347 >> _e389) | ((_e377 > 0) ? (_e349 << (uint(min(max((32 - _e377), 0), 31)) & 31u)) : 0u)) | uint(((_e347 & ((1u << _e389) - 1u)) != 0u))) : ((_e349 >> _e417) | uint((((_e349 & ((1u << _e417) - 1u)) | _e347) != 0u)))) : uint(((_e349 | _e347) != 0u))));
    uint _e476 = stage_34;
    stage_35 = (_e472 ? (_e469 ? ((_e349 << _e445) | ((_e435 > 0) ? (_e347 >> (uint(min(max((32 - _e435), 0), 31)) & 31u)) : 0u)) : (_e347 << (uint(min(max((_e435 - 32), 0), 31)) & 31u))) : (_e432 ? (_e426 ? (_e349 >> _e389) : 0u) : 0u));
    uint _e481 = (_e476 >> 3u);
    uint _e482 = (_e476 & 7u);
    uint _e490 = (_e481 + uint(((_e482 > 4u) || ((_e482 == 4u) && ((_e481 & 1u) != 0u)))));
    bool _e492 = (_e490 >= 16777216u);
    uint _e494 = (_e492 ? (_e490 >> 1u) : _e490);
    int _e498 = ((_e375 + int(_e492)) + 150);
    if ((_e498 >= 255)) {
        return (_e229 | 2139095040u);
    }
    return (_e229 | ((((_e494 >= 8388608u) ? uint(max(_e498, 0)) : 0u) << 23u) | (_e494 & 8388607u)));
}

uint _naga_fmaf_rd(uint left_bits_2, uint right_bits_2, uint addend_bits_2) {
    uint stage_36 = 0u;
    uint stage_37 = 0u;
    uint stage_38 = 0u;
    uint stage_39 = 0u;
    uint stage_40 = 0u;
    uint stage_41 = 0u;
    int stage_42 = 0;
    int stage_43 = 0;
    uint stage_44 = 0u;
    int stage_45 = 0;
    uint stage_46 = 0u;
    uint stage_47 = 0u;
    uint stage_48 = 0u;
    uint stage_49 = 0u;
    int stage_50 = 0;
    int stage_51 = 0;
    uint stage_52 = 0u;
    uint stage_53 = 0u;
    uint _e12 = (left_bits_2 & 2147483647u);
    bool _e14 = (_e12 == 2139095040u);
    bool _e15 = (_e12 == 0u);
    uint _e16 = (right_bits_2 & 2147483647u);
    bool _e18 = (_e16 == 2139095040u);
    bool _e19 = (_e16 == 0u);
    uint _e20 = (addend_bits_2 & 2147483647u);
    bool _e22 = (_e20 == 2139095040u);
    bool _e23 = (_e20 == 0u);
    if ((((_e12 > 2139095040u) || (_e16 > 2139095040u)) || (_e20 > 2139095040u))) {
        return 2143289344u;
    }
    if (((_e15 && _e18) || (_e19 && _e14))) {
        return 2143289344u;
    }
    uint _e30 = ((left_bits_2 ^ right_bits_2) & 2147483648u);
    uint _e31 = (addend_bits_2 & 2147483648u);
    bool _e32 = (_e30 != _e31);
    bool _e33 = (_e14 || _e18);
    if ((_e33 && (_e22 && _e32))) {
        return 2143289344u;
    }
    if (_e33) {
        return (_e30 | 2139095040u);
    }
    if (_e22) {
        return addend_bits_2;
    }
    bool _e37 = (_e15 || _e19);
    if ((_e37 && _e23)) {
        return (_e30 | _e31);
    }
    if (_e37) {
        return addend_bits_2;
    }
    uint _e40 = (_e12 >> 23u);
    bool _e41 = (_e40 != 0u);
    uint _e44 = ((_e12 & 8388607u) | (_e41 ? 8388608u : 0u));
    uint _e49 = (_e16 >> 23u);
    bool _e50 = (_e49 != 0u);
    uint _e53 = ((_e16 & 8388607u) | (_e50 ? 8388608u : 0u));
    uint _e58 = (_e20 >> 23u);
    bool _e59 = (_e58 != 0u);
    uint _e62 = ((_e20 & 8388607u) | (_e59 ? 8388608u : 0u));
    uint _e69 = (_e44 & 4095u);
    uint _e70 = (_e44 >> 12u);
    uint _e71 = (_e53 & 4095u);
    uint _e72 = (_e53 >> 12u);
    uint _e73 = (_e69 * _e71);
    uint _e78 = (((_e69 * _e72) + (_e70 * _e71)) + (_e73 >> 12u));
    uint _e81 = ((_e70 * _e72) + (_e78 >> 12u));
    stage_36 = (((_e73 & 4095u) | ((_e78 & 4095u) << 12u)) | (_e81 << 24u));
    uint _e92 = stage_36;
    stage_37 = (_e81 >> 8u);
    uint _e94 = stage_37;
    int _e107 = int(((_e94 != 0u) ? (63u - uint(31 - findMSB((_e94 | 1u)))) : (31u - uint(31 - findMSB((_e92 | 1u))))));
    int _e109 = (50 - _e107);
    uint _e119 = (uint(min(max(_e109, 0), 31)) & 31u);
    bool _e143 = (_e109 < 32);
    stage_38 = (_e143 ? (_e92 << _e119) : 0u);
    uint _e147 = stage_38;
    stage_39 = (_e143 ? ((_e94 << _e119) | ((_e109 > 0) ? (_e92 >> (uint(min(max((32 - _e109), 0), 31)) & 31u)) : 0u)) : (_e92 << (uint(min(max((_e109 - 32), 0), 31)) & 31u)));
    uint _e149 = stage_39;
    int _e151 = (((int((_e41 ? _e40 : 1u)) - 150) + (int((_e50 ? _e49 : 1u)) - 150)) + _e107);
    int _e164 = int(((0u != 0u) ? (63u - uint(31 - findMSB((0u | 1u)))) : (31u - uint(31 - findMSB((_e62 | 1u))))));
    int _e165 = (50 - _e164);
    uint _e175 = (uint(min(max(_e165, 0), 31)) & 31u);
    bool _e199 = (_e165 < 32);
    stage_40 = (_e199 ? (_e62 << _e175) : 0u);
    uint _e203 = stage_40;
    stage_41 = (_e199 ? ((0u << _e175) | ((_e165 > 0) ? (_e62 >> (uint(min(max((32 - _e165), 0), 31)) & 31u)) : 0u)) : (_e62 << (uint(min(max((_e165 - 32), 0), 31)) & 31u)));
    uint _e205 = stage_41;
    int _e207 = (_e23 ? _e151 : ((int((_e59 ? _e58 : 1u)) - 150) + _e164));
    bool _e216 = ((_e151 < _e207) || ((_e151 == _e207) && ((_e149 < _e205) || ((_e149 == _e205) && (_e147 < _e203)))));
    uint _e217 = (_e216 ? _e203 : _e147);
    uint _e218 = (_e216 ? _e205 : _e149);
    uint _e219 = (_e216 ? _e147 : _e203);
    uint _e220 = (_e216 ? _e149 : _e205);
    stage_42 = (_e216 ? _e207 : _e151);
    int _e225 = stage_42;
    stage_43 = (_e216 ? _e151 : _e207);
    int _e227 = stage_43;
    stage_44 = (_e216 ? _e31 : _e30);
    uint _e229 = stage_44;
    stage_45 = (_e225 - _e227);
    int _e232 = stage_45;
    uint _e244 = (uint(min(max(_e232, 0), 31)) & 31u);
    uint _e272 = (uint(min(max((_e232 - 32), 0), 31)) & 31u);
    bool _e281 = (_e232 < 32);
    bool _e287 = (_e232 < 64);
    int _e290 = (0 - _e232);
    uint _e300 = (uint(min(max(_e290, 0), 31)) & 31u);
    bool _e324 = (_e290 < 32);
    bool _e327 = (_e232 <= 0);
    stage_46 = (_e327 ? (_e324 ? (_e219 << _e300) : 0u) : (_e287 ? (_e281 ? (((_e219 >> _e244) | ((_e232 > 0) ? (_e220 << (uint(min(max((32 - _e232), 0), 31)) & 31u)) : 0u)) | uint(((_e219 & ((1u << _e244) - 1u)) != 0u))) : ((_e220 >> _e272) | uint((((_e220 & ((1u << _e272) - 1u)) | _e219) != 0u)))) : uint(((_e220 | _e219) != 0u))));
    uint _e331 = stage_46;
    stage_47 = (_e327 ? (_e324 ? ((_e220 << _e300) | ((_e290 > 0) ? (_e219 >> (uint(min(max((32 - _e290), 0), 31)) & 31u)) : 0u)) : (_e219 << (uint(min(max((_e290 - 32), 0), 31)) & 31u))) : (_e287 ? (_e281 ? (_e220 >> _e244) : 0u) : 0u));
    uint _e333 = stage_47;
    uint _e334 = (_e217 + _e331);
    stage_48 = (_e32 ? (_e217 - _e331) : _e334);
    uint _e347 = stage_48;
    stage_49 = (_e32 ? ((_e218 - _e333) - uint((_e217 < _e331))) : ((_e218 + _e333) + uint((_e334 < _e217))));
    uint _e349 = stage_49;
    if (((_e347 | _e349) == 0u)) {
        return 2147483648u;
    }
    int _e365 = (_e225 - 50);
    int _e370 = max(((int(((_e349 != 0u) ? (63u - uint(31 - findMSB((_e349 | 1u)))) : (31u - uint(31 - findMSB((_e347 | 1u)))))) + _e365) - 23), -149);
    stage_50 = _e370;
    int _e375 = stage_50;
    stage_51 = ((_e370 - _e365) - 3);
    int _e377 = stage_51;
    uint _e389 = (uint(min(max(_e377, 0), 31)) & 31u);
    uint _e417 = (uint(min(max((_e377 - 32), 0), 31)) & 31u);
    bool _e426 = (_e377 < 32);
    bool _e432 = (_e377 < 64);
    int _e435 = (0 - _e377);
    uint _e445 = (uint(min(max(_e435, 0), 31)) & 31u);
    bool _e469 = (_e435 < 32);
    bool _e472 = (_e377 <= 0);
    stage_52 = (_e472 ? (_e469 ? (_e347 << _e445) : 0u) : (_e432 ? (_e426 ? (((_e347 >> _e389) | ((_e377 > 0) ? (_e349 << (uint(min(max((32 - _e377), 0), 31)) & 31u)) : 0u)) | uint(((_e347 & ((1u << _e389) - 1u)) != 0u))) : ((_e349 >> _e417) | uint((((_e349 & ((1u << _e417) - 1u)) | _e347) != 0u)))) : uint(((_e349 | _e347) != 0u))));
    uint _e476 = stage_52;
    stage_53 = (_e472 ? (_e469 ? ((_e349 << _e445) | ((_e435 > 0) ? (_e347 >> (uint(min(max((32 - _e435), 0), 31)) & 31u)) : 0u)) : (_e347 << (uint(min(max((_e435 - 32), 0), 31)) & 31u))) : (_e432 ? (_e426 ? (_e349 >> _e389) : 0u) : 0u));
    bool _e479 = (_e229 != 0u);
    uint _e486 = ((_e476 >> 3u) + uint((_e479 && ((_e476 & 7u) > 0u))));
    bool _e488 = (_e486 >= 16777216u);
    uint _e490 = (_e488 ? (_e486 >> 1u) : _e486);
    int _e494 = ((_e375 + int(_e488)) + 150);
    if ((_e494 >= 255)) {
        return (_e229 | (_e479 ? 2139095040u : 2139095039u));
    }
    return (_e229 | ((((_e490 >= 8388608u) ? uint(max(_e494, 0)) : 0u) << 23u) | (_e490 & 8388607u)));
}

uint _naga_fmaf_ru(uint left_bits_3, uint right_bits_3, uint addend_bits_3) {
    uint stage_54 = 0u;
    uint stage_55 = 0u;
    uint stage_56 = 0u;
    uint stage_57 = 0u;
    uint stage_58 = 0u;
    uint stage_59 = 0u;
    int stage_60 = 0;
    int stage_61 = 0;
    uint stage_62 = 0u;
    int stage_63 = 0;
    uint stage_64 = 0u;
    uint stage_65 = 0u;
    uint stage_66 = 0u;
    uint stage_67 = 0u;
    int stage_68 = 0;
    int stage_69 = 0;
    uint stage_70 = 0u;
    uint stage_71 = 0u;
    uint _e12 = (left_bits_3 & 2147483647u);
    bool _e14 = (_e12 == 2139095040u);
    bool _e15 = (_e12 == 0u);
    uint _e16 = (right_bits_3 & 2147483647u);
    bool _e18 = (_e16 == 2139095040u);
    bool _e19 = (_e16 == 0u);
    uint _e20 = (addend_bits_3 & 2147483647u);
    bool _e22 = (_e20 == 2139095040u);
    bool _e23 = (_e20 == 0u);
    if ((((_e12 > 2139095040u) || (_e16 > 2139095040u)) || (_e20 > 2139095040u))) {
        return 2143289344u;
    }
    if (((_e15 && _e18) || (_e19 && _e14))) {
        return 2143289344u;
    }
    uint _e30 = ((left_bits_3 ^ right_bits_3) & 2147483648u);
    uint _e31 = (addend_bits_3 & 2147483648u);
    bool _e32 = (_e30 != _e31);
    bool _e33 = (_e14 || _e18);
    if ((_e33 && (_e22 && _e32))) {
        return 2143289344u;
    }
    if (_e33) {
        return (_e30 | 2139095040u);
    }
    if (_e22) {
        return addend_bits_3;
    }
    bool _e37 = (_e15 || _e19);
    if ((_e37 && _e23)) {
        return (_e30 & _e31);
    }
    if (_e37) {
        return addend_bits_3;
    }
    uint _e40 = (_e12 >> 23u);
    bool _e41 = (_e40 != 0u);
    uint _e44 = ((_e12 & 8388607u) | (_e41 ? 8388608u : 0u));
    uint _e49 = (_e16 >> 23u);
    bool _e50 = (_e49 != 0u);
    uint _e53 = ((_e16 & 8388607u) | (_e50 ? 8388608u : 0u));
    uint _e58 = (_e20 >> 23u);
    bool _e59 = (_e58 != 0u);
    uint _e62 = ((_e20 & 8388607u) | (_e59 ? 8388608u : 0u));
    uint _e69 = (_e44 & 4095u);
    uint _e70 = (_e44 >> 12u);
    uint _e71 = (_e53 & 4095u);
    uint _e72 = (_e53 >> 12u);
    uint _e73 = (_e69 * _e71);
    uint _e78 = (((_e69 * _e72) + (_e70 * _e71)) + (_e73 >> 12u));
    uint _e81 = ((_e70 * _e72) + (_e78 >> 12u));
    stage_54 = (((_e73 & 4095u) | ((_e78 & 4095u) << 12u)) | (_e81 << 24u));
    uint _e92 = stage_54;
    stage_55 = (_e81 >> 8u);
    uint _e94 = stage_55;
    int _e107 = int(((_e94 != 0u) ? (63u - uint(31 - findMSB((_e94 | 1u)))) : (31u - uint(31 - findMSB((_e92 | 1u))))));
    int _e109 = (50 - _e107);
    uint _e119 = (uint(min(max(_e109, 0), 31)) & 31u);
    bool _e143 = (_e109 < 32);
    stage_56 = (_e143 ? (_e92 << _e119) : 0u);
    uint _e147 = stage_56;
    stage_57 = (_e143 ? ((_e94 << _e119) | ((_e109 > 0) ? (_e92 >> (uint(min(max((32 - _e109), 0), 31)) & 31u)) : 0u)) : (_e92 << (uint(min(max((_e109 - 32), 0), 31)) & 31u)));
    uint _e149 = stage_57;
    int _e151 = (((int((_e41 ? _e40 : 1u)) - 150) + (int((_e50 ? _e49 : 1u)) - 150)) + _e107);
    int _e164 = int(((0u != 0u) ? (63u - uint(31 - findMSB((0u | 1u)))) : (31u - uint(31 - findMSB((_e62 | 1u))))));
    int _e165 = (50 - _e164);
    uint _e175 = (uint(min(max(_e165, 0), 31)) & 31u);
    bool _e199 = (_e165 < 32);
    stage_58 = (_e199 ? (_e62 << _e175) : 0u);
    uint _e203 = stage_58;
    stage_59 = (_e199 ? ((0u << _e175) | ((_e165 > 0) ? (_e62 >> (uint(min(max((32 - _e165), 0), 31)) & 31u)) : 0u)) : (_e62 << (uint(min(max((_e165 - 32), 0), 31)) & 31u)));
    uint _e205 = stage_59;
    int _e207 = (_e23 ? _e151 : ((int((_e59 ? _e58 : 1u)) - 150) + _e164));
    bool _e216 = ((_e151 < _e207) || ((_e151 == _e207) && ((_e149 < _e205) || ((_e149 == _e205) && (_e147 < _e203)))));
    uint _e217 = (_e216 ? _e203 : _e147);
    uint _e218 = (_e216 ? _e205 : _e149);
    uint _e219 = (_e216 ? _e147 : _e203);
    uint _e220 = (_e216 ? _e149 : _e205);
    stage_60 = (_e216 ? _e207 : _e151);
    int _e225 = stage_60;
    stage_61 = (_e216 ? _e151 : _e207);
    int _e227 = stage_61;
    stage_62 = (_e216 ? _e31 : _e30);
    uint _e229 = stage_62;
    stage_63 = (_e225 - _e227);
    int _e232 = stage_63;
    uint _e244 = (uint(min(max(_e232, 0), 31)) & 31u);
    uint _e272 = (uint(min(max((_e232 - 32), 0), 31)) & 31u);
    bool _e281 = (_e232 < 32);
    bool _e287 = (_e232 < 64);
    int _e290 = (0 - _e232);
    uint _e300 = (uint(min(max(_e290, 0), 31)) & 31u);
    bool _e324 = (_e290 < 32);
    bool _e327 = (_e232 <= 0);
    stage_64 = (_e327 ? (_e324 ? (_e219 << _e300) : 0u) : (_e287 ? (_e281 ? (((_e219 >> _e244) | ((_e232 > 0) ? (_e220 << (uint(min(max((32 - _e232), 0), 31)) & 31u)) : 0u)) | uint(((_e219 & ((1u << _e244) - 1u)) != 0u))) : ((_e220 >> _e272) | uint((((_e220 & ((1u << _e272) - 1u)) | _e219) != 0u)))) : uint(((_e220 | _e219) != 0u))));
    uint _e331 = stage_64;
    stage_65 = (_e327 ? (_e324 ? ((_e220 << _e300) | ((_e290 > 0) ? (_e219 >> (uint(min(max((32 - _e290), 0), 31)) & 31u)) : 0u)) : (_e219 << (uint(min(max((_e290 - 32), 0), 31)) & 31u))) : (_e287 ? (_e281 ? (_e220 >> _e244) : 0u) : 0u));
    uint _e333 = stage_65;
    uint _e334 = (_e217 + _e331);
    stage_66 = (_e32 ? (_e217 - _e331) : _e334);
    uint _e347 = stage_66;
    stage_67 = (_e32 ? ((_e218 - _e333) - uint((_e217 < _e331))) : ((_e218 + _e333) + uint((_e334 < _e217))));
    uint _e349 = stage_67;
    if (((_e347 | _e349) == 0u)) {
        return 0u;
    }
    int _e365 = (_e225 - 50);
    int _e370 = max(((int(((_e349 != 0u) ? (63u - uint(31 - findMSB((_e349 | 1u)))) : (31u - uint(31 - findMSB((_e347 | 1u)))))) + _e365) - 23), -149);
    stage_68 = _e370;
    int _e375 = stage_68;
    stage_69 = ((_e370 - _e365) - 3);
    int _e377 = stage_69;
    uint _e389 = (uint(min(max(_e377, 0), 31)) & 31u);
    uint _e417 = (uint(min(max((_e377 - 32), 0), 31)) & 31u);
    bool _e426 = (_e377 < 32);
    bool _e432 = (_e377 < 64);
    int _e435 = (0 - _e377);
    uint _e445 = (uint(min(max(_e435, 0), 31)) & 31u);
    bool _e469 = (_e435 < 32);
    bool _e472 = (_e377 <= 0);
    stage_70 = (_e472 ? (_e469 ? (_e347 << _e445) : 0u) : (_e432 ? (_e426 ? (((_e347 >> _e389) | ((_e377 > 0) ? (_e349 << (uint(min(max((32 - _e377), 0), 31)) & 31u)) : 0u)) | uint(((_e347 & ((1u << _e389) - 1u)) != 0u))) : ((_e349 >> _e417) | uint((((_e349 & ((1u << _e417) - 1u)) | _e347) != 0u)))) : uint(((_e349 | _e347) != 0u))));
    uint _e476 = stage_70;
    stage_71 = (_e472 ? (_e469 ? ((_e349 << _e445) | ((_e435 > 0) ? (_e347 >> (uint(min(max((32 - _e435), 0), 31)) & 31u)) : 0u)) : (_e347 << (uint(min(max((_e435 - 32), 0), 31)) & 31u))) : (_e432 ? (_e426 ? (_e349 >> _e389) : 0u) : 0u));
    bool _e479 = (_e229 == 0u);
    uint _e486 = ((_e476 >> 3u) + uint((_e479 && ((_e476 & 7u) > 0u))));
    bool _e488 = (_e486 >= 16777216u);
    uint _e490 = (_e488 ? (_e486 >> 1u) : _e486);
    int _e494 = ((_e375 + int(_e488)) + 150);
    if ((_e494 >= 255)) {
        return (_e229 | (_e479 ? 2139095040u : 2139095039u));
    }
    return (_e229 | ((((_e490 >= 8388608u) ? uint(max(_e494, 0)) : 0u) << 23u) | (_e490 & 8388607u)));
}

void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    uvec3 blockIdx = gl_WorkGroupID;
    int cursor = 0;
    bool local = false;
    bool local_1 = false;
    float local_2 = 0.0;
    int directed_cursor = 0;
    vec2 pair_first = vec2(0.0);
    vec2 pair_second = vec2(0.0);
    vec2 pair_third = vec2(0.0);
    vec2 pair_rn = vec2(0.0);
    vec2 pair_rz = vec2(0.0);
    vec2 pair_rd = vec2(0.0);
    vec2 pair_ru = vec2(0.0);
    vec2 value = vec2(0.0);
    vec2 value_1 = vec2(0.0);
    vec2 value_2 = vec2(0.0);
    vec2 value_3 = vec2(0.0);
    vec2 value_4 = vec2(0.0);
    vec2 value_5 = vec2(0.0);
    vec2 value_6 = vec2(0.0);
    vec2 value_7 = vec2(0.0);
    vec2 value_8 = vec2(0.0);
    vec2 value_9 = vec2(0.0);
    vec2 value_10 = vec2(0.0);
    vec2 value_11 = vec2(0.0);
    uint index = (threadIdx.x + (blockIdx.x * 32u));
    if ((index >= 4096u)) {
        return;
    }
    uint base = (4u + (index * 34u));
    uint _e18 = _group_0_binding_0_cs[uint((index * 3u))];
    float first_2 = uintBitsToFloat(_e18);
    uint _e26 = _group_0_binding_0_cs[uint(((index * 3u) + 1u))];
    float second_2 = uintBitsToFloat(_e26);
    uint _e34 = _group_0_binding_0_cs[uint(((index * 3u) + 2u))];
    float third_2 = uintBitsToFloat(_e34);
    uint _e39 = _naga_fmaf_rz(floatBitsToUint(first_2), floatBitsToUint(second_2), floatBitsToUint(third_2));
    _group_0_binding_1_cs[base] = floatBitsToUint(uintBitsToFloat(_e39));
    float _e44 = truncate_fused(first_2, second_2, third_2);
    _group_0_binding_1_cs[uint((base + 1u))] = floatBitsToUint(_e44);
    cursor = 0;
    int _e54 = cursor;
    cursor = (_e54 + 1);
    uint _e61 = _group_0_binding_0_cs[uint(((index * 3u) + uint(_e54)))];
    int _e65 = cursor;
    cursor = (_e65 + 1);
    uint _e72 = _group_0_binding_0_cs[uint(((index * 3u) + uint(_e65)))];
    int _e76 = cursor;
    cursor = (_e76 + 1);
    uint _e83 = _group_0_binding_0_cs[uint(((index * 3u) + uint(_e76)))];
    float _e85 = truncate_fused(uintBitsToFloat(_e61), uintBitsToFloat(_e72), uintBitsToFloat(_e83));
    _group_0_binding_1_cs[uint((base + 2u))] = floatBitsToUint(_e85);
    local = false;
    if (false) {
        int _e93 = cursor;
        cursor = (_e93 + 1);
        uint _e100 = _naga_fmaf_rz(floatBitsToUint(float(_e93)), floatBitsToUint(first_2), floatBitsToUint(second_2));
        uint _e103 = _naga_fabsf(floatBitsToUint(uintBitsToFloat(_e100)));
        local = (_e103 != 0u);
    }
    local_1 = true;
    if (true) {
    } else {
        int _e108 = cursor;
        cursor = (_e108 + 1);
        uint _e115 = _naga_fmaf_rz(floatBitsToUint(first_2), floatBitsToUint(float(_e108)), floatBitsToUint(second_2));
        uint _e118 = _naga_fabsf(floatBitsToUint(uintBitsToFloat(_e115)));
        local_1 = (_e118 != 0u);
    }
    int _e121 = cursor;
    _group_0_binding_1_cs[uint((base + 3u))] = uint(_e121);
    uint _e135 = _naga_fmaf_rz(floatBitsToUint(-(0.0)), floatBitsToUint(1.0), floatBitsToUint(-(0.0)));
    _group_0_binding_1_cs[uint((base + 4u))] = floatBitsToUint(uintBitsToFloat(_e135));
    uint _e149 = _naga_fmaf_rz(floatBitsToUint(-(0.0)), floatBitsToUint(1.0), floatBitsToUint(0.0));
    _group_0_binding_1_cs[uint((base + 5u))] = floatBitsToUint(uintBitsToFloat(_e149));
    float _e162 = truncate_fused(float(2), float(3u), float(4));
    _group_0_binding_1_cs[uint((base + 6u))] = floatBitsToUint(_e162);
    int _e171 = _fmaf_rz(true, false, true);
    _group_0_binding_1_cs[uint((base + 7u))] = uint(_e171);
    if (true) {
        uint _e181 = _naga_fmaf_rz(floatBitsToUint(first_2), floatBitsToUint(second_2), floatBitsToUint(third_2));
        local_2 = uintBitsToFloat(_e181);
    } else {
        int _e184 = cursor;
        cursor = (_e184 + 1);
        uint _e191 = _naga_fmaf_rz(floatBitsToUint(float(_e184)), floatBitsToUint(first_2), floatBitsToUint(second_2));
        local_2 = uintBitsToFloat(_e191);
    }
    float _e195 = local_2;
    _group_0_binding_1_cs[uint((base + 8u))] = floatBitsToUint(_e195);
    uint _e204 = _naga_fmaf_rn(floatBitsToUint(first_2), floatBitsToUint(second_2), floatBitsToUint(third_2));
    _group_0_binding_1_cs[uint((base + 9u))] = floatBitsToUint(uintBitsToFloat(_e204));
    directed_cursor = 0;
    int _e215 = directed_cursor;
    directed_cursor = (_e215 + 1);
    uint _e222 = _group_0_binding_0_cs[uint(((index * 3u) + uint(_e215)))];
    int _e226 = directed_cursor;
    directed_cursor = (_e226 + 1);
    uint _e233 = _group_0_binding_0_cs[uint(((index * 3u) + uint(_e226)))];
    int _e237 = directed_cursor;
    directed_cursor = (_e237 + 1);
    uint _e244 = _group_0_binding_0_cs[uint(((index * 3u) + uint(_e237)))];
    uint _e249 = _naga_fmaf_rd(floatBitsToUint(uintBitsToFloat(_e222)), floatBitsToUint(uintBitsToFloat(_e233)), floatBitsToUint(uintBitsToFloat(_e244)));
    _group_0_binding_1_cs[uint((base + 10u))] = floatBitsToUint(uintBitsToFloat(_e249));
    int _e256 = directed_cursor;
    _group_0_binding_1_cs[uint((base + 11u))] = uint(_e256);
    directed_cursor = 0;
    int _e265 = directed_cursor;
    directed_cursor = (_e265 + 1);
    uint _e272 = _group_0_binding_0_cs[uint(((index * 3u) + uint(_e265)))];
    int _e276 = directed_cursor;
    directed_cursor = (_e276 + 1);
    uint _e283 = _group_0_binding_0_cs[uint(((index * 3u) + uint(_e276)))];
    int _e287 = directed_cursor;
    directed_cursor = (_e287 + 1);
    uint _e294 = _group_0_binding_0_cs[uint(((index * 3u) + uint(_e287)))];
    uint _e299 = _naga_fmaf_ru(floatBitsToUint(uintBitsToFloat(_e272)), floatBitsToUint(uintBitsToFloat(_e283)), floatBitsToUint(uintBitsToFloat(_e294)));
    _group_0_binding_1_cs[uint((base + 12u))] = floatBitsToUint(uintBitsToFloat(_e299));
    int _e306 = directed_cursor;
    _group_0_binding_1_cs[uint((base + 13u))] = uint(_e306);
    directed_cursor = 0;
    int _e315 = directed_cursor;
    directed_cursor = (_e315 + 1);
    uint _e322 = _group_0_binding_0_cs[uint(((index * 3u) + uint(_e315)))];
    int _e326 = directed_cursor;
    directed_cursor = (_e326 + 1);
    uint _e333 = _group_0_binding_0_cs[uint(((index * 3u) + uint(_e326)))];
    int _e337 = directed_cursor;
    directed_cursor = (_e337 + 1);
    uint _e344 = _group_0_binding_0_cs[uint(((index * 3u) + uint(_e337)))];
    uint _e349 = _naga_fmaf_rn(floatBitsToUint(uintBitsToFloat(_e322)), floatBitsToUint(uintBitsToFloat(_e333)), floatBitsToUint(uintBitsToFloat(_e344)));
    _group_0_binding_1_cs[uint((base + 14u))] = floatBitsToUint(uintBitsToFloat(_e349));
    int _e356 = directed_cursor;
    _group_0_binding_1_cs[uint((base + 15u))] = uint(_e356);
    directed_cursor = 0;
    int _e365 = directed_cursor;
    directed_cursor = (_e365 + 1);
    uint _e372 = _group_0_binding_0_cs[uint(((index * 3u) + uint(_e365)))];
    int _e376 = directed_cursor;
    directed_cursor = (_e376 + 1);
    uint _e383 = _group_0_binding_0_cs[uint(((index * 3u) + uint(_e376)))];
    int _e387 = directed_cursor;
    directed_cursor = (_e387 + 1);
    uint _e394 = _group_0_binding_0_cs[uint(((index * 3u) + uint(_e387)))];
    uint _e399 = _naga_fmaf_rz(floatBitsToUint(uintBitsToFloat(_e372)), floatBitsToUint(uintBitsToFloat(_e383)), floatBitsToUint(uintBitsToFloat(_e394)));
    _group_0_binding_1_cs[uint((base + 16u))] = floatBitsToUint(uintBitsToFloat(_e399));
    int _e406 = directed_cursor;
    _group_0_binding_1_cs[uint((base + 17u))] = uint(_e406);
    directed_cursor = 0;
    int _e415 = directed_cursor;
    directed_cursor = (_e415 + 1);
    uint _e422 = _group_0_binding_0_cs[uint(((index * 3u) + uint(_e415)))];
    int _e426 = directed_cursor;
    directed_cursor = (_e426 + 1);
    uint _e433 = _group_0_binding_0_cs[uint(((index * 3u) + uint(_e426)))];
    int _e437 = directed_cursor;
    directed_cursor = (_e437 + 1);
    uint _e444 = _group_0_binding_0_cs[uint(((index * 3u) + uint(_e437)))];
    uint _e449 = _naga_fmaf_rd(floatBitsToUint(uintBitsToFloat(_e422)), floatBitsToUint(uintBitsToFloat(_e433)), floatBitsToUint(uintBitsToFloat(_e444)));
    _group_0_binding_1_cs[uint((base + 18u))] = floatBitsToUint(uintBitsToFloat(_e449));
    int _e456 = directed_cursor;
    _group_0_binding_1_cs[uint((base + 19u))] = uint(_e456);
    directed_cursor = 0;
    int _e465 = directed_cursor;
    directed_cursor = (_e465 + 1);
    uint _e472 = _group_0_binding_0_cs[uint(((index * 3u) + uint(_e465)))];
    int _e476 = directed_cursor;
    directed_cursor = (_e476 + 1);
    uint _e483 = _group_0_binding_0_cs[uint(((index * 3u) + uint(_e476)))];
    int _e487 = directed_cursor;
    directed_cursor = (_e487 + 1);
    uint _e494 = _group_0_binding_0_cs[uint(((index * 3u) + uint(_e487)))];
    uint _e499 = _naga_fmaf_ru(floatBitsToUint(uintBitsToFloat(_e472)), floatBitsToUint(uintBitsToFloat(_e483)), floatBitsToUint(uintBitsToFloat(_e494)));
    _group_0_binding_1_cs[uint((base + 20u))] = floatBitsToUint(uintBitsToFloat(_e499));
    int _e506 = directed_cursor;
    _group_0_binding_1_cs[uint((base + 21u))] = uint(_e506);
    uint other = (index ^ 1u);
    uint _e518 = _group_0_binding_0_cs[uint((other * 3u))];
    pair_first = vec2(first_2, uintBitsToFloat(_e518));
    uint _e528 = _group_0_binding_0_cs[uint(((other * 3u) + 1u))];
    pair_second = vec2(second_2, uintBitsToFloat(_e528));
    uint _e538 = _group_0_binding_0_cs[uint(((other * 3u) + 2u))];
    pair_third = vec2(third_2, uintBitsToFloat(_e538));
    directed_cursor = 0;
    vec2 _e543 = pair_first;
    value = vec2(0.0);
    value = _e543;
    int _e547 = directed_cursor;
    directed_cursor = (_e547 + 1);
    vec2 _e550 = value;
    vec2 _e551 = pair_second;
    value_1 = vec2(0.0);
    value_1 = _e551;
    int _e555 = directed_cursor;
    directed_cursor = (_e555 + 1);
    vec2 _e558 = value_1;
    vec2 _e559 = pair_third;
    value_2 = vec2(0.0);
    value_2 = _e559;
    int _e563 = directed_cursor;
    directed_cursor = (_e563 + 1);
    vec2 _e566 = value_2;
    uint _e573 = _naga_fmaf_rn(floatBitsToUint(_e550.x), floatBitsToUint(_e558.x), floatBitsToUint(_e566.x));
    uint _e581 = _naga_fmaf_rn(floatBitsToUint(_e550.y), floatBitsToUint(_e558.y), floatBitsToUint(_e566.y));
    pair_rn = vec2(uintBitsToFloat(_e573), uintBitsToFloat(_e581));
    float _e586 = pair_rn.x;
    _group_0_binding_1_cs[uint((base + 22u))] = floatBitsToUint(_e586);
    float _e593 = pair_rn.y;
    _group_0_binding_1_cs[uint((base + 23u))] = floatBitsToUint(_e593);
    int _e599 = directed_cursor;
    _group_0_binding_1_cs[uint((base + 24u))] = uint(_e599);
    directed_cursor = 0;
    vec2 _e606 = pair_first;
    value_3 = vec2(0.0);
    value_3 = _e606;
    int _e610 = directed_cursor;
    directed_cursor = (_e610 + 1);
    vec2 _e613 = value_3;
    vec2 _e614 = pair_second;
    value_4 = vec2(0.0);
    value_4 = _e614;
    int _e618 = directed_cursor;
    directed_cursor = (_e618 + 1);
    vec2 _e621 = value_4;
    vec2 _e622 = pair_third;
    value_5 = vec2(0.0);
    value_5 = _e622;
    int _e626 = directed_cursor;
    directed_cursor = (_e626 + 1);
    vec2 _e629 = value_5;
    uint _e636 = _naga_fmaf_rz(floatBitsToUint(_e613.x), floatBitsToUint(_e621.x), floatBitsToUint(_e629.x));
    uint _e644 = _naga_fmaf_rz(floatBitsToUint(_e613.y), floatBitsToUint(_e621.y), floatBitsToUint(_e629.y));
    pair_rz = vec2(uintBitsToFloat(_e636), uintBitsToFloat(_e644));
    float _e649 = pair_rz.x;
    _group_0_binding_1_cs[uint((base + 25u))] = floatBitsToUint(_e649);
    float _e656 = pair_rz.y;
    _group_0_binding_1_cs[uint((base + 26u))] = floatBitsToUint(_e656);
    int _e662 = directed_cursor;
    _group_0_binding_1_cs[uint((base + 27u))] = uint(_e662);
    directed_cursor = 0;
    vec2 _e669 = pair_first;
    value_6 = vec2(0.0);
    value_6 = _e669;
    int _e673 = directed_cursor;
    directed_cursor = (_e673 + 1);
    vec2 _e676 = value_6;
    vec2 _e677 = pair_second;
    value_7 = vec2(0.0);
    value_7 = _e677;
    int _e681 = directed_cursor;
    directed_cursor = (_e681 + 1);
    vec2 _e684 = value_7;
    vec2 _e685 = pair_third;
    value_8 = vec2(0.0);
    value_8 = _e685;
    int _e689 = directed_cursor;
    directed_cursor = (_e689 + 1);
    vec2 _e692 = value_8;
    uint _e699 = _naga_fmaf_rd(floatBitsToUint(_e676.x), floatBitsToUint(_e684.x), floatBitsToUint(_e692.x));
    uint _e707 = _naga_fmaf_rd(floatBitsToUint(_e676.y), floatBitsToUint(_e684.y), floatBitsToUint(_e692.y));
    pair_rd = vec2(uintBitsToFloat(_e699), uintBitsToFloat(_e707));
    float _e712 = pair_rd.x;
    _group_0_binding_1_cs[uint((base + 28u))] = floatBitsToUint(_e712);
    float _e719 = pair_rd.y;
    _group_0_binding_1_cs[uint((base + 29u))] = floatBitsToUint(_e719);
    int _e725 = directed_cursor;
    _group_0_binding_1_cs[uint((base + 30u))] = uint(_e725);
    directed_cursor = 0;
    vec2 _e732 = pair_first;
    value_9 = vec2(0.0);
    value_9 = _e732;
    int _e736 = directed_cursor;
    directed_cursor = (_e736 + 1);
    vec2 _e739 = value_9;
    vec2 _e740 = pair_second;
    value_10 = vec2(0.0);
    value_10 = _e740;
    int _e744 = directed_cursor;
    directed_cursor = (_e744 + 1);
    vec2 _e747 = value_10;
    vec2 _e748 = pair_third;
    value_11 = vec2(0.0);
    value_11 = _e748;
    int _e752 = directed_cursor;
    directed_cursor = (_e752 + 1);
    vec2 _e755 = value_11;
    uint _e762 = _naga_fmaf_ru(floatBitsToUint(_e739.x), floatBitsToUint(_e747.x), floatBitsToUint(_e755.x));
    uint _e770 = _naga_fmaf_ru(floatBitsToUint(_e739.y), floatBitsToUint(_e747.y), floatBitsToUint(_e755.y));
    pair_ru = vec2(uintBitsToFloat(_e762), uintBitsToFloat(_e770));
    float _e775 = pair_ru.x;
    _group_0_binding_1_cs[uint((base + 31u))] = floatBitsToUint(_e775);
    float _e782 = pair_ru.y;
    _group_0_binding_1_cs[uint((base + 32u))] = floatBitsToUint(_e782);
    int _e788 = directed_cursor;
    _group_0_binding_1_cs[uint((base + 33u))] = uint(_e788);
}

