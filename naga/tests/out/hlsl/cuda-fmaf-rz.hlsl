ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);

uint _naga_fmaf_rz(uint left_bits, uint right_bits, uint addend_bits)
{
    uint stage = (uint)0;
    uint stage_1 = (uint)0;
    uint stage_2 = (uint)0;
    uint stage_3 = (uint)0;
    uint stage_4 = (uint)0;
    uint stage_5 = (uint)0;
    int stage_6 = (int)0;
    int stage_7 = (int)0;
    uint stage_8 = (uint)0;
    int stage_9 = (int)0;
    uint stage_10 = (uint)0;
    uint stage_11 = (uint)0;
    uint stage_12 = (uint)0;
    uint stage_13 = (uint)0;
    int stage_14 = (int)0;
    int stage_15 = (int)0;
    uint stage_16 = (uint)0;
    uint stage_17 = (uint)0;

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
    int _e107 = int(((_e94 != 0u) ? (63u - (31u - firstbithigh((_e94 | 1u)))) : (31u - (31u - firstbithigh((_e92 | 1u))))));
    int _e109 = asint(asuint(int(50)) - asuint(_e107));
    uint _e119 = (uint(min(max(_e109, int(0)), int(31))) & 31u);
    bool _e143 = (_e109 < int(32));
    stage_2 = (_e143 ? (_e92 << _e119) : 0u);
    uint _e147 = stage_2;
    stage_3 = (_e143 ? ((_e94 << _e119) | ((_e109 > int(0)) ? (_e92 >> (uint(min(max(asint(asuint(int(32)) - asuint(_e109)), int(0)), int(31))) & 31u)) : 0u)) : (_e92 << (uint(min(max(asint(asuint(_e109) - asuint(int(32))), int(0)), int(31))) & 31u)));
    uint _e149 = stage_3;
    int _e151 = asint(asuint(asint(asuint(asint(asuint(int((_e41 ? _e40 : 1u))) - asuint(int(150)))) + asuint(asint(asuint(int((_e50 ? _e49 : 1u))) - asuint(int(150)))))) + asuint(_e107));
    int _e164 = int(((0u != 0u) ? (63u - (31u - firstbithigh((0u | 1u)))) : (31u - (31u - firstbithigh((_e62 | 1u))))));
    int _e165 = asint(asuint(int(50)) - asuint(_e164));
    uint _e175 = (uint(min(max(_e165, int(0)), int(31))) & 31u);
    bool _e199 = (_e165 < int(32));
    stage_4 = (_e199 ? (_e62 << _e175) : 0u);
    uint _e203 = stage_4;
    stage_5 = (_e199 ? ((0u << _e175) | ((_e165 > int(0)) ? (_e62 >> (uint(min(max(asint(asuint(int(32)) - asuint(_e165)), int(0)), int(31))) & 31u)) : 0u)) : (_e62 << (uint(min(max(asint(asuint(_e165) - asuint(int(32))), int(0)), int(31))) & 31u)));
    uint _e205 = stage_5;
    int _e207 = (_e23 ? _e151 : asint(asuint(asint(asuint(int((_e59 ? _e58 : 1u))) - asuint(int(150)))) + asuint(_e164)));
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
    stage_9 = asint(asuint(_e225) - asuint(_e227));
    int _e232 = stage_9;
    uint _e244 = (uint(min(max(_e232, int(0)), int(31))) & 31u);
    uint _e272 = (uint(min(max(asint(asuint(_e232) - asuint(int(32))), int(0)), int(31))) & 31u);
    bool _e281 = (_e232 < int(32));
    bool _e287 = (_e232 < int(64));
    int _e290 = asint(asuint(int(0)) - asuint(_e232));
    uint _e300 = (uint(min(max(_e290, int(0)), int(31))) & 31u);
    bool _e324 = (_e290 < int(32));
    bool _e327 = (_e232 <= int(0));
    stage_10 = (_e327 ? (_e324 ? (_e219 << _e300) : 0u) : (_e287 ? (_e281 ? (((_e219 >> _e244) | ((_e232 > int(0)) ? (_e220 << (uint(min(max(asint(asuint(int(32)) - asuint(_e232)), int(0)), int(31))) & 31u)) : 0u)) | uint(((_e219 & ((1u << _e244) - 1u)) != 0u))) : ((_e220 >> _e272) | uint((((_e220 & ((1u << _e272) - 1u)) | _e219) != 0u)))) : uint(((_e220 | _e219) != 0u))));
    uint _e331 = stage_10;
    stage_11 = (_e327 ? (_e324 ? ((_e220 << _e300) | ((_e290 > int(0)) ? (_e219 >> (uint(min(max(asint(asuint(int(32)) - asuint(_e290)), int(0)), int(31))) & 31u)) : 0u)) : (_e219 << (uint(min(max(asint(asuint(_e290) - asuint(int(32))), int(0)), int(31))) & 31u))) : (_e287 ? (_e281 ? (_e220 >> _e244) : 0u) : 0u));
    uint _e333 = stage_11;
    uint _e334 = (_e217 + _e331);
    stage_12 = (_e32 ? (_e217 - _e331) : _e334);
    uint _e347 = stage_12;
    stage_13 = (_e32 ? ((_e218 - _e333) - uint((_e217 < _e331))) : ((_e218 + _e333) + uint((_e334 < _e217))));
    uint _e349 = stage_13;
    if (((_e347 | _e349) == 0u)) {
        return 0u;
    }
    int _e365 = asint(asuint(_e225) - asuint(int(50)));
    int _e370 = max(asint(asuint(asint(asuint(int(((_e349 != 0u) ? (63u - (31u - firstbithigh((_e349 | 1u)))) : (31u - (31u - firstbithigh((_e347 | 1u))))))) + asuint(_e365))) - asuint(int(23))), int(-149));
    stage_14 = _e370;
    int _e375 = stage_14;
    stage_15 = asint(asuint(asint(asuint(_e370) - asuint(_e365))) - asuint(int(3)));
    int _e377 = stage_15;
    uint _e389 = (uint(min(max(_e377, int(0)), int(31))) & 31u);
    uint _e417 = (uint(min(max(asint(asuint(_e377) - asuint(int(32))), int(0)), int(31))) & 31u);
    bool _e426 = (_e377 < int(32));
    bool _e432 = (_e377 < int(64));
    int _e435 = asint(asuint(int(0)) - asuint(_e377));
    uint _e445 = (uint(min(max(_e435, int(0)), int(31))) & 31u);
    bool _e469 = (_e435 < int(32));
    bool _e472 = (_e377 <= int(0));
    stage_16 = (_e472 ? (_e469 ? (_e347 << _e445) : 0u) : (_e432 ? (_e426 ? (((_e347 >> _e389) | ((_e377 > int(0)) ? (_e349 << (uint(min(max(asint(asuint(int(32)) - asuint(_e377)), int(0)), int(31))) & 31u)) : 0u)) | uint(((_e347 & ((1u << _e389) - 1u)) != 0u))) : ((_e349 >> _e417) | uint((((_e349 & ((1u << _e417) - 1u)) | _e347) != 0u)))) : uint(((_e349 | _e347) != 0u))));
    uint _e476 = stage_16;
    stage_17 = (_e472 ? (_e469 ? ((_e349 << _e445) | ((_e435 > int(0)) ? (_e347 >> (uint(min(max(asint(asuint(int(32)) - asuint(_e435)), int(0)), int(31))) & 31u)) : 0u)) : (_e347 << (uint(min(max(asint(asuint(_e435) - asuint(int(32))), int(0)), int(31))) & 31u))) : (_e432 ? (_e426 ? (_e349 >> _e389) : 0u) : 0u));
    uint _e479 = (_e476 >> 3u);
    int _e481 = asint(asuint(_e375) + asuint(int(150)));
    if ((_e481 >= int(255))) {
        return (_e229 | 2139095039u);
    }
    return (_e229 | ((((_e479 >= 8388608u) ? uint(max(_e481, int(0))) : 0u) << 23u) | (_e479 & 8388607u)));
}

