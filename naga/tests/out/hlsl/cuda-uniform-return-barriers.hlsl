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
    switch(enabled) {
        case 0u: {
            return;
        }
        default: {
            break;
        }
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
    switch(enabled_2) {
        case 0u: {
            return;
        }
        default: {
            break;
        }
    }
    if ((blockIdx.x >= tiles_1)) {
        return;
    }
    uint lane = threadIdx.x;
    uint base = (blockIdx.x * 4u);
    local = uint((base + lane));
    uint _e17 = local;
    uint _e20 = asuint(input.Load(_e17*4));
    tile[min(uint(lane), 3u)] = _e20;
    DeviceMemoryBarrierWithGroupSync();
    GroupMemoryBarrierWithGroupSync();
    uint _e28 = tile[min(uint(naga_mod((lane + 1u), 4u)), 3u)];
    neighbor = _e28;
    uint _e30 = neighbor;
    staged[min(uint(lane), 3u)] = _e30;
    uint remaining = ((tiles_1 - blockIdx.x) - 1u);
    synchronize(remaining);
    if ((remaining != 0u)) {
        uint _e44 = staged[min(uint(naga_mod((lane + 1u), 4u)), 3u)];
        neighbor = _e44;
    }
    uint _e45 = neighbor;
    local_1 = uint(((4u + base) + lane));
    uint _e51 = local_1;
    output.Store(_e51*4, asuint(_e45));
}
