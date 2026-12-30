struct type_4 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);
cbuffer count : register(b2) { type_4 count; }

float forward(float value)
{
    return value;
}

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

int ZeroValueint() {
    return (int)0;
}

uint naga_f2u32(float value) {
    return uint(clamp(value, 0.0, 4294967000.0));
}

[numthreads(4, 1, 1)]
void convert_values(uint3 threadIdx : SV_GroupThreadID, uint3 blockIdx : SV_GroupID)
{
    uint counter = (uint)0;
    uint local = (uint)0;
    int local_1 = (int)0;
    int extra = (int)0;

    uint count_1 = count.value;
    uint index = (threadIdx.x + (blockIdx.x * 4u));
    if ((index >= count_1)) {
        return;
    }
    uint base = (4u + (index * 8u));
    uint _e17 = asuint(input.Load(index*4));
    float value_1 = asfloat(_e17);
    counter = 0u;
    const uint _e22 = _naga_rintf(asuint(value_1));
    output.Store(base*4, asuint(naga_f2u32(asfloat(_e22))));
    const float _e27 = forward(value_1);
    const uint _e29 = _naga_rintf(asuint(_e27));
    output.Store(uint((base + 1u))*4, asuint(naga_f2u32(asfloat(_e29))));
    uint _e36 = counter;
    counter = (_e36 + uint(int(1)));
    const uint _e41 = _naga_rintf(asuint(value_1));
    output.Store(uint((base + 2u))*4, asuint(naga_f2u32(asfloat(_e41))));
    uint _e48 = counter;
    output.Store(uint((base + 3u))*4, asuint(uint(int(_e48))));
    if (((index & 1u) != 0u)) {
        uint _e59 = counter;
        counter = (_e59 + uint(int(1)));
        const uint _e64 = _naga_rintf(asuint(value_1));
        local = naga_f2u32(asfloat(_e64));
    } else {
        uint _e68 = counter;
        counter = (_e68 + uint(int(1)));
        const uint _e73 = _naga_rintf(asuint(value_1));
        local = naga_f2u32(asfloat(_e73));
    }
    uint _e78 = local;
    output.Store(uint((base + 4u))*4, asuint(_e78));
    uint _e83 = counter;
    output.Store(uint((base + 5u))*4, asuint(uint(int(_e83))));
    const uint _e93 = _naga_rintf(asuint(float(16777217u)));
    output.Store(uint((base + 6u))*4, asuint(naga_f2u32(asfloat(_e93))));
    local_1 = int(7);
    extra = ZeroValueint();
    extra = int(3);
    int _e106 = local_1;
    int _e107 = extra;
    output.Store(uint((base + 7u))*4, asuint(uint(asint(asuint(_e106) + asuint(_e107)))));
}
