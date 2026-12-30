RWByteAddressBuffer output : register(u0);
ByteAddressBuffer input : register(t1);
groupshared uint values[4];
RWByteAddressBuffer output_1 : register(u0);
ByteAddressBuffer input_1 : register(t1);
groupshared uint values_1[8];

uint adjusted_4_(uint value)
{
    return (value + uint(int(4)));
}

uint adjusted_8_(uint value_1)
{
    return (value_1 + uint(int(8)));
}

[numthreads(4, 1, 1)]
void reduce_4_(uint3 threadIdx : SV_GroupThreadID, uint3 blockIdx : SV_GroupID, uint local_invocation_index : SV_GroupIndex)
{
    [loop]
    for (uint zero_flat_index = local_invocation_index; zero_flat_index < 4u; zero_flat_index += 4u) {
        uint zero_index = zero_flat_index;
        values[zero_index] = (uint)0;
    }
    GroupMemoryBarrierWithGroupSync();
    uint stride = (uint)0;

    uint lane = threadIdx.x;
    uint base = (blockIdx.x * 4u);
    uint _e10 = asuint(input.Load(uint((base + lane))*4));
    values[min(uint(lane), 3u)] = _e10;
    DeviceMemoryBarrierWithGroupSync();
    GroupMemoryBarrierWithGroupSync();
    {
        stride = 2u;
        uint2 loop_bound = uint2(4294967295u, 4294967295u);
        bool loop_init = true;
        while(true) {
            if (all(loop_bound == uint2(0u, 0u))) { break; }
            loop_bound -= uint2(loop_bound.y == 0u, 1u);
            if (!loop_init) {
                uint _e27 = stride;
                stride = (_e27 >> 1u);
            }
            loop_init = false;
            uint _e15 = stride;
            if ((_e15 > 0u)) {
            } else {
                break;
            }
            uint _e18 = stride;
            if ((lane < _e18)) {
                uint _e20 = stride;
                uint _e23 = values[min(uint((lane + _e20)), 3u)];
                uint _e25 = values[min(uint(lane), 3u)];
                values[min(uint(lane), 3u)] = (_e25 + _e23);
            }
            DeviceMemoryBarrierWithGroupSync();
            GroupMemoryBarrierWithGroupSync();
        }
    }
    uint _e32 = values[int(0)];
    const uint _e33 = adjusted_4_(_e32);
    output.Store(uint((base + lane))*4, asuint(_e33));
}

[numthreads(4, 1, 1)]
void reduce_8_(uint3 threadIdx_1 : SV_GroupThreadID, uint3 blockIdx_1 : SV_GroupID, uint local_invocation_index_1 : SV_GroupIndex)
{
    [loop]
    for (uint zero_flat_index_1 = local_invocation_index_1; zero_flat_index_1 < 8u; zero_flat_index_1 += 4u) {
        uint zero_index_1 = zero_flat_index_1;
        values_1[zero_index_1] = (uint)0;
    }
    GroupMemoryBarrierWithGroupSync();
    uint stride_1 = (uint)0;

    uint lane_1 = threadIdx_1.x;
    uint base_1 = (blockIdx_1.x * 4u);
    uint _e10 = asuint(input_1.Load(uint((base_1 + lane_1))*4));
    values_1[min(uint(lane_1), 7u)] = _e10;
    DeviceMemoryBarrierWithGroupSync();
    GroupMemoryBarrierWithGroupSync();
    {
        stride_1 = 2u;
        uint2 loop_bound_1 = uint2(4294967295u, 4294967295u);
        bool loop_init_1 = true;
        while(true) {
            if (all(loop_bound_1 == uint2(0u, 0u))) { break; }
            loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
            if (!loop_init_1) {
                uint _e27 = stride_1;
                stride_1 = (_e27 >> 1u);
            }
            loop_init_1 = false;
            uint _e15 = stride_1;
            if ((_e15 > 0u)) {
            } else {
                break;
            }
            uint _e18 = stride_1;
            if ((lane_1 < _e18)) {
                uint _e20 = stride_1;
                uint _e23 = values_1[min(uint((lane_1 + _e20)), 7u)];
                uint _e25 = values_1[min(uint(lane_1), 7u)];
                values_1[min(uint(lane_1), 7u)] = (_e25 + _e23);
            }
            DeviceMemoryBarrierWithGroupSync();
            GroupMemoryBarrierWithGroupSync();
        }
    }
    uint _e32 = values_1[int(0)];
    const uint _e33 = adjusted_8_(_e32);
    output_1.Store(uint((base_1 + lane_1))*4, asuint(_e33));
}
