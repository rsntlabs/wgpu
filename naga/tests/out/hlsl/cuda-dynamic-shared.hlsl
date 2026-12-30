groupshared uint helper_values[4];
RWByteAddressBuffer output_1 : register(u0);
groupshared uint fixed_values[4];

void initialize(uint index, uint value)
{
    helper_values[min(uint(index), 3u)] = value;
    return;
}

uint naga_mod(uint lhs, uint rhs) {
    return lhs % (rhs == 0u ? 1u : rhs);
}

typedef uint ret_ZeroValuearray2_uint_[2];
ret_ZeroValuearray2_uint_ ZeroValuearray2_uint_() {
    return (uint[2])0;
}

[numthreads(4, 1, 1)]
void exchange(uint3 threadIdx : SV_GroupThreadID, uint3 blockIdx : SV_GroupID, uint local_invocation_index : SV_GroupIndex)
{
    [loop]
    for (uint zero_flat_index = local_invocation_index; zero_flat_index < 4u; zero_flat_index += 4u) {
        uint zero_index = zero_flat_index;
        helper_values[zero_index] = (uint)0;
    }
    [loop]
    for (uint zero_flat_index_1 = local_invocation_index; zero_flat_index_1 < 4u; zero_flat_index_1 += 4u) {
        uint zero_index_1 = zero_flat_index_1;
        fixed_values[zero_index_1] = (uint)0;
    }
    GroupMemoryBarrierWithGroupSync();
    uint output[2] = (uint[2])0;
    uint neighbor = (uint)0;
    uint pointer[2] = (uint[2])0;
    uint local[2] = (uint[2])0;
    uint local_1 = (uint)0;
    uint local_2[2] = (uint[2])0;
    uint local_3 = (uint)0;
    uint local_4[2] = (uint[2])0;
    uint local_5 = (uint)0;

    output = ZeroValuearray2_uint_();
    output[0] = 2u;
    output[1] = 0u;
    uint lane = threadIdx.x;
    uint base = (blockIdx.x * 8u);
    initialize(lane, (((blockIdx.x * 10u) + lane) + 1u));
    fixed_values[min(uint(lane), 3u)] = (100u + lane);
    DeviceMemoryBarrierWithGroupSync();
    GroupMemoryBarrierWithGroupSync();
    {
        neighbor = naga_mod((lane + 1u), 4u);
        uint _e27 = neighbor;
        uint _e31 = helper_values[min(uint(_e27), 3u)];
        uint _e32 = fixed_values[min(uint(lane), 3u)];
        uint _e35[2] = output;
        local = _e35;
        uint _e40 = local[1];
        local[1] = (_e40 + uint((base + lane)));
        uint _e44 = local[0];
        local_1 = uint(_e44);
        uint _e48 = local[1];
        output_1.Store(uint(_e48)*4, asuint((_e31 + _e32)));
    }
    DeviceMemoryBarrierWithGroupSync();
    GroupMemoryBarrierWithGroupSync();
    pointer = ZeroValuearray2_uint_();
    pointer[0] = 3u;
    pointer[1] = 0u;
    uint _e59[2] = pointer;
    local_2 = _e59;
    uint _e62 = local_2[1];
    local_2[1] = (_e62 + lane);
    uint _e66 = local_2[0];
    local_3 = uint(_e66);
    uint _e70 = local_2[1];
    uint _e71 = uint(_e70);
    uint _e74 = helper_values[min(uint(_e71), 3u)];
    helper_values[min(uint(_e71), 3u)] = (_e74 + uint(int(1)));
    uint _e81 = helper_values[min(uint(lane), 3u)];
    uint _e82[2] = output;
    local_4 = _e82;
    uint _e89 = local_4[1];
    local_4[1] = (_e89 + uint(((base + 4u) + lane)));
    uint _e93 = local_4[0];
    local_5 = uint(_e93);
    uint _e97 = local_4[1];
    output_1.Store(uint(_e97)*4, asuint(_e81));
}
