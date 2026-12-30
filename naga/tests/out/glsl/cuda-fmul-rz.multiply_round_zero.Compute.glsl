#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 32, local_size_y = 1, local_size_z = 1) in;

layout(std430) readonly buffer type_5_block_0Compute { uint _group_0_binding_0_cs[]; };

layout(std430) buffer type_5_block_1Compute { uint _group_0_binding_1_cs[]; };


uint _naga_fmul_rz(uint left_bits, uint right_bits) {
    uint _e8 = (left_bits & 2147483647u);
    uint _e9 = (right_bits & 2147483647u);
    uint _e11 = ((left_bits ^ right_bits) & 2147483648u);
    if (((_e8 > 2139095040u) || (_e9 > 2139095040u))) {
        return 2143289344u;
    }
    bool _e17 = ((_e8 == 2139095040u) || (_e9 == 2139095040u));
    bool _e20 = ((_e8 == 0u) || (_e9 == 0u));
    if ((_e17 && _e20)) {
        return 2143289344u;
    }
    if (_e17) {
        return (_e11 | 2139095040u);
    }
    if (_e20) {
        return _e11;
    }
    uint _e26 = (_e8 >> 23u);
    uint _e27 = (_e9 >> 23u);
    bool _e28 = (_e26 != 0u);
    bool _e29 = (_e27 != 0u);
    uint _e34 = ((_e8 & 8388607u) | (_e28 ? 8388608u : 0u));
    uint _e35 = ((_e9 & 8388607u) | (_e29 ? 8388608u : 0u));
    uint _e38 = (_e34 & 4095u);
    uint _e39 = (_e35 & 4095u);
    uint _e40 = (_e34 >> 12u);
    uint _e41 = (_e35 >> 12u);
    uint _e42 = (_e38 * _e39);
    uint _e47 = (((_e38 * _e41) + (_e40 * _e39)) + (_e42 >> 12u));
    uint _e50 = ((_e40 * _e41) + (_e47 >> 12u));
    uint _e54 = ((_e42 & 4095u) | ((_e47 & 4095u) << 12u));
    int _e64 = int(((_e50 != 0u) ? (55u - uint(31 - findMSB(_e50))) : (31u - uint(31 - findMSB((_e54 | 1u))))));
    int _e69 = (int((_e28 ? _e26 : 1u)) + int((_e29 ? _e27 : 1u)));
    int _e72 = ((_e64 + _e69) - 173);
    int _e79 = (max((_e64 - 23), (151 - _e69)) - 3);
    uint _e103 = (uint(min(max(_e79, 0), 31)) & 31u);
    uint _e131 = (uint(min(max((_e79 - 24), 0), 31)) & 31u);
    uint _e153 = (((_e79 <= 0) ? (((_e50 << 24u) | _e54) << (uint(min(max((0 - _e79), 0), 31)) & 31u)) : ((_e79 < 24) ? (((_e50 << (uint(min(max((24 - _e79), 0), 31)) & 31u)) | (_e54 >> _e103)) | uint(((_e54 & ((1u << _e103) - 1u)) != 0u))) : ((_e79 == 24) ? (_e50 | uint((_e54 != 0u))) : ((_e79 < 48) ? ((_e50 >> _e131) | uint((((_e50 & ((1u << _e131) - 1u)) != 0u) || (_e54 != 0u)))) : uint(((_e50 | _e54) != 0u)))))) >> 3u);
    if ((_e72 >= 255)) {
        return (_e11 | 2139095039u);
    }
    return (_e11 | ((((_e153 >= 8388608u) ? uint(max(_e72, 1)) : 0u) << 23u) | (_e153 & 8388607u)));
}

float truncate_product(float first, float second) {
    uint _e4 = _naga_fmul_rz(floatBitsToUint(first), floatBitsToUint(second));
    return uintBitsToFloat(_e4);
}

int _fmul_rz(bool first_1, bool second_1) {
    int local_2 = 0;
    if (first_1) {
        local_2 = 7;
    } else {
        local_2 = 9;
    }
    int _e6 = local_2;
    return _e6;
}

uint _naga_fabsf(uint input_bits) {
    uint _e2 = (input_bits & 2147483647u);
    return ((_e2 > 2139095040u) ? 2143289344u : _e2);
}

