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
    output.Store(uint((base + 1u))*4, asuint(uint(_e26)));
    uint _e32 = counter;
    counter = (_e32 + uint(int(1)));
    uint _e36 = counter;
    output.Store(uint((base + 2u))*4, asuint(uint(int(_e36))));
    uint _e43 = counter;
    output.Store(uint((base + 3u))*4, asuint(_e43));
    const uint _e48 = hinted_copy_unsigned(seed);
    output.Store(uint((base + 4u))*4, asuint(_e48));
    output.Store(uint((base + 5u))*4, asuint(seed));
}
