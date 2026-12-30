ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);

uint _naga_truncf(uint input_bits)
{
    uint _e4 = (input_bits & 2147483647u);
    return ((_e4 > 2139095040u) ? 2143289344u : ((_e4 >= 1258291200u) ? input_bits : ((_e4 < 1065353216u) ? (input_bits & 2147483648u) : (input_bits & ~(((1u << ((150u - (_e4 >> 23u)) & 31u)) - 1u))))));
}

float truncated(float value)
{
    const uint _e2 = _naga_truncf(asuint(value));
    return asfloat(_e2);
}

int truncf(bool value_1)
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

[numthreads(32, 1, 1)]
void truncations(uint3 threadIdx : SV_GroupThreadID, uint3 blockIdx : SV_GroupID)
{
    int cursor = (int)0;
    bool local = (bool)0;
    bool local_1 = (bool)0;
    float local_2 = (float)0;

    uint index = (threadIdx.x + (blockIdx.x * 32u));
    if ((index >= 4096u)) {
        return;
    }
    uint base = (4u + (index * 12u));
    uint _e15 = asuint(input.Load(index*4));
    float value_2 = asfloat(_e15);
    const uint _e18 = _naga_truncf(asuint(value_2));
    output.Store(base*4, asuint(asuint(asfloat(_e18))));
    const float _e23 = truncated(value_2);
    output.Store(uint((base + 1u))*4, asuint(asuint(_e23)));
    cursor = int(0);
    int _e31 = cursor;
    cursor = asint(asuint(_e31) + asuint(int(1)));
    uint _e38 = asuint(input.Load(uint((index + uint(_e31)))*4));
    const float _e40 = truncated(asfloat(_e38));
    output.Store(uint((base + 2u))*4, asuint(asuint(_e40)));
    local = false;
    if (false) {
        int _e48 = cursor;
        cursor = asint(asuint(_e48) + asuint(int(1)));
        const uint _e53 = _naga_truncf(asuint(float(_e48)));
        const uint _e56 = _naga_fabsf(asuint(asfloat(_e53)));
        local = (_e56 != 0u);
    }
    local_1 = true;
    if (true) {
    } else {
        int _e61 = cursor;
        cursor = asint(asuint(_e61) + asuint(int(1)));
        const uint _e66 = _naga_truncf(asuint(float(_e61)));
        const uint _e69 = _naga_fabsf(asuint(asfloat(_e66)));
        local_1 = (_e69 != 0u);
    }
    int _e72 = cursor;
    output.Store(uint((base + 3u))*4, asuint(uint(_e72)));
    const uint _e81 = _naga_truncf(asuint(-(0.0)));
    output.Store(uint((base + 4u))*4, asuint(asuint(asfloat(_e81))));
    const uint _e91 = _naga_truncf(asuint(-(0.25)));
    output.Store(uint((base + 5u))*4, asuint(asuint(asfloat(_e91))));
    const uint _e101 = _naga_truncf(asuint(-(1.75)));
    output.Store(uint((base + 6u))*4, asuint(asuint(asfloat(_e101))));
    const float _e110 = truncated(float(3u));
    output.Store(uint((base + 7u))*4, asuint(asuint(_e110)));
    const int _e117 = truncf(true);
    output.Store(uint((base + 8u))*4, asuint(uint(_e117)));
    if (true) {
        const uint _e125 = _naga_truncf(asuint(value_2));
        local_2 = asfloat(_e125);
    } else {
        int _e128 = cursor;
        cursor = asint(asuint(_e128) + asuint(int(1)));
        const uint _e133 = _naga_truncf(asuint(float(_e128)));
        local_2 = asfloat(_e133);
    }
    float _e137 = local_2;
    output.Store(uint((base + 9u))*4, asuint(asuint(_e137)));
    const uint _e144 = _naga_truncf(asuint(value_2));
    const uint _e147 = _naga_truncf(asuint(asfloat(_e144)));
    output.Store(uint((base + 10u))*4, asuint(asuint(asfloat(_e147))));
    int _e154 = cursor;
    output.Store(uint((base + 11u))*4, asuint(uint(_e154)));
}
