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
    uint _e28 = (_e24 - _e26);
    output.Store(base*4, asuint(asuint(asfloat(((value_1 != 0u) ? ((((_e24 + 127u) << 23u) | (((value_1 << (23u - _e26)) >> _e28) & 8388607u)) + (((value_1 & ((1u << _e28) - 1u)) != 0u) ? 1u : 0u)) : 0u)))));
    const uint _e50 = forward(value_1);
    uint _e55 = (31u - (31u - firstbithigh((_e50 | 1u))));
    uint _e57 = min(_e55, 23u);
    uint _e59 = (_e55 - _e57);
    output.Store(uint((base + 1u))*4, asuint(asuint(asfloat(((_e50 != 0u) ? ((((_e55 + 127u) << 23u) | (((_e50 << (23u - _e57)) >> _e59) & 8388607u)) + (((_e50 & ((1u << _e59) - 1u)) != 0u) ? 1u : 0u)) : 0u)))));
    uint _e83 = counter;
    counter = (_e83 + uint(int(1)));
    uint _e91 = (31u - (31u - firstbithigh((value_1 | 1u))));
    uint _e93 = min(_e91, 23u);
    uint _e95 = (_e91 - _e93);
    output.Store(uint((base + 2u))*4, asuint(asuint(asfloat(((value_1 != 0u) ? ((((_e91 + 127u) << 23u) | (((value_1 << (23u - _e93)) >> _e95) & 8388607u)) + (((value_1 & ((1u << _e95) - 1u)) != 0u) ? 1u : 0u)) : 0u)))));
    uint _e119 = counter;
    output.Store(uint((base + 3u))*4, asuint(_e119));
    if (((index & 1u) != 0u)) {
        uint _e128 = counter;
        counter = (_e128 + uint(int(1)));
        uint _e136 = (31u - (31u - firstbithigh((value_1 | 1u))));
        uint _e138 = min(_e136, 23u);
        uint _e140 = (_e136 - _e138);
        local = asuint(asfloat(((value_1 != 0u) ? ((((_e136 + 127u) << 23u) | (((value_1 << (23u - _e138)) >> _e140) & 8388607u)) + (((value_1 & ((1u << _e140) - 1u)) != 0u) ? 1u : 0u)) : 0u)));
    } else {
        uint _e161 = counter;
        counter = (_e161 + uint(int(1)));
        uint _e169 = (31u - (31u - firstbithigh((value_1 | 1u))));
        uint _e171 = min(_e169, 23u);
        uint _e173 = (_e169 - _e171);
        local = asuint(asfloat(((value_1 != 0u) ? ((((_e169 + 127u) << 23u) | (((value_1 << (23u - _e171)) >> _e173) & 8388607u)) + (((value_1 & ((1u << _e173) - 1u)) != 0u) ? 1u : 0u)) : 0u)));
    }
    uint _e195 = local;
    output.Store(uint((base + 4u))*4, asuint(_e195));
    uint _e200 = counter;
    output.Store(uint((base + 5u))*4, asuint(_e200));
    uint _e207 = uint(naga_neg(int(1)));
    uint _e212 = (31u - (31u - firstbithigh((_e207 | 1u))));
    uint _e214 = min(_e212, 23u);
    uint _e216 = (_e212 - _e214);
    output.Store(uint((base + 6u))*4, asuint(asuint(asfloat(((_e207 != 0u) ? ((((_e212 + 127u) << 23u) | (((_e207 << (23u - _e214)) >> _e216) & 8388607u)) + (((_e207 & ((1u << _e216) - 1u)) != 0u) ? 1u : 0u)) : 0u)))));
    uint _e241 = naga_f2u32(3.5);
    uint _e246 = (31u - (31u - firstbithigh((_e241 | 1u))));
    uint _e248 = min(_e246, 23u);
    uint _e250 = (_e246 - _e248);
    output.Store(uint((base + 7u))*4, asuint(asuint(asfloat(((_e241 != 0u) ? ((((_e246 + 127u) << 23u) | (((_e241 << (23u - _e248)) >> _e250) & 8388607u)) + (((_e241 & ((1u << _e250) - 1u)) != 0u) ? 1u : 0u)) : 0u)))));
    uint _e278 = (31u - (31u - firstbithigh((value_1 | 1u))));
    uint _e280 = min(_e278, 23u);
    output.Store(uint((base + 8u))*4, asuint(asuint(asfloat(((value_1 != 0u) ? (((_e278 + 127u) << 23u) | (((value_1 << (23u - _e280)) >> (_e278 - _e280)) & 8388607u)) : 0u)))));
    uint _e304 = (31u - (31u - firstbithigh((value_1 | 1u))));
    uint _e306 = min(_e304, 23u);
    uint _e308 = (_e304 - _e306);
    uint _e310 = ((value_1 << (23u - _e306)) >> _e308);
    uint _e317 = (1u << _e308);
    output.Store(uint((base + 9u))*4, asuint(asuint(asfloat(((value_1 != 0u) ? ((((_e304 + 127u) << 23u) | (_e310 & 8388607u)) + (((((value_1 & (_e317 - 1u)) << 1u) | (_e310 & 1u)) > _e317) ? 1u : 0u)) : 0u)))));
}
