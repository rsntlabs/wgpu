#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct type_7 {
    uint value;
};
layout(std430) readonly buffer type_4_block_0Compute { uvec2 _group_0_binding_0_cs[]; };

layout(std430) buffer type_5_block_1Compute { uint _group_0_binding_1_cs[]; };

layout(std430) buffer type_6_block_2Compute { int _group_0_binding_2_cs[]; };

layout(std140) uniform type_7_block_3Compute { type_7 _group_0_binding_3_cs; };


uvec2 _naga_remquof(uint dividend_bits, uint divisor_bits) {
    uint dividend_significand = 0u;
    int dividend_exponent = 0;
    uint divisor_significand = 0u;
    int divisor_exponent = 0;
    uint remainder = 0u;
    uint remaining_bits = 0u;
    uint quotient_1 = 0u;
    uint _e8 = (dividend_bits & 2147483647u);
    uint _e9 = (divisor_bits & 2147483647u);
    uint _e10 = (dividend_bits & 2147483648u);
    if (((_e8 >= 2139095040u) || ((_e9 > 2139095040u) || (_e9 == 0u)))) {
        return uvec2(2143289344u, 0u);
    }
    if (((_e8 == 0u) || (_e9 == 2139095040u))) {
        return uvec2(dividend_bits, 0u);
    }
    bool _e24 = (((dividend_bits ^ divisor_bits) & 2147483648u) != 0u);
    int _e25 = int(1u);
    if ((_e8 == _e9)) {
        return uvec2(_e10, uint((_e24 ? -(_e25) : _e25)));
    }
    uint _e34 = (_e8 & 8388607u);
    uint _e35 = (_e8 >> 23u);
    dividend_significand = (_e34 | 8388608u);
    dividend_exponent = (int(_e35) - 127);
    if ((_e35 == 0u)) {
        uint _e45 = (uint(31 - findMSB(_e34)) - 8u);
        dividend_significand = (_e34 << _e45);
        dividend_exponent = (-126 - int(_e45));
    }
    uint _e50 = dividend_significand;
    int _e51 = dividend_exponent;
    uint _e56 = (_e9 & 8388607u);
    uint _e57 = (_e9 >> 23u);
    divisor_significand = (_e56 | 8388608u);
    divisor_exponent = (int(_e57) - 127);
    if ((_e57 == 0u)) {
        uint _e67 = (uint(31 - findMSB(_e56)) - 8u);
        divisor_significand = (_e56 << _e67);
        divisor_exponent = (-126 - int(_e67));
    }
    uint _e72 = divisor_significand;
    int _e73 = divisor_exponent;
    remainder = _e50;
    int _e76 = (_e51 - _e73);
    if ((_e76 < -1)) {
        return uvec2(dividend_bits, 0u);
    }
    bool _e81 = (_e76 == -1);
    uint _e83 = (_e81 ? (_e72 << 1u) : _e72);
    remaining_bits = uint((_e81 ? 0 : _e76));
    quotient_1 = 0u;
    while(true) {
        uint _e89 = remaining_bits;
        if ((_e89 == 0u)) {
            break;
        }
        uint _e91 = remainder;
        bool _e92 = (_e91 >= _e83);
        uint _e95 = quotient_1;
        quotient_1 = (((_e95 << 1u) | (_e92 ? 1u : 0u)) & 7u);
        remainder = ((_e92 ? (_e91 - _e83) : _e91) << 1u);
        remaining_bits = (_e89 - 1u);
    }
    uint _e102 = remainder;
    bool _e103 = (_e102 >= _e83);
    uint _e105 = (_e103 ? (_e102 - _e83) : _e102);
    uint _e106 = (_e105 + _e105);
    bool _e110 = ((_e106 > _e83) || ((_e106 == _e83) && _e103));
    uint _e114 = (_e110 ? (_e83 - _e105) : _e105);
    uint _e115 = (_e110 ? (_e10 ^ 2147483648u) : _e10);
    uint _e116 = quotient_1;
    quotient_1 = (((_e116 << 1u) | (_e103 ? 1u : 0u)) & 7u);
    uint _e121 = quotient_1;
    int _e125 = int(((_e121 + (_e110 ? 1u : 0u)) & 7u));
    uint _e128 = uint((_e24 ? -(_e125) : _e125));
    if ((_e114 == 0u)) {
        return uvec2(_e115, _e128);
    }
    uint _e133 = (uint(31 - findMSB(_e114)) - 8u);
    uint _e134 = (_e114 << _e133);
    int _e136 = ((_e81 ? _e51 : _e73) - int(_e133));
    return uvec2((_e115 | ((_e136 >= -126) ? ((uint((_e136 + 127)) << 23u) | (_e134 & 8388607u)) : (_e134 >> (uint((-126 - _e136)) & 31u)))), _e128);
}

