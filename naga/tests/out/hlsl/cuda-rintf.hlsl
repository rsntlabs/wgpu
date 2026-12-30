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

float rounded_even(float value)
{
    const uint _e2 = _naga_rintf(asuint(value));
    return asfloat(_e2);
}

int rintf(bool value_1)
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
void nearest_even(uint3 threadIdx : SV_GroupThreadID, uint3 blockIdx : SV_GroupID)
{
    int cursor = (int)0;
    bool local = (bool)0;
    bool local_1 = (bool)0;
    float local_2 = (float)0;

    uint index = (threadIdx.x + (blockIdx.x * 32u));
    if ((index >= 4096u)) {
        return;
    }
    uint base = (4u + (index * 14u));
    uint _e15 = asuint(input.Load(index*4));
    float value_2 = asfloat(_e15);
    const uint _e18 = _naga_rintf(asuint(value_2));
    output.Store(base*4, asuint(asuint(asfloat(_e18))));
    const float _e23 = rounded_even(value_2);
    output.Store(uint((base + 1u))*4, asuint(asuint(_e23)));
    cursor = int(0);
    int _e31 = cursor;
    cursor = asint(asuint(_e31) + asuint(int(1)));
    uint _e38 = asuint(input.Load(uint((index + uint(_e31)))*4));
    const float _e40 = rounded_even(asfloat(_e38));
    output.Store(uint((base + 2u))*4, asuint(asuint(_e40)));
    local = false;
    if (false) {
        int _e48 = cursor;
        cursor = asint(asuint(_e48) + asuint(int(1)));
        const uint _e53 = _naga_rintf(asuint(float(_e48)));
        const uint _e56 = _naga_fabsf(asuint(asfloat(_e53)));
        local = (_e56 != 0u);
    }
    local_1 = true;
    if (true) {
    } else {
        int _e61 = cursor;
        cursor = asint(asuint(_e61) + asuint(int(1)));
        const uint _e66 = _naga_rintf(asuint(float(_e61)));
        const uint _e69 = _naga_fabsf(asuint(asfloat(_e66)));
        local_1 = (_e69 != 0u);
    }
    int _e72 = cursor;
    output.Store(uint((base + 3u))*4, asuint(uint(_e72)));
    const uint _e81 = _naga_rintf(asuint(-(0.5)));
    output.Store(uint((base + 4u))*4, asuint(asuint(asfloat(_e81))));
    const uint _e90 = _naga_rintf(asuint(0.5));
    output.Store(uint((base + 5u))*4, asuint(asuint(asfloat(_e90))));
    const uint _e99 = _naga_rintf(asuint(2.5));
    output.Store(uint((base + 6u))*4, asuint(asuint(asfloat(_e99))));
    const uint _e108 = _naga_roundf(asuint(2.5));
    output.Store(uint((base + 7u))*4, asuint(asuint(asfloat(_e108))));
    const uint _e118 = _naga_rintf(asuint(-(2.5)));
    output.Store(uint((base + 8u))*4, asuint(asuint(asfloat(_e118))));
    const uint _e128 = _naga_roundf(asuint(-(2.5)));
    output.Store(uint((base + 9u))*4, asuint(asuint(asfloat(_e128))));
    const float _e137 = rounded_even(float(3u));
    output.Store(uint((base + 10u))*4, asuint(asuint(_e137)));
    const int _e144 = rintf(true);
    output.Store(uint((base + 11u))*4, asuint(uint(_e144)));
    if (true) {
        const uint _e152 = _naga_rintf(asuint(value_2));
        const uint _e155 = _naga_rintf(asuint(asfloat(_e152)));
        local_2 = asfloat(_e155);
    } else {
        int _e158 = cursor;
        cursor = asint(asuint(_e158) + asuint(int(1)));
        const uint _e163 = _naga_rintf(asuint(float(_e158)));
        local_2 = asfloat(_e163);
    }
    float _e167 = local_2;
    output.Store(uint((base + 12u))*4, asuint(asuint(_e167)));
    int _e173 = cursor;
    output.Store(uint((base + 13u))*4, asuint(uint(_e173)));
}
