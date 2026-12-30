// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef uint type_5[1];

uint _naga_fmaf_rz(
    uint left_bits,
    uint right_bits,
    uint addend_bits
) {
    uint stage = {};
    uint stage_1 = {};
    uint stage_2 = {};
    uint stage_3 = {};
    uint stage_4 = {};
    uint stage_5 = {};
    int stage_6 = {};
    int stage_7 = {};
    uint stage_8 = {};
    int stage_9 = {};
    uint stage_10 = {};
    uint stage_11 = {};
    uint stage_12 = {};
    uint stage_13 = {};
    int stage_14 = {};
    int stage_15 = {};
    uint stage_16 = {};
    uint stage_17 = {};
    uint _e12 = left_bits & 2147483647u;
    bool _e14 = _e12 == 2139095040u;
    bool _e15 = _e12 == 0u;
    uint _e16 = right_bits & 2147483647u;
    bool _e18 = _e16 == 2139095040u;
    bool _e19 = _e16 == 0u;
    uint _e20 = addend_bits & 2147483647u;
    bool _e22 = _e20 == 2139095040u;
    bool _e23 = _e20 == 0u;
    if (((_e12 > 2139095040u) || (_e16 > 2139095040u)) || (_e20 > 2139095040u)) {
        return 2143289344u;
    }
    if ((_e15 && _e18) || (_e19 && _e14)) {
        return 2143289344u;
    }
    uint _e30 = (left_bits ^ right_bits) & 2147483648u;
    uint _e31 = addend_bits & 2147483648u;
    bool _e32 = _e30 != _e31;
    bool _e33 = _e14 || _e18;
    if (_e33 && (_e22 && _e32)) {
        return 2143289344u;
    }
    if (_e33) {
        return _e30 | 2139095040u;
    }
    if (_e22) {
        return addend_bits;
    }
    bool _e37 = _e15 || _e19;
    if (_e37 && _e23) {
        return _e30 & _e31;
    }
    if (_e37) {
        return addend_bits;
    }
    uint _e40 = _e12 >> 23u;
    bool _e41 = _e40 != 0u;
    uint _e44 = (_e12 & 8388607u) | (_e41 ? 8388608u : 0u);
    uint _e49 = _e16 >> 23u;
    bool _e50 = _e49 != 0u;
    uint _e53 = (_e16 & 8388607u) | (_e50 ? 8388608u : 0u);
    uint _e58 = _e20 >> 23u;
    bool _e59 = _e58 != 0u;
    uint _e62 = (_e20 & 8388607u) | (_e59 ? 8388608u : 0u);
    uint _e69 = _e44 & 4095u;
    uint _e70 = _e44 >> 12u;
    uint _e71 = _e53 & 4095u;
    uint _e72 = _e53 >> 12u;
    uint _e73 = _e69 * _e71;
    uint _e78 = ((_e69 * _e72) + (_e70 * _e71)) + (_e73 >> 12u);
    uint _e81 = (_e70 * _e72) + (_e78 >> 12u);
    stage = ((_e73 & 4095u) | ((_e78 & 4095u) << 12u)) | (_e81 << 24u);
    uint _e92 = stage;
    stage_1 = _e81 >> 8u;
    uint _e94 = stage_1;
    int _e107 = static_cast<int>((_e94 != 0u) ? (63u - metal::clz(_e94 | 1u)) : (31u - metal::clz(_e92 | 1u)));
    int _e109 = as_type<int>(as_type<uint>(50) - as_type<uint>(_e107));
    uint _e119 = static_cast<uint>(metal::min(metal::max(_e109, 0), 31)) & 31u;
    bool _e143 = _e109 < 32;
    stage_2 = _e143 ? (_e92 << _e119) : 0u;
    uint _e147 = stage_2;
    stage_3 = _e143 ? ((_e94 << _e119) | ((_e109 > 0) ? (_e92 >> (static_cast<uint>(metal::min(metal::max(as_type<int>(as_type<uint>(32) - as_type<uint>(_e109)), 0), 31)) & 31u)) : 0u)) : (_e92 << (static_cast<uint>(metal::min(metal::max(as_type<int>(as_type<uint>(_e109) - as_type<uint>(32)), 0), 31)) & 31u));
    uint _e149 = stage_3;
    int _e151 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e41 ? _e40 : 1u)) - as_type<uint>(150))) + as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e50 ? _e49 : 1u)) - as_type<uint>(150))))) + as_type<uint>(_e107));
    int _e164 = static_cast<int>((0u != 0u) ? (63u - metal::clz(0u | 1u)) : (31u - metal::clz(_e62 | 1u)));
    int _e165 = as_type<int>(as_type<uint>(50) - as_type<uint>(_e164));
    uint _e175 = static_cast<uint>(metal::min(metal::max(_e165, 0), 31)) & 31u;
    bool _e199 = _e165 < 32;
    stage_4 = _e199 ? (_e62 << _e175) : 0u;
    uint _e203 = stage_4;
    stage_5 = _e199 ? ((0u << _e175) | ((_e165 > 0) ? (_e62 >> (static_cast<uint>(metal::min(metal::max(as_type<int>(as_type<uint>(32) - as_type<uint>(_e165)), 0), 31)) & 31u)) : 0u)) : (_e62 << (static_cast<uint>(metal::min(metal::max(as_type<int>(as_type<uint>(_e165) - as_type<uint>(32)), 0), 31)) & 31u));
    uint _e205 = stage_5;
    int _e207 = _e23 ? _e151 : as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e59 ? _e58 : 1u)) - as_type<uint>(150))) + as_type<uint>(_e164));
    bool _e216 = (_e151 < _e207) || ((_e151 == _e207) && ((_e149 < _e205) || ((_e149 == _e205) && (_e147 < _e203))));
    uint _e217 = _e216 ? _e203 : _e147;
    uint _e218 = _e216 ? _e205 : _e149;
    uint _e219 = _e216 ? _e147 : _e203;
    uint _e220 = _e216 ? _e149 : _e205;
    stage_6 = _e216 ? _e207 : _e151;
    int _e225 = stage_6;
    stage_7 = _e216 ? _e151 : _e207;
    int _e227 = stage_7;
    stage_8 = _e216 ? _e31 : _e30;
    uint _e229 = stage_8;
    stage_9 = as_type<int>(as_type<uint>(_e225) - as_type<uint>(_e227));
    int _e232 = stage_9;
    uint _e244 = static_cast<uint>(metal::min(metal::max(_e232, 0), 31)) & 31u;
    uint _e272 = static_cast<uint>(metal::min(metal::max(as_type<int>(as_type<uint>(_e232) - as_type<uint>(32)), 0), 31)) & 31u;
    bool _e281 = _e232 < 32;
    bool _e287 = _e232 < 64;
    int _e290 = as_type<int>(as_type<uint>(0) - as_type<uint>(_e232));
    uint _e300 = static_cast<uint>(metal::min(metal::max(_e290, 0), 31)) & 31u;
    bool _e324 = _e290 < 32;
    bool _e327 = _e232 <= 0;
    stage_10 = _e327 ? (_e324 ? (_e219 << _e300) : 0u) : (_e287 ? (_e281 ? (((_e219 >> _e244) | ((_e232 > 0) ? (_e220 << (static_cast<uint>(metal::min(metal::max(as_type<int>(as_type<uint>(32) - as_type<uint>(_e232)), 0), 31)) & 31u)) : 0u)) | static_cast<uint>((_e219 & ((1u << _e244) - 1u)) != 0u)) : ((_e220 >> _e272) | static_cast<uint>(((_e220 & ((1u << _e272) - 1u)) | _e219) != 0u))) : static_cast<uint>((_e220 | _e219) != 0u));
    uint _e331 = stage_10;
    stage_11 = _e327 ? (_e324 ? ((_e220 << _e300) | ((_e290 > 0) ? (_e219 >> (static_cast<uint>(metal::min(metal::max(as_type<int>(as_type<uint>(32) - as_type<uint>(_e290)), 0), 31)) & 31u)) : 0u)) : (_e219 << (static_cast<uint>(metal::min(metal::max(as_type<int>(as_type<uint>(_e290) - as_type<uint>(32)), 0), 31)) & 31u))) : (_e287 ? (_e281 ? (_e220 >> _e244) : 0u) : 0u);
    uint _e333 = stage_11;
    uint _e334 = _e217 + _e331;
    stage_12 = _e32 ? (_e217 - _e331) : _e334;
    uint _e347 = stage_12;
    stage_13 = _e32 ? ((_e218 - _e333) - static_cast<uint>(_e217 < _e331)) : ((_e218 + _e333) + static_cast<uint>(_e334 < _e217));
    uint _e349 = stage_13;
    if ((_e347 | _e349) == 0u) {
        return 0u;
    }
    int _e365 = as_type<int>(as_type<uint>(_e225) - as_type<uint>(50));
    int _e370 = metal::max(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>((_e349 != 0u) ? (63u - metal::clz(_e349 | 1u)) : (31u - metal::clz(_e347 | 1u)))) + as_type<uint>(_e365))) - as_type<uint>(23)), -149);
    stage_14 = _e370;
    int _e375 = stage_14;
    stage_15 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e370) - as_type<uint>(_e365))) - as_type<uint>(3));
    int _e377 = stage_15;
    uint _e389 = static_cast<uint>(metal::min(metal::max(_e377, 0), 31)) & 31u;
    uint _e417 = static_cast<uint>(metal::min(metal::max(as_type<int>(as_type<uint>(_e377) - as_type<uint>(32)), 0), 31)) & 31u;
    bool _e426 = _e377 < 32;
    bool _e432 = _e377 < 64;
    int _e435 = as_type<int>(as_type<uint>(0) - as_type<uint>(_e377));
    uint _e445 = static_cast<uint>(metal::min(metal::max(_e435, 0), 31)) & 31u;
    bool _e469 = _e435 < 32;
    bool _e472 = _e377 <= 0;
    stage_16 = _e472 ? (_e469 ? (_e347 << _e445) : 0u) : (_e432 ? (_e426 ? (((_e347 >> _e389) | ((_e377 > 0) ? (_e349 << (static_cast<uint>(metal::min(metal::max(as_type<int>(as_type<uint>(32) - as_type<uint>(_e377)), 0), 31)) & 31u)) : 0u)) | static_cast<uint>((_e347 & ((1u << _e389) - 1u)) != 0u)) : ((_e349 >> _e417) | static_cast<uint>(((_e349 & ((1u << _e417) - 1u)) | _e347) != 0u))) : static_cast<uint>((_e349 | _e347) != 0u));
    uint _e476 = stage_16;
    stage_17 = _e472 ? (_e469 ? ((_e349 << _e445) | ((_e435 > 0) ? (_e347 >> (static_cast<uint>(metal::min(metal::max(as_type<int>(as_type<uint>(32) - as_type<uint>(_e435)), 0), 31)) & 31u)) : 0u)) : (_e347 << (static_cast<uint>(metal::min(metal::max(as_type<int>(as_type<uint>(_e435) - as_type<uint>(32)), 0), 31)) & 31u))) : (_e432 ? (_e426 ? (_e349 >> _e389) : 0u) : 0u);
    uint _e479 = _e476 >> 3u;
    int _e481 = as_type<int>(as_type<uint>(_e375) + as_type<uint>(150));
    if (_e481 >= 255) {
        return _e229 | 2139095039u;
    }
    return _e229 | ((((_e479 >= 8388608u) ? static_cast<uint>(metal::max(_e481, 0)) : 0u) << 23u) | (_e479 & 8388607u));
}

