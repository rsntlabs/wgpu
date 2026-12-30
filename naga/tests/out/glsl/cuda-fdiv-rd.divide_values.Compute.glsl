#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct type_6 {
    uint value;
};
layout(std430) readonly buffer type_4_block_0Compute { uvec2 _group_0_binding_0_cs[]; };

layout(std430) buffer type_5_block_1Compute { uint _group_0_binding_1_cs[]; };

layout(std140) uniform type_6_block_2Compute { type_6 _group_0_binding_2_cs; };


uint kind(float value_6) {
    return 1u;
}

uint _naga_divide_f32_rd(uint numerator_bits, uint denominator_bits) {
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
    bool _e78 = (_e11 != 0u);
    if ((_e75 < -150)) {
        return (_e11 | uint(_e78));
    }
    quotient = 1u;
    remainder = ((_e70 ? (_e46 << 1u) : _e46) - _e68);
    iteration = 0u;
    bool loop_init = true;
    while(true) {
        if (!loop_init) {
            uint _e97 = iteration;
            iteration = (_e97 + 1u);
        }
        loop_init = false;
        uint _e86 = iteration;
        if ((_e86 >= 23u)) {
            break;
        }
        uint _e88 = remainder;
        uint _e89 = quotient;
        uint _e90 = (_e88 << 1u);
        bool _e91 = (_e90 >= _e68);
        remainder = (_e91 ? (_e90 - _e68) : _e90);
        quotient = ((_e89 << 1u) | (_e91 ? 1u : 0u));
    }
    uint _e99 = quotient;
    uint _e100 = remainder;
    if ((_e75 < -126)) {
        uint _e106 = (uint((-126 - _e75)) & 31u);
        return (_e11 | ((_e99 >> _e106) + uint((_e78 && (((_e99 & ((1u << _e106) - 1u)) | _e100) != 0u)))));
    }
    uint _e120 = (_e99 + ((_e78 && (_e100 != 0u)) ? 1u : 0u));
    uint _e122 = (_e120 >> 24u);
    int _e125 = (_e75 + int(_e122));
    if ((_e125 > 127)) {
        return (_e78 ? _e12 : 2139095039u);
    }
    return (_e11 | ((uint((_e125 + 127)) << 23u) | ((_e120 >> _e122) & 8388607u)));
}

uint _naga_divide_f32_ru(uint numerator_bits_1, uint denominator_bits_1) {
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
    bool _e78 = (_e11 == 0u);
    if ((_e75 < -150)) {
        return (_e11 | uint(_e78));
    }
    quotient_1 = 1u;
    remainder_1 = ((_e70 ? (_e46 << 1u) : _e46) - _e68);
    iteration_1 = 0u;
    bool loop_init_1 = true;
    while(true) {
        if (!loop_init_1) {
            uint _e97 = iteration_1;
            iteration_1 = (_e97 + 1u);
        }
        loop_init_1 = false;
        uint _e86 = iteration_1;
        if ((_e86 >= 23u)) {
            break;
        }
        uint _e88 = remainder_1;
        uint _e89 = quotient_1;
        uint _e90 = (_e88 << 1u);
        bool _e91 = (_e90 >= _e68);
        remainder_1 = (_e91 ? (_e90 - _e68) : _e90);
        quotient_1 = ((_e89 << 1u) | (_e91 ? 1u : 0u));
    }
    uint _e99 = quotient_1;
    uint _e100 = remainder_1;
    if ((_e75 < -126)) {
        uint _e106 = (uint((-126 - _e75)) & 31u);
        return (_e11 | ((_e99 >> _e106) + uint((_e78 && (((_e99 & ((1u << _e106) - 1u)) | _e100) != 0u)))));
    }
    uint _e120 = (_e99 + ((_e78 && (_e100 != 0u)) ? 1u : 0u));
    uint _e122 = (_e120 >> 24u);
    int _e125 = (_e75 + int(_e122));
    if ((_e125 > 127)) {
        return (_e78 ? _e12 : 4286578687u);
    }
    return (_e11 | ((uint((_e125 + 127)) << 23u) | ((_e120 >> _e122) & 8388607u)));
}

