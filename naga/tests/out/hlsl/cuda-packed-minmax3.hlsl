struct type_3 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);
cbuffer count : register(b2) { type_3 count; }

uint maximum(uint a, uint b, uint c)
{
    return (((max(max(((a & 65535u) ^ 32768u), ((b & 65535u) ^ 32768u)), ((c & 65535u) ^ 32768u)) ^ 32768u) & 65535u) | (((max(max((((a >> 16u) & 65535u) ^ 32768u), (((b >> 16u) & 65535u) ^ 32768u)), (((c >> 16u) & 65535u) ^ 32768u)) ^ 32768u) & 65535u) << 16u));
}

uint minimum(uint a_1, uint b_1, uint c_1)
{
    return (((min(min(((a_1 & 65535u) ^ 32768u), ((b_1 & 65535u) ^ 32768u)), ((c_1 & 65535u) ^ 32768u)) ^ 32768u) & 65535u) | (((min(min((((a_1 >> 16u) & 65535u) ^ 32768u), (((b_1 >> 16u) & 65535u) ^ 32768u)), (((c_1 >> 16u) & 65535u) ^ 32768u)) ^ 32768u) & 65535u) << 16u));
}

uint repeat_lane(int value)
{
    uint local_15 = (uint)0;

    uint lane = (uint(value) & 65535u);
    local_15 = 16u;
    uint _e6 = local_15;
    return ((lane << _e6) | lane);
}

int naga_neg(int val) {
    return asint(-asuint(val));
}