uint _naga_remainderf(uint dividend_bits_1, uint divisor_bits_1) {
    uint dividend_significand_1 = 0u;
    int dividend_exponent_1 = 0;
    uint divisor_significand_1 = 0u;
    int divisor_exponent_1 = 0;
    uint remainder_1 = 0u;
    uint remaining_bits_1 = 0u;
    uint _e8 = (dividend_bits_1 & 2147483647u);
    uint _e9 = (divisor_bits_1 & 2147483647u);
    uint _e10 = (dividend_bits_1 & 2147483648u);
    if (((_e8 >= 2139095040u) || ((_e9 > 2139095040u) || (_e9 == 0u)))) {
        return 2143289344u;
    }
    if (((_e8 == 0u) || (_e9 == 2139095040u))) {
        return dividend_bits_1;
    }
    if ((_e8 == _e9)) {
        return _e10;
    }
    uint _e24 = (_e8 & 8388607u);
    uint _e25 = (_e8 >> 23u);
    dividend_significand_1 = (_e24 | 8388608u);
    dividend_exponent_1 = (int(_e25) - 127);
    if ((_e25 == 0u)) {
        uint _e35 = (uint(31 - findMSB(_e24)) - 8u);
        dividend_significand_1 = (_e24 << _e35);
        dividend_exponent_1 = (-126 - int(_e35));
    }
    uint _e40 = dividend_significand_1;
    int _e41 = dividend_exponent_1;
    uint _e46 = (_e9 & 8388607u);
    uint _e47 = (_e9 >> 23u);
    divisor_significand_1 = (_e46 | 8388608u);
    divisor_exponent_1 = (int(_e47) - 127);
    if ((_e47 == 0u)) {
        uint _e57 = (uint(31 - findMSB(_e46)) - 8u);
        divisor_significand_1 = (_e46 << _e57);
        divisor_exponent_1 = (-126 - int(_e57));
    }
    uint _e62 = divisor_significand_1;
    int _e63 = divisor_exponent_1;
    remainder_1 = _e40;
    int _e66 = (_e41 - _e63);
    if ((_e66 < -1)) {
        return dividend_bits_1;
    }
    bool _e70 = (_e66 == -1);
    uint _e72 = (_e70 ? (_e62 << 1u) : _e62);
    remaining_bits_1 = uint((_e70 ? 0 : _e66));
    while(true) {
        uint _e76 = remaining_bits_1;
        if ((_e76 == 0u)) {
            break;
        }
        uint _e78 = remainder_1;
        remainder_1 = (((_e78 >= _e72) ? (_e78 - _e72) : _e78) << 1u);
        remaining_bits_1 = (_e76 - 1u);
    }
    uint _e84 = remainder_1;
    bool _e85 = (_e84 >= _e72);
    uint _e87 = (_e85 ? (_e84 - _e72) : _e84);
    uint _e88 = (_e87 + _e87);
    bool _e92 = ((_e88 > _e72) || ((_e88 == _e72) && _e85));
    uint _e96 = (_e92 ? (_e72 - _e87) : _e87);
    uint _e97 = (_e92 ? (_e10 ^ 2147483648u) : _e10);
    if ((_e96 == 0u)) {
        return _e97;
    }
    uint _e101 = (uint(31 - findMSB(_e96)) - 8u);
    uint _e102 = (_e96 << _e101);
    int _e104 = ((_e70 ? _e41 : _e63) - int(_e101));
    return (_e97 | ((_e104 >= -126) ? ((uint((_e104 + 127)) << 23u) | (_e102 & 8388607u)) : (_e102 >> (uint((-126 - _e104)) & 31u))));
}

