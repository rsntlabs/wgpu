struct type_2 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);
cbuffer tiles : register(b2) { type_2 tiles; }
cbuffer enabled_1 : register(b3) { type_2 enabled_1; }
groupshared uint tile[4];
groupshared uint staged[4];

void synchronize(uint enabled)
{
    if (!((enabled != 0u))) {
        return;
    }
    DeviceMemoryBarrierWithGroupSync();
    GroupMemoryBarrierWithGroupSync();
    return;
}

uint naga_mod(uint lhs, uint rhs) {
    return lhs % (rhs == 0u ? 1u : rhs);
}

[numthreads(4, 1, 1)]
void exchange_tiles(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID, uint local_invocation_index : SV_GroupIndex)
{
    [loop]
    for (uint zero_flat_index = local_invocation_index; zero_flat_index < 4u; zero_flat_index += 4u) {
        uint zero_index = zero_flat_index;
        tile[zero_index] = (uint)0;
    }
    [loop]
    for (uint zero_flat_index_1 = local_invocation_index; zero_flat_index_1 < 4u; zero_flat_index_1 += 4u) {
        uint zero_index_1 = zero_flat_index_1;
        staged[zero_index_1] = (uint)0;
    }
    GroupMemoryBarrierWithGroupSync();
    uint local = (uint)0;
    uint neighbor = (uint)0;
    uint local_1 = (uint)0;

    uint tiles_1 = tiles.value;
    uint enabled_2 = enabled_1.value;
    if (!((enabled_2 != 0u))) {
        return;
    }
    if ((blockIdx.x >= tiles_1)) {
        return;
    }
    uint lane = threadIdx.x;
    uint base = (blockIdx.x * 4u);
    local = uint((base + lane));
    uint _e20 = local;
    uint _e23 = asuint(input.Load(_e20*4));
    tile[min(uint(lane), 3u)] = _e23;
    DeviceMemoryBarrierWithGroupSync();
    GroupMemoryBarrierWithGroupSync();
    uint _e31 = tile[min(uint(naga_mod((lane + 1u), 4u)), 3u)];
    neighbor = _e31;
    uint _e33 = neighbor;
    staged[min(uint(lane), 3u)] = _e33;
    uint remaining = ((tiles_1 - blockIdx.x) - 1u);
    synchronize(remaining);
    if ((remaining != 0u)) {
        uint _e47 = staged[min(uint(naga_mod((lane + 1u), 4u)), 3u)];
        neighbor = _e47;
    }
    uint _e48 = neighbor;
    local_1 = uint(((4u + base) + lane));
    uint _e54 = local_1;
    output.Store(_e54*4, asuint(_e48));
}