uint _naga_fmul_rn(uint left_bits_1, uint right_bits_1) {
    uint _e8 = (left_bits_1 & 2147483647u);
    uint _e9 = (right_bits_1 & 2147483647u);
    uint _e11 = ((left_bits_1 ^ right_bits_1) & 2147483648u);
    if (((_e8 > 2139095040u) || (_e9 > 2139095040u))) {
        return 2143289344u;
    }
    bool _e17 = ((_e8 == 2139095040u) || (_e9 == 2139095040u));
    bool _e20 = ((_e8 == 0u) || (_e9 == 0u));
    if ((_e17 && _e20)) {
        return 2143289344u;
    }
    uint _e22 = (_e11 | 2139095040u);
    if (_e17) {
        return _e22;
    }
    if (_e20) {
        return _e11;
    }
    uint _e26 = (_e8 >> 23u);
    uint _e27 = (_e9 >> 23u);
    bool _e28 = (_e26 != 0u);
    bool _e29 = (_e27 != 0u);
    uint _e34 = ((_e8 & 8388607u) | (_e28 ? 8388608u : 0u));
    uint _e35 = ((_e9 & 8388607u) | (_e29 ? 8388608u : 0u));
    uint _e38 = (_e34 & 4095u);
    uint _e39 = (_e35 & 4095u);
    uint _e40 = (_e34 >> 12u);
    uint _e41 = (_e35 >> 12u);
    uint _e42 = (_e38 * _e39);
    uint _e47 = (((_e38 * _e41) + (_e40 * _e39)) + (_e42 >> 12u));
    uint _e50 = ((_e40 * _e41) + (_e47 >> 12u));
    uint _e54 = ((_e42 & 4095u) | ((_e47 & 4095u) << 12u));
    int _e64 = int(((_e50 != 0u) ? (55u - uint(31 - findMSB(_e50))) : (31u - uint(31 - findMSB((_e54 | 1u))))));
    int _e69 = (int((_e28 ? _e26 : 1u)) + int((_e29 ? _e27 : 1u)));
    int _e79 = (max((_e64 - 23), (151 - _e69)) - 3);
    uint _e103 = (uint(min(max(_e79, 0), 31)) & 31u);
    uint _e131 = (uint(min(max((_e79 - 24), 0), 31)) & 31u);
    uint _e151 = ((_e79 <= 0) ? (((_e50 << 24u) | _e54) << (uint(min(max((0 - _e79), 0), 31)) & 31u)) : ((_e79 < 24) ? (((_e50 << (uint(min(max((24 - _e79), 0), 31)) & 31u)) | (_e54 >> _e103)) | uint(((_e54 & ((1u << _e103) - 1u)) != 0u))) : ((_e79 == 24) ? (_e50 | uint((_e54 != 0u))) : ((_e79 < 48) ? ((_e50 >> _e131) | uint((((_e50 & ((1u << _e131) - 1u)) != 0u) || (_e54 != 0u)))) : uint(((_e50 | _e54) != 0u))))));
    uint _e155 = (_e151 & 7u);
    uint _e156 = (_e151 >> 3u);
    uint _e164 = (_e156 + uint(((_e155 > 4u) || ((_e155 == 4u) && ((_e156 & 1u) != 0u)))));
    bool _e166 = (_e164 >= 16777216u);
    uint _e168 = (_e166 ? (_e164 >> 1u) : _e164);
    int _e170 = (((_e64 + _e69) - 173) + int(_e166));
    if ((_e170 >= 255)) {
        return _e22;
    }
    return (_e11 | ((((_e168 >= 8388608u) ? uint(max(_e170, 1)) : 0u) << 23u) | (_e168 & 8388607u)));
}