float truncate_fused(
    float first,
    float second,
    float third
) {
    uint _e6 = _naga_fmaf_rz(as_type<uint>(first), as_type<uint>(second), as_type<uint>(third));
    return as_type<float>(_e6);
}

int _fmaf_rz(
    bool first_1,
    bool second_1,
    bool third_1
) {
    int local_3 = {};
    if (first_1) {
        local_3 = 7;
    } else {
        local_3 = 9;
    }
    int _e6 = local_3;
    return _e6;
}

uint _naga_fabsf(
    uint input_bits
) {
    uint _e2 = input_bits & 2147483647u;
    return (_e2 > 2139095040u) ? 2143289344u : _e2;
}

uint _naga_fmaf_rn(
    uint left_bits_1,
    uint right_bits_1,
    uint addend_bits_1
) {
    uint stage_18 = {};
    uint stage_19 = {};
    uint stage_20 = {};
    uint stage_21 = {};
    uint stage_22 = {};
    uint stage_23 = {};
    int stage_24 = {};
    int stage_25 = {};
    uint stage_26 = {};
    int stage_27 = {};
    uint stage_28 = {};
    uint stage_29 = {};
    uint stage_30 = {};
    uint stage_31 = {};
    int stage_32 = {};
    int stage_33 = {};
    uint stage_34 = {};
    uint stage_35 = {};
    uint _e12 = left_bits_1 & 2147483647u;
    bool _e14 = _e12 == 2139095040u;
    bool _e15 = _e12 == 0u;
    uint _e16 = right_bits_1 & 2147483647u;
    bool _e18 = _e16 == 2139095040u;
    bool _e19 = _e16 == 0u;
    uint _e20 = addend_bits_1 & 2147483647u;
    bool _e22 = _e20 == 2139095040u;
    bool _e23 = _e20 == 0u;
    if (((_e12 > 2139095040u) || (_e16 > 2139095040u)) || (_e20 > 2139095040u)) {
        return 2143289344u;
    }
    if ((_e15 && _e18) || (_e19 && _e14)) {
        return 2143289344u;
    }
    uint _e30 = (left_bits_1 ^ right_bits_1) & 2147483648u;
    uint _e31 = addend_bits_1 & 2147483648u;
    bool _e32 = _e30 != _e31;
    bool _e33 = _e14 || _e18;
    if (_e33 && (_e22 && _e32)) {
        return 2143289344u;
    }
    if (_e33) {
        return _e30 | 2139095040u;
    }
    if (_e22) {
        return addend_bits_1;
    }
    bool _e37 = _e15 || _e19;
    if (_e37 && _e23) {
        return _e30 & _e31;
    }
    if (_e37) {
        return addend_bits_1;
    }
    uint _e40 = _e12 >> 23u;
    bool _e41 = _e40 != 0u;
    uint _e44 = (_e12 & 8388607u) | (_e41 ? 8388608u : 0u);
    uint _e49 = _e16 >> 23u;
    bool _e50 = _e49 != 0u;
    uint _e53 = (_e16 & 8388607u) | (_e50 ? 8388608u : 0u);
    uint _e58 = _e20 >> 23u;
    bool _e59 = _e58 != 0u;
    uint _e62 = (_e20 & 8388607u) | (_e59 ? 8388608u : 0u);
    uint _e69 = _e44 & 4095u;
    uint _e70 = _e44 >> 12u;
    uint _e71 = _e53 & 4095u;
    uint _e72 = _e53 >> 12u;
    uint _e73 = _e69 * _e71;
    uint _e78 = ((_e69 * _e72) + (_e70 * _e71)) + (_e73 >> 12u);
    uint _e81 = (_e70 * _e72) + (_e78 >> 12u);
    stage_18 = ((_e73 & 4095u) | ((_e78 & 4095u) << 12u)) | (_e81 << 24u);
    uint _e92 = stage_18;
    stage_19 = _e81 >> 8u;
    uint _e94 = stage_19;
    int _e107 = static_cast<int>((_e94 != 0u) ? (63u - metal::clz(_e94 | 1u)) : (31u - metal::clz(_e92 | 1u)));
    int _e109 = as_type<int>(as_type<uint>(50) - as_type<uint>(_e107));
    uint _e119 = static_cast<uint>(metal::min(metal::max(_e109, 0), 31)) & 31u;
    bool _e143 = _e109 < 32;
    stage_20 = _e143 ? (_e92 << _e119) : 0u;
    uint _e147 = stage_20;
    stage_21 = _e143 ? ((_e94 << _e119) | ((_e109 > 0) ? (_e92 >> (static_cast<uint>(metal::min(metal::max(as_type<int>(as_type<uint>(32) - as_type<uint>(_e109)), 0), 31)) & 31u)) : 0u)) : (_e92 << (static_cast<uint>(metal::min(metal::max(as_type<int>(as_type<uint>(_e109) - as_type<uint>(32)), 0), 31)) & 31u));
    uint _e149 = stage_21;
    int _e151 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e41 ? _e40 : 1u)) - as_type<uint>(150))) + as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e50 ? _e49 : 1u)) - as_type<uint>(150))))) + as_type<uint>(_e107));
    int _e164 = static_cast<int>((0u != 0u) ? (63u - metal::clz(0u | 1u)) : (31u - metal::clz(_e62 | 1u)));
    int _e165 = as_type<int>(as_type<uint>(50) - as_type<uint>(_e164));
    uint _e175 = static_cast<uint>(metal::min(metal::max(_e165, 0), 31)) & 31u;
    bool _e199 = _e165 < 32;
    stage_22 = _e199 ? (_e62 << _e175) : 0u;
    uint _e203 = stage_22;
    stage_23 = _e199 ? ((0u << _e175) | ((_e165 > 0) ? (_e62 >> (static_cast<uint>(metal::min(metal::max(as_type<int>(as_type<uint>(32) - as_type<uint>(_e165)), 0), 31)) & 31u)) : 0u)) : (_e62 << (static_cast<uint>(metal::min(metal::max(as_type<int>(as_type<uint>(_e165) - as_type<uint>(32)), 0), 31)) & 31u));
    uint _e205 = stage_23;
    int _e207 = _e23 ? _e151 : as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e59 ? _e58 : 1u)) - as_type<uint>(150))) + as_type<uint>(_e164));
    bool _e216 = (_e151 < _e207) || ((_e151 == _e207) && ((_e149 < _e205) || ((_e149 == _e205) && (_e147 < _e203))));
    uint _e217 = _e216 ? _e203 : _e147;
    uint _e218 = _e216 ? _e205 : _e149;
    uint _e219 = _e216 ? _e147 : _e203;
    uint _e220 = _e216 ? _e149 : _e205;
    stage_24 = _e216 ? _e207 : _e151;
    int _e225 = stage_24;
    stage_25 = _e216 ? _e151 : _e207;
    int _e227 = stage_25;
    stage_26 = _e216 ? _e31 : _e30;
    uint _e229 = stage_26;
    stage_27 = as_type<int>(as_type<uint>(_e225) - as_type<uint>(_e227));
    int _e232 = stage_27;
    uint _e244 = static_cast<uint>(metal::min(metal::max(_e232, 0), 31)) & 31u;
    uint _e272 = static_cast<uint>(metal::min(metal::max(as_type<int>(as_type<uint>(_e232) - as_type<uint>(32)), 0), 31)) & 31u;
    bool _e281 = _e232 < 32;
    bool _e287 = _e232 < 64;
    int _e290 = as_type<int>(as_type<uint>(0) - as_type<uint>(_e232));
    uint _e300 = static_cast<uint>(metal::min(metal::max(_e290, 0), 31)) & 31u;
    bool _e324 = _e290 < 32;
    bool _e327 = _e232 <= 0;
    stage_28 = _e327 ? (_e324 ? (_e219 << _e300) : 0u) : (_e287 ? (_e281 ? (((_e219 >> _e244) | ((_e232 > 0) ? (_e220 << (static_cast<uint>(metal::min(metal::max(as_type<int>(as_type<uint>(32) - as_type<uint>(_e232)), 0), 31)) & 31u)) : 0u)) | static_cast<uint>((_e219 & ((1u << _e244) - 1u)) != 0u)) : ((_e220 >> _e272) | static_cast<uint>(((_e220 & ((1u << _e272) - 1u)) | _e219) != 0u))) : static_cast<uint>((_e220 | _e219) != 0u));
    uint _e331 = stage_28;
    stage_29 = _e327 ? (_e324 ? ((_e220 << _e300) | ((_e290 > 0) ? (_e219 >> (static_cast<uint>(metal::min(metal::max(as_type<int>(as_type<uint>(32) - as_type<uint>(_e290)), 0), 31)) & 31u)) : 0u)) : (_e219 << (static_cast<uint>(metal::min(metal::max(as_type<int>(as_type<uint>(_e290) - as_type<uint>(32)), 0), 31)) & 31u))) : (_e287 ? (_e281 ? (_e220 >> _e244) : 0u) : 0u);
    uint _e333 = stage_29;
    uint _e334 = _e217 + _e331;
    stage_30 = _e32 ? (_e217 - _e331) : _e334;
    uint _e347 = stage_30;
    stage_31 = _e32 ? ((_e218 - _e333) - static_cast<uint>(_e217 < _e331)) : ((_e218 + _e333) + static_cast<uint>(_e334 < _e217));
    uint _e349 = stage_31;
    if ((_e347 | _e349) == 0u) {
        return 0u;
    }
    int _e365 = as_type<int>(as_type<uint>(_e225) - as_type<uint>(50));
    int _e370 = metal::max(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>((_e349 != 0u) ? (63u - metal::clz(_e349 | 1u)) : (31u - metal::clz(_e347 | 1u)))) + as_type<uint>(_e365))) - as_type<uint>(23)), -149);
    stage_32 = _e370;
    int _e375 = stage_32;
    stage_33 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e370) - as_type<uint>(_e365))) - as_type<uint>(3));
    int _e377 = stage_33;
    uint _e389 = static_cast<uint>(metal::min(metal::max(_e377, 0), 31)) & 31u;
    uint _e417 = static_cast<uint>(metal::min(metal::max(as_type<int>(as_type<uint>(_e377) - as_type<uint>(32)), 0), 31)) & 31u;
    bool _e426 = _e377 < 32;
    bool _e432 = _e377 < 64;
    int _e435 = as_type<int>(as_type<uint>(0) - as_type<uint>(_e377));
    uint _e445 = static_cast<uint>(metal::min(metal::max(_e435, 0), 31)) & 31u;
    bool _e469 = _e435 < 32;
    bool _e472 = _e377 <= 0;
    stage_34 = _e472 ? (_e469 ? (_e347 << _e445) : 0u) : (_e432 ? (_e426 ? (((_e347 >> _e389) | ((_e377 > 0) ? (_e349 << (static_cast<uint>(metal::min(metal::max(as_type<int>(as_type<uint>(32) - as_type<uint>(_e377)), 0), 31)) & 31u)) : 0u)) | static_cast<uint>((_e347 & ((1u << _e389) - 1u)) != 0u)) : ((_e349 >> _e417) | static_cast<uint>(((_e349 & ((1u << _e417) - 1u)) | _e347) != 0u))) : static_cast<uint>((_e349 | _e347) != 0u));
    uint _e476 = stage_34;
    stage_35 = _e472 ? (_e469 ? ((_e349 << _e445) | ((_e435 > 0) ? (_e347 >> (static_cast<uint>(metal::min(metal::max(as_type<int>(as_type<uint>(32) - as_type<uint>(_e435)), 0), 31)) & 31u)) : 0u)) : (_e347 << (static_cast<uint>(metal::min(metal::max(as_type<int>(as_type<uint>(_e435) - as_type<uint>(32)), 0), 31)) & 31u))) : (_e432 ? (_e426 ? (_e349 >> _e389) : 0u) : 0u);
    uint _e481 = _e476 >> 3u;
    uint _e482 = _e476 & 7u;
    uint _e490 = _e481 + static_cast<uint>((_e482 > 4u) || ((_e482 == 4u) && ((_e481 & 1u) != 0u)));
    bool _e492 = _e490 >= 16777216u;
    uint _e494 = _e492 ? (_e490 >> 1u) : _e490;
    int _e498 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e375) + as_type<uint>(static_cast<int>(_e492)))) + as_type<uint>(150));
    if (_e498 >= 255) {
        return _e229 | 2139095040u;
    }
    return _e229 | ((((_e494 >= 8388608u) ? static_cast<uint>(metal::max(_e498, 0)) : 0u) << 23u) | (_e494 & 8388607u));
}

