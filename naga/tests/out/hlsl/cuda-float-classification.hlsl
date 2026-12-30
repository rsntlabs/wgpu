ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);

int finite_value(float value)
{
    return int(((asuint(value) & 2147483647u) < 2139095040u));
}

int infinite_value(float value_1)
{
    return int(((asuint(value_1) & 2147483647u) == 2139095040u));
}

int nan_value(float value_2)
{
    return int(((asuint(value_2) & 2147483647u) > 2139095040u));
}

int sign_value(float value_3)
{
    return int(((asuint(value_3) & 2147483648u) != 0u));
}

uint result_kind(int value_4)
{
    return (10u + uint(value_4));
}

int signbit(bool value_5)
{
    int local_5 = (int)0;

    if (value_5) {
        local_5 = int(7);
    } else {
        local_5 = int(9);
    }
    int _e6 = local_5;
    return _e6;
}

int naga_neg(int val) {
    return asint(-asuint(val));
}

[numthreads(32, 1, 1)]
void float_classification(uint3 threadIdx : SV_GroupThreadID, uint3 blockIdx : SV_GroupID)
{
    int cursor = (int)0;
    bool local = (bool)0;
    uint local_1 = (uint)0;
    uint local_2 = (uint)0;
    uint local_3 = (uint)0;
    uint local_4 = (uint)0;
    int alias_cursor = (int)0;

    uint index = (threadIdx.x + (blockIdx.x * 32u));
    if ((index >= 544u)) {
        return;
    }
    uint bits = asuint(input.Load(index*4));
    uint base = (4u + (index * 33u));
    float value_6 = asfloat(bits);
    output.Store(base*4, asuint(uint(int(((asuint(value_6) & 2147483647u) < 2139095040u)))));
    output.Store(uint((base + 1u))*4, asuint(uint(int(((asuint(value_6) & 2147483647u) == 2139095040u)))));
    output.Store(uint((base + 2u))*4, asuint(uint(int(((asuint(value_6) & 2147483647u) > 2139095040u)))));
    output.Store(uint((base + 3u))*4, asuint(uint(int(((asuint(value_6) & 2147483648u) != 0u)))));
    const int _e59 = finite_value(value_6);
    output.Store(uint((base + 4u))*4, asuint(uint(_e59)));
    const int _e65 = infinite_value(value_6);
    output.Store(uint((base + 5u))*4, asuint(uint(_e65)));
    const int _e71 = nan_value(value_6);
    output.Store(uint((base + 6u))*4, asuint(uint(_e71)));
    const int _e77 = sign_value(value_6);
    output.Store(uint((base + 7u))*4, asuint(uint(_e77)));
    const uint _e89 = result_kind(int(((asuint(value_6) & 2147483647u) > 2139095040u)));
    output.Store(uint((base + 8u))*4, asuint(_e89));
    cursor = int(0);
    int _e96 = cursor;
    cursor = asint(asuint(_e96) + asuint(int(1)));
    uint _e103 = asuint(input.Load(uint((index + uint(_e96)))*4));
    output.Store(uint((base + 9u))*4, asuint(uint(int(((asuint(asfloat(_e103)) & 2147483648u) != 0u)))));
    int _e116 = cursor;
    output.Store(uint((base + 10u))*4, asuint(uint(_e116)));
    const int _e123 = signbit(true);
    output.Store(uint((base + 11u))*4, asuint(uint(_e123)));
    if ((int(((asuint(value_6) & 2147483647u) < 2139095040u)) != int(0))) {
        output.Store(uint((base + 12u))*4, asuint(2u));
    } else {
        if ((int(((asuint(value_6) & 2147483647u) == 2139095040u)) != int(0))) {
            output.Store(uint((base + 12u))*4, asuint(3u));
        } else {
            output.Store(uint((base + 12u))*4, asuint(4u));
        }
    }
    local = false;
    if (false) {
        int _e162 = cursor;
        cursor = asint(asuint(_e162) + asuint(int(1)));
        local = (int(((asuint((value_6 + float(_e162))) & 2147483647u) > 2139095040u)) != int(0));
    }
    bool _e175 = local;
    output.Store(uint((base + 13u))*4, asuint(uint(_e175)));
    int _e181 = cursor;
    output.Store(uint((base + 14u))*4, asuint(uint(_e181)));
    output.Store(uint((base + 15u))*4, asuint(uint(int(((asuint(float(int(3))) & 2147483647u) < 2139095040u)))));
    output.Store(uint((base + 16u))*4, asuint(uint(int(((asuint(0.0) & 2147483648u) != 0u)))));
    output.Store(uint((base + 17u))*4, asuint(uint(int(((asuint(-(0.0)) & 2147483648u) != 0u)))));
    const int _e227 = sign_value(-(0.0));
    output.Store(uint((base + 18u))*4, asuint(uint(_e227)));
    local_1 = 2139095040u;
    uint _e235 = local_1;
    output.Store(uint((base + 19u))*4, asuint(uint(int(((asuint(asfloat(_e235)) & 2147483647u) < 2139095040u)))));
    local_2 = 2139095040u;
    uint _e250 = local_2;
    output.Store(uint((base + 20u))*4, asuint(uint(int(((asuint(asfloat(_e250)) & 2147483647u) == 2139095040u)))));
    local_3 = 4286578689u;
    uint _e265 = local_3;
    output.Store(uint((base + 21u))*4, asuint(uint(int(((asuint(asfloat(_e265)) & 2147483647u) > 2139095040u)))));
    local_4 = 4286578689u;
    uint _e280 = local_4;
    output.Store(uint((base + 22u))*4, asuint(uint(int(((asuint(asfloat(_e280)) & 2147483648u) != 0u)))));
    output.Store(uint((base + 23u))*4, asuint(uint(int(((asuint(value_6) & 2147483647u) < 2139095040u)))));
    output.Store(uint((base + 24u))*4, asuint(uint(int(((asuint(value_6) & 2147483647u) == 2139095040u)))));
    output.Store(uint((base + 25u))*4, asuint(uint(int(((asuint(value_6) & 2147483647u) > 2139095040u)))));
    output.Store(uint((base + 26u))*4, asuint(uint(int(((asuint(value_6) & 2147483648u) != 0u)))));
    output.Store(uint((base + 27u))*4, asuint(uint(int(((asuint(float(int(3))) & 2147483647u) < 2139095040u)))));
    output.Store(uint((base + 28u))*4, asuint(uint(int(((asuint(float(0u)) & 2147483647u) == 2139095040u)))));
    output.Store(uint((base + 29u))*4, asuint(uint(int(((asuint(float(true)) & 2147483647u) > 2139095040u)))));
    output.Store(uint((base + 30u))*4, asuint(uint(int(((asuint(float(naga_neg(int(3)))) & 2147483648u) != 0u)))));
    alias_cursor = int(0);
    int _e392 = alias_cursor;
    alias_cursor = asint(asuint(_e392) + asuint(int(1)));
    uint _e399 = asuint(input.Load(uint((index + uint(_e392)))*4));
    output.Store(uint((base + 31u))*4, asuint(uint(int(((asuint(asfloat(_e399)) & 2147483648u) != 0u)))));
    int _e412 = alias_cursor;
    output.Store(uint((base + 32u))*4, asuint(uint(_e412)));
}
