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

[numthreads(4, 1, 1)]
void stdint_words(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    uint cursor = (uint)0;
    uint local = (uint)0;
    uint local_1 = (uint)0;
    uint local_2 = (uint)0;
    uint local_3 = (uint)0;
    uint local_4 = (uint)0;
    uint local_5 = (uint)0;
    uint local_6 = (uint)0;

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
    output.Store(base*4, asuint(uint(_e19)));
    local = uint((base + 1u));
    uint _e31 = local;
    output.Store(_e31*4, asuint(bits));
    const uint _e33 = kind(_e19);
    local_1 = uint((base + 2u));
    uint _e38 = local_1;
    output.Store(_e38*4, asuint(_e33));
    const uint _e40 = kind_1(bits);
    local_2 = uint((base + 3u));
    uint _e45 = local_2;
    output.Store(_e45*4, asuint(_e40));
    local_3 = uint((base + 4u));
    uint _e55 = local_3;
    output.Store(_e55*4, asuint(uint((_e19 >> uint(int(31))))));
    local_4 = uint((base + 5u));
    uint _e63 = local_4;
    output.Store(_e63*4, asuint((bits >> 31u)));
    local_5 = uint((base + 6u));
    uint _e70 = local_5;
    output.Store(_e70*4, asuint(~(bits)));
    uint _e72 = cursor;
    local_6 = uint((base + 7u));
    uint _e77 = local_6;
    output.Store(_e77*4, asuint(_e72));
}