uint _naga_fmaf_rd(
    uint left_bits_2,
    uint right_bits_2,
    uint addend_bits_2
) {
    uint stage_36 = {};
    uint stage_37 = {};
    uint stage_38 = {};
    uint stage_39 = {};
    uint stage_40 = {};
    uint stage_41 = {};
    int stage_42 = {};
    int stage_43 = {};
    uint stage_44 = {};
    int stage_45 = {};
    uint stage_46 = {};
    uint stage_47 = {};
    uint stage_48 = {};
    uint stage_49 = {};
    int stage_50 = {};
    int stage_51 = {};
    uint stage_52 = {};
    uint stage_53 = {};
    uint _e12 = left_bits_2 & 2147483647u;
    bool _e14 = _e12 == 2139095040u;
    bool _e15 = _e12 == 0u;
    uint _e16 = right_bits_2 & 2147483647u;
    bool _e18 = _e16 == 2139095040u;
    bool _e19 = _e16 == 0u;
    uint _e20 = addend_bits_2 & 2147483647u;
    bool _e22 = _e20 == 2139095040u;
    bool _e23 = _e20 == 0u;
    if (((_e12 > 2139095040u) || (_e16 > 2139095040u)) || (_e20 > 2139095040u)) {
        return 2143289344u;
    }
    if ((_e15 && _e18) || (_e19 && _e14)) {
        return 2143289344u;
    }
    uint _e30 = (left_bits_2 ^ right_bits_2) & 2147483648u;
    uint _e31 = addend_bits_2 & 2147483648u;
    bool _e32 = _e30 != _e31;
    bool _e33 = _e14 || _e18;
    if (_e33 && (_e22 && _e32)) {
        return 2143289344u;
    }
    if (_e33) {
        return _e30 | 2139095040u;
    }
    if (_e22) {
        return addend_bits_2;
    }
    bool _e37 = _e15 || _e19;
    if (_e37 && _e23) {
        return _e30 | _e31;
    }
    if (_e37) {
        return addend_bits_2;
    }
    uint _e40 = _e12 >> 23u;
    bool _e41 = _e40 != 0u;
    uint _e44 = (_e12 & 8388607u) | (_e41 ? 8388608u : 0u);
    uint _e49 = _e16 >> 23u;
    bool _e50 = _e49 != 0u;
    uint _e53 = (_e16 & 8388607u) | (_e50 ? 8388608u : 0u);
    uint _e58 = _e20 >> 23u;
    bool _e59 = _e58 != 0u;
    uint _e62 = (_e20 & 8388607u) | (_e59 ? 8388608u : 0u);
    uint _e69 = _e44 & 4095u;
    uint _e70 = _e44 >> 12u;
    uint _e71 = _e53 & 4095u;
    uint _e72 = _e53 >> 12u;
    uint _e73 = _e69 * _e71;
    uint _e78 = ((_e69 * _e72) + (_e70 * _e71)) + (_e73 >> 12u);
    uint _e81 = (_e70 * _e72) + (_e78 >> 12u);
    stage_36 = ((_e73 & 4095u) | ((_e78 & 4095u) << 12u)) | (_e81 << 24u);
    uint _e92 = stage_36;
    stage_37 = _e81 >> 8u;
    uint _e94 = stage_37;
    int _e107 = static_cast<int>((_e94 != 0u) ? (63u - metal::clz(_e94 | 1u)) : (31u - metal::clz(_e92 | 1u)));
    int _e109 = as_type<int>(as_type<uint>(50) - as_type<uint>(_e107));
    uint _e119 = static_cast<uint>(metal::min(metal::max(_e109, 0), 31)) & 31u;
    bool _e143 = _e109 < 32;
    stage_38 = _e143 ? (_e92 << _e119) : 0u;
    uint _e147 = stage_38;
    stage_39 = _e143 ? ((_e94 << _e119) | ((_e109 > 0) ? (_e92 >> (static_cast<uint>(metal::min(metal::max(as_type<int>(as_type<uint>(32) - as_type<uint>(_e109)), 0), 31)) & 31u)) : 0u)) : (_e92 << (static_cast<uint>(metal::min(metal::max(as_type<int>(as_type<uint>(_e109) - as_type<uint>(32)), 0), 31)) & 31u));
    uint _e149 = stage_39;
    int _e151 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e41 ? _e40 : 1u)) - as_type<uint>(150))) + as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e50 ? _e49 : 1u)) - as_type<uint>(150))))) + as_type<uint>(_e107));
    int _e164 = static_cast<int>((0u != 0u) ? (63u - metal::clz(0u | 1u)) : (31u - metal::clz(_e62 | 1u)));
    int _e165 = as_type<int>(as_type<uint>(50) - as_type<uint>(_e164));
    uint _e175 = static_cast<uint>(metal::min(metal::max(_e165, 0), 31)) & 31u;
    bool _e199 = _e165 < 32;
    stage_40 = _e199 ? (_e62 << _e175) : 0u;
    uint _e203 = stage_40;
    stage_41 = _e199 ? ((0u << _e175) | ((_e165 > 0) ? (_e62 >> (static_cast<uint>(metal::min(metal::max(as_type<int>(as_type<uint>(32) - as_type<uint>(_e165)), 0), 31)) & 31u)) : 0u)) : (_e62 << (static_cast<uint>(metal::min(metal::max(as_type<int>(as_type<uint>(_e165) - as_type<uint>(32)), 0), 31)) & 31u));
    uint _e205 = stage_41;
    int _e207 = _e23 ? _e151 : as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e59 ? _e58 : 1u)) - as_type<uint>(150))) + as_type<uint>(_e164));
    bool _e216 = (_e151 < _e207) || ((_e151 == _e207) && ((_e149 < _e205) || ((_e149 == _e205) && (_e147 < _e203))));
    uint _e217 = _e216 ? _e203 : _e147;
    uint _e218 = _e216 ? _e205 : _e149;
    uint _e219 = _e216 ? _e147 : _e203;
    uint _e220 = _e216 ? _e149 : _e205;
    stage_42 = _e216 ? _e207 : _e151;
    int _e225 = stage_42;
    stage_43 = _e216 ? _e151 : _e207;
    int _e227 = stage_43;
    stage_44 = _e216 ? _e31 : _e30;
    uint _e229 = stage_44;
    stage_45 = as_type<int>(as_type<uint>(_e225) - as_type<uint>(_e227));
    int _e232 = stage_45;
    uint _e244 = static_cast<uint>(metal::min(metal::max(_e232, 0), 31)) & 31u;
    uint _e272 = static_cast<uint>(metal::min(metal::max(as_type<int>(as_type<uint>(_e232) - as_type<uint>(32)), 0), 31)) & 31u;
    bool _e281 = _e232 < 32;
    bool _e287 = _e232 < 64;
    int _e290 = as_type<int>(as_type<uint>(0) - as_type<uint>(_e232));
    uint _e300 = static_cast<uint>(metal::min(metal::max(_e290, 0), 31)) & 31u;
    bool _e324 = _e290 < 32;
    bool _e327 = _e232 <= 0;
    stage_46 = _e327 ? (_e324 ? (_e219 << _e300) : 0u) : (_e287 ? (_e281 ? (((_e219 >> _e244) | ((_e232 > 0) ? (_e220 << (static_cast<uint>(metal::min(metal::max(as_type<int>(as_type<uint>(32) - as_type<uint>(_e232)), 0), 31)) & 31u)) : 0u)) | static_cast<uint>((_e219 & ((1u << _e244) - 1u)) != 0u)) : ((_e220 >> _e272) | static_cast<uint>(((_e220 & ((1u << _e272) - 1u)) | _e219) != 0u))) : static_cast<uint>((_e220 | _e219) != 0u));
    uint _e331 = stage_46;
    stage_47 = _e327 ? (_e324 ? ((_e220 << _e300) | ((_e290 > 0) ? (_e219 >> (static_cast<uint>(metal::min(metal::max(as_type<int>(as_type<uint>(32) - as_type<uint>(_e290)), 0), 31)) & 31u)) : 0u)) : (_e219 << (static_cast<uint>(metal::min(metal::max(as_type<int>(as_type<uint>(_e290) - as_type<uint>(32)), 0), 31)) & 31u))) : (_e287 ? (_e281 ? (_e220 >> _e244) : 0u) : 0u);
    uint _e333 = stage_47;
    uint _e334 = _e217 + _e331;
    stage_48 = _e32 ? (_e217 - _e331) : _e334;
    uint _e347 = stage_48;
    stage_49 = _e32 ? ((_e218 - _e333) - static_cast<uint>(_e217 < _e331)) : ((_e218 + _e333) + static_cast<uint>(_e334 < _e217));
    uint _e349 = stage_49;
    if ((_e347 | _e349) == 0u) {
        return 2147483648u;
    }
    int _e365 = as_type<int>(as_type<uint>(_e225) - as_type<uint>(50));
    int _e370 = metal::max(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>((_e349 != 0u) ? (63u - metal::clz(_e349 | 1u)) : (31u - metal::clz(_e347 | 1u)))) + as_type<uint>(_e365))) - as_type<uint>(23)), -149);
    stage_50 = _e370;
    int _e375 = stage_50;
    stage_51 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e370) - as_type<uint>(_e365))) - as_type<uint>(3));
    int _e377 = stage_51;
    uint _e389 = static_cast<uint>(metal::min(metal::max(_e377, 0), 31)) & 31u;
    uint _e417 = static_cast<uint>(metal::min(metal::max(as_type<int>(as_type<uint>(_e377) - as_type<uint>(32)), 0), 31)) & 31u;
    bool _e426 = _e377 < 32;
    bool _e432 = _e377 < 64;
    int _e435 = as_type<int>(as_type<uint>(0) - as_type<uint>(_e377));
    uint _e445 = static_cast<uint>(metal::min(metal::max(_e435, 0), 31)) & 31u;
    bool _e469 = _e435 < 32;
    bool _e472 = _e377 <= 0;
    stage_52 = _e472 ? (_e469 ? (_e347 << _e445) : 0u) : (_e432 ? (_e426 ? (((_e347 >> _e389) | ((_e377 > 0) ? (_e349 << (static_cast<uint>(metal::min(metal::max(as_type<int>(as_type<uint>(32) - as_type<uint>(_e377)), 0), 31)) & 31u)) : 0u)) | static_cast<uint>((_e347 & ((1u << _e389) - 1u)) != 0u)) : ((_e349 >> _e417) | static_cast<uint>(((_e349 & ((1u << _e417) - 1u)) | _e347) != 0u))) : static_cast<uint>((_e349 | _e347) != 0u));
    uint _e476 = stage_52;
    stage_53 = _e472 ? (_e469 ? ((_e349 << _e445) | ((_e435 > 0) ? (_e347 >> (static_cast<uint>(metal::min(metal::max(as_type<int>(as_type<uint>(32) - as_type<uint>(_e435)), 0), 31)) & 31u)) : 0u)) : (_e347 << (static_cast<uint>(metal::min(metal::max(as_type<int>(as_type<uint>(_e435) - as_type<uint>(32)), 0), 31)) & 31u))) : (_e432 ? (_e426 ? (_e349 >> _e389) : 0u) : 0u);
    bool _e479 = _e229 != 0u;
    uint _e486 = (_e476 >> 3u) + static_cast<uint>(_e479 && ((_e476 & 7u) > 0u));
    bool _e488 = _e486 >= 16777216u;
    uint _e490 = _e488 ? (_e486 >> 1u) : _e486;
    int _e494 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e375) + as_type<uint>(static_cast<int>(_e488)))) + as_type<uint>(150));
    if (_e494 >= 255) {
        return _e229 | (_e479 ? 2139095040u : 2139095039u);
    }
    return _e229 | ((((_e490 >= 8388608u) ? static_cast<uint>(metal::max(_e494, 0)) : 0u) << 23u) | (_e490 & 8388607u));
}