[numthreads(4, 1, 1)]
void select_minmax(uint3 threadIdx : SV_GroupThreadID, uint3 blockIdx : SV_GroupID)
{
    uint local = (uint)0;
    uint local_1 = (uint)0;
    uint local_2 = (uint)0;
    uint local_3 = (uint)0;
    uint local_4 = (uint)0;
    uint local_5 = (uint)0;
    uint counter = (uint)0;
    uint local_6 = (uint)0;
    uint local_7 = (uint)0;
    uint local_8 = (uint)0;
    uint local_9 = (uint)0;
    uint cursor = (uint)0;
    uint local_10 = (uint)0;
    uint local_11 = (uint)0;
    uint local_12 = (uint)0;
    uint local_13 = (uint)0;
    bool local_14 = (bool)0;

    uint count_1 = count.value;
    uint index = (threadIdx.x + (blockIdx.x * 4u));
    if ((index >= count_1)) {
        return;
    }
    uint base = (4u + (index * 12u));
    local = uint((index * 3u));
    uint _e19 = local;
    uint a_2 = asuint(input.Load(_e19*4));
    local_1 = uint(((index * 3u) + 1u));
    uint _e29 = local_1;
    uint b_2 = asuint(input.Load(_e29*4));
    local_2 = uint(((index * 3u) + 2u));
    uint _e38 = local_2;
    uint c_2 = asuint(input.Load(_e38*4));
    output.Store(base*4, asuint((((max(max(((a_2 & 65535u) ^ 32768u), ((b_2 & 65535u) ^ 32768u)), ((c_2 & 65535u) ^ 32768u)) ^ 32768u) & 65535u) | (((max(max((((a_2 >> 16u) & 65535u) ^ 32768u), (((b_2 >> 16u) & 65535u) ^ 32768u)), (((c_2 >> 16u) & 65535u) ^ 32768u)) ^ 32768u) & 65535u) << 16u))));
    local_3 = uint((base + 1u));
    uint _e103 = local_3;
    output.Store(_e103*4, asuint((((min(min(((a_2 & 65535u) ^ 32768u), ((b_2 & 65535u) ^ 32768u)), ((c_2 & 65535u) ^ 32768u)) ^ 32768u) & 65535u) | (((min(min((((a_2 >> 16u) & 65535u) ^ 32768u), (((b_2 >> 16u) & 65535u) ^ 32768u)), (((c_2 >> 16u) & 65535u) ^ 32768u)) ^ 32768u) & 65535u) << 16u))));
    const uint _e105 = maximum(a_2, b_2, c_2);
    local_4 = uint((base + 2u));
    uint _e110 = local_4;
    output.Store(_e110*4, asuint(_e105));
    const uint _e112 = minimum(a_2, b_2, c_2);
    local_5 = uint((base + 3u));
    uint _e117 = local_5;
    output.Store(_e117*4, asuint(_e112));
    counter = 0u;
    uint _e121 = counter;
    counter = (_e121 + uint(int(1)));
    const uint _e130 = repeat_lane(asint(asuint(asint(asuint(int(_e121)) * asuint(int(3)))) - asuint(int(11))));
    uint _e133 = counter;
    counter = (_e133 + uint(int(1)));
    const uint _e141 = repeat_lane(asint(asuint(naga_neg(int(2))) - asuint(asint(asuint(int(_e133)) * asuint(int(2))))));
    uint _e142 = counter;
    counter = (_e142 + uint(int(1)));
    const uint _e151 = repeat_lane(asint(asuint(asint(asuint(int(_e142)) * asuint(int(5)))) - asuint(int(12))));
    local_6 = uint((base + 4u));
    uint _e184 = local_6;
    output.Store(_e184*4, asuint((((max(max(((_e130 & 65535u) ^ 32768u), ((_e141 & 65535u) ^ 32768u)), ((_e151 & 65535u) ^ 32768u)) ^ 32768u) & 65535u) | (((max(max((((_e130 >> 16u) & 65535u) ^ 32768u), (((_e141 >> 16u) & 65535u) ^ 32768u)), (((_e151 >> 16u) & 65535u) ^ 32768u)) ^ 32768u) & 65535u) << 16u))));
    uint _e186 = counter;
    local_7 = uint((base + 6u));
    uint _e191 = local_7;
    output.Store(_e191*4, asuint(_e186));
    counter = 0u;
    uint _e194 = counter;
    counter = (_e194 + uint(int(1)));
    const uint _e203 = repeat_lane(asint(asuint(asint(asuint(int(_e194)) * asuint(int(3)))) - asuint(int(11))));
    uint _e206 = counter;
    counter = (_e206 + uint(int(1)));
    const uint _e214 = repeat_lane(asint(asuint(naga_neg(int(2))) - asuint(asint(asuint(int(_e206)) * asuint(int(2))))));
    uint _e215 = counter;
    counter = (_e215 + uint(int(1)));
    const uint _e224 = repeat_lane(asint(asuint(asint(asuint(int(_e215)) * asuint(int(5)))) - asuint(int(12))));
    local_8 = uint((base + 5u));
    uint _e257 = local_8;
    output.Store(_e257*4, asuint((((min(min(((_e203 & 65535u) ^ 32768u), ((_e214 & 65535u) ^ 32768u)), ((_e224 & 65535u) ^ 32768u)) ^ 32768u) & 65535u) | (((min(min((((_e203 >> 16u) & 65535u) ^ 32768u), (((_e214 >> 16u) & 65535u) ^ 32768u)), (((_e224 >> 16u) & 65535u) ^ 32768u)) ^ 32768u) & 65535u) << 16u))));
    uint _e259 = counter;
    local_9 = uint((base + 7u));
    uint _e264 = local_9;
    output.Store(_e264*4, asuint(_e259));
    cursor = (index * 3u);
    uint _e269 = cursor;
    cursor = (_e269 + uint(int(1)));
    uint _e274 = asuint(input.Load(_e269*4));
    uint _e275 = cursor;
    cursor = (_e275 + uint(int(1)));
    uint _e280 = asuint(input.Load(_e275*4));
    uint _e281 = cursor;
    cursor = (_e281 + uint(int(1)));
    uint _e286 = asuint(input.Load(_e281*4));
    local_10 = uint((base + 8u));
    uint _e319 = local_10;
    output.Store(_e319*4, asuint((((max(max(((_e274 & 65535u) ^ 32768u), ((_e280 & 65535u) ^ 32768u)), ((_e286 & 65535u) ^ 32768u)) ^ 32768u) & 65535u) | (((max(max((((_e274 >> 16u) & 65535u) ^ 32768u), (((_e280 >> 16u) & 65535u) ^ 32768u)), (((_e286 >> 16u) & 65535u) ^ 32768u)) ^ 32768u) & 65535u) << 16u))));
    cursor = (index * 3u);
    uint _e323 = cursor;
    cursor = (_e323 + uint(int(1)));
    uint _e328 = asuint(input.Load(_e323*4));
    uint _e329 = cursor;
    cursor = (_e329 + uint(int(1)));
    uint _e334 = asuint(input.Load(_e329*4));
    uint _e335 = cursor;
    cursor = (_e335 + uint(int(1)));
    uint _e340 = asuint(input.Load(_e335*4));
    local_11 = uint((base + 9u));
    uint _e373 = local_11;
    output.Store(_e373*4, asuint((((min(min(((_e328 & 65535u) ^ 32768u), ((_e334 & 65535u) ^ 32768u)), ((_e340 & 65535u) ^ 32768u)) ^ 32768u) & 65535u) | (((min(min((((_e328 >> 16u) & 65535u) ^ 32768u), (((_e334 >> 16u) & 65535u) ^ 32768u)), (((_e340 >> 16u) & 65535u) ^ 32768u)) ^ 32768u) & 65535u) << 16u))));
    uint _e375 = cursor;
    local_12 = uint((base + 10u));
    uint _e380 = local_12;
    output.Store(_e380*4, asuint(_e375));
    bool _e414 = ((((min(min(((4294967295u & 65535u) ^ 32768u), ((196611u & 65535u) ^ 32768u)), ((458759u & 65535u) ^ 32768u)) ^ 32768u) & 65535u) | (((min(min((((4294967295u >> 16u) & 65535u) ^ 32768u), (((196611u >> 16u) & 65535u) ^ 32768u)), (((458759u >> 16u) & 65535u) ^ 32768u)) ^ 32768u) & 65535u) << 16u)) == 4294967295u);
    local_14 = _e414;
    if (_e414) {
        local_14 = ((((max(max(((4294967295u & 65535u) ^ 32768u), ((196611u & 65535u) ^ 32768u)), ((458759u & 65535u) ^ 32768u)) ^ 32768u) & 65535u) | (((max(max((((4294967295u >> 16u) & 65535u) ^ 32768u), (((196611u >> 16u) & 65535u) ^ 32768u)), (((458759u >> 16u) & 65535u) ^ 32768u)) ^ 32768u) & 65535u) << 16u)) == 458759u);
    }
    bool _e449 = local_14;
    local_13 = uint((base + 11u));
    uint _e455 = local_13;
    output.Store(_e455*4, asuint(uint(_e449)));
}
