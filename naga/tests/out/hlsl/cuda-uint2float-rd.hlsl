struct type_2 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);
cbuffer count : register(b2) { type_2 count; }

uint forward(uint value)
{
    return value;
}

int naga_neg(int val) {
    return asint(-asuint(val));
}

uint naga_f2u32(float value) {
    return uint(clamp(value, 0.0, 4294967000.0));
}

[numthreads(4, 1, 1)]
void convert_values(uint3 threadIdx : SV_GroupThreadID, uint3 blockIdx : SV_GroupID)
{
    uint counter = (uint)0;
    uint local = (uint)0;

    uint count_1 = count.value;
    uint index = (threadIdx.x + (blockIdx.x * 4u));
    if ((index >= count_1)) {
        return;
    }
    uint base = (4u + (index * 10u));
    uint value_1 = asuint(input.Load(index*4));
    counter = 0u;
    uint _e24 = (31u - (31u - firstbithigh((value_1 | 1u))));
    uint _e26 = min(_e24, 23u);
    output.Store(base*4, asuint(asuint(asfloat(((value_1 != 0u) ? (((_e24 + 127u) << 23u) | (((value_1 << (23u - _e26)) >> (_e24 - _e26)) & 8388607u)) : 0u)))));
    const uint _e44 = forward(value_1);
    uint _e49 = (31u - (31u - firstbithigh((_e44 | 1u))));
    uint _e51 = min(_e49, 23u);
    output.Store(uint((base + 1u))*4, asuint(asuint(asfloat(((_e44 != 0u) ? (((_e49 + 127u) << 23u) | (((_e44 << (23u - _e51)) >> (_e49 - _e51)) & 8388607u)) : 0u)))));
    uint _e71 = counter;
    counter = (_e71 + uint(int(1)));
    uint _e79 = (31u - (31u - firstbithigh((value_1 | 1u))));
    uint _e81 = min(_e79, 23u);
    output.Store(uint((base + 2u))*4, asuint(asuint(asfloat(((value_1 != 0u) ? (((_e79 + 127u) << 23u) | (((value_1 << (23u - _e81)) >> (_e79 - _e81)) & 8388607u)) : 0u)))));
    uint _e101 = counter;
    output.Store(uint((base + 3u))*4, asuint(_e101));
    if (((index & 1u) != 0u)) {
        uint _e110 = counter;
        counter = (_e110 + uint(int(1)));
        uint _e118 = (31u - (31u - firstbithigh((value_1 | 1u))));
        uint _e120 = min(_e118, 23u);
        local = asuint(asfloat(((value_1 != 0u) ? (((_e118 + 127u) << 23u) | (((value_1 << (23u - _e120)) >> (_e118 - _e120)) & 8388607u)) : 0u)));
    } else {
        uint _e137 = counter;
        counter = (_e137 + uint(int(1)));
        uint _e145 = (31u - (31u - firstbithigh((value_1 | 1u))));
        uint _e147 = min(_e145, 23u);
        local = asuint(asfloat(((value_1 != 0u) ? (((_e145 + 127u) << 23u) | (((value_1 << (23u - _e147)) >> (_e145 - _e147)) & 8388607u)) : 0u)));
    }
    uint _e165 = local;
    output.Store(uint((base + 4u))*4, asuint(_e165));
    uint _e170 = counter;
    output.Store(uint((base + 5u))*4, asuint(_e170));
    uint _e177 = uint(naga_neg(int(1)));
    uint _e182 = (31u - (31u - firstbithigh((_e177 | 1u))));
    uint _e184 = min(_e182, 23u);
    output.Store(uint((base + 6u))*4, asuint(asuint(asfloat(((_e177 != 0u) ? (((_e182 + 127u) << 23u) | (((_e177 << (23u - _e184)) >> (_e182 - _e184)) & 8388607u)) : 0u)))));
    uint _e205 = naga_f2u32(3.5);
    uint _e210 = (31u - (31u - firstbithigh((_e205 | 1u))));
    uint _e212 = min(_e210, 23u);
    output.Store(uint((base + 7u))*4, asuint(asuint(asfloat(((_e205 != 0u) ? (((_e210 + 127u) << 23u) | (((_e205 << (23u - _e212)) >> (_e210 - _e212)) & 8388607u)) : 0u)))));
    uint _e236 = (31u - (31u - firstbithigh((value_1 | 1u))));
    uint _e238 = min(_e236, 23u);
    uint _e240 = (_e236 - _e238);
    output.Store(uint((base + 8u))*4, asuint(asuint(asfloat(((value_1 != 0u) ? ((((_e236 + 127u) << 23u) | (((value_1 << (23u - _e238)) >> _e240) & 8388607u)) + (((value_1 & ((1u << _e240) - 1u)) != 0u) ? 1u : 0u)) : 0u)))));
    uint _e268 = (31u - (31u - firstbithigh((value_1 | 1u))));
    uint _e270 = min(_e268, 23u);
    uint _e272 = (_e268 - _e270);
    uint _e274 = ((value_1 << (23u - _e270)) >> _e272);
    uint _e281 = (1u << _e272);
    output.Store(uint((base + 9u))*4, asuint(asuint(asfloat(((value_1 != 0u) ? ((((_e268 + 127u) << 23u) | (_e274 & 8388607u)) + (((((value_1 & (_e281 - 1u)) << 1u) | (_e274 & 1u)) > _e281) ? 1u : 0u)) : 0u)))));
}