uint _naga_fmaf_ru(
    uint left_bits_3,
    uint right_bits_3,
    uint addend_bits_3
) {
    uint stage_54 = {};
    uint stage_55 = {};
    uint stage_56 = {};
    uint stage_57 = {};
    uint stage_58 = {};
    uint stage_59 = {};
    int stage_60 = {};
    int stage_61 = {};
    uint stage_62 = {};
    int stage_63 = {};
    uint stage_64 = {};
    uint stage_65 = {};
    uint stage_66 = {};
    uint stage_67 = {};
    int stage_68 = {};
    int stage_69 = {};
    uint stage_70 = {};
    uint stage_71 = {};
    uint _e12 = left_bits_3 & 2147483647u;
    bool _e14 = _e12 == 2139095040u;
    bool _e15 = _e12 == 0u;
    uint _e16 = right_bits_3 & 2147483647u;
    bool _e18 = _e16 == 2139095040u;
    bool _e19 = _e16 == 0u;
    uint _e20 = addend_bits_3 & 2147483647u;
    bool _e22 = _e20 == 2139095040u;
    bool _e23 = _e20 == 0u;
    if (((_e12 > 2139095040u) || (_e16 > 2139095040u)) || (_e20 > 2139095040u)) {
        return 2143289344u;
    }
    if ((_e15 && _e18) || (_e19 && _e14)) {
        return 2143289344u;
    }
    uint _e30 = (left_bits_3 ^ right_bits_3) & 2147483648u;
    uint _e31 = addend_bits_3 & 2147483648u;
    bool _e32 = _e30 != _e31;
    bool _e33 = _e14 || _e18;
    if (_e33 && (_e22 && _e32)) {
        return 2143289344u;
    }
    if (_e33) {
        return _e30 | 2139095040u;
    }
    if (_e22) {
        return addend_bits_3;
    }
    bool _e37 = _e15 || _e19;
    if (_e37 && _e23) {
        return _e30 & _e31;
    }
    if (_e37) {
        return addend_bits_3;
    }
    uint _e40 = _e12 >> 23u;
    bool _e41 = _e40 != 0u;
    uint _e44 = (_e12 & 8388607u) | (_e41 ? 8388608u : 0u);
    uint _e49 = _e16 >> 23u;
    bool _e50 = _e49 != 0u;
    uint _e53 = (_e16 & 8388607u) | (_e50 ? 8388608u : 0u);
    uint _e58 = _e20 >> 23u;
    bool _e59 = _e58 != 0u;
    uint _e62 = (_e20 & 8388607u) | (_e59 ? 8388608u : 0u);
    uint _e69 = _e44 & 4095u;
    uint _e70 = _e44 >> 12u;
    uint _e71 = _e53 & 4095u;
    uint _e72 = _e53 >> 12u;
    uint _e73 = _e69 * _e71;
    uint _e78 = ((_e69 * _e72) + (_e70 * _e71)) + (_e73 >> 12u);
    uint _e81 = (_e70 * _e72) + (_e78 >> 12u);
    stage_54 = ((_e73 & 4095u) | ((_e78 & 4095u) << 12u)) | (_e81 << 24u);
    uint _e92 = stage_54;
    stage_55 = _e81 >> 8u;
    uint _e94 = stage_55;
    int _e107 = static_cast<int>((_e94 != 0u) ? (63u - metal::clz(_e94 | 1u)) : (31u - metal::clz(_e92 | 1u)));
    int _e109 = as_type<int>(as_type<uint>(50) - as_type<uint>(_e107));
    uint _e119 = static_cast<uint>(metal::min(metal::max(_e109, 0), 31)) & 31u;
    bool _e143 = _e109 < 32;
    stage_56 = _e143 ? (_e92 << _e119) : 0u;
    uint _e147 = stage_56;
    stage_57 = _e143 ? ((_e94 << _e119) | ((_e109 > 0) ? (_e92 >> (static_cast<uint>(metal::min(metal::max(as_type<int>(as_type<uint>(32) - as_type<uint>(_e109)), 0), 31)) & 31u)) : 0u)) : (_e92 << (static_cast<uint>(metal::min(metal::max(as_type<int>(as_type<uint>(_e109) - as_type<uint>(32)), 0), 31)) & 31u));
    uint _e149 = stage_57;
    int _e151 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e41 ? _e40 : 1u)) - as_type<uint>(150))) + as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e50 ? _e49 : 1u)) - as_type<uint>(150))))) + as_type<uint>(_e107));
    int _e164 = static_cast<int>((0u != 0u) ? (63u - metal::clz(0u | 1u)) : (31u - metal::clz(_e62 | 1u)));
    int _e165 = as_type<int>(as_type<uint>(50) - as_type<uint>(_e164));
    uint _e175 = static_cast<uint>(metal::min(metal::max(_e165, 0), 31)) & 31u;
    bool _e199 = _e165 < 32;
    stage_58 = _e199 ? (_e62 << _e175) : 0u;
    uint _e203 = stage_58;
    stage_59 = _e199 ? ((0u << _e175) | ((_e165 > 0) ? (_e62 >> (static_cast<uint>(metal::min(metal::max(as_type<int>(as_type<uint>(32) - as_type<uint>(_e165)), 0), 31)) & 31u)) : 0u)) : (_e62 << (static_cast<uint>(metal::min(metal::max(as_type<int>(as_type<uint>(_e165) - as_type<uint>(32)), 0), 31)) & 31u));
    uint _e205 = stage_59;
    int _e207 = _e23 ? _e151 : as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e59 ? _e58 : 1u)) - as_type<uint>(150))) + as_type<uint>(_e164));
    bool _e216 = (_e151 < _e207) || ((_e151 == _e207) && ((_e149 < _e205) || ((_e149 == _e205) && (_e147 < _e203))));
    uint _e217 = _e216 ? _e203 : _e147;
    uint _e218 = _e216 ? _e205 : _e149;
    uint _e219 = _e216 ? _e147 : _e203;
    uint _e220 = _e216 ? _e149 : _e205;
    stage_60 = _e216 ? _e207 : _e151;
    int _e225 = stage_60;
    stage_61 = _e216 ? _e151 : _e207;
    int _e227 = stage_61;
    stage_62 = _e216 ? _e31 : _e30;
    uint _e229 = stage_62;
    stage_63 = as_type<int>(as_type<uint>(_e225) - as_type<uint>(_e227));
    int _e232 = stage_63;
    uint _e244 = static_cast<uint>(metal::min(metal::max(_e232, 0), 31)) & 31u;
    uint _e272 = static_cast<uint>(metal::min(metal::max(as_type<int>(as_type<uint>(_e232) - as_type<uint>(32)), 0), 31)) & 31u;
    bool _e281 = _e232 < 32;
    bool _e287 = _e232 < 64;
    int _e290 = as_type<int>(as_type<uint>(0) - as_type<uint>(_e232));
    uint _e300 = static_cast<uint>(metal::min(metal::max(_e290, 0), 31)) & 31u;
    bool _e324 = _e290 < 32;
    bool _e327 = _e232 <= 0;
    stage_64 = _e327 ? (_e324 ? (_e219 << _e300) : 0u) : (_e287 ? (_e281 ? (((_e219 >> _e244) | ((_e232 > 0) ? (_e220 << (static_cast<uint>(metal::min(metal::max(as_type<int>(as_type<uint>(32) - as_type<uint>(_e232)), 0), 31)) & 31u)) : 0u)) | static_cast<uint>((_e219 & ((1u << _e244) - 1u)) != 0u)) : ((_e220 >> _e272) | static_cast<uint>(((_e220 & ((1u << _e272) - 1u)) | _e219) != 0u))) : static_cast<uint>((_e220 | _e219) != 0u));
    uint _e331 = stage_64;
    stage_65 = _e327 ? (_e324 ? ((_e220 << _e300) | ((_e290 > 0) ? (_e219 >> (static_cast<uint>(metal::min(metal::max(as_type<int>(as_type<uint>(32) - as_type<uint>(_e290)), 0), 31)) & 31u)) : 0u)) : (_e219 << (static_cast<uint>(metal::min(metal::max(as_type<int>(as_type<uint>(_e290) - as_type<uint>(32)), 0), 31)) & 31u))) : (_e287 ? (_e281 ? (_e220 >> _e244) : 0u) : 0u);
    uint _e333 = stage_65;
    uint _e334 = _e217 + _e331;
    stage_66 = _e32 ? (_e217 - _e331) : _e334;
    uint _e347 = stage_66;
    stage_67 = _e32 ? ((_e218 - _e333) - static_cast<uint>(_e217 < _e331)) : ((_e218 + _e333) + static_cast<uint>(_e334 < _e217));
    uint _e349 = stage_67;
    if ((_e347 | _e349) == 0u) {
        return 0u;
    }
    int _e365 = as_type<int>(as_type<uint>(_e225) - as_type<uint>(50));
    int _e370 = metal::max(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(static_cast<int>((_e349 != 0u) ? (63u - metal::clz(_e349 | 1u)) : (31u - metal::clz(_e347 | 1u)))) + as_type<uint>(_e365))) - as_type<uint>(23)), -149);
    stage_68 = _e370;
    int _e375 = stage_68;
    stage_69 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e370) - as_type<uint>(_e365))) - as_type<uint>(3));
    int _e377 = stage_69;
    uint _e389 = static_cast<uint>(metal::min(metal::max(_e377, 0), 31)) & 31u;
    uint _e417 = static_cast<uint>(metal::min(metal::max(as_type<int>(as_type<uint>(_e377) - as_type<uint>(32)), 0), 31)) & 31u;
    bool _e426 = _e377 < 32;
    bool _e432 = _e377 < 64;
    int _e435 = as_type<int>(as_type<uint>(0) - as_type<uint>(_e377));
    uint _e445 = static_cast<uint>(metal::min(metal::max(_e435, 0), 31)) & 31u;
    bool _e469 = _e435 < 32;
    bool _e472 = _e377 <= 0;
    stage_70 = _e472 ? (_e469 ? (_e347 << _e445) : 0u) : (_e432 ? (_e426 ? (((_e347 >> _e389) | ((_e377 > 0) ? (_e349 << (static_cast<uint>(metal::min(metal::max(as_type<int>(as_type<uint>(32) - as_type<uint>(_e377)), 0), 31)) & 31u)) : 0u)) | static_cast<uint>((_e347 & ((1u << _e389) - 1u)) != 0u)) : ((_e349 >> _e417) | static_cast<uint>(((_e349 & ((1u << _e417) - 1u)) | _e347) != 0u))) : static_cast<uint>((_e349 | _e347) != 0u));
    uint _e476 = stage_70;
    stage_71 = _e472 ? (_e469 ? ((_e349 << _e445) | ((_e435 > 0) ? (_e347 >> (static_cast<uint>(metal::min(metal::max(as_type<int>(as_type<uint>(32) - as_type<uint>(_e435)), 0), 31)) & 31u)) : 0u)) : (_e347 << (static_cast<uint>(metal::min(metal::max(as_type<int>(as_type<uint>(_e435) - as_type<uint>(32)), 0), 31)) & 31u))) : (_e432 ? (_e426 ? (_e349 >> _e389) : 0u) : 0u);
    bool _e479 = _e229 == 0u;
    uint _e486 = (_e476 >> 3u) + static_cast<uint>(_e479 && ((_e476 & 7u) > 0u));
    bool _e488 = _e486 >= 16777216u;
    uint _e490 = _e488 ? (_e486 >> 1u) : _e486;
    int _e494 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e375) + as_type<uint>(static_cast<int>(_e488)))) + as_type<uint>(150));
    if (_e494 >= 255) {
        return _e229 | (_e479 ? 2139095040u : 2139095039u);
    }
    return _e229 | ((((_e490 >= 8388608u) ? static_cast<uint>(metal::max(_e494, 0)) : 0u) << 23u) | (_e490 & 8388607u));
}

