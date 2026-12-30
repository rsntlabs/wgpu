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
    output.Store(base*4, asuint((((max(max(max(((a_2 & 65535u) ^ 32768u), ((b_2 & 65535u) ^ 32768u)), ((c_2 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(max(max((((a_2 >> 16u) & 65535u) ^ 32768u), (((b_2 >> 16u) & 65535u) ^ 32768u)), (((c_2 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u))));
    output.Store(uint((base + 1u))*4, asuint((((max(min(min(((a_2 & 65535u) ^ 32768u), ((b_2 & 65535u) ^ 32768u)), ((c_2 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(min(min((((a_2 >> 16u) & 65535u) ^ 32768u), (((b_2 >> 16u) & 65535u) ^ 32768u)), (((c_2 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u))));
    const uint _e101 = maximum(a_2, b_2, c_2);
    output.Store(uint((base + 2u))*4, asuint(_e101));
    const uint _e106 = minimum(a_2, b_2, c_2);
    output.Store(uint((base + 3u))*4, asuint(_e106));
    counter = 0u;
    uint _e113 = counter;
    counter = (_e113 + uint(int(1)));
    uint _e122 = (((_e113 * 3u) + 1u) * 65537u);
    uint _e123 = counter;
    counter = (_e123 + uint(int(1)));
    uint _e132 = ((10u - (_e123 * 2u)) * 65537u);
    uint _e133 = counter;
    counter = (_e133 + uint(int(1)));
    uint _e142 = (((_e133 * 5u) + 2u) * 65537u);
    output.Store(uint((base + 4u))*4, asuint((((max(max(max(((_e122 & 65535u) ^ 32768u), ((_e132 & 65535u) ^ 32768u)), ((_e142 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(max(max((((_e122 >> 16u) & 65535u) ^ 32768u), (((_e132 >> 16u) & 65535u) ^ 32768u)), (((_e142 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u))));
    uint _e177 = counter;
    output.Store(uint((base + 6u))*4, asuint(_e177));
    counter = 0u;
    uint _e183 = counter;
    counter = (_e183 + uint(int(1)));
    uint _e192 = (((_e183 * 3u) + 1u) * 65537u);
    uint _e193 = counter;
    counter = (_e193 + uint(int(1)));
    uint _e202 = ((10u - (_e193 * 2u)) * 65537u);
    uint _e203 = counter;
    counter = (_e203 + uint(int(1)));
    uint _e212 = (((_e203 * 5u) + 2u) * 65537u);
    output.Store(uint((base + 5u))*4, asuint((((max(min(min(((_e192 & 65535u) ^ 32768u), ((_e202 & 65535u) ^ 32768u)), ((_e212 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(min(min((((_e192 >> 16u) & 65535u) ^ 32768u), (((_e202 >> 16u) & 65535u) ^ 32768u)), (((_e212 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u))));
    uint _e247 = counter;
    output.Store(uint((base + 7u))*4, asuint(_e247));
    cursor = (index * 3u);
    uint _e255 = cursor;
    cursor = (_e255 + uint(int(1)));
    uint _e260 = asuint(input.Load(_e255*4));
    uint _e261 = cursor;
    cursor = (_e261 + uint(int(1)));
    uint _e266 = asuint(input.Load(_e261*4));
    uint _e267 = cursor;
    cursor = (_e267 + uint(int(1)));
    uint _e272 = asuint(input.Load(_e267*4));
    output.Store(uint((base + 8u))*4, asuint((((max(max(max(((_e260 & 65535u) ^ 32768u), ((_e266 & 65535u) ^ 32768u)), ((_e272 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(max(max((((_e260 >> 16u) & 65535u) ^ 32768u), (((_e266 >> 16u) & 65535u) ^ 32768u)), (((_e272 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u))));
    cursor = (index * 3u);
    uint _e309 = cursor;
    cursor = (_e309 + uint(int(1)));
    uint _e314 = asuint(input.Load(_e309*4));
    uint _e315 = cursor;
    cursor = (_e315 + uint(int(1)));
    uint _e320 = asuint(input.Load(_e315*4));
    uint _e321 = cursor;
    cursor = (_e321 + uint(int(1)));
    uint _e326 = asuint(input.Load(_e321*4));
    output.Store(uint((base + 9u))*4, asuint((((max(min(min(((_e314 & 65535u) ^ 32768u), ((_e320 & 65535u) ^ 32768u)), ((_e326 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(min(min((((_e314 >> 16u) & 65535u) ^ 32768u), (((_e320 >> 16u) & 65535u) ^ 32768u)), (((_e326 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u))));
    uint _e361 = cursor;
    output.Store(uint((base + 10u))*4, asuint(_e361));
    bool _e400 = ((((max(min(min(((4294967295u & 65535u) ^ 32768u), ((196611u & 65535u) ^ 32768u)), ((458759u & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(min(min((((4294967295u >> 16u) & 65535u) ^ 32768u), (((196611u >> 16u) & 65535u) ^ 32768u)), (((458759u >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u)) == 0u);
    local = _e400;
    if (_e400) {
        local = ((((max(max(max(((4294967295u & 65535u) ^ 32768u), ((196611u & 65535u) ^ 32768u)), ((458759u & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(max(max((((4294967295u >> 16u) & 65535u) ^ 32768u), (((196611u >> 16u) & 65535u) ^ 32768u)), (((458759u >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u)) == 458759u);
    }
    bool _e437 = local;
    output.Store(uint((base + 11u))*4, asuint(uint(_e437)));
}
