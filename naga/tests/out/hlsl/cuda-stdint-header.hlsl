struct type_3 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);
cbuffer count : register(b2) { type_3 count; }

uint kind(int value)
{
    return 1u;
}

uint kind_1(uint value_1)
{
    return 2u;
}

int signed_word(uint value_2)
{
    return int(value_2);
}

int naga_neg(int val) {
    return asint(-asuint(val));
}

[numthreads(4, 1, 1)]
void stdint_words(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    uint cursor = (uint)0;
    uint complement_mask = (uint)0;

    uint count_1 = count.value;
    uint index = ((blockIdx.x * 4u) + threadIdx.x);
    if ((index >= count_1)) {
        return;
    }
    cursor = index;
    uint _e12 = cursor;
    cursor = (_e12 + uint(int(1)));
    uint bits = asuint(input.Load(_e12*4));
    const int _e19 = signed_word(bits);
    uint base = (4u + (index * 8u));
    output.Store(base*4, asuint((uint(_e19) & 4294967295u)));
    output.Store(uint((base + 1u))*4, asuint(((bits & uint(int(2147483647))) | (bits & uint(asint(asuint(naga_neg(int(2147483647))) - asuint(int(1))))))));
    const uint _e43 = kind(_e19);
    output.Store(uint((base + 2u))*4, asuint(_e43));
    const uint _e48 = kind_1(bits);
    output.Store(uint((base + 3u))*4, asuint(_e48));
    output.Store(uint((base + 4u))*4, asuint(uint((_e19 >> uint(int(31))))));
    output.Store(uint((base + 5u))*4, asuint((bits >> 31u)));
    complement_mask = 4294967295u;
    uint _e69 = complement_mask;
    output.Store(uint((base + 6u))*4, asuint((bits ^ _e69)));
    uint _e75 = cursor;
    output.Store(uint((base + 7u))*4, asuint(_e75));
}
