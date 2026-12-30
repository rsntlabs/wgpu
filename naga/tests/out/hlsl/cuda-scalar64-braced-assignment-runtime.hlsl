struct type_5 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);
cbuffer count : register(b2) { type_5 count; }

uint scalar64_kind(int64_t value)
{
    return 1u;
}

uint scalar64_kind_1(uint64_t value_1)
{
    return 2u;
}

uint scalar64_kind_2(int64_t value_2)
{
    return 3u;
}

uint scalar64_kind_3(uint64_t value_3)
{
    return 4u;
}

[numthreads(4, 1, 1)]
void scalar64_braced_assignment(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    int64_t s = (int64_t)0;
    uint64_t u = (uint64_t)0;
    int64_t ll = (int64_t)0;
    uint64_t ull = (uint64_t)0;
    int64_t values[3] = (int64_t[3])0;
    uint cursor = (uint)0;

    uint count_1 = count.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    uint base = (4u + (lane * 20u));
    s = 9L;
    int64_t _e19 = input.Load<int64_t>(lane*8);
    s = _e19;
    int64_t _e20 = s;
    output.Store(base*8, uint64_t(_e20));
    s = (-(9223372036854775807L) - 1L);
    int64_t _e28 = s;
    output.Store(uint((base + 1u))*8, uint64_t(_e28));
    s = 9223372036854775807L;
    int64_t _e35 = s;
    output.Store(uint((base + 2u))*8, uint64_t(_e35));
    s = 0L;
    int64_t _e42 = s;
    output.Store(uint((base + 3u))*8, uint64_t(_e42));
    u = 7uL;
    u = 18446744073709551615uL;
    uint64_t _e51 = u;
    output.Store(uint((base + 4u))*8, _e51);
    u = 0uL;
    uint64_t _e57 = u;
    output.Store(uint((base + 5u))*8, _e57);
    ll = 9L;
    ll = (-(9223372036854775807L) - 1L);
    int64_t _e68 = ll;
    output.Store(uint((base + 6u))*8, uint64_t(_e68));
    ll = 0L;
    int64_t _e75 = ll;
    output.Store(uint((base + 7u))*8, uint64_t(_e75));
    ull = 7uL;
    ull = 18446744073709551615uL;
    uint64_t _e84 = ull;
    output.Store(uint((base + 8u))*8, _e84);
    ull = 0uL;
    uint64_t _e90 = ull;
    output.Store(uint((base + 9u))*8, _e90);
    s = 1L;
    int64_t _e96 = s;
    const uint _e97 = scalar64_kind(_e96);
    output.Store(uint((base + 10u))*8, uint64_t(_e97));
    u = 1uL;
    uint64_t _e104 = u;
    const uint _e105 = scalar64_kind_1(_e104);
    output.Store(uint((base + 11u))*8, uint64_t(_e105));
    ll = 1L;
    int64_t _e112 = ll;
    const uint _e113 = scalar64_kind_2(_e112);
    output.Store(uint((base + 12u))*8, uint64_t(_e113));
    ull = 1uL;
    uint64_t _e120 = ull;
    const uint _e121 = scalar64_kind_3(_e120);
    output.Store(uint((base + 13u))*8, uint64_t(_e121));
    values[0] = 9L;
    values[1] = 8L;
    values[2] = 7L;
    cursor = 0u;
    uint _e136 = cursor;
    cursor = (_e136 + uint(int(1)));
    uint _e140 = cursor;
    uint _e142 = cursor;
    cursor = (_e142 + uint(int(1)));
    values[min(uint(_e142), 2u)] = int64_t(_e140);
    uint _e147 = cursor;
    output.Store(uint((base + 14u))*8, uint64_t(_e147));
    int64_t _e155 = values[int(1)];
    output.Store(uint((base + 15u))*8, uint64_t(_e155));
}
