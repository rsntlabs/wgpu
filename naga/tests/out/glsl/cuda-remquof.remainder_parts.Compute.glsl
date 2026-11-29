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
    uint local[2] = uint[2](0u, 0u);
    uint local_1[2] = uint[2](0u, 0u);
    uint local_2[2] = uint[2](0u, 0u);
    uint local_3[2] = uint[2](0u, 0u);
    uint local_4 = 0u;
    uint local_5[2] = uint[2](0u, 0u);
    uint local_6 = 0u;
    uint local_7[2] = uint[2](0u, 0u);
    float local_8 = 0.0;
    uint local_9[2] = uint[2](0u, 0u);
    uint local_10 = 0u;
    uint local_11[2] = uint[2](0u, 0u);
    uint cursor = 0u;
    uint counter = 0u;
    uint local_12[2] = uint[2](0u, 0u);
    uint local_13 = 0u;
    uint local_14[2] = uint[2](0u, 0u);
    uint local_15[2] = uint[2](0u, 0u);
    uint local_16 = 0u;
    uint local_17[2] = uint[2](0u, 0u);
    uint local_18[2] = uint[2](0u, 0u);
    uint local_19 = 0u;
    uint local_20[2] = uint[2](0u, 0u);
    uint local_21 = 0u;
    uint local_22[2] = uint[2](0u, 0u);
    uint local_23 = 0u;
    uint local_24[2] = uint[2](0u, 0u);
    uint local_25 = 0u;
    float x = 0.0;
    float y = 0.0;
    uint quotient[2] = uint[2](0u, 0u);
    uint local_26[2] = uint[2](0u, 0u);
    float value = 0.0;
    float value_1 = 0.0;
    uint local_27[2] = uint[2](0u, 0u);
    uint local_28 = 0u;
    uint local_29 = 0u;
    uint local_30[2] = uint[2](0u, 0u);
    uint local_31 = 0u;
    uint local_32 = 0u;
    uint local_33[2] = uint[2](0u, 0u);
    uint local_34 = 0u;
    uint local_35 = 0u;
    uint local_36[2] = uint[2](0u, 0u);
    uint local_37 = 0u;
    uint local_38 = 0u;
    uint local_39[2] = uint[2](0u, 0u);
    uint local_40 = 0u;
    uint local_41 = 0u;
    uint local_42[2] = uint[2](0u, 0u);
    uint local_43 = 0u;
    uint local_44 = 0u;
    uint local_45[2] = uint[2](0u, 0u);
    uint local_46 = 0u;
    uint local_47 = 0u;
    uint local_48[2] = uint[2](0u, 0u);
    uint local_49 = 0u;
    uint local_50 = 0u;
    uint local_51[2] = uint[2](0u, 0u);
    uint local_52 = 0u;
    uint local_53 = 0u;
    uint local_54[2] = uint[2](0u, 0u);
    uint local_55 = 0u;
    uint local_56 = 0u;
    uint local_57[2] = uint[2](0u, 0u);
    uint local_58 = 0u;
    uint local_59 = 0u;
    uint local_60[2] = uint[2](0u, 0u);
    uint local_61 = 0u;
    uint local_62 = 0u;
    uint local_63[2] = uint[2](0u, 0u);
    uint local_64 = 0u;
    uint local_65 = 0u;
    uint local_66[2] = uint[2](0u, 0u);
    uint local_67 = 0u;
    uint local_68 = 0u;
    uint local_69[2] = uint[2](0u, 0u);
    uint local_70 = 0u;
    uint local_71 = 0u;
    uint local_72[2] = uint[2](0u, 0u);
    uint local_73 = 0u;
    uint local_74 = 0u;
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
    uint _e36[2] = local;
    local_27 = _e36;
    uint _e39 = local_27[1];
    local_27[1] = (_e39 + index);
    uint _e43 = local_27[0];
    local_28 = uint(_e43);
    uint _e47 = local_27[1];
    local_29 = uint(_e47);
    uint _e50 = local_29;
    uint _e54 = _group_0_binding_0_cs[_e50].x;
    float x_1 = uintBitsToFloat(_e54);
    uint _e56[2] = input_;
    local_1 = _e56;
    uint _e58[2] = local_1;
    local_30 = _e58;
    uint _e61 = local_30[1];
    local_30[1] = (_e61 + index);
    uint _e65 = local_30[0];
    local_31 = uint(_e65);
    uint _e69 = local_30[1];
    local_32 = uint(_e69);
    uint _e72 = local_32;
    uint _e75 = _group_0_binding_0_cs[_e72].y;
    float y_1 = uintBitsToFloat(_e75);
    uvec2 _e79 = _naga_remquof(floatBitsToUint(x_1), floatBitsToUint(y_1));
    int quotient_2 = int(_e79.y);
    uint _e86[2] = output_;
    local_2 = _e86;
    uint _e88[2] = local_2;
    local_33 = _e88;
    uint _e91 = local_33[1];
    local_33[1] = (_e91 + base);
    uint _e95 = local_33[0];
    local_34 = uint(_e95);
    uint _e99 = local_33[1];
    local_35 = uint(_e99);
    uint _e102 = local_35;
    _group_0_binding_1_cs[_e102] = floatBitsToUint(uintBitsToFloat(_e79.x));
    uint _e106[2] = output_;
    local_3 = _e106;
    local_4 = uint((base + 1u));
    uint _e112[2] = local_3;
    local_36 = _e112;
    uint _e114 = local_4;
    uint _e116 = local_36[1];
    local_36[1] = (_e116 + _e114);
    uint _e120 = local_36[0];
    local_37 = uint(_e120);
    uint _e124 = local_36[1];
    local_38 = uint(_e124);
    uint _e127 = local_38;
    _group_0_binding_1_cs[_e127] = uint(quotient_2);
    uint _e130[2] = quotients;
    local_7 = _e130;
    x = 0.0;
    y = 0.0;
    x = x_1;
    y = y_1;
    uint _e138[2] = local_7;
    quotient = _e138;
    uint _e141 = quotient[1];
    quotient[1] = (_e141 + index);
    float _e144 = x;
    float _e145 = y;
    uint _e147[2] = quotient;
    local_26 = _e147;
    uvec2 _e151 = _naga_remquof(floatBitsToUint(_e144), floatBitsToUint(_e145));
    uint _e156[2] = local_26;
    local_39 = _e156;
    uint _e159 = local_39[0];
    local_40 = uint(_e159);
    uint _e163 = local_39[1];
    local_41 = uint(_e163);
    uint _e166 = local_41;
    _group_0_binding_2_cs[_e166] = int(_e151.y);
    local_8 = uintBitsToFloat(_e151.x);
    float _e170 = local_8;
    uint _e172[2] = output_;
    local_5 = _e172;
    local_6 = uint((base + 2u));
    uint _e178[2] = local_5;
    local_42 = _e178;
    uint _e180 = local_6;
    uint _e182 = local_42[1];
    local_42[1] = (_e182 + _e180);
    uint _e186 = local_42[0];
    local_43 = uint(_e186);
    uint _e190 = local_42[1];
    local_44 = uint(_e190);
    uint _e193 = local_44;
    _group_0_binding_1_cs[_e193] = floatBitsToUint(_e170);
    uint _e195[2] = quotients;
    local_11 = _e195;
    uint _e197[2] = local_11;
    local_45 = _e197;
    uint _e200 = local_45[1];
    local_45[1] = (_e200 + index);
    uint _e204 = local_45[0];
    local_46 = uint(_e204);
    uint _e208 = local_45[1];
    local_47 = uint(_e208);
    uint _e211 = local_47;
    int _e213 = _group_0_binding_2_cs[_e211];
    uint _e215[2] = output_;
    local_9 = _e215;
    local_10 = uint((base + 3u));
    uint _e221[2] = local_9;
    local_48 = _e221;
    uint _e223 = local_10;
    uint _e225 = local_48[1];
    local_48[1] = (_e225 + _e223);
    uint _e229 = local_48[0];
    local_49 = uint(_e229);
    uint _e233 = local_48[1];
    local_50 = uint(_e233);
    uint _e236 = local_50;
    _group_0_binding_1_cs[_e236] = uint(_e213);
    cursor = index;
    counter = 0u;
    value = 0.0;
    value = x_1;
    uint _e244 = counter;
    counter = (_e244 + uint(1));
    float _e248 = value;
    value_1 = 0.0;
    value_1 = y_1;
    uint _e252 = counter;
    counter = (_e252 + uint(1));
    float _e256 = value_1;
    uint _e257[2] = quotients;
    local_14 = _e257;
    uint _e259 = cursor;
    cursor = (_e259 + uint(1));
    uvec2 _e265 = _naga_remquof(floatBitsToUint(_e248), floatBitsToUint(_e256));
    uint _e270[2] = local_14;
    local_51 = _e270;
    uint _e273 = local_51[1];
    local_51[1] = (_e273 + _e259);
    uint _e277 = local_51[0];
    local_52 = uint(_e277);
    uint _e281 = local_51[1];
    local_53 = uint(_e281);
    uint _e284 = local_53;
    _group_0_binding_2_cs[_e284] = int(_e265.y);
    uint _e287[2] = output_;
    local_12 = _e287;
    local_13 = uint((base + 4u));
    uint _e293[2] = local_12;
    local_54 = _e293;
    uint _e295 = local_13;
    uint _e297 = local_54[1];
    local_54[1] = (_e297 + _e295);
    uint _e301 = local_54[0];
    local_55 = uint(_e301);
    uint _e305 = local_54[1];
    local_56 = uint(_e305);
    uint _e308 = local_56;
    _group_0_binding_1_cs[_e308] = floatBitsToUint(uintBitsToFloat(_e265.x));
    uint _e310[2] = quotients;
    local_17 = _e310;
    uint _e312[2] = local_17;
    local_57 = _e312;
    uint _e315 = local_57[1];
    local_57[1] = (_e315 + index);
    uint _e319 = local_57[0];
    local_58 = uint(_e319);
    uint _e323 = local_57[1];
    local_59 = uint(_e323);
    uint _e326 = local_59;
    int _e328 = _group_0_binding_2_cs[_e326];
    uint _e330[2] = output_;
    local_15 = _e330;
    local_16 = uint((base + 5u));
    uint _e336[2] = local_15;
    local_60 = _e336;
    uint _e338 = local_16;
    uint _e340 = local_60[1];
    local_60[1] = (_e340 + _e338);
    uint _e344 = local_60[0];
    local_61 = uint(_e344);
    uint _e348 = local_60[1];
    local_62 = uint(_e348);
    uint _e351 = local_62;
    _group_0_binding_1_cs[_e351] = uint(_e328);
    uint _e353 = counter;
    uint _e354[2] = output_;
    local_18 = _e354;
    local_19 = uint((base + 6u));
    uint _e360[2] = local_18;
    local_63 = _e360;
    uint _e362 = local_19;
    uint _e364 = local_63[1];
    local_63[1] = (_e364 + _e362);
    uint _e368 = local_63[0];
    local_64 = uint(_e368);
    uint _e372 = local_63[1];
    local_65 = uint(_e372);
    uint _e375 = local_65;
    _group_0_binding_1_cs[_e375] = _e353;
    uint _e377 = cursor;
    uint _e378[2] = output_;
    local_20 = _e378;
    local_21 = uint((base + 7u));
    uint _e384[2] = local_20;
    local_66 = _e384;
    uint _e386 = local_21;
    uint _e388 = local_66[1];
    local_66[1] = (_e388 + _e386);
    uint _e392 = local_66[0];
    local_67 = uint(_e392);
    uint _e396 = local_66[1];
    local_68 = uint(_e396);
    uint _e399 = local_68;
    _group_0_binding_1_cs[_e399] = _e377;
    uint _e403 = _naga_remainderf(floatBitsToUint(x_1), floatBitsToUint(y_1));
    uint _e406[2] = output_;
    local_22 = _e406;
    local_23 = uint((base + 8u));
    uint _e412[2] = local_22;
    local_69 = _e412;
    uint _e414 = local_23;
    uint _e416 = local_69[1];
    local_69[1] = (_e416 + _e414);
    uint _e420 = local_69[0];
    local_70 = uint(_e420);
    uint _e424 = local_69[1];
    local_71 = uint(_e424);
    uint _e427 = local_71;
    _group_0_binding_1_cs[_e427] = floatBitsToUint(uintBitsToFloat(_e403));
    uint _e432[2] = output_;
    local_24 = _e432;
    local_25 = uint((base + 9u));
    uint _e438[2] = local_24;
    local_72 = _e438;
    uint _e440 = local_25;
    uint _e442 = local_72[1];
    local_72[1] = (_e442 + _e440);
    uint _e446 = local_72[0];
    local_73 = uint(_e446);
    uint _e450 = local_72[1];
    local_74 = uint(_e450);
    uint _e453 = local_74;
    _group_0_binding_1_cs[_e453] = uint((quotient_2 < 0));
}