float truncate_fused(float first, float second, float third)
{
    const uint _e6 = _naga_fmaf_rz(asuint(first), asuint(second), asuint(third));
    return asfloat(_e6);
}

int _fmaf_rz(bool first_1, bool second_1, bool third_1)
{
    int local_3 = (int)0;

    if (first_1) {
        local_3 = int(7);
    } else {
        local_3 = int(9);
    }
    int _e6 = local_3;
    return _e6;
}

uint _naga_fabsf(uint input_bits)
{
    uint _e2 = (input_bits & 2147483647u);
    return ((_e2 > 2139095040u) ? 2143289344u : _e2);
}

uint _naga_fmaf_rn(uint left_bits_1, uint right_bits_1, uint addend_bits_1)
{
    uint stage_18 = (uint)0;
    uint stage_19 = (uint)0;
    uint stage_20 = (uint)0;
    uint stage_21 = (uint)0;
    uint stage_22 = (uint)0;
    uint stage_23 = (uint)0;
    int stage_24 = (int)0;
    int stage_25 = (int)0;
    uint stage_26 = (uint)0;
    int stage_27 = (int)0;
    uint stage_28 = (uint)0;
    uint stage_29 = (uint)0;
    uint stage_30 = (uint)0;
    uint stage_31 = (uint)0;
    int stage_32 = (int)0;
    int stage_33 = (int)0;
    uint stage_34 = (uint)0;
    uint stage_35 = (uint)0;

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
    int _e107 = int(((_e94 != 0u) ? (63u - (31u - firstbithigh((_e94 | 1u)))) : (31u - (31u - firstbithigh((_e92 | 1u))))));
    int _e109 = asint(asuint(int(50)) - asuint(_e107));
    uint _e119 = (uint(min(max(_e109, int(0)), int(31))) & 31u);
    bool _e143 = (_e109 < int(32));
    stage_20 = (_e143 ? (_e92 << _e119) : 0u);
    uint _e147 = stage_20;
    stage_21 = (_e143 ? ((_e94 << _e119) | ((_e109 > int(0)) ? (_e92 >> (uint(min(max(asint(asuint(int(32)) - asuint(_e109)), int(0)), int(31))) & 31u)) : 0u)) : (_e92 << (uint(min(max(asint(asuint(_e109) - asuint(int(32))), int(0)), int(31))) & 31u)));
    uint _e149 = stage_21;
    int _e151 = asint(asuint(asint(asuint(asint(asuint(int((_e41 ? _e40 : 1u))) - asuint(int(150)))) + asuint(asint(asuint(int((_e50 ? _e49 : 1u))) - asuint(int(150)))))) + asuint(_e107));
    int _e164 = int(((0u != 0u) ? (63u - (31u - firstbithigh((0u | 1u)))) : (31u - (31u - firstbithigh((_e62 | 1u))))));
    int _e165 = asint(asuint(int(50)) - asuint(_e164));
    uint _e175 = (uint(min(max(_e165, int(0)), int(31))) & 31u);
    bool _e199 = (_e165 < int(32));
    stage_22 = (_e199 ? (_e62 << _e175) : 0u);
    uint _e203 = stage_22;
    stage_23 = (_e199 ? ((0u << _e175) | ((_e165 > int(0)) ? (_e62 >> (uint(min(max(asint(asuint(int(32)) - asuint(_e165)), int(0)), int(31))) & 31u)) : 0u)) : (_e62 << (uint(min(max(asint(asuint(_e165) - asuint(int(32))), int(0)), int(31))) & 31u)));
    uint _e205 = stage_23;
    int _e207 = (_e23 ? _e151 : asint(asuint(asint(asuint(int((_e59 ? _e58 : 1u))) - asuint(int(150)))) + asuint(_e164)));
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
    stage_27 = asint(asuint(_e225) - asuint(_e227));
    int _e232 = stage_27;
    uint _e244 = (uint(min(max(_e232, int(0)), int(31))) & 31u);
    uint _e272 = (uint(min(max(asint(asuint(_e232) - asuint(int(32))), int(0)), int(31))) & 31u);
    bool _e281 = (_e232 < int(32));
    bool _e287 = (_e232 < int(64));
    int _e290 = asint(asuint(int(0)) - asuint(_e232));
    uint _e300 = (uint(min(max(_e290, int(0)), int(31))) & 31u);
    bool _e324 = (_e290 < int(32));
    bool _e327 = (_e232 <= int(0));
    stage_28 = (_e327 ? (_e324 ? (_e219 << _e300) : 0u) : (_e287 ? (_e281 ? (((_e219 >> _e244) | ((_e232 > int(0)) ? (_e220 << (uint(min(max(asint(asuint(int(32)) - asuint(_e232)), int(0)), int(31))) & 31u)) : 0u)) | uint(((_e219 & ((1u << _e244) - 1u)) != 0u))) : ((_e220 >> _e272) | uint((((_e220 & ((1u << _e272) - 1u)) | _e219) != 0u)))) : uint(((_e220 | _e219) != 0u))));
    uint _e331 = stage_28;
    stage_29 = (_e327 ? (_e324 ? ((_e220 << _e300) | ((_e290 > int(0)) ? (_e219 >> (uint(min(max(asint(asuint(int(32)) - asuint(_e290)), int(0)), int(31))) & 31u)) : 0u)) : (_e219 << (uint(min(max(asint(asuint(_e290) - asuint(int(32))), int(0)), int(31))) & 31u))) : (_e287 ? (_e281 ? (_e220 >> _e244) : 0u) : 0u));
    uint _e333 = stage_29;
    uint _e334 = (_e217 + _e331);
    stage_30 = (_e32 ? (_e217 - _e331) : _e334);
    uint _e347 = stage_30;
    stage_31 = (_e32 ? ((_e218 - _e333) - uint((_e217 < _e331))) : ((_e218 + _e333) + uint((_e334 < _e217))));
    uint _e349 = stage_31;
    if (((_e347 | _e349) == 0u)) {
        return 0u;
    }
    int _e365 = asint(asuint(_e225) - asuint(int(50)));
    int _e370 = max(asint(asuint(asint(asuint(int(((_e349 != 0u) ? (63u - (31u - firstbithigh((_e349 | 1u)))) : (31u - (31u - firstbithigh((_e347 | 1u))))))) + asuint(_e365))) - asuint(int(23))), int(-149));
    stage_32 = _e370;
    int _e375 = stage_32;
    stage_33 = asint(asuint(asint(asuint(_e370) - asuint(_e365))) - asuint(int(3)));
    int _e377 = stage_33;
    uint _e389 = (uint(min(max(_e377, int(0)), int(31))) & 31u);
    uint _e417 = (uint(min(max(asint(asuint(_e377) - asuint(int(32))), int(0)), int(31))) & 31u);
    bool _e426 = (_e377 < int(32));
    bool _e432 = (_e377 < int(64));
    int _e435 = asint(asuint(int(0)) - asuint(_e377));
    uint _e445 = (uint(min(max(_e435, int(0)), int(31))) & 31u);
    bool _e469 = (_e435 < int(32));
    bool _e472 = (_e377 <= int(0));
    stage_34 = (_e472 ? (_e469 ? (_e347 << _e445) : 0u) : (_e432 ? (_e426 ? (((_e347 >> _e389) | ((_e377 > int(0)) ? (_e349 << (uint(min(max(asint(asuint(int(32)) - asuint(_e377)), int(0)), int(31))) & 31u)) : 0u)) | uint(((_e347 & ((1u << _e389) - 1u)) != 0u))) : ((_e349 >> _e417) | uint((((_e349 & ((1u << _e417) - 1u)) | _e347) != 0u)))) : uint(((_e349 | _e347) != 0u))));
    uint _e476 = stage_34;
    stage_35 = (_e472 ? (_e469 ? ((_e349 << _e445) | ((_e435 > int(0)) ? (_e347 >> (uint(min(max(asint(asuint(int(32)) - asuint(_e435)), int(0)), int(31))) & 31u)) : 0u)) : (_e347 << (uint(min(max(asint(asuint(_e435) - asuint(int(32))), int(0)), int(31))) & 31u))) : (_e432 ? (_e426 ? (_e349 >> _e389) : 0u) : 0u));
    uint _e481 = (_e476 >> 3u);
    uint _e482 = (_e476 & 7u);
    uint _e490 = (_e481 + uint(((_e482 > 4u) || ((_e482 == 4u) && ((_e481 & 1u) != 0u)))));
    bool _e492 = (_e490 >= 16777216u);
    uint _e494 = (_e492 ? (_e490 >> 1u) : _e490);
    int _e498 = asint(asuint(asint(asuint(_e375) + asuint(int(_e492)))) + asuint(int(150)));
    if ((_e498 >= int(255))) {
        return (_e229 | 2139095040u);
    }
    return (_e229 | ((((_e494 >= 8388608u) ? uint(max(_e498, int(0))) : 0u) << 23u) | (_e494 & 8388607u)));
}

