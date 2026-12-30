RWByteAddressBuffer out_ : register(u0);
groupshared uint values[64];
groupshared int signed_value;
groupshared float float_value;

int naga_neg(int val) {
    return asint(-asuint(val));
}

uint naga_f2u32(float value) {
    return uint(clamp(value, 0.0, 4294967000.0));
}

[numthreads(64, 1, 1)]
void shared_storage(uint3 threadIdx : SV_GroupThreadID, uint3 blockIdx : SV_GroupID, uint local_invocation_index : SV_GroupIndex)
{
    [loop]
    for (uint zero_flat_index = local_invocation_index; zero_flat_index < 64u; zero_flat_index += 64u) {
        uint zero_index = zero_flat_index;
        values[zero_index] = (uint)0;
    }
    if (local_invocation_index == 0) {
        signed_value = (int)0;
    }
    if (local_invocation_index == 0) {
        float_value = (float)0;
    }
    GroupMemoryBarrierWithGroupSync();
    uint lane = threadIdx.x;
    uint base = (blockIdx.x * 128u);
    values[min(uint(lane), 63u)] = (((blockIdx.x * 1000u) + lane) + 10u);
    uint _e15 = values[min(uint(lane), 63u)];
    out_.Store(uint((base + lane))*4, asuint(_e15));
    if ((lane == 0u)) {
        signed_value = naga_neg(int(7));
        float_value = 3.5;
        int _e27 = signed_value;
        out_.Store(uint((base + 64u))*4, asuint(uint(asint(asuint(_e27) + asuint(int(10))))));
        float _e35 = float_value;
        out_.Store(uint((base + 65u))*4, asuint(naga_f2u32((_e35 * 2.0))));
    }
}
