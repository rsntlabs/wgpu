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
    uint local_1 = (uint)0;

    uint lane = (uint(value) & 65535u);
    local_1 = 16u;
    uint _e6 = local_1;
    return ((lane << _e6) | lane);
}

int naga_neg(int val) {
    return asint(-asuint(val));
}

[numthreads(4, 1, 1)]
void select_minmax(uint3 threadIdx : SV_GroupThreadID, uint3 blockIdx : SV_GroupID)
{
    uint counter = (uint)0;
    uint cursor = (uint)0;
    bool local = (bool)0;

    uint count_1 = count.value;
    uint index = (threadIdx.x + (blockIdx.x * 4u));
    if ((index >= count_1)) {
        return;
    }
    uint base = (4u + (index * 12u));
    uint a_2 = asuint(input.Load(uint((index * 3u))*4));
    uint b_2 = asuint(input.Load(uint(((index * 3u) + 1u))*4));
    uint c_2 = asuint(input.Load(uint(((index * 3u) + 2u))*4));
    output.Store(base*4, asuint((((max(max(((a_2 & 65535u) ^ 32768u), ((b_2 & 65535u) ^ 32768u)), ((c_2 & 65535u) ^ 32768u)) ^ 32768u) & 65535u) | (((max(max((((a_2 >> 16u) & 65535u) ^ 32768u), (((b_2 >> 16u) & 65535u) ^ 32768u)), (((c_2 >> 16u) & 65535u) ^ 32768u)) ^ 32768u) & 65535u) << 16u))));
    output.Store(uint((base + 1u))*4, asuint((((min(min(((a_2 & 65535u) ^ 32768u), ((b_2 & 65535u) ^ 32768u)), ((c_2 & 65535u) ^ 32768u)) ^ 32768u) & 65535u) | (((min(min((((a_2 >> 16u) & 65535u) ^ 32768u), (((b_2 >> 16u) & 65535u) ^ 32768u)), (((c_2 >> 16u) & 65535u) ^ 32768u)) ^ 32768u) & 65535u) << 16u))));
    const uint _e97 = maximum(a_2, b_2, c_2);
    output.Store(uint((base + 2u))*4, asuint(_e97));
    const uint _e102 = minimum(a_2, b_2, c_2);
    output.Store(uint((base + 3u))*4, asuint(_e102));
    counter = 0u;
    uint _e109 = counter;
    counter = (_e109 + uint(int(1)));
    const uint _e118 = repeat_lane(asint(asuint(asint(asuint(int(_e109)) * asuint(int(3)))) - asuint(int(11))));
    uint _e121 = counter;
    counter = (_e121 + uint(int(1)));
    const uint _e129 = repeat_lane(asint(asuint(naga_neg(int(2))) - asuint(asint(asuint(int(_e121)) * asuint(int(2))))));
    uint _e130 = counter;
    counter = (_e130 + uint(int(1)));
    const uint _e139 = repeat_lane(asint(asuint(asint(asuint(int(_e130)) * asuint(int(5)))) - asuint(int(12))));
    output.Store(uint((base + 4u))*4, asuint((((max(max(((_e118 & 65535u) ^ 32768u), ((_e129 & 65535u) ^ 32768u)), ((_e139 & 65535u) ^ 32768u)) ^ 32768u) & 65535u) | (((max(max((((_e118 >> 16u) & 65535u) ^ 32768u), (((_e129 >> 16u) & 65535u) ^ 32768u)), (((_e139 >> 16u) & 65535u) ^ 32768u)) ^ 32768u) & 65535u) << 16u))));
    uint _e172 = counter;
    output.Store(uint((base + 6u))*4, asuint(_e172));
    counter = 0u;
    uint _e178 = counter;
    counter = (_e178 + uint(int(1)));
    const uint _e187 = repeat_lane(asint(asuint(asint(asuint(int(_e178)) * asuint(int(3)))) - asuint(int(11))));
    uint _e190 = counter;
    counter = (_e190 + uint(int(1)));
    const uint _e198 = repeat_lane(asint(asuint(naga_neg(int(2))) - asuint(asint(asuint(int(_e190)) * asuint(int(2))))));
    uint _e199 = counter;
    counter = (_e199 + uint(int(1)));
    const uint _e208 = repeat_lane(asint(asuint(asint(asuint(int(_e199)) * asuint(int(5)))) - asuint(int(12))));
    output.Store(uint((base + 5u))*4, asuint((((min(min(((_e187 & 65535u) ^ 32768u), ((_e198 & 65535u) ^ 32768u)), ((_e208 & 65535u) ^ 32768u)) ^ 32768u) & 65535u) | (((min(min((((_e187 >> 16u) & 65535u) ^ 32768u), (((_e198 >> 16u) & 65535u) ^ 32768u)), (((_e208 >> 16u) & 65535u) ^ 32768u)) ^ 32768u) & 65535u) << 16u))));
    uint _e241 = counter;
    output.Store(uint((base + 7u))*4, asuint(_e241));
    cursor = (index * 3u);
    uint _e249 = cursor;
    cursor = (_e249 + uint(int(1)));
    uint _e254 = asuint(input.Load(_e249*4));
    uint _e255 = cursor;
    cursor = (_e255 + uint(int(1)));
    uint _e260 = asuint(input.Load(_e255*4));
    uint _e261 = cursor;
    cursor = (_e261 + uint(int(1)));
    uint _e266 = asuint(input.Load(_e261*4));
    output.Store(uint((base + 8u))*4, asuint((((max(max(((_e254 & 65535u) ^ 32768u), ((_e260 & 65535u) ^ 32768u)), ((_e266 & 65535u) ^ 32768u)) ^ 32768u) & 65535u) | (((max(max((((_e254 >> 16u) & 65535u) ^ 32768u), (((_e260 >> 16u) & 65535u) ^ 32768u)), (((_e266 >> 16u) & 65535u) ^ 32768u)) ^ 32768u) & 65535u) << 16u))));
    cursor = (index * 3u);
    uint _e301 = cursor;
    cursor = (_e301 + uint(int(1)));
    uint _e306 = asuint(input.Load(_e301*4));
    uint _e307 = cursor;
    cursor = (_e307 + uint(int(1)));
    uint _e312 = asuint(input.Load(_e307*4));
    uint _e313 = cursor;
    cursor = (_e313 + uint(int(1)));
    uint _e318 = asuint(input.Load(_e313*4));
    output.Store(uint((base + 9u))*4, asuint((((min(min(((_e306 & 65535u) ^ 32768u), ((_e312 & 65535u) ^ 32768u)), ((_e318 & 65535u) ^ 32768u)) ^ 32768u) & 65535u) | (((min(min((((_e306 >> 16u) & 65535u) ^ 32768u), (((_e312 >> 16u) & 65535u) ^ 32768u)), (((_e318 >> 16u) & 65535u) ^ 32768u)) ^ 32768u) & 65535u) << 16u))));
    uint _e351 = cursor;
    output.Store(uint((base + 10u))*4, asuint(_e351));
    bool _e388 = ((((min(min(((4294967295u & 65535u) ^ 32768u), ((196611u & 65535u) ^ 32768u)), ((458759u & 65535u) ^ 32768u)) ^ 32768u) & 65535u) | (((min(min((((4294967295u >> 16u) & 65535u) ^ 32768u), (((196611u >> 16u) & 65535u) ^ 32768u)), (((458759u >> 16u) & 65535u) ^ 32768u)) ^ 32768u) & 65535u) << 16u)) == 4294967295u);
    local = _e388;
    if (_e388) {
        local = ((((max(max(((4294967295u & 65535u) ^ 32768u), ((196611u & 65535u) ^ 32768u)), ((458759u & 65535u) ^ 32768u)) ^ 32768u) & 65535u) | (((max(max((((4294967295u >> 16u) & 65535u) ^ 32768u), (((196611u >> 16u) & 65535u) ^ 32768u)), (((458759u >> 16u) & 65535u) ^ 32768u)) ^ 32768u) & 65535u) << 16u)) == 458759u);
    }
    bool _e423 = local;
    output.Store(uint((base + 11u))*4, asuint(uint(_e423)));
}