uint _naga_fmaf_rd(uint left_bits_2, uint right_bits_2, uint addend_bits_2)
{
    uint stage_36 = (uint)0;
    uint stage_37 = (uint)0;
    uint stage_38 = (uint)0;
    uint stage_39 = (uint)0;
    uint stage_40 = (uint)0;
    uint stage_41 = (uint)0;
    int stage_42 = (int)0;
    int stage_43 = (int)0;
    uint stage_44 = (uint)0;
    int stage_45 = (int)0;
    uint stage_46 = (uint)0;
    uint stage_47 = (uint)0;
    uint stage_48 = (uint)0;
    uint stage_49 = (uint)0;
    int stage_50 = (int)0;
    int stage_51 = (int)0;
    uint stage_52 = (uint)0;
    uint stage_53 = (uint)0;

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
    int _e107 = int(((_e94 != 0u) ? (63u - (31u - firstbithigh((_e94 | 1u)))) : (31u - (31u - firstbithigh((_e92 | 1u))))));
    int _e109 = asint(asuint(int(50)) - asuint(_e107));
    uint _e119 = (uint(min(max(_e109, int(0)), int(31))) & 31u);
    bool _e143 = (_e109 < int(32));
    stage_38 = (_e143 ? (_e92 << _e119) : 0u);
    uint _e147 = stage_38;
    stage_39 = (_e143 ? ((_e94 << _e119) | ((_e109 > int(0)) ? (_e92 >> (uint(min(max(asint(asuint(int(32)) - asuint(_e109)), int(0)), int(31))) & 31u)) : 0u)) : (_e92 << (uint(min(max(asint(asuint(_e109) - asuint(int(32))), int(0)), int(31))) & 31u)));
    uint _e149 = stage_39;
    int _e151 = asint(asuint(asint(asuint(asint(asuint(int((_e41 ? _e40 : 1u))) - asuint(int(150)))) + asuint(asint(asuint(int((_e50 ? _e49 : 1u))) - asuint(int(150)))))) + asuint(_e107));
    int _e164 = int(((0u != 0u) ? (63u - (31u - firstbithigh((0u | 1u)))) : (31u - (31u - firstbithigh((_e62 | 1u))))));
    int _e165 = asint(asuint(int(50)) - asuint(_e164));
    uint _e175 = (uint(min(max(_e165, int(0)), int(31))) & 31u);
    bool _e199 = (_e165 < int(32));
    stage_40 = (_e199 ? (_e62 << _e175) : 0u);
    uint _e203 = stage_40;
    stage_41 = (_e199 ? ((0u << _e175) | ((_e165 > int(0)) ? (_e62 >> (uint(min(max(asint(asuint(int(32)) - asuint(_e165)), int(0)), int(31))) & 31u)) : 0u)) : (_e62 << (uint(min(max(asint(asuint(_e165) - asuint(int(32))), int(0)), int(31))) & 31u)));
    uint _e205 = stage_41;
    int _e207 = (_e23 ? _e151 : asint(asuint(asint(asuint(int((_e59 ? _e58 : 1u))) - asuint(int(150)))) + asuint(_e164)));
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
    stage_45 = asint(asuint(_e225) - asuint(_e227));
    int _e232 = stage_45;
    uint _e244 = (uint(min(max(_e232, int(0)), int(31))) & 31u);
    uint _e272 = (uint(min(max(asint(asuint(_e232) - asuint(int(32))), int(0)), int(31))) & 31u);
    bool _e281 = (_e232 < int(32));
    bool _e287 = (_e232 < int(64));
    int _e290 = asint(asuint(int(0)) - asuint(_e232));
    uint _e300 = (uint(min(max(_e290, int(0)), int(31))) & 31u);
    bool _e324 = (_e290 < int(32));
    bool _e327 = (_e232 <= int(0));
    stage_46 = (_e327 ? (_e324 ? (_e219 << _e300) : 0u) : (_e287 ? (_e281 ? (((_e219 >> _e244) | ((_e232 > int(0)) ? (_e220 << (uint(min(max(asint(asuint(int(32)) - asuint(_e232)), int(0)), int(31))) & 31u)) : 0u)) | uint(((_e219 & ((1u << _e244) - 1u)) != 0u))) : ((_e220 >> _e272) | uint((((_e220 & ((1u << _e272) - 1u)) | _e219) != 0u)))) : uint(((_e220 | _e219) != 0u))));
    uint _e331 = stage_46;
    stage_47 = (_e327 ? (_e324 ? ((_e220 << _e300) | ((_e290 > int(0)) ? (_e219 >> (uint(min(max(asint(asuint(int(32)) - asuint(_e290)), int(0)), int(31))) & 31u)) : 0u)) : (_e219 << (uint(min(max(asint(asuint(_e290) - asuint(int(32))), int(0)), int(31))) & 31u))) : (_e287 ? (_e281 ? (_e220 >> _e244) : 0u) : 0u));
    uint _e333 = stage_47;
    uint _e334 = (_e217 + _e331);
    stage_48 = (_e32 ? (_e217 - _e331) : _e334);
    uint _e347 = stage_48;
    stage_49 = (_e32 ? ((_e218 - _e333) - uint((_e217 < _e331))) : ((_e218 + _e333) + uint((_e334 < _e217))));
    uint _e349 = stage_49;
    if (((_e347 | _e349) == 0u)) {
        return 2147483648u;
    }
    int _e365 = asint(asuint(_e225) - asuint(int(50)));
    int _e370 = max(asint(asuint(asint(asuint(int(((_e349 != 0u) ? (63u - (31u - firstbithigh((_e349 | 1u)))) : (31u - (31u - firstbithigh((_e347 | 1u))))))) + asuint(_e365))) - asuint(int(23))), int(-149));
    stage_50 = _e370;
    int _e375 = stage_50;
    stage_51 = asint(asuint(asint(asuint(_e370) - asuint(_e365))) - asuint(int(3)));
    int _e377 = stage_51;
    uint _e389 = (uint(min(max(_e377, int(0)), int(31))) & 31u);
    uint _e417 = (uint(min(max(asint(asuint(_e377) - asuint(int(32))), int(0)), int(31))) & 31u);
    bool _e426 = (_e377 < int(32));
    bool _e432 = (_e377 < int(64));
    int _e435 = asint(asuint(int(0)) - asuint(_e377));
    uint _e445 = (uint(min(max(_e435, int(0)), int(31))) & 31u);
    bool _e469 = (_e435 < int(32));
    bool _e472 = (_e377 <= int(0));
    stage_52 = (_e472 ? (_e469 ? (_e347 << _e445) : 0u) : (_e432 ? (_e426 ? (((_e347 >> _e389) | ((_e377 > int(0)) ? (_e349 << (uint(min(max(asint(asuint(int(32)) - asuint(_e377)), int(0)), int(31))) & 31u)) : 0u)) | uint(((_e347 & ((1u << _e389) - 1u)) != 0u))) : ((_e349 >> _e417) | uint((((_e349 & ((1u << _e417) - 1u)) | _e347) != 0u)))) : uint(((_e349 | _e347) != 0u))));
    uint _e476 = stage_52;
    stage_53 = (_e472 ? (_e469 ? ((_e349 << _e445) | ((_e435 > int(0)) ? (_e347 >> (uint(min(max(asint(asuint(int(32)) - asuint(_e435)), int(0)), int(31))) & 31u)) : 0u)) : (_e347 << (uint(min(max(asint(asuint(_e435) - asuint(int(32))), int(0)), int(31))) & 31u))) : (_e432 ? (_e426 ? (_e349 >> _e389) : 0u) : 0u));
    bool _e479 = (_e229 != 0u);
    uint _e486 = ((_e476 >> 3u) + uint((_e479 && ((_e476 & 7u) > 0u))));
    bool _e488 = (_e486 >= 16777216u);
    uint _e490 = (_e488 ? (_e486 >> 1u) : _e486);
    int _e494 = asint(asuint(asint(asuint(_e375) + asuint(int(_e488)))) + asuint(int(150)));
    if ((_e494 >= int(255))) {
        return (_e229 | (_e479 ? 2139095040u : 2139095039u));
    }
    return (_e229 | ((((_e490 >= 8388608u) ? uint(max(_e494, int(0))) : 0u) << 23u) | (_e490 & 8388607u)));
}

