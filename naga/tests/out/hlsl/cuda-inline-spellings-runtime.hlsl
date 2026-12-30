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
    output.Store(uint((base + 1u))*4, asuint(uint(int(_e29))));
    uint _e36 = counter;
    output.Store(uint((base + 2u))*4, asuint(_e36));
    const uint _e41 = inline_copy_unsigned(seed);
    output.Store(uint((base + 3u))*4, asuint(_e41));
}
