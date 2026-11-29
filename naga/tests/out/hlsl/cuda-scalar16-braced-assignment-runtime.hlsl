struct type_4 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);
RWByteAddressBuffer observations : register(u2);
cbuffer count : register(b3) { type_4 count; }

int naga_neg(int val) {
    return asint(-asuint(val));
}

[numthreads(4, 1, 1)]
void scalar16_braced_assignment(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    int16_t value = (int16_t)0;
    uint local = (uint)0;
    uint local_1 = (uint)0;
    int16_t values[3] = (int16_t[3])0;
    uint cursor = (uint)0;
    uint local_2 = (uint)0;
    uint local_3 = (uint)0;
    uint16_t word = (uint16_t)0;
    uint local_4 = (uint)0;
    uint local_5 = (uint)0;
    uint local_6 = (uint)0;
    uint local_7 = (uint)0;
    uint local_8 = (uint)0;

    uint count_1 = count.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    uint base = (2u + (lane * 8u));
    value = int16_t(int(9));
    value = int16_t(naga_neg(int(32768)));
    int16_t _e21 = value;
    output.Store(base*2, _e21);
    value = int16_t(int(32767));
    int16_t _e26 = value;
    local = uint((base + 1u));
    uint _e31 = local;
    output.Store(_e31*2, _e26);
    value = int16_t(0);
    int16_t _e34 = value;
    local_1 = uint((base + 2u));
    uint _e39 = local_1;
    output.Store(_e39*2, _e34);
    values[0] = int16_t(int(9));
    values[1] = int16_t(int(8));
    values[2] = int16_t(int(7));
    cursor = 0u;
    uint _e53 = cursor;
    cursor = (_e53 + uint(int(1)));
    uint _e57 = cursor;
    uint _e59 = cursor;
    cursor = (_e59 + uint(int(1)));
    values[min(uint(_e59), 2u)] = int16_t(_e57);
    int16_t _e66 = values[int(1)];
    local_2 = uint((base + 3u));
    uint _e71 = local_2;
    output.Store(_e71*2, _e66);
    int16_t _e75 = input.Load<int16_t>(lane*2);
    value = _e75;
    int16_t _e76 = value;
    local_3 = uint((base + 4u));
    uint _e81 = local_3;
    output.Store(_e81*2, _e76);
    word = uint16_t(int(7));
    word = uint16_t(int(65535));
    uint offset = (4u + (lane * 8u));
    uint16_t _e92 = word;
    observations.Store(offset*4, asuint(uint(_e92)));
    word = uint16_t(int(32768));
    uint16_t _e98 = word;
    local_4 = uint((offset + 1u));
    uint _e104 = local_4;
    observations.Store(_e104*4, asuint(uint(_e98)));
    word = uint16_t(0);
    uint16_t _e107 = word;
    local_5 = uint((offset + 2u));
    uint _e113 = local_5;
    observations.Store(_e113*4, asuint(uint(_e107)));
    uint _e115 = cursor;
    local_6 = uint((offset + 3u));
    uint _e120 = local_6;
    observations.Store(_e120*4, asuint(_e115));
    int16_t _e124 = values[int(0)];
    local_7 = uint((offset + 4u));
    uint _e130 = local_7;
    observations.Store(_e130*4, asuint(uint(_e124)));
    int16_t _e134 = values[int(2)];
    local_8 = uint((offset + 5u));
    uint _e140 = local_8;
    observations.Store(_e140*4, asuint(uint(_e134)));
}
