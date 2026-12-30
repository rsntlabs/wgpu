// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef uint type_5[1];

uint _naga_fadd_rz(
    uint left_bits,
    uint right_bits
) {
    uint _e9 = left_bits & 2147483647u;
    uint _e10 = right_bits & 2147483647u;
    uint _e11 = left_bits & 2147483648u;
    uint _e12 = right_bits & 2147483648u;
    if ((_e9 > 2139095040u) || (_e10 > 2139095040u)) {
        return 2143289344u;
    }
    bool _e16 = _e9 == 2139095040u;
    bool _e17 = _e10 == 2139095040u;
    if ((_e16 && _e17) && (_e11 != _e12)) {
        return 2143289344u;
    }
    if (_e16) {
        return left_bits;
    }
    if (_e17) {
        return right_bits;
    }
    bool _e22 = _e9 >= _e10;
    uint _e23 = _e22 ? _e9 : _e10;
    uint _e24 = _e22 ? _e10 : _e9;
    uint _e25 = _e22 ? _e11 : _e12;
    uint _e29 = _e23 >> 23u;
    uint _e30 = _e24 >> 23u;
    bool _e31 = _e29 != 0u;
    bool _e32 = _e30 != 0u;
    uint _e39 = ((_e23 & 8388607u) | (_e31 ? 8388608u : 0u)) << 3u;
    uint _e40 = ((_e24 & 8388607u) | (_e32 ? 8388608u : 0u)) << 3u;
    uint _e41 = _e31 ? _e29 : 1u;
    uint _e43 = _e41 - (_e32 ? _e30 : 1u);
    uint _e48 = _e43 & 31u;
    uint _e59 = (_e43 < 32u) ? ((_e40 >> _e48) | static_cast<uint>((_e40 & ((1u << _e48) - 1u)) != 0u)) : static_cast<uint>(_e40 != 0u);
    uint _e62 = (_e11 == _e12) ? (_e39 + _e59) : (_e39 - _e59);
    if (_e62 == 0u) {
        return _e11 & _e12;
    }
    bool _e66 = _e62 >= 134217728u;
    uint _e71 = 1u & 31u;
    uint _e83 = _e66 ? ((1u < 32u) ? ((_e62 >> _e71) | static_cast<uint>((_e62 & ((1u << _e71) - 1u)) != 0u)) : static_cast<uint>(_e62 != 0u)) : _e62;
    uint _e85 = _e41 + static_cast<uint>(_e66);
    uint _e90 = metal::min(metal::clz(_e83) - 5u, _e85 - 1u);
    uint _e92 = _e85 - _e90;
    uint _e93 = (_e83 << _e90) >> 3u;
    if (_e92 >= 255u) {
        return _e25 | 2139095039u;
    }
    return _e25 | ((((_e93 >= 8388608u) ? _e92 : 0u) << 23u) | (_e93 & 8388607u));
}

float truncate_value(
    float first,
    float second
) {
    uint _e4 = _naga_fadd_rz(as_type<uint>(first), as_type<uint>(second));
    return as_type<float>(_e4);
}