void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    uvec3 blockIdx = gl_WorkGroupID;
    uint counter = 0u;
    float value = 0.0;
    float value_1 = 0.0;
    float value_2 = 0.0;
    float value_3 = 0.0;
    float value_4 = 0.0;
    float value_5 = 0.0;
    uint count_1 = _group_0_binding_2_cs.value;
    uint index = (threadIdx.x + (blockIdx.x * 4u));
    if ((index >= count_1)) {
        return;
    }
    uint base = (4u + (index * 16u));
    uint _e18 = _group_0_binding_0_cs[index].x;
    float x = uintBitsToFloat(_e18);
    uint _e22 = _group_0_binding_0_cs[index].y;
    float y = uintBitsToFloat(_e22);
    counter = 0u;
    uint _e28 = _naga_divide_f32_rd(floatBitsToUint(x), floatBitsToUint(y));
    _group_0_binding_1_cs[base] = floatBitsToUint(uintBitsToFloat(_e28));
    value = 0.0;
    value = x;
    uint _e36 = counter;
    counter = (_e36 + uint(1));
    float _e40 = value;
    value_1 = 0.0;
    value_1 = y;
    uint _e44 = counter;
    counter = (_e44 + uint(1));
    float _e48 = value_1;
    uint _e51 = _naga_divide_f32_rd(floatBitsToUint(_e40), floatBitsToUint(_e48));
    _group_0_binding_1_cs[uint((base + 1u))] = floatBitsToUint(uintBitsToFloat(_e51));
    uint _e58 = counter;
    _group_0_binding_1_cs[uint((base + 2u))] = _e58;
    uint _e66 = _naga_divide_f32_rd(floatBitsToUint(1.0), floatBitsToUint(y));
    _group_0_binding_1_cs[uint((base + 3u))] = floatBitsToUint(uintBitsToFloat(_e66));
    value_2 = 0.0;
    value_2 = y;
    uint _e76 = counter;
    counter = (_e76 + uint(1));
    float _e80 = value_2;
    uint _e84 = _naga_divide_f32_rd(floatBitsToUint(1.0), floatBitsToUint(_e80));
    _group_0_binding_1_cs[uint((base + 4u))] = floatBitsToUint(uintBitsToFloat(_e84));
    uint _e91 = counter;
    _group_0_binding_1_cs[uint((base + 5u))] = _e91;
    uint _e98 = _naga_divide_f32_rd(floatBitsToUint(x), floatBitsToUint(y));
    uint _e100 = kind(uintBitsToFloat(_e98));
    _group_0_binding_1_cs[uint((base + 6u))] = _e100;
    uint _e108 = _naga_divide_f32_rd(floatBitsToUint(1.0), floatBitsToUint(y));
    uint _e110 = kind(uintBitsToFloat(_e108));
    _group_0_binding_1_cs[uint((base + 7u))] = _e110;
    uint _e117 = _naga_divide_f32_ru(floatBitsToUint(x), floatBitsToUint(y));
    _group_0_binding_1_cs[uint((base + 8u))] = floatBitsToUint(uintBitsToFloat(_e117));
    value_3 = 0.0;
    value_3 = x;
    uint _e127 = counter;
    counter = (_e127 + uint(1));
    float _e131 = value_3;
    value_4 = 0.0;
    value_4 = y;
    uint _e135 = counter;
    counter = (_e135 + uint(1));
    float _e139 = value_4;
    uint _e142 = _naga_divide_f32_ru(floatBitsToUint(_e131), floatBitsToUint(_e139));
    _group_0_binding_1_cs[uint((base + 9u))] = floatBitsToUint(uintBitsToFloat(_e142));
    uint _e149 = counter;
    _group_0_binding_1_cs[uint((base + 10u))] = _e149;
    uint _e157 = _naga_divide_f32_ru(floatBitsToUint(1.0), floatBitsToUint(y));
    _group_0_binding_1_cs[uint((base + 11u))] = floatBitsToUint(uintBitsToFloat(_e157));
    value_5 = 0.0;
    value_5 = y;
    uint _e167 = counter;
    counter = (_e167 + uint(1));
    float _e171 = value_5;
    uint _e175 = _naga_divide_f32_ru(floatBitsToUint(1.0), floatBitsToUint(_e171));
    _group_0_binding_1_cs[uint((base + 12u))] = floatBitsToUint(uintBitsToFloat(_e175));
    uint _e182 = counter;
    _group_0_binding_1_cs[uint((base + 13u))] = _e182;
    uint _e189 = _naga_divide_f32_ru(floatBitsToUint(x), floatBitsToUint(y));
    uint _e191 = kind(uintBitsToFloat(_e189));
    _group_0_binding_1_cs[uint((base + 14u))] = _e191;
    uint _e199 = _naga_divide_f32_ru(floatBitsToUint(1.0), floatBitsToUint(y));
    uint _e201 = kind(uintBitsToFloat(_e199));
    _group_0_binding_1_cs[uint((base + 15u))] = _e201;
}

