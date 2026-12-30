ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);

float copied(float value, float sign_)
{
    return asfloat(((asuint(value) & 2147483647u) | (asuint(sign_) & 2147483648u)));
}

int copysignf(bool value_1, bool sign_1)
{
    int local_5 = (int)0;

    if (value_1) {
        local_5 = int(7);
    } else {
        local_5 = int(9);
    }
    int _e6 = local_5;
    return _e6;
}

uint _naga_fabsf(uint input_bits)
{
    uint _e2 = (input_bits & 2147483647u);
    return ((_e2 > 2139095040u) ? 2143289344u : _e2);
}

int naga_neg(int val) {
    return asint(-asuint(val));
}

[numthreads(32, 1, 1)]
void copy_signs(uint3 threadIdx : SV_GroupThreadID, uint3 blockIdx : SV_GroupID)
{
    uint local = (uint)0;
    uint local_1 = (uint)0;
    int cursor = (int)0;
    bool run = (bool)0;
    bool local_2 = (bool)0;
    bool local_3 = (bool)0;
    float local_4 = (float)0;

    uint index = (threadIdx.x + (blockIdx.x * 32u));
    if ((index >= 912u)) {
        return;
    }
    uint base = (4u + (index * 14u));
    uint _e18 = asuint(input.Load(uint((index * 2u))*4));
    float value_2 = asfloat(_e18);
    uint _e26 = asuint(input.Load(uint(((index * 2u) + 1u))*4));
    float sign_2 = asfloat(_e26);
    output.Store(base*4, asuint(asuint(asfloat(((asuint(value_2) & 2147483647u) | (asuint(sign_2) & 2147483648u))))));
    const float _e39 = copied(value_2, sign_2);
    output.Store(uint((base + 1u))*4, asuint(asuint(_e39)));
    output.Store(uint((base + 2u))*4, asuint(asuint(asfloat(((asuint(0.0) & 2147483647u) | (asuint(-(0.0)) & 2147483648u))))));
    output.Store(uint((base + 3u))*4, asuint(asuint(asfloat(((asuint(-(0.0)) & 2147483647u) | (asuint(0.0) & 2147483648u))))));
    local = 4286578689u;
    uint _e79 = local;
    output.Store(uint((base + 4u))*4, asuint(asuint(asfloat(((asuint(asfloat(_e79)) & 2147483647u) | (asuint(0.0) & 2147483648u))))));
    local_1 = 2143363909u;
    uint _e97 = local_1;
    output.Store(uint((base + 5u))*4, asuint(asuint(asfloat(((asuint(asfloat(_e97)) & 2147483647u) | (asuint(-(0.0)) & 2147483648u))))));
    const float _e119 = copied(float(naga_neg(int(3))), float(0u));
    output.Store(uint((base + 6u))*4, asuint(asuint(_e119)));
    const float _e130 = copied(float(5u), float(naga_neg(int(1))));
    output.Store(uint((base + 7u))*4, asuint(asuint(_e130)));
    const int _e138 = copysignf(true, false);
    output.Store(uint((base + 8u))*4, asuint(uint(_e138)));
    cursor = int(0);
    int _e148 = cursor;
    cursor = asint(asuint(_e148) + asuint(int(1)));
    uint _e155 = asuint(input.Load(uint(((index * 2u) + uint(_e148)))*4));
    int _e159 = cursor;
    cursor = asint(asuint(_e159) + asuint(int(1)));
    uint _e166 = asuint(input.Load(uint(((index * 2u) + uint(_e159)))*4));
    const float _e168 = copied(asfloat(_e155), asfloat(_e166));
    output.Store(uint((base + 9u))*4, asuint(asuint(_e168)));
    run = false;
    bool _e176 = run;
    local_2 = _e176;
    if (_e176) {
        int _e178 = cursor;
        cursor = asint(asuint(_e178) + asuint(int(1)));
        const uint _e191 = _naga_fabsf(asuint(asfloat(((asuint(float(_e178)) & 2147483647u) | (asuint(sign_2) & 2147483648u)))));
        local_2 = (_e191 != 0u);
    }
    run = true;
    bool _e195 = run;
    local_3 = _e195;
    if (_e195) {
    } else {
        int _e197 = cursor;
        cursor = asint(asuint(_e197) + asuint(int(1)));
        const uint _e210 = _naga_fabsf(asuint(asfloat(((asuint(float(_e197)) & 2147483647u) | (asuint(sign_2) & 2147483648u)))));
        local_3 = (_e210 != 0u);
    }
    int _e213 = cursor;
    output.Store(uint((base + 10u))*4, asuint(uint(_e213)));
    bool _e219 = run;
    if (_e219) {
        local_4 = asfloat(((asuint(value_2) & 2147483647u) | (asuint(sign_2) & 2147483648u)));
    } else {
        int _e229 = cursor;
        cursor = asint(asuint(_e229) + asuint(int(1)));
        local_4 = asfloat(((asuint(float(_e229)) & 2147483647u) | (asuint(sign_2) & 2147483648u)));
    }
    float _e243 = local_4;
    output.Store(uint((base + 11u))*4, asuint(asuint(_e243)));
    const float _e253 = copied(float(true), -(1.0));
    output.Store(uint((base + 12u))*4, asuint(asuint(_e253)));
    int _e259 = cursor;
    output.Store(uint((base + 13u))*4, asuint(uint(_e259)));
}
