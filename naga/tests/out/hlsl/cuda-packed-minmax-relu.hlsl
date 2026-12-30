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
    uint counter = (uint)0;
    uint cursor = (uint)0;
    bool local = (bool)0;

    uint count_1 = count.value;
    uint index = (threadIdx.x + (blockIdx.x * 4u));
    if ((index >= count_1)) {
        return;
    }
    uint base = (4u + (index * 12u));
    uint a_2 = asuint(input.Load(uint((index * 2u))*4));
    uint b_2 = asuint(input.Load(uint(((index * 2u) + 1u))*4));
    output.Store(base*4, asuint((((max(max(((a_2 & 65535u) ^ 32768u), ((b_2 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(max((((a_2 >> 16u) & 65535u) ^ 32768u), (((b_2 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u))));
    output.Store(uint((base + 1u))*4, asuint((((max(min(((a_2 & 65535u) ^ 32768u), ((b_2 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(min((((a_2 >> 16u) & 65535u) ^ 32768u), (((b_2 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u))));
    const uint _e80 = maximum(a_2, b_2);
    output.Store(uint((base + 2u))*4, asuint(_e80));
    const uint _e85 = minimum(a_2, b_2);
    output.Store(uint((base + 3u))*4, asuint(_e85));
    counter = 0u;
    uint _e92 = counter;
    counter = (_e92 + uint(int(1)));
    uint _e101 = (((_e92 * 3u) + 1u) * 65537u);
    uint _e102 = counter;
    counter = (_e102 + uint(int(1)));
    uint _e111 = ((10u - (_e102 * 2u)) * 65537u);
    output.Store(uint((base + 4u))*4, asuint((((max(max(((_e101 & 65535u) ^ 32768u), ((_e111 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(max((((_e101 >> 16u) & 65535u) ^ 32768u), (((_e111 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u))));
    uint _e139 = counter;
    output.Store(uint((base + 6u))*4, asuint(_e139));
    counter = 0u;
    uint _e145 = counter;
    counter = (_e145 + uint(int(1)));
    uint _e154 = (((_e145 * 3u) + 1u) * 65537u);
    uint _e155 = counter;
    counter = (_e155 + uint(int(1)));
    uint _e164 = ((10u - (_e155 * 2u)) * 65537u);
    output.Store(uint((base + 5u))*4, asuint((((max(min(((_e154 & 65535u) ^ 32768u), ((_e164 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(min((((_e154 >> 16u) & 65535u) ^ 32768u), (((_e164 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u))));
    uint _e192 = counter;
    output.Store(uint((base + 7u))*4, asuint(_e192));
    cursor = (index * 2u);
    uint _e200 = cursor;
    cursor = (_e200 + uint(int(1)));
    uint _e205 = asuint(input.Load(_e200*4));
    uint _e206 = cursor;
    cursor = (_e206 + uint(int(1)));
    uint _e211 = asuint(input.Load(_e206*4));
    output.Store(uint((base + 8u))*4, asuint((((max(max(((_e205 & 65535u) ^ 32768u), ((_e211 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(max((((_e205 >> 16u) & 65535u) ^ 32768u), (((_e211 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u))));
    cursor = (index * 2u);
    uint _e241 = cursor;
    cursor = (_e241 + uint(int(1)));
    uint _e246 = asuint(input.Load(_e241*4));
    uint _e247 = cursor;
    cursor = (_e247 + uint(int(1)));
    uint _e252 = asuint(input.Load(_e247*4));
    output.Store(uint((base + 9u))*4, asuint((((max(min(((_e246 & 65535u) ^ 32768u), ((_e252 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(min((((_e246 >> 16u) & 65535u) ^ 32768u), (((_e252 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u))));
    uint _e280 = cursor;
    output.Store(uint((base + 10u))*4, asuint(_e280));
    bool _e311 = ((((max(min(((4294967295u & 65535u) ^ 32768u), ((458759u & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(min((((4294967295u >> 16u) & 65535u) ^ 32768u), (((458759u >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u)) == 0u);
    local = _e311;
    if (_e311) {
        local = ((((max(max(((4294967295u & 65535u) ^ 32768u), ((458759u & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(max((((4294967295u >> 16u) & 65535u) ^ 32768u), (((458759u >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u)) == 458759u);
    }
    bool _e340 = local;
    output.Store(uint((base + 11u))*4, asuint(uint(_e340)));
}
