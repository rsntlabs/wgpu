struct type_3 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);
cbuffer count : register(b2) { type_3 count; }

int hinted_add(int value)
{
    return asint(asuint(value) + asuint(int(7)));
}

int plain_add(int value_1)
{
    return asint(asuint(value_1) + asuint(int(7)));
}

uint hinted_copy_unsigned(uint value_2)
{
    return value_2;
}

[numthreads(4, 1, 1)]
void inline_hint_runtime(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    uint counter = (uint)0;
    uint local = (uint)0;
    uint local_1 = (uint)0;
    int local_2 = (int)0;
    uint local_3 = (uint)0;
    uint local_4 = (uint)0;
    uint local_5 = (uint)0;

    uint count_1 = count.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    uint seed = asuint(input.Load(lane*4));
    counter = 0u;
    uint base = (4u + (lane * 8u));
    const int _e21 = hinted_add(int(seed));
    output.Store(base*4, asuint(uint(_e21)));
    const int _e26 = plain_add(int(seed));
    local = uint((base + 1u));
    uint _e32 = local;
    output.Store(_e32*4, asuint(uint(_e26)));
    uint _e34 = counter;
    counter = (_e34 + uint(int(1)));
    uint _e38 = counter;
    local_2 = int(_e38);
    int _e41 = local_2;
    local_1 = uint((base + 2u));
    uint _e47 = local_1;
    output.Store(_e47*4, asuint(uint(_e41)));
    uint _e49 = counter;
    local_3 = uint((base + 3u));
    uint _e54 = local_3;
    output.Store(_e54*4, asuint(_e49));
    const uint _e56 = hinted_copy_unsigned(seed);
    local_4 = uint((base + 4u));
    uint _e61 = local_4;
    output.Store(_e61*4, asuint(_e56));
    local_5 = uint((base + 5u));
    uint _e67 = local_5;
    output.Store(_e67*4, asuint(seed));
}
