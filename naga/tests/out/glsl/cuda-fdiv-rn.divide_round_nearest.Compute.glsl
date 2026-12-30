#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 32, local_size_y = 1, local_size_z = 1) in;

layout(std430) readonly buffer type_4_block_0Compute { uint _group_0_binding_0_cs[]; };

layout(std430) buffer type_4_block_1Compute { uint _group_0_binding_1_cs[]; };


uint _naga_divide_f32_(uint numerator_bits, uint denominator_bits) {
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
    uint _e97 = remainder;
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

float quotient_value(float first, float second) {
    uint _e4 = _naga_divide_f32_(floatBitsToUint(first), floatBitsToUint(second));
    return uintBitsToFloat(_e4);
}

int _fdiv_rn(bool first_1, bool second_1) {
    int local_8 = 0;
    if (first_1) {
        local_8 = 7;
    } else {
        local_8 = 9;
    }
    int _e6 = local_8;
    return _e6;
}

uint _naga_fabsf(uint input_bits) {
    uint _e2 = (input_bits & 2147483647u);
    return ((_e2 > 2139095040u) ? 2143289344u : _e2);
}

void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    uvec3 blockIdx = gl_WorkGroupID;
    int cursor = 0;
    bool local = false;
    bool local_1 = false;
    int fast_cursor = 0;
    uint local_2 = 0u;
    uint local_3 = 0u;
    uint local_4 = 0u;
    uint local_5 = 0u;
    uint local_6 = 0u;
    uint local_7 = 0u;
    uint index = (threadIdx.x + (blockIdx.x * 32u));
    if ((index >= 4096u)) {
        return;
    }
    uint base = (4u + (index * 16u));
    uint _e18 = _group_0_binding_0_cs[uint((index * 2u))];
    float first_2 = uintBitsToFloat(_e18);
    uint _e26 = _group_0_binding_0_cs[uint(((index * 2u) + 1u))];
    float second_2 = uintBitsToFloat(_e26);
    uint _e30 = _naga_divide_f32_(floatBitsToUint(first_2), floatBitsToUint(second_2));
    _group_0_binding_1_cs[base] = floatBitsToUint(uintBitsToFloat(_e30));
    float _e35 = quotient_value(first_2, second_2);
    _group_0_binding_1_cs[uint((base + 1u))] = floatBitsToUint(_e35);
    cursor = 0;
    int _e45 = cursor;
    cursor = (_e45 + 1);
    uint _e52 = _group_0_binding_0_cs[uint(((index * 2u) + uint(_e45)))];
    int _e56 = cursor;
    cursor = (_e56 + 1);
    uint _e63 = _group_0_binding_0_cs[uint(((index * 2u) + uint(_e56)))];
    float _e65 = quotient_value(uintBitsToFloat(_e52), uintBitsToFloat(_e63));
    _group_0_binding_1_cs[uint((base + 2u))] = floatBitsToUint(_e65);
    local = false;
    if (false) {
        int _e73 = cursor;
        cursor = (_e73 + 1);
        uint _e79 = _naga_divide_f32_(floatBitsToUint(float(_e73)), floatBitsToUint(first_2));
        uint _e82 = _naga_fabsf(floatBitsToUint(uintBitsToFloat(_e79)));
        local = (_e82 != 0u);
    }
    local_1 = true;
    if (true) {
    } else {
        int _e87 = cursor;
        cursor = (_e87 + 1);
        uint _e93 = _naga_divide_f32_(floatBitsToUint(first_2), floatBitsToUint(float(_e87)));
        uint _e96 = _naga_fabsf(floatBitsToUint(uintBitsToFloat(_e93)));
        local_1 = (_e96 != 0u);
    }
    int _e99 = cursor;
    _group_0_binding_1_cs[uint((base + 3u))] = uint(_e99);
    uint _e111 = _naga_divide_f32_(floatBitsToUint(-(0.0)), floatBitsToUint(-(0.0)));
    _group_0_binding_1_cs[uint((base + 4u))] = floatBitsToUint(uintBitsToFloat(_e111));
    uint _e123 = _naga_divide_f32_(floatBitsToUint(-(0.0)), floatBitsToUint(0.0));
    _group_0_binding_1_cs[uint((base + 5u))] = floatBitsToUint(uintBitsToFloat(_e123));
    float _e134 = quotient_value(float(2), float(3u));
    _group_0_binding_1_cs[uint((base + 6u))] = floatBitsToUint(_e134);
    int _e142 = _fdiv_rn(true, false);
    _group_0_binding_1_cs[uint((base + 7u))] = uint(_e142);
    uint _e150 = _naga_divide_f32_(floatBitsToUint(second_2), floatBitsToUint(first_2));
    _group_0_binding_1_cs[uint((base + 8u))] = floatBitsToUint(uintBitsToFloat(_e150));
    float _e159 = quotient_value(1.0, 3.0);
    _group_0_binding_1_cs[uint((base + 9u))] = floatBitsToUint(_e159);
    uint _e166 = floatBitsToUint(second_2);
    uint _e168 = (_e166 & 2147483647u);
    uint _e178 = _naga_divide_f32_(floatBitsToUint(first_2), (((_e168 > 2122317824u) && (_e168 < 2139095040u)) ? ((_e166 & 2147483648u) | 2139095040u) : _e166));
    _group_0_binding_1_cs[uint((base + 10u))] = floatBitsToUint(uintBitsToFloat(_e178));
    fast_cursor = 0;
    int _e189 = fast_cursor;
    fast_cursor = (_e189 + 1);
    uint _e196 = _group_0_binding_0_cs[uint(((index * 2u) + uint(_e189)))];
    int _e200 = fast_cursor;
    fast_cursor = (_e200 + 1);
    uint _e207 = _group_0_binding_0_cs[uint(((index * 2u) + uint(_e200)))];
    uint _e210 = floatBitsToUint(uintBitsToFloat(_e207));
    uint _e212 = (_e210 & 2147483647u);
    uint _e222 = _naga_divide_f32_(floatBitsToUint(uintBitsToFloat(_e196)), (((_e212 > 2122317824u) && (_e212 < 2139095040u)) ? ((_e210 & 2147483648u) | 2139095040u) : _e210));
    _group_0_binding_1_cs[uint((base + 11u))] = floatBitsToUint(uintBitsToFloat(_e222));
    int _e229 = fast_cursor;
    _group_0_binding_1_cs[uint((base + 12u))] = uint(_e229);
    local_2 = 2122317824u;
    uint _e237 = local_2;
    local_3 = 2122317823u;
    uint _e241 = local_3;
    uint _e244 = floatBitsToUint(uintBitsToFloat(_e241));
    uint _e246 = (_e244 & 2147483647u);
    uint _e256 = _naga_divide_f32_(floatBitsToUint(uintBitsToFloat(_e237)), (((_e246 > 2122317824u) && (_e246 < 2139095040u)) ? ((_e244 & 2147483648u) | 2139095040u) : _e244));
    _group_0_binding_1_cs[uint((base + 13u))] = floatBitsToUint(uintBitsToFloat(_e256));
    local_4 = 2122317824u;
    uint _e265 = local_4;
    local_5 = 2122317824u;
    uint _e269 = local_5;
    uint _e272 = floatBitsToUint(uintBitsToFloat(_e269));
    uint _e274 = (_e272 & 2147483647u);
    uint _e284 = _naga_divide_f32_(floatBitsToUint(uintBitsToFloat(_e265)), (((_e274 > 2122317824u) && (_e274 < 2139095040u)) ? ((_e272 & 2147483648u) | 2139095040u) : _e272));
    _group_0_binding_1_cs[uint((base + 14u))] = floatBitsToUint(uintBitsToFloat(_e284));
    local_6 = 2122317824u;
    uint _e293 = local_6;
    local_7 = 2122317825u;
    uint _e297 = local_7;
    uint _e300 = floatBitsToUint(uintBitsToFloat(_e297));
    uint _e302 = (_e300 & 2147483647u);
    uint _e312 = _naga_divide_f32_(floatBitsToUint(uintBitsToFloat(_e293)), (((_e302 > 2122317824u) && (_e302 < 2139095040u)) ? ((_e300 & 2147483648u) | 2139095040u) : _e300));
    _group_0_binding_1_cs[uint((base + 15u))] = floatBitsToUint(uintBitsToFloat(_e312));
}

