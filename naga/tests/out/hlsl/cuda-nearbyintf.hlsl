ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);

uint _naga_rintf(uint input_bits)
{
    uint _e5 = (input_bits & 2147483647u);
    uint _e13 = (1u << ((150u - (_e5 >> 23u)) & 31u));
    uint _e14 = (_e13 - 1u);
    uint _e15 = (input_bits & _e14);
    uint _e18 = (input_bits & ~(_e14));
    uint _e20 = (_e13 >> 1u);
    return ((_e5 > 2139095040u) ? 2143289344u : ((_e5 >= 1258291200u) ? input_bits : ((_e5 < 1065353216u) ? ((_e5 == 0u) ? input_bits : ((input_bits & 2147483648u) | (((_e5 > 1056964608u) ? 1u : 0u) * 1065353216u))) : ((((_e15 > _e20) || ((_e15 == _e20) && ((_e18 & _e13) != 0u))) && (_e15 != 0u)) ? (_e18 + _e13) : _e18))));
}

float nearby_value(float value)
{
    const uint _e2 = _naga_rintf(asuint(value));
    return asfloat(_e2);
}

int nearbyintf(bool value_1)
{
    int local_3 = (int)0;

    if (value_1) {
        local_3 = int(7);
    } else {
        local_3 = int(9);
    }
    int _e6 = local_3;
    return _e6;
}

uint _naga_fabsf(uint input_bits_1)
{
    uint _e2 = (input_bits_1 & 2147483647u);
    return ((_e2 > 2139095040u) ? 2143289344u : _e2);
}

uint _naga_roundf(uint input_bits_2)
{
    uint _e5 = (input_bits_2 & 2147483647u);
    uint _e6 = (input_bits_2 & 2147483648u);
    uint _e13 = (1u << ((150u - (_e5 >> 23u)) & 31u));
    uint _e14 = (_e13 - 1u);
    uint _e15 = (input_bits_2 & _e14);
    uint _e18 = (input_bits_2 & ~(_e14));
    return ((_e5 > 2139095040u) ? 2143289344u : ((_e5 >= 1258291200u) ? input_bits_2 : ((_e5 < 1065353216u) ? ((_e5 == 0u) ? input_bits_2 : ((_e5 >= 1056964608u) ? (_e6 | 1065353216u) : _e6)) : (((_e15 >= (_e13 >> 1u)) && (_e15 != 0u)) ? (_e18 + _e13) : _e18))));
}

[numthreads(32, 1, 1)]
void nearby_integers(uint3 threadIdx : SV_GroupThreadID, uint3 blockIdx : SV_GroupID)
{
    int cursor = (int)0;
    bool local = (bool)0;
    bool local_1 = (bool)0;
    float local_2 = (float)0;

    uint index = (threadIdx.x + (blockIdx.x * 32u));
    if ((index >= 32u)) {
        return;
    }
    uint base = (4u + (index * 12u));
    uint _e15 = asuint(input.Load(index*4));
    float value_2 = asfloat(_e15);
    const uint _e18 = _naga_rintf(asuint(value_2));
    output.Store(base*4, asuint(asuint(asfloat(_e18))));
    const uint _e24 = _naga_rintf(asuint(value_2));
    output.Store(uint((base + 1u))*4, asuint(asuint(asfloat(_e24))));
    const float _e31 = nearby_value(value_2);
    output.Store(uint((base + 2u))*4, asuint(asuint(_e31)));
    cursor = int(0);
    int _e39 = cursor;
    cursor = asint(asuint(_e39) + asuint(int(1)));
    uint _e46 = asuint(input.Load(uint((index + uint(_e39)))*4));
    const float _e48 = nearby_value(asfloat(_e46));
    output.Store(uint((base + 3u))*4, asuint(asuint(_e48)));
    local = false;
    if (false) {
        int _e56 = cursor;
        cursor = asint(asuint(_e56) + asuint(int(1)));
        const uint _e61 = _naga_rintf(asuint(float(_e56)));
        const uint _e64 = _naga_fabsf(asuint(asfloat(_e61)));
        local = (_e64 != 0u);
    }
    local_1 = true;
    if (true) {
    } else {
        int _e69 = cursor;
        cursor = asint(asuint(_e69) + asuint(int(1)));
        const uint _e74 = _naga_rintf(asuint(float(_e69)));
        const uint _e77 = _naga_fabsf(asuint(asfloat(_e74)));
        local_1 = (_e77 != 0u);
    }
    int _e80 = cursor;
    output.Store(uint((base + 4u))*4, asuint(uint(_e80)));
    const uint _e89 = _naga_rintf(asuint(-(0.5)));
    output.Store(uint((base + 5u))*4, asuint(asuint(asfloat(_e89))));
    const uint _e98 = _naga_rintf(asuint(2.5));
    output.Store(uint((base + 6u))*4, asuint(asuint(asfloat(_e98))));
    const uint _e107 = _naga_roundf(asuint(2.5));
    output.Store(uint((base + 7u))*4, asuint(asuint(asfloat(_e107))));
    const float _e116 = nearby_value(float(3u));
    output.Store(uint((base + 8u))*4, asuint(asuint(_e116)));
    const int _e123 = nearbyintf(true);
    output.Store(uint((base + 9u))*4, asuint(uint(_e123)));
    if (true) {
        const uint _e131 = _naga_rintf(asuint(value_2));
        const uint _e134 = _naga_rintf(asuint(asfloat(_e131)));
        local_2 = asfloat(_e134);
    } else {
        int _e137 = cursor;
        cursor = asint(asuint(_e137) + asuint(int(1)));
        const uint _e142 = _naga_rintf(asuint(float(_e137)));
        local_2 = asfloat(_e142);
    }
    float _e146 = local_2;
    output.Store(uint((base + 10u))*4, asuint(asuint(_e146)));
    int _e152 = cursor;
    output.Store(uint((base + 11u))*4, asuint(uint(_e152)));
}