uint _naga_fmul_rd(uint left_bits_2, uint right_bits_2) {
    uint _e8 = (left_bits_2 & 2147483647u);
    uint _e9 = (right_bits_2 & 2147483647u);
    uint _e11 = ((left_bits_2 ^ right_bits_2) & 2147483648u);
    if (((_e8 > 2139095040u) || (_e9 > 2139095040u))) {
        return 2143289344u;
    }
    bool _e17 = ((_e8 == 2139095040u) || (_e9 == 2139095040u));
    bool _e20 = ((_e8 == 0u) || (_e9 == 0u));
    if ((_e17 && _e20)) {
        return 2143289344u;
    }
    uint _e22 = (_e11 | 2139095040u);
    if (_e17) {
        return _e22;
    }
    if (_e20) {
        return _e11;
    }
    uint _e26 = (_e8 >> 23u);
    uint _e27 = (_e9 >> 23u);
    bool _e28 = (_e26 != 0u);
    bool _e29 = (_e27 != 0u);
    uint _e34 = ((_e8 & 8388607u) | (_e28 ? 8388608u : 0u));
    uint _e35 = ((_e9 & 8388607u) | (_e29 ? 8388608u : 0u));
    uint _e38 = (_e34 & 4095u);
    uint _e39 = (_e35 & 4095u);
    uint _e40 = (_e34 >> 12u);
    uint _e41 = (_e35 >> 12u);
    uint _e42 = (_e38 * _e39);
    uint _e47 = (((_e38 * _e41) + (_e40 * _e39)) + (_e42 >> 12u));
    uint _e50 = ((_e40 * _e41) + (_e47 >> 12u));
    uint _e54 = ((_e42 & 4095u) | ((_e47 & 4095u) << 12u));
    int _e64 = int(((_e50 != 0u) ? (55u - uint(31 - findMSB(_e50))) : (31u - uint(31 - findMSB((_e54 | 1u))))));
    int _e69 = (int((_e28 ? _e26 : 1u)) + int((_e29 ? _e27 : 1u)));
    int _e79 = (max((_e64 - 23), (151 - _e69)) - 3);
    uint _e103 = (uint(min(max(_e79, 0), 31)) & 31u);
    uint _e131 = (uint(min(max((_e79 - 24), 0), 31)) & 31u);
    uint _e151 = ((_e79 <= 0) ? (((_e50 << 24u) | _e54) << (uint(min(max((0 - _e79), 0), 31)) & 31u)) : ((_e79 < 24) ? (((_e50 << (uint(min(max((24 - _e79), 0), 31)) & 31u)) | (_e54 >> _e103)) | uint(((_e54 & ((1u << _e103) - 1u)) != 0u))) : ((_e79 == 24) ? (_e50 | uint((_e54 != 0u))) : ((_e79 < 48) ? ((_e50 >> _e131) | uint((((_e50 & ((1u << _e131) - 1u)) != 0u) || (_e54 != 0u)))) : uint(((_e50 | _e54) != 0u))))));
    bool _e152 = (_e11 != 0u);
    uint _e160 = ((_e151 >> 3u) + uint((_e152 && ((_e151 & 7u) > 0u))));
    bool _e162 = (_e160 >= 16777216u);
    uint _e164 = (_e162 ? (_e160 >> 1u) : _e160);
    int _e166 = (((_e64 + _e69) - 173) + int(_e162));
    if ((_e166 >= 255)) {
        return (_e152 ? _e22 : (_e11 | 2139095039u));
    }
    return (_e11 | ((((_e164 >= 8388608u) ? uint(max(_e166, 1)) : 0u) << 23u) | (_e164 & 8388607u)));
}