int _fadd_rz(
    bool first_1,
    bool second_1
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

uint _naga_fadd_rn(
    uint left_bits_1,
    uint right_bits_1
) {
    uint _e9 = left_bits_1 & 2147483647u;
    uint _e10 = right_bits_1 & 2147483647u;
    uint _e11 = left_bits_1 & 2147483648u;
    uint _e12 = right_bits_1 & 2147483648u;
    if ((_e9 > 2139095040u) || (_e10 > 2139095040u)) {
        return 2143289344u;
    }
    bool _e16 = _e9 == 2139095040u;
    bool _e17 = _e10 == 2139095040u;
    if ((_e16 && _e17) && (_e11 != _e12)) {
        return 2143289344u;
    }
    if (_e16) {
        return left_bits_1;
    }
    if (_e17) {
        return right_bits_1;
    }
    bool _e22 = _e9 >= _e10;
    uint _e23 = _e22 ? _e9 : _e10;
    uint _e24 = _e22 ? _e10 : _e9;
    uint _e25 = _e22 ? _e11 : _e12;
    uint _e29 = _e23 >> 23u;
    uint _e30 = _e24 >> 23u;
    bool _e31 = _e29 != 0u;
    bool _e32 = _e30 != 0u;
    uint _e39 = ((_e23 & 8388607u) | (_e31 ? 8388608u : 0u)) << 3u;
    uint _e40 = ((_e24 & 8388607u) | (_e32 ? 8388608u : 0u)) << 3u;
    uint _e41 = _e31 ? _e29 : 1u;
    uint _e43 = _e41 - (_e32 ? _e30 : 1u);
    uint _e48 = _e43 & 31u;
    uint _e59 = (_e43 < 32u) ? ((_e40 >> _e48) | static_cast<uint>((_e40 & ((1u << _e48) - 1u)) != 0u)) : static_cast<uint>(_e40 != 0u);
    uint _e62 = (_e11 == _e12) ? (_e39 + _e59) : (_e39 - _e59);
    if (_e62 == 0u) {
        return _e11 & _e12;
    }
    bool _e66 = _e62 >= 134217728u;
    uint _e71 = 1u & 31u;
    uint _e83 = _e66 ? ((1u < 32u) ? ((_e62 >> _e71) | static_cast<uint>((_e62 & ((1u << _e71) - 1u)) != 0u)) : static_cast<uint>(_e62 != 0u)) : _e62;
    uint _e85 = _e41 + static_cast<uint>(_e66);
    uint _e90 = metal::min(metal::clz(_e83) - 5u, _e85 - 1u);
    uint _e91 = _e83 << _e90;
    uint _e95 = _e91 & 7u;
    uint _e96 = _e91 >> 3u;
    uint _e104 = _e96 + static_cast<uint>((_e95 > 4u) || ((_e95 == 4u) && ((_e96 & 1u) != 0u)));
    bool _e106 = _e104 >= 16777216u;
    uint _e108 = _e106 ? (_e104 >> 1u) : _e104;
    uint _e110 = (_e85 - _e90) + static_cast<uint>(_e106);
    if (_e110 >= 255u) {
        return _e25 | 2139095040u;
    }
    return _e25 | ((((_e108 >= 8388608u) ? _e110 : 0u) << 23u) | (_e108 & 8388607u));
}

uint _naga_fadd_rd(
    uint left_bits_2,
    uint right_bits_2
) {
    uint _e9 = left_bits_2 & 2147483647u;
    uint _e10 = right_bits_2 & 2147483647u;
    uint _e11 = left_bits_2 & 2147483648u;
    uint _e12 = right_bits_2 & 2147483648u;
    if ((_e9 > 2139095040u) || (_e10 > 2139095040u)) {
        return 2143289344u;
    }
    bool _e16 = _e9 == 2139095040u;
    bool _e17 = _e10 == 2139095040u;
    if ((_e16 && _e17) && (_e11 != _e12)) {
        return 2143289344u;
    }
    if (_e16) {
        return left_bits_2;
    }
    if (_e17) {
        return right_bits_2;
    }
    bool _e22 = _e9 >= _e10;
    uint _e23 = _e22 ? _e9 : _e10;
    uint _e24 = _e22 ? _e10 : _e9;
    uint _e25 = _e22 ? _e11 : _e12;
    uint _e29 = _e23 >> 23u;
    uint _e30 = _e24 >> 23u;
    bool _e31 = _e29 != 0u;
    bool _e32 = _e30 != 0u;
    uint _e39 = ((_e23 & 8388607u) | (_e31 ? 8388608u : 0u)) << 3u;
    uint _e40 = ((_e24 & 8388607u) | (_e32 ? 8388608u : 0u)) << 3u;
    uint _e41 = _e31 ? _e29 : 1u;
    uint _e43 = _e41 - (_e32 ? _e30 : 1u);
    uint _e48 = _e43 & 31u;
    uint _e59 = (_e43 < 32u) ? ((_e40 >> _e48) | static_cast<uint>((_e40 & ((1u << _e48) - 1u)) != 0u)) : static_cast<uint>(_e40 != 0u);
    uint _e62 = (_e11 == _e12) ? (_e39 + _e59) : (_e39 - _e59);
    if (_e62 == 0u) {
        return _e11 | _e12;
    }
    bool _e66 = _e62 >= 134217728u;
    uint _e71 = 1u & 31u;
    uint _e83 = _e66 ? ((1u < 32u) ? ((_e62 >> _e71) | static_cast<uint>((_e62 & ((1u << _e71) - 1u)) != 0u)) : static_cast<uint>(_e62 != 0u)) : _e62;
    uint _e85 = _e41 + static_cast<uint>(_e66);
    uint _e90 = metal::min(metal::clz(_e83) - 5u, _e85 - 1u);
    uint _e91 = _e83 << _e90;
    bool _e93 = _e25 != 0u;
    uint _e100 = (_e91 >> 3u) + static_cast<uint>(_e93 && ((_e91 & 7u) > 0u));
    bool _e102 = _e100 >= 16777216u;
    uint _e104 = _e102 ? (_e100 >> 1u) : _e100;
    uint _e106 = (_e85 - _e90) + static_cast<uint>(_e102);
    if (_e106 >= 255u) {
        return _e25 | (_e93 ? 2139095040u : 2139095039u);
    }
    return _e25 | ((((_e104 >= 8388608u) ? _e106 : 0u) << 23u) | (_e104 & 8388607u));
}

uint _naga_fadd_ru(
    uint left_bits_3,
    uint right_bits_3
) {
    uint _e9 = left_bits_3 & 2147483647u;
    uint _e10 = right_bits_3 & 2147483647u;
    uint _e11 = left_bits_3 & 2147483648u;
    uint _e12 = right_bits_3 & 2147483648u;
    if ((_e9 > 2139095040u) || (_e10 > 2139095040u)) {
        return 2143289344u;
    }
    bool _e16 = _e9 == 2139095040u;
    bool _e17 = _e10 == 2139095040u;
    if ((_e16 && _e17) && (_e11 != _e12)) {
        return 2143289344u;
    }
    if (_e16) {
        return left_bits_3;
    }
    if (_e17) {
        return right_bits_3;
    }
    bool _e22 = _e9 >= _e10;
    uint _e23 = _e22 ? _e9 : _e10;
    uint _e24 = _e22 ? _e10 : _e9;
    uint _e25 = _e22 ? _e11 : _e12;
    uint _e29 = _e23 >> 23u;
    uint _e30 = _e24 >> 23u;
    bool _e31 = _e29 != 0u;
    bool _e32 = _e30 != 0u;
    uint _e39 = ((_e23 & 8388607u) | (_e31 ? 8388608u : 0u)) << 3u;
    uint _e40 = ((_e24 & 8388607u) | (_e32 ? 8388608u : 0u)) << 3u;
    uint _e41 = _e31 ? _e29 : 1u;
    uint _e43 = _e41 - (_e32 ? _e30 : 1u);
    uint _e48 = _e43 & 31u;
    uint _e59 = (_e43 < 32u) ? ((_e40 >> _e48) | static_cast<uint>((_e40 & ((1u << _e48) - 1u)) != 0u)) : static_cast<uint>(_e40 != 0u);
    uint _e62 = (_e11 == _e12) ? (_e39 + _e59) : (_e39 - _e59);
    if (_e62 == 0u) {
        return _e11 & _e12;
    }
    bool _e66 = _e62 >= 134217728u;
    uint _e71 = 1u & 31u;
    uint _e83 = _e66 ? ((1u < 32u) ? ((_e62 >> _e71) | static_cast<uint>((_e62 & ((1u << _e71) - 1u)) != 0u)) : static_cast<uint>(_e62 != 0u)) : _e62;
    uint _e85 = _e41 + static_cast<uint>(_e66);
    uint _e90 = metal::min(metal::clz(_e83) - 5u, _e85 - 1u);
    uint _e91 = _e83 << _e90;
    bool _e93 = _e25 == 0u;
    uint _e100 = (_e91 >> 3u) + static_cast<uint>(_e93 && ((_e91 & 7u) > 0u));
    bool _e102 = _e100 >= 16777216u;
    uint _e104 = _e102 ? (_e100 >> 1u) : _e100;
    uint _e106 = (_e85 - _e90) + static_cast<uint>(_e102);
    if (_e106 >= 255u) {
        return _e25 | (_e93 ? 2139095040u : 2139095039u);
    }
    return _e25 | ((((_e104 >= 8388608u) ? _e106 : 0u) << 23u) | (_e104 & 8388607u));
}

struct add_round_zeroInput {
};
kernel void add_round_zero(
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
    uint index = threadIdx.x + (blockIdx.x * 32u);
    if (index >= 4096u) {
        return;
    }
    uint base = 4u + (index * 30u);
    uint _e18 = input[static_cast<uint>(index * 2u)];
    float first_2 = as_type<float>(_e18);
    uint _e26 = input[static_cast<uint>((index * 2u) + 1u)];
    float second_2 = as_type<float>(_e26);
    uint _e30 = _naga_fadd_rz(as_type<uint>(first_2), as_type<uint>(second_2));
    output[base] = as_type<uint>(as_type<float>(_e30));
    float _e35 = truncate_value(first_2, second_2);
    output[static_cast<uint>(base + 1u)] = as_type<uint>(_e35);
    cursor = 0;
    int _e45 = cursor;
    cursor = as_type<int>(as_type<uint>(_e45) + as_type<uint>(1));
    uint _e52 = input[static_cast<uint>((index * 2u) + static_cast<uint>(_e45))];
    int _e56 = cursor;
    cursor = as_type<int>(as_type<uint>(_e56) + as_type<uint>(1));
    uint _e63 = input[static_cast<uint>((index * 2u) + static_cast<uint>(_e56))];
    float _e65 = truncate_value(as_type<float>(_e52), as_type<float>(_e63));
    output[static_cast<uint>(base + 2u)] = as_type<uint>(_e65);
    local = false;
    if (false) {
        int _e73 = cursor;
        cursor = as_type<int>(as_type<uint>(_e73) + as_type<uint>(1));
        uint _e79 = _naga_fadd_rz(as_type<uint>(static_cast<float>(_e73)), as_type<uint>(first_2));
        uint _e82 = _naga_fabsf(as_type<uint>(as_type<float>(_e79)));
        local = _e82 != 0u;
    }
    local_1 = true;
    if (true) {
    } else {
        int _e87 = cursor;
        cursor = as_type<int>(as_type<uint>(_e87) + as_type<uint>(1));
        uint _e93 = _naga_fadd_rz(as_type<uint>(first_2), as_type<uint>(static_cast<float>(_e87)));
        uint _e96 = _naga_fabsf(as_type<uint>(as_type<float>(_e93)));
        local_1 = _e96 != 0u;
    }
    int _e99 = cursor;
    output[static_cast<uint>(base + 3u)] = static_cast<uint>(_e99);
    uint _e111 = _naga_fadd_rz(as_type<uint>(-(0.0)), as_type<uint>(-(0.0)));
    output[static_cast<uint>(base + 4u)] = as_type<uint>(as_type<float>(_e111));
    uint _e123 = _naga_fadd_rz(as_type<uint>(-(0.0)), as_type<uint>(0.0));
    output[static_cast<uint>(base + 5u)] = as_type<uint>(as_type<float>(_e123));
    float _e134 = truncate_value(static_cast<float>(1), static_cast<float>(2u));
    output[static_cast<uint>(base + 6u)] = as_type<uint>(_e134);
    int _e142 = _fadd_rz(true, false);
    output[static_cast<uint>(base + 7u)] = static_cast<uint>(_e142);
    if (true) {
        uint _e151 = _naga_fadd_rz(as_type<uint>(first_2), as_type<uint>(second_2));
        local_2 = as_type<float>(_e151);
    } else {
        int _e154 = cursor;
        cursor = as_type<int>(as_type<uint>(_e154) + as_type<uint>(1));
        uint _e160 = _naga_fadd_rz(as_type<uint>(static_cast<float>(_e154)), as_type<uint>(first_2));
        local_2 = as_type<float>(_e160);
    }
    float _e164 = local_2;
    output[static_cast<uint>(base + 8u)] = as_type<uint>(_e164);
    uint _e172 = _naga_fadd_rn(as_type<uint>(first_2), as_type<uint>(second_2));
    output[static_cast<uint>(base + 9u)] = as_type<uint>(as_type<float>(_e172));
    directed_cursor = 0;
    int _e183 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e183) + as_type<uint>(1));
    uint _e190 = input[static_cast<uint>((index * 2u) + static_cast<uint>(_e183))];
    int _e194 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e194) + as_type<uint>(1));
    uint _e201 = input[static_cast<uint>((index * 2u) + static_cast<uint>(_e194))];
    uint _e205 = _naga_fadd_rd(as_type<uint>(as_type<float>(_e190)), as_type<uint>(as_type<float>(_e201)));
    output[static_cast<uint>(base + 10u)] = as_type<uint>(as_type<float>(_e205));
    int _e212 = directed_cursor;
    output[static_cast<uint>(base + 11u)] = static_cast<uint>(_e212);
    directed_cursor = 0;
    int _e221 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e221) + as_type<uint>(1));
    uint _e228 = input[static_cast<uint>((index * 2u) + static_cast<uint>(_e221))];
    int _e232 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e232) + as_type<uint>(1));
    uint _e239 = input[static_cast<uint>((index * 2u) + static_cast<uint>(_e232))];
    uint _e243 = _naga_fadd_ru(as_type<uint>(as_type<float>(_e228)), as_type<uint>(as_type<float>(_e239)));
    output[static_cast<uint>(base + 12u)] = as_type<uint>(as_type<float>(_e243));
    int _e250 = directed_cursor;
    output[static_cast<uint>(base + 13u)] = static_cast<uint>(_e250);
    directed_cursor = 0;
    int _e259 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e259) + as_type<uint>(1));
    uint _e266 = input[static_cast<uint>((index * 2u) + static_cast<uint>(_e259))];
    int _e270 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e270) + as_type<uint>(1));
    uint _e277 = input[static_cast<uint>((index * 2u) + static_cast<uint>(_e270))];
    uint _e283 = _naga_fadd_rd(as_type<uint>(as_type<float>(_e266)), as_type<uint>(as_type<float>(_e277)) ^ 2147483648u);
    output[static_cast<uint>(base + 14u)] = as_type<uint>(as_type<float>(_e283));
    int _e290 = directed_cursor;
    output[static_cast<uint>(base + 15u)] = static_cast<uint>(_e290);
    directed_cursor = 0;
    int _e299 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e299) + as_type<uint>(1));
    uint _e306 = input[static_cast<uint>((index * 2u) + static_cast<uint>(_e299))];
    int _e310 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e310) + as_type<uint>(1));
    uint _e317 = input[static_cast<uint>((index * 2u) + static_cast<uint>(_e310))];
    uint _e323 = _naga_fadd_ru(as_type<uint>(as_type<float>(_e306)), as_type<uint>(as_type<float>(_e317)) ^ 2147483648u);
    output[static_cast<uint>(base + 16u)] = as_type<uint>(as_type<float>(_e323));
    int _e330 = directed_cursor;
    output[static_cast<uint>(base + 17u)] = static_cast<uint>(_e330);
    uint other = index ^ 1u;
    uint _e342 = input[static_cast<uint>(other * 2u)];
    pair_first = metal::float2(first_2, as_type<float>(_e342));
    uint _e352 = input[static_cast<uint>((other * 2u) + 1u)];
    pair_second = metal::float2(second_2, as_type<float>(_e352));
    directed_cursor = 0;
    metal::float2 _e357 = pair_first;
    value = metal::float2 {};
    value = _e357;
    int _e361 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e361) + as_type<uint>(1));
    metal::float2 _e364 = value;
    metal::float2 _e365 = pair_second;
    value_1 = metal::float2 {};
    value_1 = _e365;
    int _e369 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e369) + as_type<uint>(1));
    metal::float2 _e372 = value_1;
    uint _e377 = _naga_fadd_rn(as_type<uint>(_e364.x), as_type<uint>(_e372.x));
    uint _e383 = _naga_fadd_rn(as_type<uint>(_e364.y), as_type<uint>(_e372.y));
    pair_rn = metal::float2(as_type<float>(_e377), as_type<float>(_e383));
    float _e388 = pair_rn.x;
    output[static_cast<uint>(base + 18u)] = as_type<uint>(_e388);
    float _e395 = pair_rn.y;
    output[static_cast<uint>(base + 19u)] = as_type<uint>(_e395);
    int _e401 = directed_cursor;
    output[static_cast<uint>(base + 20u)] = static_cast<uint>(_e401);
    directed_cursor = 0;
    metal::float2 _e408 = pair_first;
    value_2 = metal::float2 {};
    value_2 = _e408;
    int _e412 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e412) + as_type<uint>(1));
    metal::float2 _e415 = value_2;
    metal::float2 _e416 = pair_second;
    value_3 = metal::float2 {};
    value_3 = _e416;
    int _e420 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e420) + as_type<uint>(1));
    metal::float2 _e423 = value_3;
    uint _e428 = _naga_fadd_rz(as_type<uint>(_e415.x), as_type<uint>(_e423.x));
    uint _e434 = _naga_fadd_rz(as_type<uint>(_e415.y), as_type<uint>(_e423.y));
    pair_rz = metal::float2(as_type<float>(_e428), as_type<float>(_e434));
    float _e439 = pair_rz.x;
    output[static_cast<uint>(base + 21u)] = as_type<uint>(_e439);
    float _e446 = pair_rz.y;
    output[static_cast<uint>(base + 22u)] = as_type<uint>(_e446);
    int _e452 = directed_cursor;
    output[static_cast<uint>(base + 23u)] = static_cast<uint>(_e452);
    directed_cursor = 0;
    metal::float2 _e459 = pair_first;
    value_4 = metal::float2 {};
    value_4 = _e459;
    int _e463 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e463) + as_type<uint>(1));
    metal::float2 _e466 = value_4;
    metal::float2 _e467 = pair_second;
    value_5 = metal::float2 {};
    value_5 = _e467;
    int _e471 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e471) + as_type<uint>(1));
    metal::float2 _e474 = value_5;
    uint _e479 = _naga_fadd_rd(as_type<uint>(_e466.x), as_type<uint>(_e474.x));
    uint _e485 = _naga_fadd_rd(as_type<uint>(_e466.y), as_type<uint>(_e474.y));
    pair_rd = metal::float2(as_type<float>(_e479), as_type<float>(_e485));
    float _e490 = pair_rd.x;
    output[static_cast<uint>(base + 24u)] = as_type<uint>(_e490);
    float _e497 = pair_rd.y;
    output[static_cast<uint>(base + 25u)] = as_type<uint>(_e497);
    int _e503 = directed_cursor;
    output[static_cast<uint>(base + 26u)] = static_cast<uint>(_e503);
    directed_cursor = 0;
    metal::float2 _e510 = pair_first;
    value_6 = metal::float2 {};
    value_6 = _e510;
    int _e514 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e514) + as_type<uint>(1));
    metal::float2 _e517 = value_6;
    metal::float2 _e518 = pair_second;
    value_7 = metal::float2 {};
    value_7 = _e518;
    int _e522 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e522) + as_type<uint>(1));
    metal::float2 _e525 = value_7;
    uint _e530 = _naga_fadd_ru(as_type<uint>(_e517.x), as_type<uint>(_e525.x));
    uint _e536 = _naga_fadd_ru(as_type<uint>(_e517.y), as_type<uint>(_e525.y));
    pair_ru = metal::float2(as_type<float>(_e530), as_type<float>(_e536));
    float _e541 = pair_ru.x;
    output[static_cast<uint>(base + 27u)] = as_type<uint>(_e541);
    float _e548 = pair_ru.y;
    output[static_cast<uint>(base + 28u)] = as_type<uint>(_e548);
    int _e554 = directed_cursor;
    output[static_cast<uint>(base + 29u)] = static_cast<uint>(_e554);
}
