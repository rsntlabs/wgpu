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
    uint local = (uint)0;
    uint local_1 = (uint)0;
    uint local_2 = (uint)0;
    uint local_3 = (uint)0;
    uint local_4 = (uint)0;
    uint complement_mask = (uint)0;
    uint local_5 = (uint)0;
    uint local_6 = (uint)0;
    uint local_7 = (uint)0;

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
    local = uint((base + 1u));
    uint _e43 = local;
    output.Store(_e43*4, asuint(((bits & uint(int(2147483647))) | (bits & uint(asint(asuint(naga_neg(int(2147483647))) - asuint(int(1))))))));
    const uint _e45 = kind(_e19);
    local_1 = uint((base + 2u));
    uint _e50 = local_1;
    output.Store(_e50*4, asuint(_e45));
    const uint _e52 = kind_1(bits);
    local_2 = uint((base + 3u));
    uint _e57 = local_2;
    output.Store(_e57*4, asuint(_e52));
    local_3 = uint((base + 4u));
    uint _e67 = local_3;
    output.Store(_e67*4, asuint(uint((_e19 >> uint(int(31))))));
    local_4 = uint((base + 5u));
    uint _e75 = local_4;
    output.Store(_e75*4, asuint((bits >> 31u)));
    complement_mask = 4294967295u;
    uint _e79 = complement_mask;
    local_6 = uint((base + 6u));
    uint _e85 = local_6;
    output.Store(_e85*4, asuint((bits ^ _e79)));
    uint _e87 = cursor;
    local_7 = uint((base + 7u));
    uint _e92 = local_7;
    output.Store(_e92*4, asuint(_e87));
}
