#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 32, local_size_y = 1, local_size_z = 1) in;

layout(std430) readonly buffer type_4_block_0Compute { uint _group_0_binding_0_cs[]; };

layout(std430) buffer type_4_block_1Compute { uint _group_0_binding_1_cs[]; };


uint _naga_divide_f32_rz(uint numerator_bits, uint denominator_bits) {
    uint numerator_significand = 0u;
    int numerator_exponent = 0;
    uint denominator_significand = 0u;
    int denominator_exponent = 0;
    uint quotient = 0u;
    uint remainder = 0u;
    uint iteration = 0u;
    uint _e8 = (numerator_bits & 2147483647u);
    uint _e9 = (denominator_bits & 2147483647u);
    uint _e11 = ((numerator_bits ^ denominator_bits) & 2147483648u);
    bool _e16 = (_e8 == 0u);
    bool _e17 = (_e9 == 0u);
    bool _e19 = (_e8 == 2139095040u);
    bool _e20 = (_e9 == 2139095040u);
    if (((((_e8 > 2139095040u) || (_e9 > 2139095040u)) || (_e16 && _e17)) || (_e19 && _e20))) {
        return 2143289344u;
    }
    if ((_e19 || _e17)) {
        return (_e11 | 2139095040u);
    }
    if ((_e16 || _e20)) {
        return _e11;
    }
    uint _e30 = (_e8 & 8388607u);
    uint _e31 = (_e8 >> 23u);
    numerator_significand = (_e30 | 8388608u);
    numerator_exponent = (int(_e31) - 127);
    if ((_e31 == 0u)) {
        uint _e41 = (uint(31 - findMSB(_e30)) - 8u);
        numerator_significand = (_e30 << _e41);
        numerator_exponent = (-126 - int(_e41));
    }
    uint _e46 = numerator_significand;
    int _e47 = numerator_exponent;
    uint _e52 = (_e9 & 8388607u);
    uint _e53 = (_e9 >> 23u);
    denominator_significand = (_e52 | 8388608u);
    denominator_exponent = (int(_e53) - 127);
    if ((_e53 == 0u)) {
        uint _e63 = (uint(31 - findMSB(_e52)) - 8u);
        denominator_significand = (_e52 << _e63);
        denominator_exponent = (-126 - int(_e63));
    }
    uint _e68 = denominator_significand;
    int _e69 = denominator_exponent;
    bool _e70 = (_e46 < _e68);
    int _e75 = ((_e47 - _e69) - int(_e70));
    if ((_e75 < -150)) {
        return _e11;
    }
    quotient = 1u;
    remainder = ((_e70 ? (_e46 << 1u) : _e46) - _e68);
    iteration = 0u;
    bool loop_init = true;
    while(true) {
        if (!loop_init) {
            uint _e94 = iteration;
            iteration = (_e94 + 1u);
        }
        loop_init = false;
        uint _e83 = iteration;
        if ((_e83 >= 23u)) {
            break;
        }
        uint _e85 = remainder;
        uint _e86 = quotient;
        uint _e87 = (_e85 << 1u);
        bool _e88 = (_e87 >= _e68);
        remainder = (_e88 ? (_e87 - _e68) : _e87);
        quotient = ((_e86 << 1u) | (_e88 ? 1u : 0u));
    }
    uint _e96 = quotient;
    if ((_e75 < -126)) {
        return (_e11 | (_e96 >> (uint((-126 - _e75)) & 31u)));
    }
    if ((_e75 > 127)) {
        return (_e11 | 2139095039u);
    }
    return (_e11 | ((uint((_e75 + 127)) << 23u) | (_e96 & 8388607u)));
}

float truncated_quotient(float first, float second) {
    uint _e4 = _naga_divide_f32_rz(floatBitsToUint(first), floatBitsToUint(second));
    return uintBitsToFloat(_e4);
}

