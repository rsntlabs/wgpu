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
    uint local = (uint)0;
    uint local_1 = (uint)0;
    uint local_2 = (uint)0;
    uint local_3 = (uint)0;
    uint local_4 = (uint)0;
    uint local_5 = (uint)0;
    uint local_6 = (uint)0;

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
    local = uint((base + 1u));
    uint _e33 = local;
    output.Store(_e33*8, u);
    const uint _e35 = kind(s);
    local_1 = uint((base + 2u));
    uint _e41 = local_1;
    output.Store(_e41*8, uint64_t(_e35));
    const uint _e43 = kind_1(u);
    local_2 = uint((base + 3u));
    uint _e49 = local_2;
    output.Store(_e49*8, uint64_t(_e43));
    const uint _e51 = kind_2(s);
    local_3 = uint((base + 4u));
    uint _e57 = local_3;
    output.Store(_e57*8, uint64_t(_e51));
    const uint _e59 = kind_3(u);
    local_4 = uint((base + 5u));
    uint _e65 = local_4;
    output.Store(_e65*8, uint64_t(_e59));
    local_5 = uint((base + 6u));
    uint _e81 = local_5;
    output.Store(_e81*8, uint64_t((s < (((-(9223372036854775807L) - 1L) + 9223372036854775807L) + 1L))));
    uint _e83 = cursor;
    local_6 = uint((base + 7u));
    uint _e89 = local_6;
    output.Store(_e89*8, uint64_t(_e83));
}