uint _naga_fmul_ru(uint left_bits_3, uint right_bits_3) {
    uint _e8 = (left_bits_3 & 2147483647u);
    uint _e9 = (right_bits_3 & 2147483647u);
    uint _e11 = ((left_bits_3 ^ right_bits_3) & 2147483648u);
    if (((_e8 > 2139095040u) || (_e9 > 2139095040u))) {
        return 2143289344u;
    }
    bool _e17 = ((_e8 == 2139095040u) || (_e9 == 2139095040u));
    bool _e20 = ((_e8 == 0u) || (_e9 == 0u));
    if ((_e17 && _e20)) {
        return 2143289344u;
    }
    uint _e22 = (_e11 | 2139095040u);
    if (_e17) {
        return _e22;
    }
    if (_e20) {
        return _e11;
    }
    uint _e26 = (_e8 >> 23u);
    uint _e27 = (_e9 >> 23u);
    bool _e28 = (_e26 != 0u);
    bool _e29 = (_e27 != 0u);
    uint _e34 = ((_e8 & 8388607u) | (_e28 ? 8388608u : 0u));
    uint _e35 = ((_e9 & 8388607u) | (_e29 ? 8388608u : 0u));
    uint _e38 = (_e34 & 4095u);
    uint _e39 = (_e35 & 4095u);
    uint _e40 = (_e34 >> 12u);
    uint _e41 = (_e35 >> 12u);
    uint _e42 = (_e38 * _e39);
    uint _e47 = (((_e38 * _e41) + (_e40 * _e39)) + (_e42 >> 12u));
    uint _e50 = ((_e40 * _e41) + (_e47 >> 12u));
    uint _e54 = ((_e42 & 4095u) | ((_e47 & 4095u) << 12u));
    int _e64 = int(((_e50 != 0u) ? (55u - uint(31 - findMSB(_e50))) : (31u - uint(31 - findMSB((_e54 | 1u))))));
    int _e69 = (int((_e28 ? _e26 : 1u)) + int((_e29 ? _e27 : 1u)));
    int _e79 = (max((_e64 - 23), (151 - _e69)) - 3);
    uint _e103 = (uint(min(max(_e79, 0), 31)) & 31u);
    uint _e131 = (uint(min(max((_e79 - 24), 0), 31)) & 31u);
    uint _e151 = ((_e79 <= 0) ? (((_e50 << 24u) | _e54) << (uint(min(max((0 - _e79), 0), 31)) & 31u)) : ((_e79 < 24) ? (((_e50 << (uint(min(max((24 - _e79), 0), 31)) & 31u)) | (_e54 >> _e103)) | uint(((_e54 & ((1u << _e103) - 1u)) != 0u))) : ((_e79 == 24) ? (_e50 | uint((_e54 != 0u))) : ((_e79 < 48) ? ((_e50 >> _e131) | uint((((_e50 & ((1u << _e131) - 1u)) != 0u) || (_e54 != 0u)))) : uint(((_e50 | _e54) != 0u))))));
    bool _e152 = (_e11 == 0u);
    uint _e160 = ((_e151 >> 3u) + uint((_e152 && ((_e151 & 7u) > 0u))));
    bool _e162 = (_e160 >= 16777216u);
    uint _e164 = (_e162 ? (_e160 >> 1u) : _e160);
    int _e166 = (((_e64 + _e69) - 173) + int(_e162));
    if ((_e166 >= 255)) {
        return (_e152 ? _e22 : (_e11 | 2139095039u));
    }
    return (_e11 | ((((_e164 >= 8388608u) ? uint(max(_e166, 1)) : 0u) << 23u) | (_e164 & 8388607u)));
}

