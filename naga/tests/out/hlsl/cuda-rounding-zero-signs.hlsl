ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);

uint _naga_floorf(uint input_bits)
{
    uint _e5 = (input_bits & 2147483647u);
    uint _e6 = (input_bits & 2147483648u);
    uint _e14 = (1u << ((150u - (_e5 >> 23u)) & 31u));
    uint _e15 = (_e14 - 1u);
    uint _e19 = (input_bits & ~(_e15));
    return ((_e5 > 2139095040u) ? 2143289344u : ((_e5 >= 1258291200u) ? input_bits : ((_e5 < 1065353216u) ? ((_e5 == 0u) ? input_bits : (_e6 | ((_e6 >> 31u) * 1065353216u))) : (((_e6 != 0u) && ((input_bits & _e15) != 0u)) ? (_e19 + _e14) : _e19))));
}

float floor_value(float value)
{
    const uint _e2 = _naga_floorf(asuint(value));
    return asfloat(_e2);
}

uint _naga_ceilf(uint input_bits_1)
{
    uint _e5 = (input_bits_1 & 2147483647u);
    uint _e6 = (input_bits_1 & 2147483648u);
    uint _e13 = (1u << ((150u - (_e5 >> 23u)) & 31u));
    uint _e14 = (_e13 - 1u);
    uint _e18 = (input_bits_1 & ~(_e14));
    return ((_e5 > 2139095040u) ? 2143289344u : ((_e5 >= 1258291200u) ? input_bits_1 : ((_e5 < 1065353216u) ? ((_e5 == 0u) ? input_bits_1 : (_e6 | ((1u - (_e6 >> 31u)) * 1065353216u))) : (((_e6 == 0u) && ((input_bits_1 & _e14) != 0u)) ? (_e18 + _e13) : _e18))));
}

float ceil_value(float value_1)
{
    const uint _e2 = _naga_ceilf(asuint(value_1));
    return asfloat(_e2);
}

[numthreads(12, 1, 1)]
void rounding_zero_signs(uint3 threadIdx : SV_GroupThreadID)
{
    int cursor = (int)0;

    uint index = threadIdx.x;
    uint bits = asuint(input.Load(index*4));
    uint base = (4u + (index * 14u));
    const uint _e11 = _naga_floorf(asuint(asfloat(bits)));
    output.Store(base*4, asuint(asuint(asfloat(_e11))));
    const uint _e18 = _naga_ceilf(asuint(asfloat(bits)));
    output.Store(uint((base + 1u))*4, asuint(asuint(asfloat(_e18))));
    const float _e26 = floor_value(asfloat(bits));
    output.Store(uint((base + 2u))*4, asuint(asuint(_e26)));
    const float _e33 = ceil_value(asfloat(bits));
    output.Store(uint((base + 3u))*4, asuint(asuint(_e33)));
    const uint _e41 = _naga_floorf(asuint(0.0));
    output.Store(uint((base + 4u))*4, asuint(asuint(asfloat(_e41))));
    const uint _e51 = _naga_floorf(asuint(-(0.0)));
    output.Store(uint((base + 5u))*4, asuint(asuint(asfloat(_e51))));
    const uint _e60 = _naga_ceilf(asuint(0.0));
    output.Store(uint((base + 6u))*4, asuint(asuint(asfloat(_e60))));
    const uint _e70 = _naga_ceilf(asuint(-(0.0)));
    output.Store(uint((base + 7u))*4, asuint(asuint(asfloat(_e70))));
    const uint _e79 = _naga_floorf(asuint(0.25));
    output.Store(uint((base + 8u))*4, asuint(asuint(asfloat(_e79))));
    const uint _e89 = _naga_ceilf(asuint(-(0.25)));
    output.Store(uint((base + 9u))*4, asuint(asuint(asfloat(_e89))));
    cursor = int(0);
    int _e98 = cursor;
    cursor = asint(asuint(_e98) + asuint(int(1)));
    uint _e105 = asuint(input.Load(uint((index + uint(_e98)))*4));
    const float _e107 = floor_value(asfloat(_e105));
    output.Store(uint((base + 10u))*4, asuint(asuint(_e107)));
    int _e113 = cursor;
    cursor = asint(asuint(_e113) + asuint(int(1)));
    const float _e117 = ceil_value(float(_e113));
    output.Store(uint((base + 11u))*4, asuint(asuint(_e117)));
    int _e123 = cursor;
    output.Store(uint((base + 12u))*4, asuint(uint(asint(asuint(_e123) - asuint(int(1))))));
    int _e131 = cursor;
    output.Store(uint((base + 13u))*4, asuint(uint(_e131)));
}
