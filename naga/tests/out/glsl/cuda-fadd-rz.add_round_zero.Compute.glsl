#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 32, local_size_y = 1, local_size_z = 1) in;

layout(std430) readonly buffer type_5_block_0Compute { uint _group_0_binding_0_cs[]; };

layout(std430) buffer type_5_block_1Compute { uint _group_0_binding_1_cs[]; };


uint _naga_fadd_rz(uint left_bits, uint right_bits) {
    uint _e9 = (left_bits & 2147483647u);
    uint _e10 = (right_bits & 2147483647u);
    uint _e11 = (left_bits & 2147483648u);
    uint _e12 = (right_bits & 2147483648u);
    if (((_e9 > 2139095040u) || (_e10 > 2139095040u))) {
        return 2143289344u;
    }
    bool _e16 = (_e9 == 2139095040u);
    bool _e17 = (_e10 == 2139095040u);
    if (((_e16 && _e17) && (_e11 != _e12))) {
        return 2143289344u;
    }
    if (_e16) {
        return left_bits;
    }
    if (_e17) {
        return right_bits;
    }
    bool _e22 = (_e9 >= _e10);
    uint _e23 = (_e22 ? _e9 : _e10);
    uint _e24 = (_e22 ? _e10 : _e9);
    uint _e25 = (_e22 ? _e11 : _e12);
    uint _e29 = (_e23 >> 23u);
    uint _e30 = (_e24 >> 23u);
    bool _e31 = (_e29 != 0u);
    bool _e32 = (_e30 != 0u);
    uint _e39 = (((_e23 & 8388607u) | (_e31 ? 8388608u : 0u)) << 3u);
    uint _e40 = (((_e24 & 8388607u) | (_e32 ? 8388608u : 0u)) << 3u);
    uint _e41 = (_e31 ? _e29 : 1u);
    uint _e43 = (_e41 - (_e32 ? _e30 : 1u));
    uint _e48 = (_e43 & 31u);
    uint _e59 = ((_e43 < 32u) ? ((_e40 >> _e48) | uint(((_e40 & ((1u << _e48) - 1u)) != 0u))) : uint((_e40 != 0u)));
    uint _e62 = ((_e11 == _e12) ? (_e39 + _e59) : (_e39 - _e59));
    if ((_e62 == 0u)) {
        return (_e11 & _e12);
    }
    bool _e66 = (_e62 >= 134217728u);
    uint _e71 = (1u & 31u);
    uint _e83 = (_e66 ? ((1u < 32u) ? ((_e62 >> _e71) | uint(((_e62 & ((1u << _e71) - 1u)) != 0u))) : uint((_e62 != 0u))) : _e62);
    uint _e85 = (_e41 + uint(_e66));
    uint _e90 = min((uint(31 - findMSB(_e83)) - 5u), (_e85 - 1u));
    uint _e92 = (_e85 - _e90);
    uint _e93 = ((_e83 << _e90) >> 3u);
    if ((_e92 >= 255u)) {
        return (_e25 | 2139095039u);
    }
    return (_e25 | ((((_e93 >= 8388608u) ? _e92 : 0u) << 23u) | (_e93 & 8388607u)));
}

float truncate_value(float first, float second) {
    uint _e4 = _naga_fadd_rz(floatBitsToUint(first), floatBitsToUint(second));
    return uintBitsToFloat(_e4);
}