void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    uvec3 blockIdx = gl_WorkGroupID;
    int cursor = 0;
    bool local = false;
    bool local_1 = false;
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
    uint base = (4u + (index * 26u));
    uint _e18 = _group_0_binding_0_cs[uint((index * 2u))];
    float first_2 = uintBitsToFloat(_e18);
    uint _e26 = _group_0_binding_0_cs[uint(((index * 2u) + 1u))];
    float second_2 = uintBitsToFloat(_e26);
    uint _e30 = _naga_fmul_rz(floatBitsToUint(first_2), floatBitsToUint(second_2));
    _group_0_binding_1_cs[base] = floatBitsToUint(uintBitsToFloat(_e30));
    float _e35 = truncate_product(first_2, second_2);
    _group_0_binding_1_cs[uint((base + 1u))] = floatBitsToUint(_e35);
    cursor = 0;
    int _e45 = cursor;
    cursor = (_e45 + 1);
    uint _e52 = _group_0_binding_0_cs[uint(((index * 2u) + uint(_e45)))];
    int _e56 = cursor;
    cursor = (_e56 + 1);
    uint _e63 = _group_0_binding_0_cs[uint(((index * 2u) + uint(_e56)))];
    float _e65 = truncate_product(uintBitsToFloat(_e52), uintBitsToFloat(_e63));
    _group_0_binding_1_cs[uint((base + 2u))] = floatBitsToUint(_e65);
    local = false;
    if (false) {
        int _e73 = cursor;
        cursor = (_e73 + 1);
        uint _e79 = _naga_fmul_rz(floatBitsToUint(float(_e73)), floatBitsToUint(first_2));
        uint _e82 = _naga_fabsf(floatBitsToUint(uintBitsToFloat(_e79)));
        local = (_e82 != 0u);
    }
    local_1 = true;
    if (true) {
    } else {
        int _e87 = cursor;
        cursor = (_e87 + 1);
        uint _e93 = _naga_fmul_rz(floatBitsToUint(first_2), floatBitsToUint(float(_e87)));
        uint _e96 = _naga_fabsf(floatBitsToUint(uintBitsToFloat(_e93)));
        local_1 = (_e96 != 0u);
    }
    int _e99 = cursor;
    _group_0_binding_1_cs[uint((base + 3u))] = uint(_e99);
    uint _e111 = _naga_fmul_rz(floatBitsToUint(-(0.0)), floatBitsToUint(-(0.0)));
    _group_0_binding_1_cs[uint((base + 4u))] = floatBitsToUint(uintBitsToFloat(_e111));
    uint _e123 = _naga_fmul_rz(floatBitsToUint(-(0.0)), floatBitsToUint(0.0));
    _group_0_binding_1_cs[uint((base + 5u))] = floatBitsToUint(uintBitsToFloat(_e123));
    float _e134 = truncate_product(float(2), float(3u));
    _group_0_binding_1_cs[uint((base + 6u))] = floatBitsToUint(_e134);
    int _e142 = _fmul_rz(true, false);
    _group_0_binding_1_cs[uint((base + 7u))] = uint(_e142);
    uint _e150 = _naga_fmul_rz(floatBitsToUint(second_2), floatBitsToUint(first_2));
    _group_0_binding_1_cs[uint((base + 8u))] = floatBitsToUint(uintBitsToFloat(_e150));
    uint _e159 = _naga_fmul_rn(floatBitsToUint(first_2), floatBitsToUint(second_2));
    _group_0_binding_1_cs[uint((base + 9u))] = floatBitsToUint(uintBitsToFloat(_e159));
    directed_cursor = 0;
    int _e170 = directed_cursor;
    directed_cursor = (_e170 + 1);
    uint _e177 = _group_0_binding_0_cs[uint(((index * 2u) + uint(_e170)))];
    int _e181 = directed_cursor;
    directed_cursor = (_e181 + 1);
    uint _e188 = _group_0_binding_0_cs[uint(((index * 2u) + uint(_e181)))];
    uint _e192 = _naga_fmul_rd(floatBitsToUint(uintBitsToFloat(_e177)), floatBitsToUint(uintBitsToFloat(_e188)));
    _group_0_binding_1_cs[uint((base + 10u))] = floatBitsToUint(uintBitsToFloat(_e192));
    int _e199 = directed_cursor;
    _group_0_binding_1_cs[uint((base + 11u))] = uint(_e199);
    directed_cursor = 0;
    int _e208 = directed_cursor;
    directed_cursor = (_e208 + 1);
    uint _e215 = _group_0_binding_0_cs[uint(((index * 2u) + uint(_e208)))];
    int _e219 = directed_cursor;
    directed_cursor = (_e219 + 1);
    uint _e226 = _group_0_binding_0_cs[uint(((index * 2u) + uint(_e219)))];
    uint _e230 = _naga_fmul_ru(floatBitsToUint(uintBitsToFloat(_e215)), floatBitsToUint(uintBitsToFloat(_e226)));
    _group_0_binding_1_cs[uint((base + 12u))] = floatBitsToUint(uintBitsToFloat(_e230));
    int _e237 = directed_cursor;
    _group_0_binding_1_cs[uint((base + 13u))] = uint(_e237);
    uint other = (index ^ 1u);
    uint _e249 = _group_0_binding_0_cs[uint((other * 2u))];
    pair_first = vec2(first_2, uintBitsToFloat(_e249));
    uint _e259 = _group_0_binding_0_cs[uint(((other * 2u) + 1u))];
    pair_second = vec2(second_2, uintBitsToFloat(_e259));
    directed_cursor = 0;
    vec2 _e264 = pair_first;
    value = vec2(0.0);
    value = _e264;
    int _e268 = directed_cursor;
    directed_cursor = (_e268 + 1);
    vec2 _e271 = value;
    vec2 _e272 = pair_second;
    value_1 = vec2(0.0);
    value_1 = _e272;
    int _e276 = directed_cursor;
    directed_cursor = (_e276 + 1);
    vec2 _e279 = value_1;
    uint _e284 = _naga_fmul_rn(floatBitsToUint(_e271.x), floatBitsToUint(_e279.x));
    uint _e290 = _naga_fmul_rn(floatBitsToUint(_e271.y), floatBitsToUint(_e279.y));
    pair_rn = vec2(uintBitsToFloat(_e284), uintBitsToFloat(_e290));
    float _e295 = pair_rn.x;
    _group_0_binding_1_cs[uint((base + 14u))] = floatBitsToUint(_e295);
    float _e302 = pair_rn.y;
    _group_0_binding_1_cs[uint((base + 15u))] = floatBitsToUint(_e302);
    int _e308 = directed_cursor;
    _group_0_binding_1_cs[uint((base + 16u))] = uint(_e308);
    directed_cursor = 0;
    vec2 _e315 = pair_first;
    value_2 = vec2(0.0);
    value_2 = _e315;
    int _e319 = directed_cursor;
    directed_cursor = (_e319 + 1);
    vec2 _e322 = value_2;
    vec2 _e323 = pair_second;
    value_3 = vec2(0.0);
    value_3 = _e323;
    int _e327 = directed_cursor;
    directed_cursor = (_e327 + 1);
    vec2 _e330 = value_3;
    uint _e335 = _naga_fmul_rz(floatBitsToUint(_e322.x), floatBitsToUint(_e330.x));
    uint _e341 = _naga_fmul_rz(floatBitsToUint(_e322.y), floatBitsToUint(_e330.y));
    pair_rz = vec2(uintBitsToFloat(_e335), uintBitsToFloat(_e341));
    float _e346 = pair_rz.x;
    _group_0_binding_1_cs[uint((base + 17u))] = floatBitsToUint(_e346);
    float _e353 = pair_rz.y;
    _group_0_binding_1_cs[uint((base + 18u))] = floatBitsToUint(_e353);
    int _e359 = directed_cursor;
    _group_0_binding_1_cs[uint((base + 19u))] = uint(_e359);
    directed_cursor = 0;
    vec2 _e366 = pair_first;
    value_4 = vec2(0.0);
    value_4 = _e366;
    int _e370 = directed_cursor;
    directed_cursor = (_e370 + 1);
    vec2 _e373 = value_4;
    vec2 _e374 = pair_second;
    value_5 = vec2(0.0);
    value_5 = _e374;
    int _e378 = directed_cursor;
    directed_cursor = (_e378 + 1);
    vec2 _e381 = value_5;
    uint _e386 = _naga_fmul_rd(floatBitsToUint(_e373.x), floatBitsToUint(_e381.x));
    uint _e392 = _naga_fmul_rd(floatBitsToUint(_e373.y), floatBitsToUint(_e381.y));
    pair_rd = vec2(uintBitsToFloat(_e386), uintBitsToFloat(_e392));
    float _e397 = pair_rd.x;
    _group_0_binding_1_cs[uint((base + 20u))] = floatBitsToUint(_e397);
    float _e404 = pair_rd.y;
    _group_0_binding_1_cs[uint((base + 21u))] = floatBitsToUint(_e404);
    int _e410 = directed_cursor;
    _group_0_binding_1_cs[uint((base + 22u))] = uint(_e410);
    directed_cursor = 0;
    vec2 _e417 = pair_first;
    value_6 = vec2(0.0);
    value_6 = _e417;
    int _e421 = directed_cursor;
    directed_cursor = (_e421 + 1);
    vec2 _e424 = value_6;
    vec2 _e425 = pair_second;
    value_7 = vec2(0.0);
    value_7 = _e425;
    int _e429 = directed_cursor;
    directed_cursor = (_e429 + 1);
    vec2 _e432 = value_7;
    uint _e437 = _naga_fmul_ru(floatBitsToUint(_e424.x), floatBitsToUint(_e432.x));
    uint _e443 = _naga_fmul_ru(floatBitsToUint(_e424.y), floatBitsToUint(_e432.y));
    pair_ru = vec2(uintBitsToFloat(_e437), uintBitsToFloat(_e443));
    float _e448 = pair_ru.x;
    _group_0_binding_1_cs[uint((base + 23u))] = floatBitsToUint(_e448);
    float _e455 = pair_ru.y;
    _group_0_binding_1_cs[uint((base + 24u))] = floatBitsToUint(_e455);
    int _e461 = directed_cursor;
    _group_0_binding_1_cs[uint((base + 25u))] = uint(_e461);
}

