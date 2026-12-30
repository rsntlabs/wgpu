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

float truncated_reciprocal(float value) {
    uint _e4 = _naga_divide_f32_rz(floatBitsToUint(1.0), floatBitsToUint(value));
    return uintBitsToFloat(_e4);
}

int _frcp_rz(bool value_1) {
    int local_4 = 0;
    if (value_1) {
        local_4 = 7;
    } else {
        local_4 = 9;
    }
    int _e6 = local_4;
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
    uint local_2 = 0u;
    float local_3 = 0.0;
    uint index = (threadIdx.x + (blockIdx.x * 32u));
    if ((index >= 4096u)) {
        return;
    }
    uint base = (4u + (index * 10u));
    uint _e15 = _group_0_binding_0_cs[index];
    float value_2 = uintBitsToFloat(_e15);
    uint _e20 = _naga_divide_f32_rz(floatBitsToUint(1.0), floatBitsToUint(value_2));
    _group_0_binding_1_cs[base] = floatBitsToUint(uintBitsToFloat(_e20));
    float _e25 = truncated_reciprocal(value_2);
    _group_0_binding_1_cs[uint((base + 1u))] = floatBitsToUint(_e25);
    cursor = 0;
    int _e33 = cursor;
    cursor = (_e33 + 1);
    uint _e40 = _group_0_binding_0_cs[uint((index + uint(_e33)))];
    float _e42 = truncated_reciprocal(uintBitsToFloat(_e40));
    _group_0_binding_1_cs[uint((base + 2u))] = floatBitsToUint(_e42);
    local = false;
    if (false) {
        int _e50 = cursor;
        cursor = (_e50 + 1);
        uint _e57 = _naga_divide_f32_rz(floatBitsToUint(1.0), floatBitsToUint(float(_e50)));
        uint _e60 = _naga_fabsf(floatBitsToUint(uintBitsToFloat(_e57)));
        local = (_e60 != 0u);
    }
    local_1 = true;
    if (true) {
    } else {
        int _e65 = cursor;
        cursor = (_e65 + 1);
        uint _e72 = _naga_divide_f32_rz(floatBitsToUint(1.0), floatBitsToUint(float(_e65)));
        uint _e75 = _naga_fabsf(floatBitsToUint(uintBitsToFloat(_e72)));
        local_1 = (_e75 != 0u);
    }
    int _e78 = cursor;
    _group_0_binding_1_cs[uint((base + 3u))] = uint(_e78);
    uint _e89 = _naga_divide_f32_rz(floatBitsToUint(1.0), floatBitsToUint(-(0.0)));
    _group_0_binding_1_cs[uint((base + 4u))] = floatBitsToUint(uintBitsToFloat(_e89));
    local_2 = 4286578688u;
    uint _e98 = local_2;
    uint _e103 = _naga_divide_f32_rz(floatBitsToUint(1.0), floatBitsToUint(uintBitsToFloat(_e98)));
    _group_0_binding_1_cs[uint((base + 5u))] = floatBitsToUint(uintBitsToFloat(_e103));
    float _e112 = truncated_reciprocal(float(2u));
    _group_0_binding_1_cs[uint((base + 6u))] = floatBitsToUint(_e112);
    int _e119 = _frcp_rz(true);
    _group_0_binding_1_cs[uint((base + 7u))] = uint(_e119);
    if (true) {
        uint _e129 = _naga_divide_f32_rz(floatBitsToUint(1.0), floatBitsToUint(value_2));
        local_3 = uintBitsToFloat(_e129);
    } else {
        int _e132 = cursor;
        cursor = (_e132 + 1);
        uint _e139 = _naga_divide_f32_rz(floatBitsToUint(1.0), floatBitsToUint(float(_e132)));
        local_3 = uintBitsToFloat(_e139);
    }
    float _e143 = local_3;
    _group_0_binding_1_cs[uint((base + 8u))] = floatBitsToUint(_e143);
    uint _e152 = _naga_divide_f32_(floatBitsToUint(1.0), floatBitsToUint(value_2));
    _group_0_binding_1_cs[uint((base + 9u))] = floatBitsToUint(uintBitsToFloat(_e152));
}

