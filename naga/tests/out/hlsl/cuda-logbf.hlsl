struct type_3 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);
cbuffer count : register(b2) { type_3 count; }

uint kind(float value_1)
{
    return 1u;
}

float ZeroValuefloat() {
    return (float)0;
}

[numthreads(4, 1, 1)]
void exponent_values(uint3 threadIdx : SV_GroupThreadID, uint3 blockIdx : SV_GroupID)
{
    uint counter = (uint)0;
    float value = (float)0;

    uint count_1 = count.value;
    uint index = (threadIdx.x + (blockIdx.x * 4u));
    if ((index >= count_1)) {
        return;
    }
    uint base = (4u + (index * 4u));
    uint _e17 = asuint(input.Load(index*4));
    float value_2 = asfloat(_e17);
    counter = 0u;
    uint _e23 = (asuint(value_2) & 2147483647u);
    uint _e25 = (_e23 >> 23u);
    bool _e38 = (_e23 > 2139095040u);
    output.Store(base*4, asuint(asuint(asfloat((((_e23 == 0u) || _e38) ? (_e38 ? 2143289344u : 4286578688u) : ((_e23 == 2139095040u) ? 2139095040u : asuint(float(((_e25 == 0u) ? asint(asuint(int(-118)) - asuint(int((31u - firstbithigh(_e23))))) : asint(asuint(int(_e25)) - asuint(int(127))))))))))));
    value = ZeroValuefloat();
    value = value_2;
    uint _e56 = counter;
    counter = (_e56 + uint(int(1)));
    float _e60 = value;
    uint _e63 = (asuint(_e60) & 2147483647u);
    uint _e65 = (_e63 >> 23u);
    bool _e78 = (_e63 > 2139095040u);
    output.Store(uint((base + 1u))*4, asuint(asuint(asfloat((((_e63 == 0u) || _e78) ? (_e78 ? 2143289344u : 4286578688u) : ((_e63 == 2139095040u) ? 2139095040u : asuint(float(((_e65 == 0u) ? asint(asuint(int(-118)) - asuint(int((31u - firstbithigh(_e63))))) : asint(asuint(int(_e65)) - asuint(int(127))))))))))));
    uint _e95 = counter;
    output.Store(uint((base + 2u))*4, asuint(_e95));
    uint _e102 = (asuint(value_2) & 2147483647u);
    uint _e104 = (_e102 >> 23u);
    bool _e117 = (_e102 > 2139095040u);
    const uint _e129 = kind(asfloat((((_e102 == 0u) || _e117) ? (_e117 ? 2143289344u : 4286578688u) : ((_e102 == 2139095040u) ? 2139095040u : asuint(float(((_e104 == 0u) ? asint(asuint(int(-118)) - asuint(int((31u - firstbithigh(_e102))))) : asint(asuint(int(_e104)) - asuint(int(127))))))))));
    output.Store(uint((base + 3u))*4, asuint(_e129));
}