uint _naga_fmaf_ru(uint left_bits_3, uint right_bits_3, uint addend_bits_3)
{
    uint stage_54 = (uint)0;
    uint stage_55 = (uint)0;
    uint stage_56 = (uint)0;
    uint stage_57 = (uint)0;
    uint stage_58 = (uint)0;
    uint stage_59 = (uint)0;
    int stage_60 = (int)0;
    int stage_61 = (int)0;
    uint stage_62 = (uint)0;
    int stage_63 = (int)0;
    uint stage_64 = (uint)0;
    uint stage_65 = (uint)0;
    uint stage_66 = (uint)0;
    uint stage_67 = (uint)0;
    int stage_68 = (int)0;
    int stage_69 = (int)0;
    uint stage_70 = (uint)0;
    uint stage_71 = (uint)0;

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
    int _e107 = int(((_e94 != 0u) ? (63u - (31u - firstbithigh((_e94 | 1u)))) : (31u - (31u - firstbithigh((_e92 | 1u))))));
    int _e109 = asint(asuint(int(50)) - asuint(_e107));
    uint _e119 = (uint(min(max(_e109, int(0)), int(31))) & 31u);
    bool _e143 = (_e109 < int(32));
    stage_56 = (_e143 ? (_e92 << _e119) : 0u);
    uint _e147 = stage_56;
    stage_57 = (_e143 ? ((_e94 << _e119) | ((_e109 > int(0)) ? (_e92 >> (uint(min(max(asint(asuint(int(32)) - asuint(_e109)), int(0)), int(31))) & 31u)) : 0u)) : (_e92 << (uint(min(max(asint(asuint(_e109) - asuint(int(32))), int(0)), int(31))) & 31u)));
    uint _e149 = stage_57;
    int _e151 = asint(asuint(asint(asuint(asint(asuint(int((_e41 ? _e40 : 1u))) - asuint(int(150)))) + asuint(asint(asuint(int((_e50 ? _e49 : 1u))) - asuint(int(150)))))) + asuint(_e107));
    int _e164 = int(((0u != 0u) ? (63u - (31u - firstbithigh((0u | 1u)))) : (31u - (31u - firstbithigh((_e62 | 1u))))));
    int _e165 = asint(asuint(int(50)) - asuint(_e164));
    uint _e175 = (uint(min(max(_e165, int(0)), int(31))) & 31u);
    bool _e199 = (_e165 < int(32));
    stage_58 = (_e199 ? (_e62 << _e175) : 0u);
    uint _e203 = stage_58;
    stage_59 = (_e199 ? ((0u << _e175) | ((_e165 > int(0)) ? (_e62 >> (uint(min(max(asint(asuint(int(32)) - asuint(_e165)), int(0)), int(31))) & 31u)) : 0u)) : (_e62 << (uint(min(max(asint(asuint(_e165) - asuint(int(32))), int(0)), int(31))) & 31u)));
    uint _e205 = stage_59;
    int _e207 = (_e23 ? _e151 : asint(asuint(asint(asuint(int((_e59 ? _e58 : 1u))) - asuint(int(150)))) + asuint(_e164)));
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
    stage_63 = asint(asuint(_e225) - asuint(_e227));
    int _e232 = stage_63;
    uint _e244 = (uint(min(max(_e232, int(0)), int(31))) & 31u);
    uint _e272 = (uint(min(max(asint(asuint(_e232) - asuint(int(32))), int(0)), int(31))) & 31u);
    bool _e281 = (_e232 < int(32));
    bool _e287 = (_e232 < int(64));
    int _e290 = asint(asuint(int(0)) - asuint(_e232));
    uint _e300 = (uint(min(max(_e290, int(0)), int(31))) & 31u);
    bool _e324 = (_e290 < int(32));
    bool _e327 = (_e232 <= int(0));
    stage_64 = (_e327 ? (_e324 ? (_e219 << _e300) : 0u) : (_e287 ? (_e281 ? (((_e219 >> _e244) | ((_e232 > int(0)) ? (_e220 << (uint(min(max(asint(asuint(int(32)) - asuint(_e232)), int(0)), int(31))) & 31u)) : 0u)) | uint(((_e219 & ((1u << _e244) - 1u)) != 0u))) : ((_e220 >> _e272) | uint((((_e220 & ((1u << _e272) - 1u)) | _e219) != 0u)))) : uint(((_e220 | _e219) != 0u))));
    uint _e331 = stage_64;
    stage_65 = (_e327 ? (_e324 ? ((_e220 << _e300) | ((_e290 > int(0)) ? (_e219 >> (uint(min(max(asint(asuint(int(32)) - asuint(_e290)), int(0)), int(31))) & 31u)) : 0u)) : (_e219 << (uint(min(max(asint(asuint(_e290) - asuint(int(32))), int(0)), int(31))) & 31u))) : (_e287 ? (_e281 ? (_e220 >> _e244) : 0u) : 0u));
    uint _e333 = stage_65;
    uint _e334 = (_e217 + _e331);
    stage_66 = (_e32 ? (_e217 - _e331) : _e334);
    uint _e347 = stage_66;
    stage_67 = (_e32 ? ((_e218 - _e333) - uint((_e217 < _e331))) : ((_e218 + _e333) + uint((_e334 < _e217))));
    uint _e349 = stage_67;
    if (((_e347 | _e349) == 0u)) {
        return 0u;
    }
    int _e365 = asint(asuint(_e225) - asuint(int(50)));
    int _e370 = max(asint(asuint(asint(asuint(int(((_e349 != 0u) ? (63u - (31u - firstbithigh((_e349 | 1u)))) : (31u - (31u - firstbithigh((_e347 | 1u))))))) + asuint(_e365))) - asuint(int(23))), int(-149));
    stage_68 = _e370;
    int _e375 = stage_68;
    stage_69 = asint(asuint(asint(asuint(_e370) - asuint(_e365))) - asuint(int(3)));
    int _e377 = stage_69;
    uint _e389 = (uint(min(max(_e377, int(0)), int(31))) & 31u);
    uint _e417 = (uint(min(max(asint(asuint(_e377) - asuint(int(32))), int(0)), int(31))) & 31u);
    bool _e426 = (_e377 < int(32));
    bool _e432 = (_e377 < int(64));
    int _e435 = asint(asuint(int(0)) - asuint(_e377));
    uint _e445 = (uint(min(max(_e435, int(0)), int(31))) & 31u);
    bool _e469 = (_e435 < int(32));
    bool _e472 = (_e377 <= int(0));
    stage_70 = (_e472 ? (_e469 ? (_e347 << _e445) : 0u) : (_e432 ? (_e426 ? (((_e347 >> _e389) | ((_e377 > int(0)) ? (_e349 << (uint(min(max(asint(asuint(int(32)) - asuint(_e377)), int(0)), int(31))) & 31u)) : 0u)) | uint(((_e347 & ((1u << _e389) - 1u)) != 0u))) : ((_e349 >> _e417) | uint((((_e349 & ((1u << _e417) - 1u)) | _e347) != 0u)))) : uint(((_e349 | _e347) != 0u))));
    uint _e476 = stage_70;
    stage_71 = (_e472 ? (_e469 ? ((_e349 << _e445) | ((_e435 > int(0)) ? (_e347 >> (uint(min(max(asint(asuint(int(32)) - asuint(_e435)), int(0)), int(31))) & 31u)) : 0u)) : (_e347 << (uint(min(max(asint(asuint(_e435) - asuint(int(32))), int(0)), int(31))) & 31u))) : (_e432 ? (_e426 ? (_e349 >> _e389) : 0u) : 0u));
    bool _e479 = (_e229 == 0u);
    uint _e486 = ((_e476 >> 3u) + uint((_e479 && ((_e476 & 7u) > 0u))));
    bool _e488 = (_e486 >= 16777216u);
    uint _e490 = (_e488 ? (_e486 >> 1u) : _e486);
    int _e494 = asint(asuint(asint(asuint(_e375) + asuint(int(_e488)))) + asuint(int(150)));
    if ((_e494 >= int(255))) {
        return (_e229 | (_e479 ? 2139095040u : 2139095039u));
    }
    return (_e229 | ((((_e490 >= 8388608u) ? uint(max(_e494, int(0))) : 0u) << 23u) | (_e490 & 8388607u)));
}

