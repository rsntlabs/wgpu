struct type_2 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);
cbuffer count : register(b2) { type_2 count; }

uint maximum(uint a, uint b)
{
    return (((max(max(((a & 65535u) ^ 32768u), ((b & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(max((((a >> 16u) & 65535u) ^ 32768u), (((b >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
}

uint minimum(uint a_1, uint b_1)
{
    return (((max(min(((a_1 & 65535u) ^ 32768u), ((b_1 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(min((((a_1 >> 16u) & 65535u) ^ 32768u), (((b_1 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
}

[numthreads(4, 1, 1)]
void select_relu(uint3 threadIdx : SV_GroupThreadID, uint3 blockIdx : SV_GroupID)
{
    uint local = (uint)0;
    uint local_1 = (uint)0;
    uint local_2 = (uint)0;
    uint local_3 = (uint)0;
    uint local_4 = (uint)0;
    uint counter = (uint)0;
    uint local_5 = (uint)0;
    uint local_6 = (uint)0;
    uint local_7 = (uint)0;
    uint local_8 = (uint)0;
    uint local_9 = (uint)0;
    uint local_10 = (uint)0;
    uint local_11 = (uint)0;
    uint local_12 = (uint)0;
    uint cursor = (uint)0;
    uint local_13 = (uint)0;
    uint local_14 = (uint)0;
    uint local_15 = (uint)0;
    uint local_16 = (uint)0;
    bool local_17 = (bool)0;

    uint count_1 = count.value;
    uint index = (threadIdx.x + (blockIdx.x * 4u));
    if ((index >= count_1)) {
        return;
    }
    uint base = (4u + (index * 12u));
    local = uint((index * 2u));
    uint _e19 = local;
    uint a_2 = asuint(input.Load(_e19*4));
    local_1 = uint(((index * 2u) + 1u));
    uint _e29 = local_1;
    uint b_2 = asuint(input.Load(_e29*4));
    output.Store(base*4, asuint((((max(max(((a_2 & 65535u) ^ 32768u), ((b_2 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(max((((a_2 >> 16u) & 65535u) ^ 32768u), (((b_2 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u))));
    local_2 = uint((base + 1u));
    uint _e84 = local_2;
    output.Store(_e84*4, asuint((((max(min(((a_2 & 65535u) ^ 32768u), ((b_2 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(min((((a_2 >> 16u) & 65535u) ^ 32768u), (((b_2 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u))));
    const uint _e86 = maximum(a_2, b_2);
    local_3 = uint((base + 2u));
    uint _e91 = local_3;
    output.Store(_e91*4, asuint(_e86));
    const uint _e93 = minimum(a_2, b_2);
    local_4 = uint((base + 3u));
    uint _e98 = local_4;
    output.Store(_e98*4, asuint(_e93));
    counter = 0u;
    uint _e102 = counter;
    counter = (_e102 + uint(int(1)));
    local_6 = (((_e102 * 3u) + 1u) * 65537u);
    uint _e113 = local_6;
    uint _e114 = counter;
    counter = (_e114 + uint(int(1)));
    local_7 = ((10u - (_e114 * 2u)) * 65537u);
    uint _e125 = local_7;
    local_5 = uint((base + 4u));
    uint _e153 = local_5;
    output.Store(_e153*4, asuint((((max(max(((_e113 & 65535u) ^ 32768u), ((_e125 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(max((((_e113 >> 16u) & 65535u) ^ 32768u), (((_e125 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u))));
    uint _e155 = counter;
    local_8 = uint((base + 6u));
    uint _e160 = local_8;
    output.Store(_e160*4, asuint(_e155));
    counter = 0u;
    uint _e163 = counter;
    counter = (_e163 + uint(int(1)));
    local_10 = (((_e163 * 3u) + 1u) * 65537u);
    uint _e174 = local_10;
    uint _e175 = counter;
    counter = (_e175 + uint(int(1)));
    local_11 = ((10u - (_e175 * 2u)) * 65537u);
    uint _e186 = local_11;
    local_9 = uint((base + 5u));
    uint _e214 = local_9;
    output.Store(_e214*4, asuint((((max(min(((_e174 & 65535u) ^ 32768u), ((_e186 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(min((((_e174 >> 16u) & 65535u) ^ 32768u), (((_e186 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u))));
    uint _e216 = counter;
    local_12 = uint((base + 7u));
    uint _e221 = local_12;
    output.Store(_e221*4, asuint(_e216));
    cursor = (index * 2u);
    uint _e226 = cursor;
    cursor = (_e226 + uint(int(1)));
    uint _e231 = asuint(input.Load(_e226*4));
    uint _e232 = cursor;
    cursor = (_e232 + uint(int(1)));
    uint _e237 = asuint(input.Load(_e232*4));
    local_13 = uint((base + 8u));
    uint _e265 = local_13;
    output.Store(_e265*4, asuint((((max(max(((_e231 & 65535u) ^ 32768u), ((_e237 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(max((((_e231 >> 16u) & 65535u) ^ 32768u), (((_e237 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u))));
    cursor = (index * 2u);
    uint _e269 = cursor;
    cursor = (_e269 + uint(int(1)));
    uint _e274 = asuint(input.Load(_e269*4));
    uint _e275 = cursor;
    cursor = (_e275 + uint(int(1)));
    uint _e280 = asuint(input.Load(_e275*4));
    local_14 = uint((base + 9u));
    uint _e308 = local_14;
    output.Store(_e308*4, asuint((((max(min(((_e274 & 65535u) ^ 32768u), ((_e280 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(min((((_e274 >> 16u) & 65535u) ^ 32768u), (((_e280 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u))));
    uint _e310 = cursor;
    local_15 = uint((base + 10u));
    uint _e315 = local_15;
    output.Store(_e315*4, asuint(_e310));
    bool _e343 = ((((max(min(((4294967295u & 65535u) ^ 32768u), ((458759u & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(min((((4294967295u >> 16u) & 65535u) ^ 32768u), (((458759u >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u)) == 0u);
    local_17 = _e343;
    if (_e343) {
        local_17 = ((((max(max(((4294967295u & 65535u) ^ 32768u), ((458759u & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(max((((4294967295u >> 16u) & 65535u) ^ 32768u), (((458759u >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u)) == 458759u);
    }
    bool _e372 = local_17;
    local_16 = uint((base + 11u));
    uint _e378 = local_16;
    output.Store(_e378*4, asuint(uint(_e372)));
}
