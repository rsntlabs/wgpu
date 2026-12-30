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
    int16_t values[3] = (int16_t[3])0;
    uint cursor = (uint)0;
    uint16_t word = (uint16_t)0;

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
    output.Store(uint((base + 1u))*2, _e26);
    value = int16_t(0);
    int16_t _e32 = value;
    output.Store(uint((base + 2u))*2, _e32);
    values[0] = int16_t(int(9));
    values[1] = int16_t(int(8));
    values[2] = int16_t(int(7));
    cursor = 0u;
    uint _e49 = cursor;
    cursor = (_e49 + uint(int(1)));
    uint _e53 = cursor;
    uint _e55 = cursor;
    cursor = (_e55 + uint(int(1)));
    values[min(uint(_e55), 2u)] = int16_t(_e53);
    int16_t _e62 = values[int(1)];
    output.Store(uint((base + 3u))*2, _e62);
    int16_t _e69 = input.Load<int16_t>(lane*2);
    value = _e69;
    int16_t _e70 = value;
    output.Store(uint((base + 4u))*2, _e70);
    word = uint16_t(int(7));
    word = uint16_t(int(65535));
    uint offset = (4u + (lane * 8u));
    uint16_t _e84 = word;
    observations.Store(offset*4, asuint(uint(_e84)));
    word = uint16_t(int(32768));
    uint16_t _e90 = word;
    observations.Store(uint((offset + 1u))*4, asuint(uint(_e90)));
    word = uint16_t(0);
    uint16_t _e97 = word;
    observations.Store(uint((offset + 2u))*4, asuint(uint(_e97)));
    uint _e103 = cursor;
    observations.Store(uint((offset + 3u))*4, asuint(_e103));
    int16_t _e110 = values[int(0)];
    observations.Store(uint((offset + 4u))*4, asuint(uint(_e110)));
    int16_t _e118 = values[int(2)];
    observations.Store(uint((offset + 5u))*4, asuint(uint(_e118)));
}
