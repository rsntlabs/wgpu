struct type_3 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);
cbuffer count : register(b2) { type_3 count; }

int inline_add(int value)
{
    return asint(asuint(value) + asuint(int(7)));
}

uint inline_copy_unsigned(uint value_1)
{
    return value_1;
}

[numthreads(4, 1, 1)]
void inline_spellings(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    uint counter = (uint)0;
    uint local = (uint)0;
    int local_1 = (int)0;
    uint local_2 = (uint)0;
    uint local_3 = (uint)0;

    uint count_1 = count.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    uint seed = asuint(input.Load(lane*4));
    counter = 0u;
    uint base = (4u + (lane * 8u));
    const int _e21 = inline_add(int(seed));
    output.Store(base*4, asuint(uint(_e21)));
    uint _e25 = counter;
    counter = (_e25 + uint(int(1)));
    uint _e29 = counter;
    local_1 = int(_e29);
    int _e32 = local_1;
    local = uint((base + 1u));
    uint _e38 = local;
    output.Store(_e38*4, asuint(uint(_e32)));
    uint _e40 = counter;
    local_2 = uint((base + 2u));
    uint _e45 = local_2;
    output.Store(_e45*4, asuint(_e40));
    const uint _e47 = inline_copy_unsigned(seed);
    local_3 = uint((base + 3u));
    uint _e52 = local_3;
    output.Store(_e52*4, asuint(_e47));
}
