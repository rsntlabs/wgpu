struct type_5 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

ByteAddressBuffer signed_input : register(t0);
ByteAddressBuffer unsigned_input : register(t1);
RWByteAddressBuffer output : register(u2);
cbuffer count : register(b3) { type_5 count; }

uint kind(int64_t value)
{
    return 1u;
}

uint kind_1(uint64_t value_1)
{
    return 2u;
}

uint kind_2(int64_t value_2)
{
    return 3u;
}

uint kind_3(uint64_t value_3)
{
    return 4u;
}

[numthreads(4, 1, 1)]
void stdint64_words(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    uint cursor = (uint)0;

    uint count_1 = count.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    cursor = lane;
    uint _e12 = cursor;
    cursor = (_e12 + uint(int(1)));
    int64_t s = signed_input.Load<int64_t>(_e12*8);
    uint64_t u = unsigned_input.Load<uint64_t>(lane*8);
    uint base = (2u + (lane * 8u));
    output.Store(base*8, uint64_t(s));
    output.Store(uint((base + 1u))*8, u);
    const uint _e33 = kind(s);
    output.Store(uint((base + 2u))*8, uint64_t(_e33));
    const uint _e39 = kind_1(u);
    output.Store(uint((base + 3u))*8, uint64_t(_e39));
    const uint _e45 = kind_2(s);
    output.Store(uint((base + 4u))*8, uint64_t(_e45));
    const uint _e51 = kind_3(u);
    output.Store(uint((base + 5u))*8, uint64_t(_e51));
    output.Store(uint((base + 6u))*8, uint64_t((s < (((-(9223372036854775807L) - 1L) + 9223372036854775807L) + 1L))));
    uint _e71 = cursor;
    output.Store(uint((base + 7u))*8, uint64_t(_e71));
}