int _fadd_rz(bool first_1, bool second_1) {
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

uint _naga_fadd_rn(uint left_bits_1, uint right_bits_1) {
    uint _e9 = (left_bits_1 & 2147483647u);
    uint _e10 = (right_bits_1 & 2147483647u);
    uint _e11 = (left_bits_1 & 2147483648u);
    uint _e12 = (right_bits_1 & 2147483648u);
    if (((_e9 > 2139095040u) || (_e10 > 2139095040u))) {
        return 2143289344u;
    }
    bool _e16 = (_e9 == 2139095040u);
    bool _e17 = (_e10 == 2139095040u);
    if (((_e16 && _e17) && (_e11 != _e12))) {
        return 2143289344u;
    }
    if (_e16) {
        return left_bits_1;
    }
    if (_e17) {
        return right_bits_1;
    }
    bool _e22 = (_e9 >= _e10);
    uint _e23 = (_e22 ? _e9 : _e10);
    uint _e24 = (_e22 ? _e10 : _e9);
    uint _e25 = (_e22 ? _e11 : _e12);
    uint _e29 = (_e23 >> 23u);
    uint _e30 = (_e24 >> 23u);
    bool _e31 = (_e29 != 0u);
    bool _e32 = (_e30 != 0u);
    uint _e39 = (((_e23 & 8388607u) | (_e31 ? 8388608u : 0u)) << 3u);
    uint _e40 = (((_e24 & 8388607u) | (_e32 ? 8388608u : 0u)) << 3u);
    uint _e41 = (_e31 ? _e29 : 1u);
    uint _e43 = (_e41 - (_e32 ? _e30 : 1u));
    uint _e48 = (_e43 & 31u);
    uint _e59 = ((_e43 < 32u) ? ((_e40 >> _e48) | uint(((_e40 & ((1u << _e48) - 1u)) != 0u))) : uint((_e40 != 0u)));
    uint _e62 = ((_e11 == _e12) ? (_e39 + _e59) : (_e39 - _e59));
    if ((_e62 == 0u)) {
        return (_e11 & _e12);
    }
    bool _e66 = (_e62 >= 134217728u);
    uint _e71 = (1u & 31u);
    uint _e83 = (_e66 ? ((1u < 32u) ? ((_e62 >> _e71) | uint(((_e62 & ((1u << _e71) - 1u)) != 0u))) : uint((_e62 != 0u))) : _e62);
    uint _e85 = (_e41 + uint(_e66));
    uint _e90 = min((uint(31 - findMSB(_e83)) - 5u), (_e85 - 1u));
    uint _e91 = (_e83 << _e90);
    uint _e95 = (_e91 & 7u);
    uint _e96 = (_e91 >> 3u);
    uint _e104 = (_e96 + uint(((_e95 > 4u) || ((_e95 == 4u) && ((_e96 & 1u) != 0u)))));
    bool _e106 = (_e104 >= 16777216u);
    uint _e108 = (_e106 ? (_e104 >> 1u) : _e104);
    uint _e110 = ((_e85 - _e90) + uint(_e106));
    if ((_e110 >= 255u)) {
        return (_e25 | 2139095040u);
    }
    return (_e25 | ((((_e108 >= 8388608u) ? _e110 : 0u) << 23u) | (_e108 & 8388607u)));
}

uint _naga_fadd_rd(uint left_bits_2, uint right_bits_2) {
    uint _e9 = (left_bits_2 & 2147483647u);
    uint _e10 = (right_bits_2 & 2147483647u);
    uint _e11 = (left_bits_2 & 2147483648u);
    uint _e12 = (right_bits_2 & 2147483648u);
    if (((_e9 > 2139095040u) || (_e10 > 2139095040u))) {
        return 2143289344u;
    }
    bool _e16 = (_e9 == 2139095040u);
    bool _e17 = (_e10 == 2139095040u);
    if (((_e16 && _e17) && (_e11 != _e12))) {
        return 2143289344u;
    }
    if (_e16) {
        return left_bits_2;
    }
    if (_e17) {
        return right_bits_2;
    }
    bool _e22 = (_e9 >= _e10);
    uint _e23 = (_e22 ? _e9 : _e10);
    uint _e24 = (_e22 ? _e10 : _e9);
    uint _e25 = (_e22 ? _e11 : _e12);
    uint _e29 = (_e23 >> 23u);
    uint _e30 = (_e24 >> 23u);
    bool _e31 = (_e29 != 0u);
    bool _e32 = (_e30 != 0u);
    uint _e39 = (((_e23 & 8388607u) | (_e31 ? 8388608u : 0u)) << 3u);
    uint _e40 = (((_e24 & 8388607u) | (_e32 ? 8388608u : 0u)) << 3u);
    uint _e41 = (_e31 ? _e29 : 1u);
    uint _e43 = (_e41 - (_e32 ? _e30 : 1u));
    uint _e48 = (_e43 & 31u);
    uint _e59 = ((_e43 < 32u) ? ((_e40 >> _e48) | uint(((_e40 & ((1u << _e48) - 1u)) != 0u))) : uint((_e40 != 0u)));
    uint _e62 = ((_e11 == _e12) ? (_e39 + _e59) : (_e39 - _e59));
    if ((_e62 == 0u)) {
        return (_e11 | _e12);
    }
    bool _e66 = (_e62 >= 134217728u);
    uint _e71 = (1u & 31u);
    uint _e83 = (_e66 ? ((1u < 32u) ? ((_e62 >> _e71) | uint(((_e62 & ((1u << _e71) - 1u)) != 0u))) : uint((_e62 != 0u))) : _e62);
    uint _e85 = (_e41 + uint(_e66));
    uint _e90 = min((uint(31 - findMSB(_e83)) - 5u), (_e85 - 1u));
    uint _e91 = (_e83 << _e90);
    bool _e93 = (_e25 != 0u);
    uint _e100 = ((_e91 >> 3u) + uint((_e93 && ((_e91 & 7u) > 0u))));
    bool _e102 = (_e100 >= 16777216u);
    uint _e104 = (_e102 ? (_e100 >> 1u) : _e100);
    uint _e106 = ((_e85 - _e90) + uint(_e102));
    if ((_e106 >= 255u)) {
        return (_e25 | (_e93 ? 2139095040u : 2139095039u));
    }
    return (_e25 | ((((_e104 >= 8388608u) ? _e106 : 0u) << 23u) | (_e104 & 8388607u)));
}

uint _naga_fadd_ru(uint left_bits_3, uint right_bits_3) {
    uint _e9 = (left_bits_3 & 2147483647u);
    uint _e10 = (right_bits_3 & 2147483647u);
    uint _e11 = (left_bits_3 & 2147483648u);
    uint _e12 = (right_bits_3 & 2147483648u);
    if (((_e9 > 2139095040u) || (_e10 > 2139095040u))) {
        return 2143289344u;
    }
    bool _e16 = (_e9 == 2139095040u);
    bool _e17 = (_e10 == 2139095040u);
    if (((_e16 && _e17) && (_e11 != _e12))) {
        return 2143289344u;
    }
    if (_e16) {
        return left_bits_3;
    }
    if (_e17) {
        return right_bits_3;
    }
    bool _e22 = (_e9 >= _e10);
    uint _e23 = (_e22 ? _e9 : _e10);
    uint _e24 = (_e22 ? _e10 : _e9);
    uint _e25 = (_e22 ? _e11 : _e12);
    uint _e29 = (_e23 >> 23u);
    uint _e30 = (_e24 >> 23u);
    bool _e31 = (_e29 != 0u);
    bool _e32 = (_e30 != 0u);
    uint _e39 = (((_e23 & 8388607u) | (_e31 ? 8388608u : 0u)) << 3u);
    uint _e40 = (((_e24 & 8388607u) | (_e32 ? 8388608u : 0u)) << 3u);
    uint _e41 = (_e31 ? _e29 : 1u);
    uint _e43 = (_e41 - (_e32 ? _e30 : 1u));
    uint _e48 = (_e43 & 31u);
    uint _e59 = ((_e43 < 32u) ? ((_e40 >> _e48) | uint(((_e40 & ((1u << _e48) - 1u)) != 0u))) : uint((_e40 != 0u)));
    uint _e62 = ((_e11 == _e12) ? (_e39 + _e59) : (_e39 - _e59));
    if ((_e62 == 0u)) {
        return (_e11 & _e12);
    }
    bool _e66 = (_e62 >= 134217728u);
    uint _e71 = (1u & 31u);
    uint _e83 = (_e66 ? ((1u < 32u) ? ((_e62 >> _e71) | uint(((_e62 & ((1u << _e71) - 1u)) != 0u))) : uint((_e62 != 0u))) : _e62);
    uint _e85 = (_e41 + uint(_e66));
    uint _e90 = min((uint(31 - findMSB(_e83)) - 5u), (_e85 - 1u));
    uint _e91 = (_e83 << _e90);
    bool _e93 = (_e25 == 0u);
    uint _e100 = ((_e91 >> 3u) + uint((_e93 && ((_e91 & 7u) > 0u))));
    bool _e102 = (_e100 >= 16777216u);
    uint _e104 = (_e102 ? (_e100 >> 1u) : _e100);
    uint _e106 = ((_e85 - _e90) + uint(_e102));
    if ((_e106 >= 255u)) {
        return (_e25 | (_e93 ? 2139095040u : 2139095039u));
    }
    return (_e25 | ((((_e104 >= 8388608u) ? _e106 : 0u) << 23u) | (_e104 & 8388607u)));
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
    uint index = (threadIdx.x + (blockIdx.x * 32u));
    if ((index >= 4096u)) {
        return;
    }
    uint base = (4u + (index * 30u));
    uint _e18 = _group_0_binding_0_cs[uint((index * 2u))];
    float first_2 = uintBitsToFloat(_e18);
    uint _e26 = _group_0_binding_0_cs[uint(((index * 2u) + 1u))];
    float second_2 = uintBitsToFloat(_e26);
    uint _e30 = _naga_fadd_rz(floatBitsToUint(first_2), floatBitsToUint(second_2));
    _group_0_binding_1_cs[base] = floatBitsToUint(uintBitsToFloat(_e30));
    float _e35 = truncate_value(first_2, second_2);
    _group_0_binding_1_cs[uint((base + 1u))] = floatBitsToUint(_e35);
    cursor = 0;
    int _e45 = cursor;
    cursor = (_e45 + 1);
    uint _e52 = _group_0_binding_0_cs[uint(((index * 2u) + uint(_e45)))];
    int _e56 = cursor;
    cursor = (_e56 + 1);
    uint _e63 = _group_0_binding_0_cs[uint(((index * 2u) + uint(_e56)))];
    float _e65 = truncate_value(uintBitsToFloat(_e52), uintBitsToFloat(_e63));
    _group_0_binding_1_cs[uint((base + 2u))] = floatBitsToUint(_e65);
    local = false;
    if (false) {
        int _e73 = cursor;
        cursor = (_e73 + 1);
        uint _e79 = _naga_fadd_rz(floatBitsToUint(float(_e73)), floatBitsToUint(first_2));
        uint _e82 = _naga_fabsf(floatBitsToUint(uintBitsToFloat(_e79)));
        local = (_e82 != 0u);
    }
    local_1 = true;
    if (true) {
    } else {
        int _e87 = cursor;
        cursor = (_e87 + 1);
        uint _e93 = _naga_fadd_rz(floatBitsToUint(first_2), floatBitsToUint(float(_e87)));
        uint _e96 = _naga_fabsf(floatBitsToUint(uintBitsToFloat(_e93)));
        local_1 = (_e96 != 0u);
    }
    int _e99 = cursor;
    _group_0_binding_1_cs[uint((base + 3u))] = uint(_e99);
    uint _e111 = _naga_fadd_rz(floatBitsToUint(-(0.0)), floatBitsToUint(-(0.0)));
    _group_0_binding_1_cs[uint((base + 4u))] = floatBitsToUint(uintBitsToFloat(_e111));
    uint _e123 = _naga_fadd_rz(floatBitsToUint(-(0.0)), floatBitsToUint(0.0));
    _group_0_binding_1_cs[uint((base + 5u))] = floatBitsToUint(uintBitsToFloat(_e123));
    float _e134 = truncate_value(float(1), float(2u));
    _group_0_binding_1_cs[uint((base + 6u))] = floatBitsToUint(_e134);
    int _e142 = _fadd_rz(true, false);
    _group_0_binding_1_cs[uint((base + 7u))] = uint(_e142);
    if (true) {
        uint _e151 = _naga_fadd_rz(floatBitsToUint(first_2), floatBitsToUint(second_2));
        local_2 = uintBitsToFloat(_e151);
    } else {
        int _e154 = cursor;
        cursor = (_e154 + 1);
        uint _e160 = _naga_fadd_rz(floatBitsToUint(float(_e154)), floatBitsToUint(first_2));
        local_2 = uintBitsToFloat(_e160);
    }
    float _e164 = local_2;
    _group_0_binding_1_cs[uint((base + 8u))] = floatBitsToUint(_e164);
    uint _e172 = _naga_fadd_rn(floatBitsToUint(first_2), floatBitsToUint(second_2));
    _group_0_binding_1_cs[uint((base + 9u))] = floatBitsToUint(uintBitsToFloat(_e172));
    directed_cursor = 0;
    int _e183 = directed_cursor;
    directed_cursor = (_e183 + 1);
    uint _e190 = _group_0_binding_0_cs[uint(((index * 2u) + uint(_e183)))];
    int _e194 = directed_cursor;
    directed_cursor = (_e194 + 1);
    uint _e201 = _group_0_binding_0_cs[uint(((index * 2u) + uint(_e194)))];
    uint _e205 = _naga_fadd_rd(floatBitsToUint(uintBitsToFloat(_e190)), floatBitsToUint(uintBitsToFloat(_e201)));
    _group_0_binding_1_cs[uint((base + 10u))] = floatBitsToUint(uintBitsToFloat(_e205));
    int _e212 = directed_cursor;
    _group_0_binding_1_cs[uint((base + 11u))] = uint(_e212);
    directed_cursor = 0;
    int _e221 = directed_cursor;
    directed_cursor = (_e221 + 1);
    uint _e228 = _group_0_binding_0_cs[uint(((index * 2u) + uint(_e221)))];
    int _e232 = directed_cursor;
    directed_cursor = (_e232 + 1);
    uint _e239 = _group_0_binding_0_cs[uint(((index * 2u) + uint(_e232)))];
    uint _e243 = _naga_fadd_ru(floatBitsToUint(uintBitsToFloat(_e228)), floatBitsToUint(uintBitsToFloat(_e239)));
    _group_0_binding_1_cs[uint((base + 12u))] = floatBitsToUint(uintBitsToFloat(_e243));
    int _e250 = directed_cursor;
    _group_0_binding_1_cs[uint((base + 13u))] = uint(_e250);
    directed_cursor = 0;
    int _e259 = directed_cursor;
    directed_cursor = (_e259 + 1);
    uint _e266 = _group_0_binding_0_cs[uint(((index * 2u) + uint(_e259)))];
    int _e270 = directed_cursor;
    directed_cursor = (_e270 + 1);
    uint _e277 = _group_0_binding_0_cs[uint(((index * 2u) + uint(_e270)))];
    uint _e283 = _naga_fadd_rd(floatBitsToUint(uintBitsToFloat(_e266)), (floatBitsToUint(uintBitsToFloat(_e277)) ^ 2147483648u));
    _group_0_binding_1_cs[uint((base + 14u))] = floatBitsToUint(uintBitsToFloat(_e283));
    int _e290 = directed_cursor;
    _group_0_binding_1_cs[uint((base + 15u))] = uint(_e290);
    directed_cursor = 0;
    int _e299 = directed_cursor;
    directed_cursor = (_e299 + 1);
    uint _e306 = _group_0_binding_0_cs[uint(((index * 2u) + uint(_e299)))];
    int _e310 = directed_cursor;
    directed_cursor = (_e310 + 1);
    uint _e317 = _group_0_binding_0_cs[uint(((index * 2u) + uint(_e310)))];
    uint _e323 = _naga_fadd_ru(floatBitsToUint(uintBitsToFloat(_e306)), (floatBitsToUint(uintBitsToFloat(_e317)) ^ 2147483648u));
    _group_0_binding_1_cs[uint((base + 16u))] = floatBitsToUint(uintBitsToFloat(_e323));
    int _e330 = directed_cursor;
    _group_0_binding_1_cs[uint((base + 17u))] = uint(_e330);
    uint other = (index ^ 1u);
    uint _e342 = _group_0_binding_0_cs[uint((other * 2u))];
    pair_first = vec2(first_2, uintBitsToFloat(_e342));
    uint _e352 = _group_0_binding_0_cs[uint(((other * 2u) + 1u))];
    pair_second = vec2(second_2, uintBitsToFloat(_e352));
    directed_cursor = 0;
    vec2 _e357 = pair_first;
    value = vec2(0.0);
    value = _e357;
    int _e361 = directed_cursor;
    directed_cursor = (_e361 + 1);
    vec2 _e364 = value;
    vec2 _e365 = pair_second;
    value_1 = vec2(0.0);
    value_1 = _e365;
    int _e369 = directed_cursor;
    directed_cursor = (_e369 + 1);
    vec2 _e372 = value_1;
    uint _e377 = _naga_fadd_rn(floatBitsToUint(_e364.x), floatBitsToUint(_e372.x));
    uint _e383 = _naga_fadd_rn(floatBitsToUint(_e364.y), floatBitsToUint(_e372.y));
    pair_rn = vec2(uintBitsToFloat(_e377), uintBitsToFloat(_e383));
    float _e388 = pair_rn.x;
    _group_0_binding_1_cs[uint((base + 18u))] = floatBitsToUint(_e388);
    float _e395 = pair_rn.y;
    _group_0_binding_1_cs[uint((base + 19u))] = floatBitsToUint(_e395);
    int _e401 = directed_cursor;
    _group_0_binding_1_cs[uint((base + 20u))] = uint(_e401);
    directed_cursor = 0;
    vec2 _e408 = pair_first;
    value_2 = vec2(0.0);
    value_2 = _e408;
    int _e412 = directed_cursor;
    directed_cursor = (_e412 + 1);
    vec2 _e415 = value_2;
    vec2 _e416 = pair_second;
    value_3 = vec2(0.0);
    value_3 = _e416;
    int _e420 = directed_cursor;
    directed_cursor = (_e420 + 1);
    vec2 _e423 = value_3;
    uint _e428 = _naga_fadd_rz(floatBitsToUint(_e415.x), floatBitsToUint(_e423.x));
    uint _e434 = _naga_fadd_rz(floatBitsToUint(_e415.y), floatBitsToUint(_e423.y));
    pair_rz = vec2(uintBitsToFloat(_e428), uintBitsToFloat(_e434));
    float _e439 = pair_rz.x;
    _group_0_binding_1_cs[uint((base + 21u))] = floatBitsToUint(_e439);
    float _e446 = pair_rz.y;
    _group_0_binding_1_cs[uint((base + 22u))] = floatBitsToUint(_e446);
    int _e452 = directed_cursor;
    _group_0_binding_1_cs[uint((base + 23u))] = uint(_e452);
    directed_cursor = 0;
    vec2 _e459 = pair_first;
    value_4 = vec2(0.0);
    value_4 = _e459;
    int _e463 = directed_cursor;
    directed_cursor = (_e463 + 1);
    vec2 _e466 = value_4;
    vec2 _e467 = pair_second;
    value_5 = vec2(0.0);
    value_5 = _e467;
    int _e471 = directed_cursor;
    directed_cursor = (_e471 + 1);
    vec2 _e474 = value_5;
    uint _e479 = _naga_fadd_rd(floatBitsToUint(_e466.x), floatBitsToUint(_e474.x));
    uint _e485 = _naga_fadd_rd(floatBitsToUint(_e466.y), floatBitsToUint(_e474.y));
    pair_rd = vec2(uintBitsToFloat(_e479), uintBitsToFloat(_e485));
    float _e490 = pair_rd.x;
    _group_0_binding_1_cs[uint((base + 24u))] = floatBitsToUint(_e490);
    float _e497 = pair_rd.y;
    _group_0_binding_1_cs[uint((base + 25u))] = floatBitsToUint(_e497);
    int _e503 = directed_cursor;
    _group_0_binding_1_cs[uint((base + 26u))] = uint(_e503);
    directed_cursor = 0;
    vec2 _e510 = pair_first;
    value_6 = vec2(0.0);
    value_6 = _e510;
    int _e514 = directed_cursor;
    directed_cursor = (_e514 + 1);
    vec2 _e517 = value_6;
    vec2 _e518 = pair_second;
    value_7 = vec2(0.0);
    value_7 = _e518;
    int _e522 = directed_cursor;
    directed_cursor = (_e522 + 1);
    vec2 _e525 = value_7;
    uint _e530 = _naga_fadd_ru(floatBitsToUint(_e517.x), floatBitsToUint(_e525.x));
    uint _e536 = _naga_fadd_ru(floatBitsToUint(_e517.y), floatBitsToUint(_e525.y));
    pair_ru = vec2(uintBitsToFloat(_e530), uintBitsToFloat(_e536));
    float _e541 = pair_ru.x;
    _group_0_binding_1_cs[uint((base + 27u))] = floatBitsToUint(_e541);
    float _e548 = pair_ru.y;
    _group_0_binding_1_cs[uint((base + 28u))] = floatBitsToUint(_e548);
    int _e554 = directed_cursor;
    _group_0_binding_1_cs[uint((base + 29u))] = uint(_e554);
}

