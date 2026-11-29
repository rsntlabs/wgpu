struct type_2 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);
cbuffer count : register(b2) { type_2 count; }

uint maximum(uint a, uint b, uint c)
{
    return (((max(max(max(((a & 65535u) ^ 32768u), ((b & 65535u) ^ 32768u)), ((c & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(max(max((((a >> 16u) & 65535u) ^ 32768u), (((b >> 16u) & 65535u) ^ 32768u)), (((c >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
}

uint minimum(uint a_1, uint b_1, uint c_1)
{
    return (((max(min(min(((a_1 & 65535u) ^ 32768u), ((b_1 & 65535u) ^ 32768u)), ((c_1 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(min(min((((a_1 >> 16u) & 65535u) ^ 32768u), (((b_1 >> 16u) & 65535u) ^ 32768u)), (((c_1 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
}

[numthreads(4, 1, 1)]
void select_relu(uint3 threadIdx : SV_GroupThreadID, uint3 blockIdx : SV_GroupID)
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
    uint local_10 = (uint)0;
    uint local_11 = (uint)0;
    uint local_12 = (uint)0;
    uint local_13 = (uint)0;
    uint local_14 = (uint)0;
    uint local_15 = (uint)0;
    uint cursor = (uint)0;
    uint local_16 = (uint)0;
    uint local_17 = (uint)0;
    uint local_18 = (uint)0;
    uint local_19 = (uint)0;
    bool local_20 = (bool)0;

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
    output.Store(base*4, asuint((((max(max(max(((a_2 & 65535u) ^ 32768u), ((b_2 & 65535u) ^ 32768u)), ((c_2 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(max(max((((a_2 >> 16u) & 65535u) ^ 32768u), (((b_2 >> 16u) & 65535u) ^ 32768u)), (((c_2 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u))));
    local_3 = uint((base + 1u));
    uint _e107 = local_3;
    output.Store(_e107*4, asuint((((max(min(min(((a_2 & 65535u) ^ 32768u), ((b_2 & 65535u) ^ 32768u)), ((c_2 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(min(min((((a_2 >> 16u) & 65535u) ^ 32768u), (((b_2 >> 16u) & 65535u) ^ 32768u)), (((c_2 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u))));
    const uint _e109 = maximum(a_2, b_2, c_2);
    local_4 = uint((base + 2u));
    uint _e114 = local_4;
    output.Store(_e114*4, asuint(_e109));
    const uint _e116 = minimum(a_2, b_2, c_2);
    local_5 = uint((base + 3u));
    uint _e121 = local_5;
    output.Store(_e121*4, asuint(_e116));
    counter = 0u;
    uint _e125 = counter;
    counter = (_e125 + uint(int(1)));
    local_7 = (((_e125 * 3u) + 1u) * 65537u);
    uint _e136 = local_7;
    uint _e137 = counter;
    counter = (_e137 + uint(int(1)));
    local_8 = ((10u - (_e137 * 2u)) * 65537u);
    uint _e148 = local_8;
    uint _e149 = counter;
    counter = (_e149 + uint(int(1)));
    local_9 = (((_e149 * 5u) + 2u) * 65537u);
    uint _e160 = local_9;
    local_6 = uint((base + 4u));
    uint _e195 = local_6;
    output.Store(_e195*4, asuint((((max(max(max(((_e136 & 65535u) ^ 32768u), ((_e148 & 65535u) ^ 32768u)), ((_e160 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(max(max((((_e136 >> 16u) & 65535u) ^ 32768u), (((_e148 >> 16u) & 65535u) ^ 32768u)), (((_e160 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u))));
    uint _e197 = counter;
    local_10 = uint((base + 6u));
    uint _e202 = local_10;
    output.Store(_e202*4, asuint(_e197));
    counter = 0u;
    uint _e205 = counter;
    counter = (_e205 + uint(int(1)));
    local_12 = (((_e205 * 3u) + 1u) * 65537u);
    uint _e216 = local_12;
    uint _e217 = counter;
    counter = (_e217 + uint(int(1)));
    local_13 = ((10u - (_e217 * 2u)) * 65537u);
    uint _e228 = local_13;
    uint _e229 = counter;
    counter = (_e229 + uint(int(1)));
    local_14 = (((_e229 * 5u) + 2u) * 65537u);
    uint _e240 = local_14;
    local_11 = uint((base + 5u));
    uint _e275 = local_11;
    output.Store(_e275*4, asuint((((max(min(min(((_e216 & 65535u) ^ 32768u), ((_e228 & 65535u) ^ 32768u)), ((_e240 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(min(min((((_e216 >> 16u) & 65535u) ^ 32768u), (((_e228 >> 16u) & 65535u) ^ 32768u)), (((_e240 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u))));
    uint _e277 = counter;
    local_15 = uint((base + 7u));
    uint _e282 = local_15;
    output.Store(_e282*4, asuint(_e277));
    cursor = (index * 3u);
    uint _e287 = cursor;
    cursor = (_e287 + uint(int(1)));
    uint _e292 = asuint(input.Load(_e287*4));
    uint _e293 = cursor;
    cursor = (_e293 + uint(int(1)));
    uint _e298 = asuint(input.Load(_e293*4));
    uint _e299 = cursor;
    cursor = (_e299 + uint(int(1)));
    uint _e304 = asuint(input.Load(_e299*4));
    local_16 = uint((base + 8u));
    uint _e339 = local_16;
    output.Store(_e339*4, asuint((((max(max(max(((_e292 & 65535u) ^ 32768u), ((_e298 & 65535u) ^ 32768u)), ((_e304 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(max(max((((_e292 >> 16u) & 65535u) ^ 32768u), (((_e298 >> 16u) & 65535u) ^ 32768u)), (((_e304 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u))));
    cursor = (index * 3u);
    uint _e343 = cursor;
    cursor = (_e343 + uint(int(1)));
    uint _e348 = asuint(input.Load(_e343*4));
    uint _e349 = cursor;
    cursor = (_e349 + uint(int(1)));
    uint _e354 = asuint(input.Load(_e349*4));
    uint _e355 = cursor;
    cursor = (_e355 + uint(int(1)));
    uint _e360 = asuint(input.Load(_e355*4));
    local_17 = uint((base + 9u));
    uint _e395 = local_17;
    output.Store(_e395*4, asuint((((max(min(min(((_e348 & 65535u) ^ 32768u), ((_e354 & 65535u) ^ 32768u)), ((_e360 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(min(min((((_e348 >> 16u) & 65535u) ^ 32768u), (((_e354 >> 16u) & 65535u) ^ 32768u)), (((_e360 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u))));
    uint _e397 = cursor;
    local_18 = uint((base + 10u));
    uint _e402 = local_18;
    output.Store(_e402*4, asuint(_e397));
    bool _e438 = ((((max(min(min(((4294967295u & 65535u) ^ 32768u), ((196611u & 65535u) ^ 32768u)), ((458759u & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(min(min((((4294967295u >> 16u) & 65535u) ^ 32768u), (((196611u >> 16u) & 65535u) ^ 32768u)), (((458759u >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u)) == 0u);
    local_20 = _e438;
    if (_e438) {
        local_20 = ((((max(max(max(((4294967295u & 65535u) ^ 32768u), ((196611u & 65535u) ^ 32768u)), ((458759u & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(max(max((((4294967295u >> 16u) & 65535u) ^ 32768u), (((196611u >> 16u) & 65535u) ^ 32768u)), (((458759u >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u)) == 458759u);
    }
    bool _e475 = local_20;
    local_19 = uint((base + 11u));
    uint _e481 = local_19;
    output.Store(_e481*4, asuint(uint(_e475)));
}
