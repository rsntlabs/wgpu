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
    uint local = (uint)0;
    uint local_1 = (uint)0;
    uint local_2 = (uint)0;
    uint64_t u = (uint64_t)0;
    uint local_3 = (uint)0;
    uint local_4 = (uint)0;
    int64_t ll = (int64_t)0;
    uint local_5 = (uint)0;
    uint local_6 = (uint)0;
    uint64_t ull = (uint64_t)0;
    uint local_7 = (uint)0;
    uint local_8 = (uint)0;
    uint local_9 = (uint)0;
    uint local_10 = (uint)0;
    uint local_11 = (uint)0;
    uint local_12 = (uint)0;
    int64_t values[3] = (int64_t[3])0;
    uint cursor = (uint)0;
    uint local_13 = (uint)0;
    uint local_14 = (uint)0;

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
    local = uint((base + 1u));
    uint _e34 = local;
    output.Store(_e34*8, uint64_t(_e28));
    s = 9223372036854775807L;
    int64_t _e37 = s;
    local_1 = uint((base + 2u));
    uint _e43 = local_1;
    output.Store(_e43*8, uint64_t(_e37));
    s = 0L;
    int64_t _e46 = s;
    local_2 = uint((base + 3u));
    uint _e52 = local_2;
    output.Store(_e52*8, uint64_t(_e46));
    u = 7uL;
    u = 18446744073709551615uL;
    uint64_t _e57 = u;
    local_3 = uint((base + 4u));
    uint _e62 = local_3;
    output.Store(_e62*8, _e57);
    u = 0uL;
    uint64_t _e65 = u;
    local_4 = uint((base + 5u));
    uint _e70 = local_4;
    output.Store(_e70*8, _e65);
    ll = 9L;
    ll = (-(9223372036854775807L) - 1L);
    int64_t _e78 = ll;
    local_5 = uint((base + 6u));
    uint _e84 = local_5;
    output.Store(_e84*8, uint64_t(_e78));
    ll = 0L;
    int64_t _e87 = ll;
    local_6 = uint((base + 7u));
    uint _e93 = local_6;
    output.Store(_e93*8, uint64_t(_e87));
    ull = 7uL;
    ull = 18446744073709551615uL;
    uint64_t _e98 = ull;
    local_7 = uint((base + 8u));
    uint _e103 = local_7;
    output.Store(_e103*8, _e98);
    ull = 0uL;
    uint64_t _e106 = ull;
    local_8 = uint((base + 9u));
    uint _e111 = local_8;
    output.Store(_e111*8, _e106);
    s = 1L;
    int64_t _e114 = s;
    const uint _e115 = scalar64_kind(_e114);
    local_9 = uint((base + 10u));
    uint _e121 = local_9;
    output.Store(_e121*8, uint64_t(_e115));
    u = 1uL;
    uint64_t _e124 = u;
    const uint _e125 = scalar64_kind_1(_e124);
    local_10 = uint((base + 11u));
    uint _e131 = local_10;
    output.Store(_e131*8, uint64_t(_e125));
    ll = 1L;
    int64_t _e134 = ll;
    const uint _e135 = scalar64_kind_2(_e134);
    local_11 = uint((base + 12u));
    uint _e141 = local_11;
    output.Store(_e141*8, uint64_t(_e135));
    ull = 1uL;
    uint64_t _e144 = ull;
    const uint _e145 = scalar64_kind_3(_e144);
    local_12 = uint((base + 13u));
    uint _e151 = local_12;
    output.Store(_e151*8, uint64_t(_e145));
    values[0] = 9L;
    values[1] = 8L;
    values[2] = 7L;
    cursor = 0u;
    uint _e162 = cursor;
    cursor = (_e162 + uint(int(1)));
    uint _e166 = cursor;
    uint _e168 = cursor;
    cursor = (_e168 + uint(int(1)));
    values[min(uint(_e168), 2u)] = int64_t(_e166);
    uint _e173 = cursor;
    local_13 = uint((base + 14u));
    uint _e179 = local_13;
    output.Store(_e179*8, uint64_t(_e173));
    int64_t _e183 = values[int(1)];
    local_14 = uint((base + 15u));
    uint _e189 = local_14;
    output.Store(_e189*8, uint64_t(_e183));
}
