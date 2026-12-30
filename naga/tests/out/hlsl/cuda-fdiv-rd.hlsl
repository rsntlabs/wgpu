struct type_6 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);
cbuffer count : register(b2) { type_6 count; }

uint kind(float value_6)
{
    return 1u;
}

uint _naga_divide_f32_rd(uint numerator_bits, uint denominator_bits)
{
    uint numerator_significand = (uint)0;
    int numerator_exponent = (int)0;
    uint denominator_significand = (uint)0;
    int denominator_exponent = (int)0;
    uint quotient = (uint)0;
    uint remainder = (uint)0;
    uint iteration = (uint)0;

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
    numerator_exponent = asint(asuint(int(_e31)) - asuint(int(127)));
    if ((_e31 == 0u)) {
        uint _e41 = ((31u - firstbithigh(_e30)) - 8u);
        numerator_significand = (_e30 << _e41);
        numerator_exponent = asint(asuint(int(-126)) - asuint(int(_e41)));
    }
    uint _e46 = numerator_significand;
    int _e47 = numerator_exponent;
    uint _e52 = (_e9 & 8388607u);
    uint _e53 = (_e9 >> 23u);
    denominator_significand = (_e52 | 8388608u);
    denominator_exponent = asint(asuint(int(_e53)) - asuint(int(127)));
    if ((_e53 == 0u)) {
        uint _e63 = ((31u - firstbithigh(_e52)) - 8u);
        denominator_significand = (_e52 << _e63);
        denominator_exponent = asint(asuint(int(-126)) - asuint(int(_e63)));
    }
    uint _e68 = denominator_significand;
    int _e69 = denominator_exponent;
    bool _e70 = (_e46 < _e68);
    int _e75 = asint(asuint(asint(asuint(_e47) - asuint(_e69))) - asuint(int(_e70)));
    bool _e78 = (_e11 != 0u);
    if ((_e75 < int(-150))) {
        return (_e11 | uint(_e78));
    }
    quotient = 1u;
    remainder = ((_e70 ? (_e46 << 1u) : _e46) - _e68);
    iteration = 0u;
    uint2 loop_bound = uint2(4294967295u, 4294967295u);
    bool loop_init = true;
    while(true) {
        if (all(loop_bound == uint2(0u, 0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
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
    if ((_e75 < int(-126))) {
        uint _e106 = (uint(asint(asuint(int(-126)) - asuint(_e75))) & 31u);
        return (_e11 | ((_e99 >> _e106) + uint((_e78 && (((_e99 & ((1u << _e106) - 1u)) | _e100) != 0u)))));
    }
    uint _e120 = (_e99 + ((_e78 && (_e100 != 0u)) ? 1u : 0u));
    uint _e122 = (_e120 >> 24u);
    int _e125 = asint(asuint(_e75) + asuint(int(_e122)));
    if ((_e125 > int(127))) {
        return (_e78 ? _e12 : 2139095039u);
    }
    return (_e11 | ((uint(asint(asuint(_e125) + asuint(int(127)))) << 23u) | ((_e120 >> _e122) & 8388607u)));
}

uint _naga_divide_f32_ru(uint numerator_bits_1, uint denominator_bits_1)
{
    uint numerator_significand_1 = (uint)0;
    int numerator_exponent_1 = (int)0;
    uint denominator_significand_1 = (uint)0;
    int denominator_exponent_1 = (int)0;
    uint quotient_1 = (uint)0;
    uint remainder_1 = (uint)0;
    uint iteration_1 = (uint)0;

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
    numerator_exponent_1 = asint(asuint(int(_e31)) - asuint(int(127)));
    if ((_e31 == 0u)) {
        uint _e41 = ((31u - firstbithigh(_e30)) - 8u);
        numerator_significand_1 = (_e30 << _e41);
        numerator_exponent_1 = asint(asuint(int(-126)) - asuint(int(_e41)));
    }
    uint _e46 = numerator_significand_1;
    int _e47 = numerator_exponent_1;
    uint _e52 = (_e9 & 8388607u);
    uint _e53 = (_e9 >> 23u);
    denominator_significand_1 = (_e52 | 8388608u);
    denominator_exponent_1 = asint(asuint(int(_e53)) - asuint(int(127)));
    if ((_e53 == 0u)) {
        uint _e63 = ((31u - firstbithigh(_e52)) - 8u);
        denominator_significand_1 = (_e52 << _e63);
        denominator_exponent_1 = asint(asuint(int(-126)) - asuint(int(_e63)));
    }
    uint _e68 = denominator_significand_1;
    int _e69 = denominator_exponent_1;
    bool _e70 = (_e46 < _e68);
    int _e75 = asint(asuint(asint(asuint(_e47) - asuint(_e69))) - asuint(int(_e70)));
    bool _e78 = (_e11 == 0u);
    if ((_e75 < int(-150))) {
        return (_e11 | uint(_e78));
    }
    quotient_1 = 1u;
    remainder_1 = ((_e70 ? (_e46 << 1u) : _e46) - _e68);
    iteration_1 = 0u;
    uint2 loop_bound_1 = uint2(4294967295u, 4294967295u);
    bool loop_init_1 = true;
    while(true) {
        if (all(loop_bound_1 == uint2(0u, 0u))) { break; }
        loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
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
    if ((_e75 < int(-126))) {
        uint _e106 = (uint(asint(asuint(int(-126)) - asuint(_e75))) & 31u);
        return (_e11 | ((_e99 >> _e106) + uint((_e78 && (((_e99 & ((1u << _e106) - 1u)) | _e100) != 0u)))));
    }
    uint _e120 = (_e99 + ((_e78 && (_e100 != 0u)) ? 1u : 0u));
    uint _e122 = (_e120 >> 24u);
    int _e125 = asint(asuint(_e75) + asuint(int(_e122)));
    if ((_e125 > int(127))) {
        return (_e78 ? _e12 : 4286578687u);
    }
    return (_e11 | ((uint(asint(asuint(_e125) + asuint(int(127)))) << 23u) | ((_e120 >> _e122) & 8388607u)));
}

float ZeroValuefloat() {
    return (float)0;
}

[numthreads(4, 1, 1)]
void divide_values(uint3 threadIdx : SV_GroupThreadID, uint3 blockIdx : SV_GroupID)
{
    uint counter = (uint)0;
    float value = (float)0;
    float value_1 = (float)0;
    float value_2 = (float)0;
    float value_3 = (float)0;
    float value_4 = (float)0;
    float value_5 = (float)0;

    uint count_1 = count.value;
    uint index = (threadIdx.x + (blockIdx.x * 4u));
    if ((index >= count_1)) {
        return;
    }
    uint base = (4u + (index * 16u));
    uint _e18 = asuint(input.Load(0+index*8));
    float x = asfloat(_e18);
    uint _e22 = asuint(input.Load(4+index*8));
    float y = asfloat(_e22);
    counter = 0u;
    const uint _e28 = _naga_divide_f32_rd(asuint(x), asuint(y));
    output.Store(base*4, asuint(asuint(asfloat(_e28))));
    value = ZeroValuefloat();
    value = x;
    uint _e36 = counter;
    counter = (_e36 + uint(int(1)));
    float _e40 = value;
    value_1 = ZeroValuefloat();
    value_1 = y;
    uint _e44 = counter;
    counter = (_e44 + uint(int(1)));
    float _e48 = value_1;
    const uint _e51 = _naga_divide_f32_rd(asuint(_e40), asuint(_e48));
    output.Store(uint((base + 1u))*4, asuint(asuint(asfloat(_e51))));
    uint _e58 = counter;
    output.Store(uint((base + 2u))*4, asuint(_e58));
    const uint _e66 = _naga_divide_f32_rd(asuint(1.0), asuint(y));
    output.Store(uint((base + 3u))*4, asuint(asuint(asfloat(_e66))));
    value_2 = ZeroValuefloat();
    value_2 = y;
    uint _e76 = counter;
    counter = (_e76 + uint(int(1)));
    float _e80 = value_2;
    const uint _e84 = _naga_divide_f32_rd(asuint(1.0), asuint(_e80));
    output.Store(uint((base + 4u))*4, asuint(asuint(asfloat(_e84))));
    uint _e91 = counter;
    output.Store(uint((base + 5u))*4, asuint(_e91));
    const uint _e98 = _naga_divide_f32_rd(asuint(x), asuint(y));
    const uint _e100 = kind(asfloat(_e98));
    output.Store(uint((base + 6u))*4, asuint(_e100));
    const uint _e108 = _naga_divide_f32_rd(asuint(1.0), asuint(y));
    const uint _e110 = kind(asfloat(_e108));
    output.Store(uint((base + 7u))*4, asuint(_e110));
    const uint _e117 = _naga_divide_f32_ru(asuint(x), asuint(y));
    output.Store(uint((base + 8u))*4, asuint(asuint(asfloat(_e117))));
    value_3 = ZeroValuefloat();
    value_3 = x;
    uint _e127 = counter;
    counter = (_e127 + uint(int(1)));
    float _e131 = value_3;
    value_4 = ZeroValuefloat();
    value_4 = y;
    uint _e135 = counter;
    counter = (_e135 + uint(int(1)));
    float _e139 = value_4;
    const uint _e142 = _naga_divide_f32_ru(asuint(_e131), asuint(_e139));
    output.Store(uint((base + 9u))*4, asuint(asuint(asfloat(_e142))));
    uint _e149 = counter;
    output.Store(uint((base + 10u))*4, asuint(_e149));
    const uint _e157 = _naga_divide_f32_ru(asuint(1.0), asuint(y));
    output.Store(uint((base + 11u))*4, asuint(asuint(asfloat(_e157))));
    value_5 = ZeroValuefloat();
    value_5 = y;
    uint _e167 = counter;
    counter = (_e167 + uint(int(1)));
    float _e171 = value_5;
    const uint _e175 = _naga_divide_f32_ru(asuint(1.0), asuint(_e171));
    output.Store(uint((base + 12u))*4, asuint(asuint(asfloat(_e175))));
    uint _e182 = counter;
    output.Store(uint((base + 13u))*4, asuint(_e182));
    const uint _e189 = _naga_divide_f32_ru(asuint(x), asuint(y));
    const uint _e191 = kind(asfloat(_e189));
    output.Store(uint((base + 14u))*4, asuint(_e191));
    const uint _e199 = _naga_divide_f32_ru(asuint(1.0), asuint(y));
    const uint _e201 = kind(asfloat(_e199));
    output.Store(uint((base + 15u))*4, asuint(_e201));
}
