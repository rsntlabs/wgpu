struct type_2 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);
cbuffer mode : register(b2) { type_2 mode; }
groupshared uint values[4];

uint naga_mod(uint lhs, uint rhs) {
    return lhs % (rhs == 0u ? 1u : rhs);
}

[numthreads(4, 1, 1)]
void exchange(uint3 threadIdx : SV_GroupThreadID, uint3 blockIdx : SV_GroupID, uint local_invocation_index : SV_GroupIndex)
{
    [loop]
    for (uint zero_flat_index = local_invocation_index; zero_flat_index < 4u; zero_flat_index += 4u) {
        uint zero_index = zero_flat_index;
        values[zero_index] = (uint)0;
    }
    GroupMemoryBarrierWithGroupSync();
    uint transformed = (uint)0;

    uint mode_1 = mode.value;
    uint lane = threadIdx.x;
    uint base = (blockIdx.x * 4u);
    uint _e13 = asuint(input.Load(uint((base + lane))*4));
    values[min(uint(lane), 3u)] = _e13;
    if ((mode_1 != 0u)) {
        DeviceMemoryBarrierWithGroupSync();
        GroupMemoryBarrierWithGroupSync();
        uint _e23 = values[min(uint(naga_mod((lane + 1u), 4u)), 3u)];
        transformed = (_e23 + 10u);
    } else {
        DeviceMemoryBarrierWithGroupSync();
        GroupMemoryBarrierWithGroupSync();
        uint _e32 = values[min(uint(naga_mod((lane + 2u), 4u)), 3u)];
        transformed = (_e32 + 20u);
    }
    DeviceMemoryBarrierWithGroupSync();
    GroupMemoryBarrierWithGroupSync();
    uint _e37 = transformed;
    values[min(uint(lane), 3u)] = _e37;
    switch(naga_mod((blockIdx.x + mode_1), 3u)) {
        case 0u: {
            DeviceMemoryBarrierWithGroupSync();
            GroupMemoryBarrierWithGroupSync();
            uint _e44 = values[min(uint(lane), 3u)];
            values[min(uint(lane), 3u)] = (_e44 + 1u);
            break;
        }
        case 1u: {
            DeviceMemoryBarrierWithGroupSync();
            GroupMemoryBarrierWithGroupSync();
            uint _e48 = values[min(uint(lane), 3u)];
            values[min(uint(lane), 3u)] = (_e48 * 2u);
            DeviceMemoryBarrierWithGroupSync();
            GroupMemoryBarrierWithGroupSync();
            uint _e52 = values[min(uint(lane), 3u)];
            values[min(uint(lane), 3u)] = (_e52 + 3u);
            break;
        }
        default: {
            DeviceMemoryBarrierWithGroupSync();
            GroupMemoryBarrierWithGroupSync();
            uint _e56 = values[min(uint(lane), 3u)];
            values[min(uint(lane), 3u)] = (_e56 + 3u);
            break;
        }
    }
    DeviceMemoryBarrierWithGroupSync();
    GroupMemoryBarrierWithGroupSync();
    uint _e64 = values[min(uint(naga_mod((lane + 3u), 4u)), 3u)];
    output.Store(uint((base + lane))*4, asuint(_e64));
}