struct fused_round_zeroInput {
};
kernel void fused_round_zero(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, device type_5 const& input [[buffer(0)]]
, device type_5& output [[buffer(1)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(2)]]
) {
    int cursor = {};
    bool local = {};
    bool local_1 = {};
    float local_2 = {};
    int directed_cursor = {};
    metal::float2 pair_first = {};
    metal::float2 pair_second = {};
    metal::float2 pair_third = {};
    metal::float2 pair_rn = {};
    metal::float2 pair_rz = {};
    metal::float2 pair_rd = {};
    metal::float2 pair_ru = {};
    metal::float2 value = {};
    metal::float2 value_1 = {};
    metal::float2 value_2 = {};
    metal::float2 value_3 = {};
    metal::float2 value_4 = {};
    metal::float2 value_5 = {};
    metal::float2 value_6 = {};
    metal::float2 value_7 = {};
    metal::float2 value_8 = {};
    metal::float2 value_9 = {};
    metal::float2 value_10 = {};
    metal::float2 value_11 = {};
    uint index = threadIdx.x + (blockIdx.x * 32u);
    if (index >= 4096u) {
        return;
    }
    uint base = 4u + (index * 34u);
    uint _e18 = input[static_cast<uint>(index * 3u)];
    float first_2 = as_type<float>(_e18);
    uint _e26 = input[static_cast<uint>((index * 3u) + 1u)];
    float second_2 = as_type<float>(_e26);
    uint _e34 = input[static_cast<uint>((index * 3u) + 2u)];
    float third_2 = as_type<float>(_e34);
    uint _e39 = _naga_fmaf_rz(as_type<uint>(first_2), as_type<uint>(second_2), as_type<uint>(third_2));
    output[base] = as_type<uint>(as_type<float>(_e39));
    float _e44 = truncate_fused(first_2, second_2, third_2);
    output[static_cast<uint>(base + 1u)] = as_type<uint>(_e44);
    cursor = 0;
    int _e54 = cursor;
    cursor = as_type<int>(as_type<uint>(_e54) + as_type<uint>(1));
    uint _e61 = input[static_cast<uint>((index * 3u) + static_cast<uint>(_e54))];
    int _e65 = cursor;
    cursor = as_type<int>(as_type<uint>(_e65) + as_type<uint>(1));
    uint _e72 = input[static_cast<uint>((index * 3u) + static_cast<uint>(_e65))];
    int _e76 = cursor;
    cursor = as_type<int>(as_type<uint>(_e76) + as_type<uint>(1));
    uint _e83 = input[static_cast<uint>((index * 3u) + static_cast<uint>(_e76))];
    float _e85 = truncate_fused(as_type<float>(_e61), as_type<float>(_e72), as_type<float>(_e83));
    output[static_cast<uint>(base + 2u)] = as_type<uint>(_e85);
    local = false;
    if (false) {
        int _e93 = cursor;
        cursor = as_type<int>(as_type<uint>(_e93) + as_type<uint>(1));
        uint _e100 = _naga_fmaf_rz(as_type<uint>(static_cast<float>(_e93)), as_type<uint>(first_2), as_type<uint>(second_2));
        uint _e103 = _naga_fabsf(as_type<uint>(as_type<float>(_e100)));
        local = _e103 != 0u;
    }
    local_1 = true;
    if (true) {
    } else {
        int _e108 = cursor;
        cursor = as_type<int>(as_type<uint>(_e108) + as_type<uint>(1));
        uint _e115 = _naga_fmaf_rz(as_type<uint>(first_2), as_type<uint>(static_cast<float>(_e108)), as_type<uint>(second_2));
        uint _e118 = _naga_fabsf(as_type<uint>(as_type<float>(_e115)));
        local_1 = _e118 != 0u;
    }
    int _e121 = cursor;
    output[static_cast<uint>(base + 3u)] = static_cast<uint>(_e121);
    uint _e135 = _naga_fmaf_rz(as_type<uint>(-(0.0)), as_type<uint>(1.0), as_type<uint>(-(0.0)));
    output[static_cast<uint>(base + 4u)] = as_type<uint>(as_type<float>(_e135));
    uint _e149 = _naga_fmaf_rz(as_type<uint>(-(0.0)), as_type<uint>(1.0), as_type<uint>(0.0));
    output[static_cast<uint>(base + 5u)] = as_type<uint>(as_type<float>(_e149));
    float _e162 = truncate_fused(static_cast<float>(2), static_cast<float>(3u), static_cast<float>(4));
    output[static_cast<uint>(base + 6u)] = as_type<uint>(_e162);
    int _e171 = _fmaf_rz(true, false, true);
    output[static_cast<uint>(base + 7u)] = static_cast<uint>(_e171);
    if (true) {
        uint _e181 = _naga_fmaf_rz(as_type<uint>(first_2), as_type<uint>(second_2), as_type<uint>(third_2));
        local_2 = as_type<float>(_e181);
    } else {
        int _e184 = cursor;
        cursor = as_type<int>(as_type<uint>(_e184) + as_type<uint>(1));
        uint _e191 = _naga_fmaf_rz(as_type<uint>(static_cast<float>(_e184)), as_type<uint>(first_2), as_type<uint>(second_2));
        local_2 = as_type<float>(_e191);
    }
    float _e195 = local_2;
    output[static_cast<uint>(base + 8u)] = as_type<uint>(_e195);
    uint _e204 = _naga_fmaf_rn(as_type<uint>(first_2), as_type<uint>(second_2), as_type<uint>(third_2));
    output[static_cast<uint>(base + 9u)] = as_type<uint>(as_type<float>(_e204));
    directed_cursor = 0;
    int _e215 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e215) + as_type<uint>(1));
    uint _e222 = input[static_cast<uint>((index * 3u) + static_cast<uint>(_e215))];
    int _e226 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e226) + as_type<uint>(1));
    uint _e233 = input[static_cast<uint>((index * 3u) + static_cast<uint>(_e226))];
    int _e237 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e237) + as_type<uint>(1));
    uint _e244 = input[static_cast<uint>((index * 3u) + static_cast<uint>(_e237))];
    uint _e249 = _naga_fmaf_rd(as_type<uint>(as_type<float>(_e222)), as_type<uint>(as_type<float>(_e233)), as_type<uint>(as_type<float>(_e244)));
    output[static_cast<uint>(base + 10u)] = as_type<uint>(as_type<float>(_e249));
    int _e256 = directed_cursor;
    output[static_cast<uint>(base + 11u)] = static_cast<uint>(_e256);
    directed_cursor = 0;
    int _e265 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e265) + as_type<uint>(1));
    uint _e272 = input[static_cast<uint>((index * 3u) + static_cast<uint>(_e265))];
    int _e276 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e276) + as_type<uint>(1));
    uint _e283 = input[static_cast<uint>((index * 3u) + static_cast<uint>(_e276))];
    int _e287 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e287) + as_type<uint>(1));
    uint _e294 = input[static_cast<uint>((index * 3u) + static_cast<uint>(_e287))];
    uint _e299 = _naga_fmaf_ru(as_type<uint>(as_type<float>(_e272)), as_type<uint>(as_type<float>(_e283)), as_type<uint>(as_type<float>(_e294)));
    output[static_cast<uint>(base + 12u)] = as_type<uint>(as_type<float>(_e299));
    int _e306 = directed_cursor;
    output[static_cast<uint>(base + 13u)] = static_cast<uint>(_e306);
    directed_cursor = 0;
    int _e315 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e315) + as_type<uint>(1));
    uint _e322 = input[static_cast<uint>((index * 3u) + static_cast<uint>(_e315))];
    int _e326 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e326) + as_type<uint>(1));
    uint _e333 = input[static_cast<uint>((index * 3u) + static_cast<uint>(_e326))];
    int _e337 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e337) + as_type<uint>(1));
    uint _e344 = input[static_cast<uint>((index * 3u) + static_cast<uint>(_e337))];
    uint _e349 = _naga_fmaf_rn(as_type<uint>(as_type<float>(_e322)), as_type<uint>(as_type<float>(_e333)), as_type<uint>(as_type<float>(_e344)));
    output[static_cast<uint>(base + 14u)] = as_type<uint>(as_type<float>(_e349));
    int _e356 = directed_cursor;
    output[static_cast<uint>(base + 15u)] = static_cast<uint>(_e356);
    directed_cursor = 0;
    int _e365 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e365) + as_type<uint>(1));
    uint _e372 = input[static_cast<uint>((index * 3u) + static_cast<uint>(_e365))];
    int _e376 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e376) + as_type<uint>(1));
    uint _e383 = input[static_cast<uint>((index * 3u) + static_cast<uint>(_e376))];
    int _e387 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e387) + as_type<uint>(1));
    uint _e394 = input[static_cast<uint>((index * 3u) + static_cast<uint>(_e387))];
    uint _e399 = _naga_fmaf_rz(as_type<uint>(as_type<float>(_e372)), as_type<uint>(as_type<float>(_e383)), as_type<uint>(as_type<float>(_e394)));
    output[static_cast<uint>(base + 16u)] = as_type<uint>(as_type<float>(_e399));
    int _e406 = directed_cursor;
    output[static_cast<uint>(base + 17u)] = static_cast<uint>(_e406);
    directed_cursor = 0;
    int _e415 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e415) + as_type<uint>(1));
    uint _e422 = input[static_cast<uint>((index * 3u) + static_cast<uint>(_e415))];
    int _e426 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e426) + as_type<uint>(1));
    uint _e433 = input[static_cast<uint>((index * 3u) + static_cast<uint>(_e426))];
    int _e437 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e437) + as_type<uint>(1));
    uint _e444 = input[static_cast<uint>((index * 3u) + static_cast<uint>(_e437))];
    uint _e449 = _naga_fmaf_rd(as_type<uint>(as_type<float>(_e422)), as_type<uint>(as_type<float>(_e433)), as_type<uint>(as_type<float>(_e444)));
    output[static_cast<uint>(base + 18u)] = as_type<uint>(as_type<float>(_e449));
    int _e456 = directed_cursor;
    output[static_cast<uint>(base + 19u)] = static_cast<uint>(_e456);
    directed_cursor = 0;
    int _e465 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e465) + as_type<uint>(1));
    uint _e472 = input[static_cast<uint>((index * 3u) + static_cast<uint>(_e465))];
    int _e476 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e476) + as_type<uint>(1));
    uint _e483 = input[static_cast<uint>((index * 3u) + static_cast<uint>(_e476))];
    int _e487 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e487) + as_type<uint>(1));
    uint _e494 = input[static_cast<uint>((index * 3u) + static_cast<uint>(_e487))];
    uint _e499 = _naga_fmaf_ru(as_type<uint>(as_type<float>(_e472)), as_type<uint>(as_type<float>(_e483)), as_type<uint>(as_type<float>(_e494)));
    output[static_cast<uint>(base + 20u)] = as_type<uint>(as_type<float>(_e499));
    int _e506 = directed_cursor;
    output[static_cast<uint>(base + 21u)] = static_cast<uint>(_e506);
    uint other = index ^ 1u;
    uint _e518 = input[static_cast<uint>(other * 3u)];
    pair_first = metal::float2(first_2, as_type<float>(_e518));
    uint _e528 = input[static_cast<uint>((other * 3u) + 1u)];
    pair_second = metal::float2(second_2, as_type<float>(_e528));
    uint _e538 = input[static_cast<uint>((other * 3u) + 2u)];
    pair_third = metal::float2(third_2, as_type<float>(_e538));
    directed_cursor = 0;
    metal::float2 _e543 = pair_first;
    value = metal::float2 {};
    value = _e543;
    int _e547 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e547) + as_type<uint>(1));
    metal::float2 _e550 = value;
    metal::float2 _e551 = pair_second;
    value_1 = metal::float2 {};
    value_1 = _e551;
    int _e555 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e555) + as_type<uint>(1));
    metal::float2 _e558 = value_1;
    metal::float2 _e559 = pair_third;
    value_2 = metal::float2 {};
    value_2 = _e559;
    int _e563 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e563) + as_type<uint>(1));
    metal::float2 _e566 = value_2;
    uint _e573 = _naga_fmaf_rn(as_type<uint>(_e550.x), as_type<uint>(_e558.x), as_type<uint>(_e566.x));
    uint _e581 = _naga_fmaf_rn(as_type<uint>(_e550.y), as_type<uint>(_e558.y), as_type<uint>(_e566.y));
    pair_rn = metal::float2(as_type<float>(_e573), as_type<float>(_e581));
    float _e586 = pair_rn.x;
    output[static_cast<uint>(base + 22u)] = as_type<uint>(_e586);
    float _e593 = pair_rn.y;
    output[static_cast<uint>(base + 23u)] = as_type<uint>(_e593);
    int _e599 = directed_cursor;
    output[static_cast<uint>(base + 24u)] = static_cast<uint>(_e599);
    directed_cursor = 0;
    metal::float2 _e606 = pair_first;
    value_3 = metal::float2 {};
    value_3 = _e606;
    int _e610 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e610) + as_type<uint>(1));
    metal::float2 _e613 = value_3;
    metal::float2 _e614 = pair_second;
    value_4 = metal::float2 {};
    value_4 = _e614;
    int _e618 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e618) + as_type<uint>(1));
    metal::float2 _e621 = value_4;
    metal::float2 _e622 = pair_third;
    value_5 = metal::float2 {};
    value_5 = _e622;
    int _e626 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e626) + as_type<uint>(1));
    metal::float2 _e629 = value_5;
    uint _e636 = _naga_fmaf_rz(as_type<uint>(_e613.x), as_type<uint>(_e621.x), as_type<uint>(_e629.x));
    uint _e644 = _naga_fmaf_rz(as_type<uint>(_e613.y), as_type<uint>(_e621.y), as_type<uint>(_e629.y));
    pair_rz = metal::float2(as_type<float>(_e636), as_type<float>(_e644));
    float _e649 = pair_rz.x;
    output[static_cast<uint>(base + 25u)] = as_type<uint>(_e649);
    float _e656 = pair_rz.y;
    output[static_cast<uint>(base + 26u)] = as_type<uint>(_e656);
    int _e662 = directed_cursor;
    output[static_cast<uint>(base + 27u)] = static_cast<uint>(_e662);
    directed_cursor = 0;
    metal::float2 _e669 = pair_first;
    value_6 = metal::float2 {};
    value_6 = _e669;
    int _e673 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e673) + as_type<uint>(1));
    metal::float2 _e676 = value_6;
    metal::float2 _e677 = pair_second;
    value_7 = metal::float2 {};
    value_7 = _e677;
    int _e681 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e681) + as_type<uint>(1));
    metal::float2 _e684 = value_7;
    metal::float2 _e685 = pair_third;
    value_8 = metal::float2 {};
    value_8 = _e685;
    int _e689 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e689) + as_type<uint>(1));
    metal::float2 _e692 = value_8;
    uint _e699 = _naga_fmaf_rd(as_type<uint>(_e676.x), as_type<uint>(_e684.x), as_type<uint>(_e692.x));
    uint _e707 = _naga_fmaf_rd(as_type<uint>(_e676.y), as_type<uint>(_e684.y), as_type<uint>(_e692.y));
    pair_rd = metal::float2(as_type<float>(_e699), as_type<float>(_e707));
    float _e712 = pair_rd.x;
    output[static_cast<uint>(base + 28u)] = as_type<uint>(_e712);
    float _e719 = pair_rd.y;
    output[static_cast<uint>(base + 29u)] = as_type<uint>(_e719);
    int _e725 = directed_cursor;
    output[static_cast<uint>(base + 30u)] = static_cast<uint>(_e725);
    directed_cursor = 0;
    metal::float2 _e732 = pair_first;
    value_9 = metal::float2 {};
    value_9 = _e732;
    int _e736 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e736) + as_type<uint>(1));
    metal::float2 _e739 = value_9;
    metal::float2 _e740 = pair_second;
    value_10 = metal::float2 {};
    value_10 = _e740;
    int _e744 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e744) + as_type<uint>(1));
    metal::float2 _e747 = value_10;
    metal::float2 _e748 = pair_third;
    value_11 = metal::float2 {};
    value_11 = _e748;
    int _e752 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e752) + as_type<uint>(1));
    metal::float2 _e755 = value_11;
    uint _e762 = _naga_fmaf_ru(as_type<uint>(_e739.x), as_type<uint>(_e747.x), as_type<uint>(_e755.x));
    uint _e770 = _naga_fmaf_ru(as_type<uint>(_e739.y), as_type<uint>(_e747.y), as_type<uint>(_e755.y));
    pair_ru = metal::float2(as_type<float>(_e762), as_type<float>(_e770));
    float _e775 = pair_ru.x;
    output[static_cast<uint>(base + 31u)] = as_type<uint>(_e775);
    float _e782 = pair_ru.y;
    output[static_cast<uint>(base + 32u)] = as_type<uint>(_e782);
    int _e788 = directed_cursor;
    output[static_cast<uint>(base + 33u)] = static_cast<uint>(_e788);
}
