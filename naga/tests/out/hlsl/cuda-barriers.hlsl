RWByteAddressBuffer out_ : register(u0);
groupshared uint values[64];
groupshared uint broadcast;

uint naga_mod(uint lhs, uint rhs) {
    return lhs % (rhs == 0u ? 1u : rhs);
}

[numthreads(64, 1, 1)]
void barriers(uint3 threadIdx : SV_GroupThreadID, uint3 blockIdx : SV_GroupID, uint local_invocation_index : SV_GroupIndex)
{
    [loop]
    for (uint zero_flat_index = local_invocation_index; zero_flat_index < 64u; zero_flat_index += 64u) {
        uint zero_index = zero_flat_index;
        values[zero_index] = (uint)0;
    }
    if (local_invocation_index == 0) {
        broadcast = (uint)0;
    }
    GroupMemoryBarrierWithGroupSync();
    uint lane = threadIdx.x;
    uint base = (blockIdx.x * 256u);
    values[min(uint(lane), 63u)] = (((blockIdx.x * 2000u) + lane) + 7u);
    out_.Store(uint((base + lane))*4, asuint(((blockIdx.x * 1000u) + lane)));
    if ((lane == 0u)) {
        broadcast = ((blockIdx.x * 100u) + 11u);
    }
    DeviceMemoryBarrierWithGroupSync();
    GroupMemoryBarrierWithGroupSync();
    uint _e33 = values[min(uint((63u - lane)), 63u)];
    out_.Store(uint(((base + 64u) + lane))*4, asuint(_e33));
    uint _e46 = asuint(out_.Load(uint((base + naga_mod((lane + 1u), 64u)))*4));
    out_.Store(uint(((base + 128u) + lane))*4, asuint(_e46));
    uint _e53 = broadcast;
    out_.Store(uint(((base + 192u) + lane))*4, asuint(_e53));
}