float2 ZeroValuefloat2() {
    return (float2)0;
}

[numthreads(32, 1, 1)]
void fused_round_zero(uint3 threadIdx : SV_GroupThreadID, uint3 blockIdx : SV_GroupID)
{
    int cursor = (int)0;
    bool local = (bool)0;
    bool local_1 = (bool)0;
    float local_2 = (float)0;
    int directed_cursor = (int)0;
    float2 pair_first = (float2)0;
    float2 pair_second = (float2)0;
    float2 pair_third = (float2)0;
    float2 pair_rn = (float2)0;
    float2 pair_rz = (float2)0;
    float2 pair_rd = (float2)0;
    float2 pair_ru = (float2)0;
    float2 value = (float2)0;
    float2 value_1 = (float2)0;
    float2 value_2 = (float2)0;
    float2 value_3 = (float2)0;
    float2 value_4 = (float2)0;
    float2 value_5 = (float2)0;
    float2 value_6 = (float2)0;
    float2 value_7 = (float2)0;
    float2 value_8 = (float2)0;
    float2 value_9 = (float2)0;
    float2 value_10 = (float2)0;
    float2 value_11 = (float2)0;

    uint index = (threadIdx.x + (blockIdx.x * 32u));
    if ((index >= 4096u)) {
        return;
    }
    uint base = (4u + (index * 34u));
    uint _e18 = asuint(input.Load(uint((index * 3u))*4));
    float first_2 = asfloat(_e18);
    uint _e26 = asuint(input.Load(uint(((index * 3u) + 1u))*4));
    float second_2 = asfloat(_e26);
    uint _e34 = asuint(input.Load(uint(((index * 3u) + 2u))*4));
    float third_2 = asfloat(_e34);
    const uint _e39 = _naga_fmaf_rz(asuint(first_2), asuint(second_2), asuint(third_2));
    output.Store(base*4, asuint(asuint(asfloat(_e39))));
    const float _e44 = truncate_fused(first_2, second_2, third_2);
    output.Store(uint((base + 1u))*4, asuint(asuint(_e44)));
    cursor = int(0);
    int _e54 = cursor;
    cursor = asint(asuint(_e54) + asuint(int(1)));
    uint _e61 = asuint(input.Load(uint(((index * 3u) + uint(_e54)))*4));
    int _e65 = cursor;
    cursor = asint(asuint(_e65) + asuint(int(1)));
    uint _e72 = asuint(input.Load(uint(((index * 3u) + uint(_e65)))*4));
    int _e76 = cursor;
    cursor = asint(asuint(_e76) + asuint(int(1)));
    uint _e83 = asuint(input.Load(uint(((index * 3u) + uint(_e76)))*4));
    const float _e85 = truncate_fused(asfloat(_e61), asfloat(_e72), asfloat(_e83));
    output.Store(uint((base + 2u))*4, asuint(asuint(_e85)));
    local = false;
    if (false) {
        int _e93 = cursor;
        cursor = asint(asuint(_e93) + asuint(int(1)));
        const uint _e100 = _naga_fmaf_rz(asuint(float(_e93)), asuint(first_2), asuint(second_2));
        const uint _e103 = _naga_fabsf(asuint(asfloat(_e100)));
        local = (_e103 != 0u);
    }
    local_1 = true;
    if (true) {
    } else {
        int _e108 = cursor;
        cursor = asint(asuint(_e108) + asuint(int(1)));
        const uint _e115 = _naga_fmaf_rz(asuint(first_2), asuint(float(_e108)), asuint(second_2));
        const uint _e118 = _naga_fabsf(asuint(asfloat(_e115)));
        local_1 = (_e118 != 0u);
    }
    int _e121 = cursor;
    output.Store(uint((base + 3u))*4, asuint(uint(_e121)));
    const uint _e135 = _naga_fmaf_rz(asuint(-(0.0)), asuint(1.0), asuint(-(0.0)));
    output.Store(uint((base + 4u))*4, asuint(asuint(asfloat(_e135))));
    const uint _e149 = _naga_fmaf_rz(asuint(-(0.0)), asuint(1.0), asuint(0.0));
    output.Store(uint((base + 5u))*4, asuint(asuint(asfloat(_e149))));
    const float _e162 = truncate_fused(float(int(2)), float(3u), float(int(4)));
    output.Store(uint((base + 6u))*4, asuint(asuint(_e162)));
    const int _e171 = _fmaf_rz(true, false, true);
    output.Store(uint((base + 7u))*4, asuint(uint(_e171)));
    if (true) {
        const uint _e181 = _naga_fmaf_rz(asuint(first_2), asuint(second_2), asuint(third_2));
        local_2 = asfloat(_e181);
    } else {
        int _e184 = cursor;
        cursor = asint(asuint(_e184) + asuint(int(1)));
        const uint _e191 = _naga_fmaf_rz(asuint(float(_e184)), asuint(first_2), asuint(second_2));
        local_2 = asfloat(_e191);
    }
    float _e195 = local_2;
    output.Store(uint((base + 8u))*4, asuint(asuint(_e195)));
    const uint _e204 = _naga_fmaf_rn(asuint(first_2), asuint(second_2), asuint(third_2));
    output.Store(uint((base + 9u))*4, asuint(asuint(asfloat(_e204))));
    directed_cursor = int(0);
    int _e215 = directed_cursor;
    directed_cursor = asint(asuint(_e215) + asuint(int(1)));
    uint _e222 = asuint(input.Load(uint(((index * 3u) + uint(_e215)))*4));
    int _e226 = directed_cursor;
    directed_cursor = asint(asuint(_e226) + asuint(int(1)));
    uint _e233 = asuint(input.Load(uint(((index * 3u) + uint(_e226)))*4));
    int _e237 = directed_cursor;
    directed_cursor = asint(asuint(_e237) + asuint(int(1)));
    uint _e244 = asuint(input.Load(uint(((index * 3u) + uint(_e237)))*4));
    const uint _e249 = _naga_fmaf_rd(asuint(asfloat(_e222)), asuint(asfloat(_e233)), asuint(asfloat(_e244)));
    output.Store(uint((base + 10u))*4, asuint(asuint(asfloat(_e249))));
    int _e256 = directed_cursor;
    output.Store(uint((base + 11u))*4, asuint(uint(_e256)));
    directed_cursor = int(0);
    int _e265 = directed_cursor;
    directed_cursor = asint(asuint(_e265) + asuint(int(1)));
    uint _e272 = asuint(input.Load(uint(((index * 3u) + uint(_e265)))*4));
    int _e276 = directed_cursor;
    directed_cursor = asint(asuint(_e276) + asuint(int(1)));
    uint _e283 = asuint(input.Load(uint(((index * 3u) + uint(_e276)))*4));
    int _e287 = directed_cursor;
    directed_cursor = asint(asuint(_e287) + asuint(int(1)));
    uint _e294 = asuint(input.Load(uint(((index * 3u) + uint(_e287)))*4));
    const uint _e299 = _naga_fmaf_ru(asuint(asfloat(_e272)), asuint(asfloat(_e283)), asuint(asfloat(_e294)));
    output.Store(uint((base + 12u))*4, asuint(asuint(asfloat(_e299))));
    int _e306 = directed_cursor;
    output.Store(uint((base + 13u))*4, asuint(uint(_e306)));
    directed_cursor = int(0);
    int _e315 = directed_cursor;
    directed_cursor = asint(asuint(_e315) + asuint(int(1)));
    uint _e322 = asuint(input.Load(uint(((index * 3u) + uint(_e315)))*4));
    int _e326 = directed_cursor;
    directed_cursor = asint(asuint(_e326) + asuint(int(1)));
    uint _e333 = asuint(input.Load(uint(((index * 3u) + uint(_e326)))*4));
    int _e337 = directed_cursor;
    directed_cursor = asint(asuint(_e337) + asuint(int(1)));
    uint _e344 = asuint(input.Load(uint(((index * 3u) + uint(_e337)))*4));
    const uint _e349 = _naga_fmaf_rn(asuint(asfloat(_e322)), asuint(asfloat(_e333)), asuint(asfloat(_e344)));
    output.Store(uint((base + 14u))*4, asuint(asuint(asfloat(_e349))));
    int _e356 = directed_cursor;
    output.Store(uint((base + 15u))*4, asuint(uint(_e356)));
    directed_cursor = int(0);
    int _e365 = directed_cursor;
    directed_cursor = asint(asuint(_e365) + asuint(int(1)));
    uint _e372 = asuint(input.Load(uint(((index * 3u) + uint(_e365)))*4));
    int _e376 = directed_cursor;
    directed_cursor = asint(asuint(_e376) + asuint(int(1)));
    uint _e383 = asuint(input.Load(uint(((index * 3u) + uint(_e376)))*4));
    int _e387 = directed_cursor;
    directed_cursor = asint(asuint(_e387) + asuint(int(1)));
    uint _e394 = asuint(input.Load(uint(((index * 3u) + uint(_e387)))*4));
    const uint _e399 = _naga_fmaf_rz(asuint(asfloat(_e372)), asuint(asfloat(_e383)), asuint(asfloat(_e394)));
    output.Store(uint((base + 16u))*4, asuint(asuint(asfloat(_e399))));
    int _e406 = directed_cursor;
    output.Store(uint((base + 17u))*4, asuint(uint(_e406)));
    directed_cursor = int(0);
    int _e415 = directed_cursor;
    directed_cursor = asint(asuint(_e415) + asuint(int(1)));
    uint _e422 = asuint(input.Load(uint(((index * 3u) + uint(_e415)))*4));
    int _e426 = directed_cursor;
    directed_cursor = asint(asuint(_e426) + asuint(int(1)));
    uint _e433 = asuint(input.Load(uint(((index * 3u) + uint(_e426)))*4));
    int _e437 = directed_cursor;
    directed_cursor = asint(asuint(_e437) + asuint(int(1)));
    uint _e444 = asuint(input.Load(uint(((index * 3u) + uint(_e437)))*4));
    const uint _e449 = _naga_fmaf_rd(asuint(asfloat(_e422)), asuint(asfloat(_e433)), asuint(asfloat(_e444)));
    output.Store(uint((base + 18u))*4, asuint(asuint(asfloat(_e449))));
    int _e456 = directed_cursor;
    output.Store(uint((base + 19u))*4, asuint(uint(_e456)));
    directed_cursor = int(0);
    int _e465 = directed_cursor;
    directed_cursor = asint(asuint(_e465) + asuint(int(1)));
    uint _e472 = asuint(input.Load(uint(((index * 3u) + uint(_e465)))*4));
    int _e476 = directed_cursor;
    directed_cursor = asint(asuint(_e476) + asuint(int(1)));
    uint _e483 = asuint(input.Load(uint(((index * 3u) + uint(_e476)))*4));
    int _e487 = directed_cursor;
    directed_cursor = asint(asuint(_e487) + asuint(int(1)));
    uint _e494 = asuint(input.Load(uint(((index * 3u) + uint(_e487)))*4));
    const uint _e499 = _naga_fmaf_ru(asuint(asfloat(_e472)), asuint(asfloat(_e483)), asuint(asfloat(_e494)));
    output.Store(uint((base + 20u))*4, asuint(asuint(asfloat(_e499))));
    int _e506 = directed_cursor;
    output.Store(uint((base + 21u))*4, asuint(uint(_e506)));
    uint other = (index ^ 1u);
    uint _e518 = asuint(input.Load(uint((other * 3u))*4));
    pair_first = float2(first_2, asfloat(_e518));
    uint _e528 = asuint(input.Load(uint(((other * 3u) + 1u))*4));
    pair_second = float2(second_2, asfloat(_e528));
    uint _e538 = asuint(input.Load(uint(((other * 3u) + 2u))*4));
    pair_third = float2(third_2, asfloat(_e538));
    directed_cursor = int(0);
    float2 _e543 = pair_first;
    value = ZeroValuefloat2();
    value = _e543;
    int _e547 = directed_cursor;
    directed_cursor = asint(asuint(_e547) + asuint(int(1)));
    float2 _e550 = value;
    float2 _e551 = pair_second;
    value_1 = ZeroValuefloat2();
    value_1 = _e551;
    int _e555 = directed_cursor;
    directed_cursor = asint(asuint(_e555) + asuint(int(1)));
    float2 _e558 = value_1;
    float2 _e559 = pair_third;
    value_2 = ZeroValuefloat2();
    value_2 = _e559;
    int _e563 = directed_cursor;
    directed_cursor = asint(asuint(_e563) + asuint(int(1)));
    float2 _e566 = value_2;
    const uint _e573 = _naga_fmaf_rn(asuint(_e550.x), asuint(_e558.x), asuint(_e566.x));
    const uint _e581 = _naga_fmaf_rn(asuint(_e550.y), asuint(_e558.y), asuint(_e566.y));
    pair_rn = float2(asfloat(_e573), asfloat(_e581));
    float _e586 = pair_rn.x;
    output.Store(uint((base + 22u))*4, asuint(asuint(_e586)));
    float _e593 = pair_rn.y;
    output.Store(uint((base + 23u))*4, asuint(asuint(_e593)));
    int _e599 = directed_cursor;
    output.Store(uint((base + 24u))*4, asuint(uint(_e599)));
    directed_cursor = int(0);
    float2 _e606 = pair_first;
    value_3 = ZeroValuefloat2();
    value_3 = _e606;
    int _e610 = directed_cursor;
    directed_cursor = asint(asuint(_e610) + asuint(int(1)));
    float2 _e613 = value_3;
    float2 _e614 = pair_second;
    value_4 = ZeroValuefloat2();
    value_4 = _e614;
    int _e618 = directed_cursor;
    directed_cursor = asint(asuint(_e618) + asuint(int(1)));
    float2 _e621 = value_4;
    float2 _e622 = pair_third;
    value_5 = ZeroValuefloat2();
    value_5 = _e622;
    int _e626 = directed_cursor;
    directed_cursor = asint(asuint(_e626) + asuint(int(1)));
    float2 _e629 = value_5;
    const uint _e636 = _naga_fmaf_rz(asuint(_e613.x), asuint(_e621.x), asuint(_e629.x));
    const uint _e644 = _naga_fmaf_rz(asuint(_e613.y), asuint(_e621.y), asuint(_e629.y));
    pair_rz = float2(asfloat(_e636), asfloat(_e644));
    float _e649 = pair_rz.x;
    output.Store(uint((base + 25u))*4, asuint(asuint(_e649)));
    float _e656 = pair_rz.y;
    output.Store(uint((base + 26u))*4, asuint(asuint(_e656)));
    int _e662 = directed_cursor;
    output.Store(uint((base + 27u))*4, asuint(uint(_e662)));
    directed_cursor = int(0);
    float2 _e669 = pair_first;
    value_6 = ZeroValuefloat2();
    value_6 = _e669;
    int _e673 = directed_cursor;
    directed_cursor = asint(asuint(_e673) + asuint(int(1)));
    float2 _e676 = value_6;
    float2 _e677 = pair_second;
    value_7 = ZeroValuefloat2();
    value_7 = _e677;
    int _e681 = directed_cursor;
    directed_cursor = asint(asuint(_e681) + asuint(int(1)));
    float2 _e684 = value_7;
    float2 _e685 = pair_third;
    value_8 = ZeroValuefloat2();
    value_8 = _e685;
    int _e689 = directed_cursor;
    directed_cursor = asint(asuint(_e689) + asuint(int(1)));
    float2 _e692 = value_8;
    const uint _e699 = _naga_fmaf_rd(asuint(_e676.x), asuint(_e684.x), asuint(_e692.x));
    const uint _e707 = _naga_fmaf_rd(asuint(_e676.y), asuint(_e684.y), asuint(_e692.y));
    pair_rd = float2(asfloat(_e699), asfloat(_e707));
    float _e712 = pair_rd.x;
    output.Store(uint((base + 28u))*4, asuint(asuint(_e712)));
    float _e719 = pair_rd.y;
    output.Store(uint((base + 29u))*4, asuint(asuint(_e719)));
    int _e725 = directed_cursor;
    output.Store(uint((base + 30u))*4, asuint(uint(_e725)));
    directed_cursor = int(0);
    float2 _e732 = pair_first;
    value_9 = ZeroValuefloat2();
    value_9 = _e732;
    int _e736 = directed_cursor;
    directed_cursor = asint(asuint(_e736) + asuint(int(1)));
    float2 _e739 = value_9;
    float2 _e740 = pair_second;
    value_10 = ZeroValuefloat2();
    value_10 = _e740;
    int _e744 = directed_cursor;
    directed_cursor = asint(asuint(_e744) + asuint(int(1)));
    float2 _e747 = value_10;
    float2 _e748 = pair_third;
    value_11 = ZeroValuefloat2();
    value_11 = _e748;
    int _e752 = directed_cursor;
    directed_cursor = asint(asuint(_e752) + asuint(int(1)));
    float2 _e755 = value_11;
    const uint _e762 = _naga_fmaf_ru(asuint(_e739.x), asuint(_e747.x), asuint(_e755.x));
    const uint _e770 = _naga_fmaf_ru(asuint(_e739.y), asuint(_e747.y), asuint(_e755.y));
    pair_ru = float2(asfloat(_e762), asfloat(_e770));
    float _e775 = pair_ru.x;
    output.Store(uint((base + 31u))*4, asuint(asuint(_e775)));
    float _e782 = pair_ru.y;
    output.Store(uint((base + 32u))*4, asuint(asuint(_e782)));
    int _e788 = directed_cursor;
    output.Store(uint((base + 33u))*4, asuint(uint(_e788)));
}