void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    uvec3 blockIdx = gl_WorkGroupID;
    uint input_[2] = uint[2](0u, 0u);
    uint output_[2] = uint[2](0u, 0u);
    uint quotients[2] = uint[2](0u, 0u);
    uint cursor = 0u;
    uint counter = 0u;
    float x = 0.0;
    float y = 0.0;
    uint quotient[2] = uint[2](0u, 0u);
    float value = 0.0;
    float value_1 = 0.0;
    uint local[2] = uint[2](0u, 0u);
    uint local_1 = 0u;
    uint local_2[2] = uint[2](0u, 0u);
    uint local_3 = 0u;
    uint local_4[2] = uint[2](0u, 0u);
    uint local_5 = 0u;
    uint local_6[2] = uint[2](0u, 0u);
    uint local_7 = 0u;
    uint local_8[2] = uint[2](0u, 0u);
    uint local_9 = 0u;
    uint local_10[2] = uint[2](0u, 0u);
    uint local_11 = 0u;
    uint local_12[2] = uint[2](0u, 0u);
    uint local_13 = 0u;
    uint local_14[2] = uint[2](0u, 0u);
    uint local_15 = 0u;
    uint local_16[2] = uint[2](0u, 0u);
    uint local_17 = 0u;
    uint local_18[2] = uint[2](0u, 0u);
    uint local_19 = 0u;
    uint local_20[2] = uint[2](0u, 0u);
    uint local_21 = 0u;
    uint local_22[2] = uint[2](0u, 0u);
    uint local_23 = 0u;
    uint local_24[2] = uint[2](0u, 0u);
    uint local_25 = 0u;
    uint local_26[2] = uint[2](0u, 0u);
    uint local_27 = 0u;
    uint local_28[2] = uint[2](0u, 0u);
    uint local_29 = 0u;
    uint local_30[2] = uint[2](0u, 0u);
    uint local_31 = 0u;
    input_ = uint[2](0u, 0u);
    input_[0] = 2u;
    input_[1] = 0u;
    output_ = uint[2](0u, 0u);
    output_[0] = 3u;
    output_[1] = 0u;
    quotients = uint[2](0u, 0u);
    quotients[0] = 4u;
    quotients[1] = 0u;
    uint count_1 = _group_0_binding_3_cs.value;
    uint index = (threadIdx.x + (blockIdx.x * 4u));
    if ((index >= count_1)) {
        return;
    }
    uint base = (4u + (index * 10u));
    uint _e34[2] = input_;
    local = _e34;
    uint _e37 = local[1];
    local[1] = (_e37 + index);
    uint _e41 = local[0];
    local_1 = uint(_e41);
    uint _e45 = local[1];
    uint _e50 = _group_0_binding_0_cs[uint(_e45)].x;
    float x_1 = uintBitsToFloat(_e50);
    uint _e52[2] = input_;
    local_2 = _e52;
    uint _e55 = local_2[1];
    local_2[1] = (_e55 + index);
    uint _e59 = local_2[0];
    local_3 = uint(_e59);
    uint _e63 = local_2[1];
    uint _e67 = _group_0_binding_0_cs[uint(_e63)].y;
    float y_1 = uintBitsToFloat(_e67);
    uvec2 _e71 = _naga_remquof(floatBitsToUint(x_1), floatBitsToUint(y_1));
    int quotient_2 = int(_e71.y);
    uint _e78[2] = output_;
    local_4 = _e78;
    uint _e81 = local_4[1];
    local_4[1] = (_e81 + base);
    uint _e85 = local_4[0];
    local_5 = uint(_e85);
    uint _e89 = local_4[1];
    _group_0_binding_1_cs[uint(_e89)] = floatBitsToUint(uintBitsToFloat(_e71.x));
    uint _e94[2] = output_;
    local_6 = _e94;
    uint _e100 = local_6[1];
    local_6[1] = (_e100 + uint((base + 1u)));
    uint _e104 = local_6[0];
    local_7 = uint(_e104);
    uint _e108 = local_6[1];
    _group_0_binding_1_cs[uint(_e108)] = uint(quotient_2);
    uint _e112[2] = quotients;
    x = 0.0;
    y = 0.0;
    x = x_1;
    y = y_1;
    quotient = _e112;
    uint _e121 = quotient[1];
    quotient[1] = (_e121 + index);
    float _e124 = x;
    float _e125 = y;
    uint _e127[2] = quotient;
    uvec2 _e130 = _naga_remquof(floatBitsToUint(_e124), floatBitsToUint(_e125));
    local_8 = _e127;
    uint _e137 = local_8[0];
    local_9 = uint(_e137);
    uint _e141 = local_8[1];
    _group_0_binding_2_cs[uint(_e141)] = int(_e130.y);
    uint _e146[2] = output_;
    local_10 = _e146;
    uint _e152 = local_10[1];
    local_10[1] = (_e152 + uint((base + 2u)));
    uint _e156 = local_10[0];
    local_11 = uint(_e156);
    uint _e160 = local_10[1];
    _group_0_binding_1_cs[uint(_e160)] = floatBitsToUint(uintBitsToFloat(_e130.x));
    uint _e163[2] = quotients;
    local_12 = _e163;
    uint _e166 = local_12[1];
    local_12[1] = (_e166 + index);
    uint _e170 = local_12[0];
    local_13 = uint(_e170);
    uint _e174 = local_12[1];
    int _e177 = _group_0_binding_2_cs[uint(_e174)];
    uint _e179[2] = output_;
    local_14 = _e179;
    uint _e185 = local_14[1];
    local_14[1] = (_e185 + uint((base + 3u)));
    uint _e189 = local_14[0];
    local_15 = uint(_e189);
    uint _e193 = local_14[1];
    _group_0_binding_1_cs[uint(_e193)] = uint(_e177);
    cursor = index;
    counter = 0u;
    value = 0.0;
    value = x_1;
    uint _e202 = counter;
    counter = (_e202 + uint(1));
    float _e206 = value;
    value_1 = 0.0;
    value_1 = y_1;
    uint _e210 = counter;
    counter = (_e210 + uint(1));
    float _e214 = value_1;
    uint _e215[2] = quotients;
    uint _e216 = cursor;
    cursor = (_e216 + uint(1));
    uvec2 _e222 = _naga_remquof(floatBitsToUint(_e206), floatBitsToUint(_e214));
    local_16 = _e215;
    uint _e229 = local_16[1];
    local_16[1] = (_e229 + _e216);
    uint _e233 = local_16[0];
    local_17 = uint(_e233);
    uint _e237 = local_16[1];
    _group_0_binding_2_cs[uint(_e237)] = int(_e222.y);
    uint _e241[2] = output_;
    local_18 = _e241;
    uint _e247 = local_18[1];
    local_18[1] = (_e247 + uint((base + 4u)));
    uint _e251 = local_18[0];
    local_19 = uint(_e251);
    uint _e255 = local_18[1];
    _group_0_binding_1_cs[uint(_e255)] = floatBitsToUint(uintBitsToFloat(_e222.x));
    uint _e258[2] = quotients;
    local_20 = _e258;
    uint _e261 = local_20[1];
    local_20[1] = (_e261 + index);
    uint _e265 = local_20[0];
    local_21 = uint(_e265);
    uint _e269 = local_20[1];
    int _e272 = _group_0_binding_2_cs[uint(_e269)];
    uint _e274[2] = output_;
    local_22 = _e274;
    uint _e280 = local_22[1];
    local_22[1] = (_e280 + uint((base + 5u)));
    uint _e284 = local_22[0];
    local_23 = uint(_e284);
    uint _e288 = local_22[1];
    _group_0_binding_1_cs[uint(_e288)] = uint(_e272);
    uint _e291 = counter;
    uint _e292[2] = output_;
    local_24 = _e292;
    uint _e298 = local_24[1];
    local_24[1] = (_e298 + uint((base + 6u)));
    uint _e302 = local_24[0];
    local_25 = uint(_e302);
    uint _e306 = local_24[1];
    _group_0_binding_1_cs[uint(_e306)] = _e291;
    uint _e309 = cursor;
    uint _e310[2] = output_;
    local_26 = _e310;
    uint _e316 = local_26[1];
    local_26[1] = (_e316 + uint((base + 7u)));
    uint _e320 = local_26[0];
    local_27 = uint(_e320);
    uint _e324 = local_26[1];
    _group_0_binding_1_cs[uint(_e324)] = _e309;
    uint _e329 = _naga_remainderf(floatBitsToUint(x_1), floatBitsToUint(y_1));
    uint _e332[2] = output_;
    local_28 = _e332;
    uint _e338 = local_28[1];
    local_28[1] = (_e338 + uint((base + 8u)));
    uint _e342 = local_28[0];
    local_29 = uint(_e342);
    uint _e346 = local_28[1];
    _group_0_binding_1_cs[uint(_e346)] = floatBitsToUint(uintBitsToFloat(_e329));
    uint _e352[2] = output_;
    local_30 = _e352;
    uint _e358 = local_30[1];
    local_30[1] = (_e358 + uint((base + 9u)));
    uint _e362 = local_30[0];
    local_31 = uint(_e362);
    uint _e366 = local_30[1];
    _group_0_binding_1_cs[uint(_e366)] = uint((quotient_2 < 0));
}