int _fdiv_rz(bool first_1, bool second_1) {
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

uint _naga_divide_f32_(uint numerator_bits_1, uint denominator_bits_1) {
    uint numerator_significand_1 = 0u;
    int numerator_exponent_1 = 0;
    uint denominator_significand_1 = 0u;
    int denominator_exponent_1 = 0;
    uint quotient_1 = 0u;
    uint remainder_1 = 0u;
    uint iteration_1 = 0u;
    uint _e8 = (numerator_bits_1 & 2147483647u);
    uint _e9 = (denominator_bits_1 & 2147483647u);
    uint _e11 = ((numerator_bits_1 ^ denominator_bits_1) & 2147483648u);
    uint _e12 = (_e11 | 2139095040u);
    bool _e16 = (_e8 == 0u);
    bool _e17 = (_e9 == 0u);
    bool _e19 = (_e8 == 2139095040u);
    bool _e20 = (_e9 == 2139095040u);
    if (((((_e8 > 2139095040u) || (_e9 > 2139095040u)) || (_e16 && _e17)) || (_e19 && _e20))) {
        return 2143289344u;
    }
    if ((_e19 || _e17)) {
        return _e12;
    }
    if ((_e16 || _e20)) {
        return _e11;
    }
    uint _e30 = (_e8 & 8388607u);
    uint _e31 = (_e8 >> 23u);
    numerator_significand_1 = (_e30 | 8388608u);
    numerator_exponent_1 = (int(_e31) - 127);
    if ((_e31 == 0u)) {
        uint _e41 = (uint(31 - findMSB(_e30)) - 8u);
        numerator_significand_1 = (_e30 << _e41);
        numerator_exponent_1 = (-126 - int(_e41));
    }
    uint _e46 = numerator_significand_1;
    int _e47 = numerator_exponent_1;
    uint _e52 = (_e9 & 8388607u);
    uint _e53 = (_e9 >> 23u);
    denominator_significand_1 = (_e52 | 8388608u);
    denominator_exponent_1 = (int(_e53) - 127);
    if ((_e53 == 0u)) {
        uint _e63 = (uint(31 - findMSB(_e52)) - 8u);
        denominator_significand_1 = (_e52 << _e63);
        denominator_exponent_1 = (-126 - int(_e63));
    }
    uint _e68 = denominator_significand_1;
    int _e69 = denominator_exponent_1;
    bool _e70 = (_e46 < _e68);
    int _e75 = ((_e47 - _e69) - int(_e70));
    if ((_e75 < -150)) {
        return _e11;
    }
    quotient_1 = 1u;
    remainder_1 = ((_e70 ? (_e46 << 1u) : _e46) - _e68);
    iteration_1 = 0u;
    bool loop_init_1 = true;
    while(true) {
        if (!loop_init_1) {
            uint _e94 = iteration_1;
            iteration_1 = (_e94 + 1u);
        }
        loop_init_1 = false;
        uint _e83 = iteration_1;
        if ((_e83 >= 23u)) {
            break;
        }
        uint _e85 = remainder_1;
        uint _e86 = quotient_1;
        uint _e87 = (_e85 << 1u);
        bool _e88 = (_e87 >= _e68);
        remainder_1 = (_e88 ? (_e87 - _e68) : _e87);
        quotient_1 = ((_e86 << 1u) | (_e88 ? 1u : 0u));
    }
    uint _e96 = quotient_1;
    uint _e97 = remainder_1;
    if ((_e75 < -126)) {
        uint _e103 = (uint((-126 - _e75)) & 31u);
        uint _e104 = (1u << _e103);
        uint _e106 = (_e96 & (_e104 - 1u));
        uint _e107 = (_e104 >> 1u);
        uint _e108 = (_e96 >> _e103);
        return (_e11 | (_e108 + (((_e106 > _e107) || ((_e106 == _e107) && ((_e97 != 0u) || ((_e108 & 1u) != 0u)))) ? 1u : 0u)));
    }
    uint _e120 = (_e97 << 1u);
    uint _e128 = (_e96 + (((_e120 > _e68) || ((_e120 == _e68) && ((_e96 & 1u) != 0u))) ? 1u : 0u));
    uint _e130 = (_e128 >> 24u);
    int _e133 = (_e75 + int(_e130));
    if ((_e133 > 127)) {
        return _e12;
    }
    return (_e11 | ((uint((_e133 + 127)) << 23u) | ((_e128 >> _e130) & 8388607u)));
}

void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    uvec3 blockIdx = gl_WorkGroupID;
    int cursor = 0;
    bool local = false;
    bool local_1 = false;
    float local_2 = 0.0;
    uint index = (threadIdx.x + (blockIdx.x * 32u));
    if ((index >= 4096u)) {
        return;
    }
    uint base = (4u + (index * 10u));
    uint _e18 = _group_0_binding_0_cs[uint((index * 2u))];
    float first_2 = uintBitsToFloat(_e18);
    uint _e26 = _group_0_binding_0_cs[uint(((index * 2u) + 1u))];
    float second_2 = uintBitsToFloat(_e26);
    uint _e30 = _naga_divide_f32_rz(floatBitsToUint(first_2), floatBitsToUint(second_2));
    _group_0_binding_1_cs[base] = floatBitsToUint(uintBitsToFloat(_e30));
    float _e35 = truncated_quotient(first_2, second_2);
    _group_0_binding_1_cs[uint((base + 1u))] = floatBitsToUint(_e35);
    cursor = 0;
    int _e45 = cursor;
    cursor = (_e45 + 1);
    uint _e52 = _group_0_binding_0_cs[uint(((index * 2u) + uint(_e45)))];
    int _e56 = cursor;
    cursor = (_e56 + 1);
    uint _e63 = _group_0_binding_0_cs[uint(((index * 2u) + uint(_e56)))];
    float _e65 = truncated_quotient(uintBitsToFloat(_e52), uintBitsToFloat(_e63));
    _group_0_binding_1_cs[uint((base + 2u))] = floatBitsToUint(_e65);
    local = false;
    if (false) {
        int _e73 = cursor;
        cursor = (_e73 + 1);
        uint _e79 = _naga_divide_f32_rz(floatBitsToUint(float(_e73)), floatBitsToUint(first_2));
        uint _e82 = _naga_fabsf(floatBitsToUint(uintBitsToFloat(_e79)));
        local = (_e82 != 0u);
    }
    local_1 = true;
    if (true) {
    } else {
        int _e87 = cursor;
        cursor = (_e87 + 1);
        uint _e93 = _naga_divide_f32_rz(floatBitsToUint(first_2), floatBitsToUint(float(_e87)));
        uint _e96 = _naga_fabsf(floatBitsToUint(uintBitsToFloat(_e93)));
        local_1 = (_e96 != 0u);
    }
    int _e99 = cursor;
    _group_0_binding_1_cs[uint((base + 3u))] = uint(_e99);
    uint _e111 = _naga_divide_f32_rz(floatBitsToUint(-(0.0)), floatBitsToUint(-(0.0)));
    _group_0_binding_1_cs[uint((base + 4u))] = floatBitsToUint(uintBitsToFloat(_e111));
    uint _e123 = _naga_divide_f32_rz(floatBitsToUint(-(0.0)), floatBitsToUint(0.0));
    _group_0_binding_1_cs[uint((base + 5u))] = floatBitsToUint(uintBitsToFloat(_e123));
    float _e134 = truncated_quotient(float(2), float(3u));
    _group_0_binding_1_cs[uint((base + 6u))] = floatBitsToUint(_e134);
    int _e142 = _fdiv_rz(true, false);
    _group_0_binding_1_cs[uint((base + 7u))] = uint(_e142);
    if (true) {
        uint _e151 = _naga_divide_f32_rz(floatBitsToUint(first_2), floatBitsToUint(second_2));
        local_2 = uintBitsToFloat(_e151);
    } else {
        int _e154 = cursor;
        cursor = (_e154 + 1);
        uint _e160 = _naga_divide_f32_rz(floatBitsToUint(float(_e154)), floatBitsToUint(first_2));
        local_2 = uintBitsToFloat(_e160);
    }
    float _e164 = local_2;
    _group_0_binding_1_cs[uint((base + 8u))] = floatBitsToUint(_e164);
    uint _e172 = _naga_divide_f32_(floatBitsToUint(first_2), floatBitsToUint(second_2));
    _group_0_binding_1_cs[uint((base + 9u))] = floatBitsToUint(uintBitsToFloat(_e172));
}

