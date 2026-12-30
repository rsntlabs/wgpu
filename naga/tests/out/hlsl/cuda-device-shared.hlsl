groupshared uint slots[4];
static uint3 threadIdx_2 = (uint3)0;
static uint3 blockIdx_2 = (uint3)0;
RWByteAddressBuffer output_8 : register(u0);
RWByteAddressBuffer output_9 : register(u0);
groupshared uint counter;
groupshared uint slots_1[2][2];
groupshared uint slots_2[4];
groupshared uint counter_1;
groupshared uint slots_3[2][2];
groupshared uint slots_4[4];

uint naga_div(uint lhs, uint rhs) {
    return lhs / (rhs == 0u ? 1u : rhs);
}

uint naga_mod(uint lhs, uint rhs) {
    return lhs % (rhs == 0u ? 1u : rhs);
}

uint phase_exchange_10u(uint phase_4, uint value_2)
{
    uint first = (uint)0;
    uint second = (uint)0;
    uint neighbor = (uint)0;
    uint next_4 = (uint)0;
    uint next_5 = (uint)0;
    uint local_48 = (uint)0;
    uint local_49 = (uint)0;

    uint3 _e3 = threadIdx_2;
    uint lane_4 = _e3.x;
    if ((lane_4 == 0u)) {
        if ((phase_4 == 0u)) {
            counter = ((value_2 + 10u) + 40u);
        } else {
            uint _e17 = counter;
            counter = (_e17 + (phase_4 * 3u));
        }
    }
    DeviceMemoryBarrierWithGroupSync();
    GroupMemoryBarrierWithGroupSync();
    uint saved_counter = counter;
    {
        if ((phase_4 == 0u)) {
            slots_1[min(uint(naga_div(lane_4, 2u)), 1u)][min(uint(naga_mod(lane_4, 2u)), 1u)] = (value_2 + 10u);
        }
        DeviceMemoryBarrierWithGroupSync();
        GroupMemoryBarrierWithGroupSync();
        neighbor = naga_mod((lane_4 + 1u), 4u);
        uint _e37 = neighbor;
        uint _e42 = neighbor;
        uint _e46 = slots_1[min(uint(naga_div(_e37, 2u)), 1u)][min(uint(naga_mod(_e42, 2u)), 1u)];
        next_4 = _e46;
        DeviceMemoryBarrierWithGroupSync();
        GroupMemoryBarrierWithGroupSync();
        if ((phase_4 != 0u)) {
            uint _e50 = next_4;
            slots_1[min(uint(naga_div(lane_4, 2u)), 1u)][min(uint(naga_mod(lane_4, 2u)), 1u)] = (_e50 + phase_4);
        }
        DeviceMemoryBarrierWithGroupSync();
        GroupMemoryBarrierWithGroupSync();
        uint _e64 = slots_1[min(uint(naga_div(lane_4, 2u)), 1u)][min(uint(naga_mod(lane_4, 2u)), 1u)];
        first = _e64;
    }
    {
        if ((phase_4 == 0u)) {
            slots_2[min(uint(lane_4), 3u)] = ((value_2 + 10u) + 20u);
        }
        DeviceMemoryBarrierWithGroupSync();
        GroupMemoryBarrierWithGroupSync();
        uint _e80 = slots_2[min(uint(naga_mod((lane_4 + 3u), 4u)), 3u)];
        next_5 = _e80;
        DeviceMemoryBarrierWithGroupSync();
        GroupMemoryBarrierWithGroupSync();
        if ((phase_4 != 0u)) {
            uint _e86 = next_5;
            slots_2[min(uint(lane_4), 3u)] = (_e86 + (phase_4 * 2u));
        }
        DeviceMemoryBarrierWithGroupSync();
        GroupMemoryBarrierWithGroupSync();
        uint _e90 = slots_2[min(uint(lane_4), 3u)];
        second = _e90;
    }
    uint _e92 = second;
    local_48 = 8u;
    uint _e95 = local_48;
    uint _e97 = first;
    local_49 = 16u;
    uint _e101 = local_49;
    uint result_4 = ((_e97 | (_e92 << _e95)) | (saved_counter << _e101));
    DeviceMemoryBarrierWithGroupSync();
    GroupMemoryBarrierWithGroupSync();
    return result_4;
}

uint phase_exchange_100u(uint phase_5, uint value_3)
{
    uint first_1 = (uint)0;
    uint second_1 = (uint)0;
    uint neighbor_1 = (uint)0;
    uint next_6 = (uint)0;
    uint next_7 = (uint)0;
    uint local_50 = (uint)0;
    uint local_51 = (uint)0;

    uint3 _e3 = threadIdx_2;
    uint lane_5 = _e3.x;
    if ((lane_5 == 0u)) {
        if ((phase_5 == 0u)) {
            counter_1 = ((value_3 + 100u) + 40u);
        } else {
            uint _e17 = counter_1;
            counter_1 = (_e17 + (phase_5 * 3u));
        }
    }
    DeviceMemoryBarrierWithGroupSync();
    GroupMemoryBarrierWithGroupSync();
    uint saved_counter_1 = counter_1;
    {
        if ((phase_5 == 0u)) {
            slots_3[min(uint(naga_div(lane_5, 2u)), 1u)][min(uint(naga_mod(lane_5, 2u)), 1u)] = (value_3 + 100u);
        }
        DeviceMemoryBarrierWithGroupSync();
        GroupMemoryBarrierWithGroupSync();
        neighbor_1 = naga_mod((lane_5 + 1u), 4u);
        uint _e37 = neighbor_1;
        uint _e42 = neighbor_1;
        uint _e46 = slots_3[min(uint(naga_div(_e37, 2u)), 1u)][min(uint(naga_mod(_e42, 2u)), 1u)];
        next_6 = _e46;
        DeviceMemoryBarrierWithGroupSync();
        GroupMemoryBarrierWithGroupSync();
        if ((phase_5 != 0u)) {
            uint _e50 = next_6;
            slots_3[min(uint(naga_div(lane_5, 2u)), 1u)][min(uint(naga_mod(lane_5, 2u)), 1u)] = (_e50 + phase_5);
        }
        DeviceMemoryBarrierWithGroupSync();
        GroupMemoryBarrierWithGroupSync();
        uint _e64 = slots_3[min(uint(naga_div(lane_5, 2u)), 1u)][min(uint(naga_mod(lane_5, 2u)), 1u)];
        first_1 = _e64;
    }
    {
        if ((phase_5 == 0u)) {
            slots_4[min(uint(lane_5), 3u)] = ((value_3 + 100u) + 20u);
        }
        DeviceMemoryBarrierWithGroupSync();
        GroupMemoryBarrierWithGroupSync();
        uint _e80 = slots_4[min(uint(naga_mod((lane_5 + 3u), 4u)), 3u)];
        next_7 = _e80;
        DeviceMemoryBarrierWithGroupSync();
        GroupMemoryBarrierWithGroupSync();
        if ((phase_5 != 0u)) {
            uint _e86 = next_7;
            slots_4[min(uint(lane_5), 3u)] = (_e86 + (phase_5 * 2u));
        }
        DeviceMemoryBarrierWithGroupSync();
        GroupMemoryBarrierWithGroupSync();
        uint _e90 = slots_4[min(uint(lane_5), 3u)];
        second_1 = _e90;
    }
    uint _e92 = second_1;
    local_50 = 8u;
    uint _e95 = local_50;
    uint _e97 = first_1;
    local_51 = 16u;
    uint _e101 = local_51;
    uint result_5 = ((_e97 | (_e92 << _e95)) | (saved_counter_1 << _e101));
    DeviceMemoryBarrierWithGroupSync();
    GroupMemoryBarrierWithGroupSync();
    return result_5;
}

typedef uint ret_ZeroValuearray2_uint_[2];
ret_ZeroValuearray2_uint_ ZeroValuearray2_uint_() {
    return (uint[2])0;
}

uint ZeroValueuint() {
    return (uint)0;
}

[numthreads(4, 1, 1)]
void device_shared(uint3 threadIdx : SV_GroupThreadID, uint3 blockIdx : SV_GroupID, uint local_invocation_index : SV_GroupIndex)
{
    [loop]
    for (uint zero_flat_index = local_invocation_index; zero_flat_index < 4u; zero_flat_index += 4u) {
        uint zero_index = zero_flat_index;
        slots[zero_index] = (uint)0;
    }
    if (local_invocation_index == 0) {
        counter = (uint)0;
    }
    [loop]
    for (uint zero_flat_index_1 = local_invocation_index; zero_flat_index_1 < 4u; zero_flat_index_1 += 4u) {
        uint zero_index_1 = zero_flat_index_1 / 2u;
        uint zero_index_2 = zero_flat_index_1 % 2u;
        slots_1[zero_index_1][zero_index_2] = (uint)0;
    }
    [loop]
    for (uint zero_flat_index_2 = local_invocation_index; zero_flat_index_2 < 4u; zero_flat_index_2 += 4u) {
        uint zero_index_3 = zero_flat_index_2;
        slots_2[zero_index_3] = (uint)0;
    }
    if (local_invocation_index == 0) {
        counter_1 = (uint)0;
    }
    [loop]
    for (uint zero_flat_index_3 = local_invocation_index; zero_flat_index_3 < 4u; zero_flat_index_3 += 4u) {
        uint zero_index_4 = zero_flat_index_3 / 2u;
        uint zero_index_5 = zero_flat_index_3 % 2u;
        slots_3[zero_index_4][zero_index_5] = (uint)0;
    }
    [loop]
    for (uint zero_flat_index_4 = local_invocation_index; zero_flat_index_4 < 4u; zero_flat_index_4 += 4u) {
        uint zero_index_6 = zero_flat_index_4;
        slots_4[zero_index_6] = (uint)0;
    }
    GroupMemoryBarrierWithGroupSync();
    uint output[2] = (uint[2])0;
    uint output_1[2] = (uint[2])0;
    uint value = (uint)0;
    uint offset = (uint)0;
    uint local = (uint)0;
    uint local_1 = (uint)0;
    uint local_2 = (uint)0;
    uint local_3 = (uint)0;
    uint local_4 = (uint)0;
    uint local_5 = (uint)0;
    uint output_2[2] = (uint[2])0;
    uint phase = (uint)0;
    uint lane = (uint)0;
    uint next = (uint)0;
    uint result = (uint)0;
    uint offset_1 = (uint)0;
    uint local_6 = (uint)0;
    uint output_3[2] = (uint[2])0;
    uint phase_1 = (uint)0;
    uint lane_1 = (uint)0;
    uint next_1 = (uint)0;
    uint result_1 = (uint)0;
    uint offset_2 = (uint)0;
    uint local_7 = (uint)0;
    uint local_8[2] = (uint[2])0;
    uint local_9 = (uint)0;
    uint local_10[2] = (uint[2])0;
    uint local_11 = (uint)0;
    uint local_12[2] = (uint[2])0;
    uint local_13 = (uint)0;
    uint local_14[2] = (uint[2])0;
    uint local_15 = (uint)0;
    uint local_16[2] = (uint[2])0;
    uint local_17 = (uint)0;
    uint local_18[2] = (uint[2])0;
    uint local_19 = (uint)0;
    uint local_20[2] = (uint[2])0;
    uint local_21 = (uint)0;
    uint local_22[2] = (uint[2])0;
    uint local_23 = (uint)0;

    output = ZeroValuearray2_uint_();
    output[0] = 2u;
    output[1] = 0u;
    threadIdx_2 = threadIdx;
    blockIdx_2 = blockIdx;
    uint _e11[2] = output;
    value = ZeroValueuint();
    offset = ZeroValueuint();
    local = ZeroValueuint();
    local_1 = ZeroValueuint();
    local_2 = ZeroValueuint();
    local_3 = ZeroValueuint();
    local_4 = ZeroValueuint();
    local_5 = ZeroValueuint();
    phase = ZeroValueuint();
    lane = ZeroValueuint();
    next = ZeroValueuint();
    result = ZeroValueuint();
    offset_1 = ZeroValueuint();
    local_6 = ZeroValueuint();
    phase_1 = ZeroValueuint();
    lane_1 = ZeroValueuint();
    next_1 = ZeroValueuint();
    result_1 = ZeroValueuint();
    offset_2 = ZeroValueuint();
    local_7 = ZeroValueuint();
    output_1 = _e11;
    uint3 _e57 = threadIdx_2;
    value = ((blockIdx.x * 16u) + _e57.x);
    uint3 _e65 = threadIdx_2;
    offset = (((blockIdx.x * 4u) + _e65.x) * 8u);
    uint _e71 = value;
    const uint _e73 = phase_exchange_10u(0u, _e71);
    uint _e75[2] = output_1;
    uint _e76 = offset;
    local = _e76;
    local_8 = _e75;
    uint _e79 = local;
    uint _e81 = local_8[1];
    local_8[1] = (_e81 + _e79);
    uint _e85 = local_8[0];
    local_9 = uint(_e85);
    uint _e89 = local_8[1];
    output_8.Store(uint(_e89)*4, asuint(_e73));
    uint _e93 = value;
    const uint _e95 = phase_exchange_100u(0u, _e93);
    uint _e96[2] = output_1;
    uint _e97 = offset;
    local_1 = uint((_e97 + 1u));
    local_10 = _e96;
    uint _e103 = local_1;
    uint _e105 = local_10[1];
    local_10[1] = (_e105 + _e103);
    uint _e109 = local_10[0];
    local_11 = uint(_e109);
    uint _e113 = local_10[1];
    output_8.Store(uint(_e113)*4, asuint(_e95));
    const uint _e118 = phase_exchange_10u(1u, 0u);
    uint _e119[2] = output_1;
    uint _e120 = offset;
    local_2 = uint((_e120 + 2u));
    local_12 = _e119;
    uint _e126 = local_2;
    uint _e128 = local_12[1];
    local_12[1] = (_e128 + _e126);
    uint _e132 = local_12[0];
    local_13 = uint(_e132);
    uint _e136 = local_12[1];
    output_8.Store(uint(_e136)*4, asuint(_e118));
    const uint _e141 = phase_exchange_100u(1u, 0u);
    uint _e142[2] = output_1;
    uint _e143 = offset;
    local_3 = uint((_e143 + 3u));
    local_14 = _e142;
    uint _e149 = local_3;
    uint _e151 = local_14[1];
    local_14[1] = (_e151 + _e149);
    uint _e155 = local_14[0];
    local_15 = uint(_e155);
    uint _e159 = local_14[1];
    output_8.Store(uint(_e159)*4, asuint(_e141));
    const uint _e164 = phase_exchange_10u(2u, 0u);
    uint _e165[2] = output_1;
    uint _e166 = offset;
    local_4 = uint((_e166 + 4u));
    local_16 = _e165;
    uint _e172 = local_4;
    uint _e174 = local_16[1];
    local_16[1] = (_e174 + _e172);
    uint _e178 = local_16[0];
    local_17 = uint(_e178);
    uint _e182 = local_16[1];
    output_8.Store(uint(_e182)*4, asuint(_e164));
    const uint _e187 = phase_exchange_100u(2u, 0u);
    uint _e188[2] = output_1;
    uint _e189 = offset;
    local_5 = uint((_e189 + 5u));
    local_18 = _e188;
    uint _e195 = local_5;
    uint _e197 = local_18[1];
    local_18[1] = (_e197 + _e195);
    uint _e201 = local_18[0];
    local_19 = uint(_e201);
    uint _e205 = local_18[1];
    output_8.Store(uint(_e205)*4, asuint(_e187));
    uint _e208[2] = output_1;
    phase = ZeroValueuint();
    lane = ZeroValueuint();
    next = ZeroValueuint();
    result = ZeroValueuint();
    offset_1 = ZeroValueuint();
    local_6 = ZeroValueuint();
    output_2 = _e208;
    phase = 0u;
    uint3 _e225 = threadIdx_2;
    lane = _e225.x;
    uint _e228 = phase;
    if ((_e228 == 0u)) {
        uint _e236 = lane;
        uint _e238 = lane;
        slots[min(uint(_e238), 3u)] = ((700u + (blockIdx.x * 16u)) + _e236);
    }
    DeviceMemoryBarrierWithGroupSync();
    GroupMemoryBarrierWithGroupSync();
    uint _e241 = lane;
    uint _e248 = slots[min(uint(naga_mod((_e241 + 1u), 4u)), 3u)];
    next = _e248;
    DeviceMemoryBarrierWithGroupSync();
    GroupMemoryBarrierWithGroupSync();
    uint _e250 = phase;
    if ((_e250 != 0u)) {
        uint _e253 = next;
        uint _e254 = phase;
        uint _e256 = lane;
        slots[min(uint(_e256), 3u)] = (_e253 + _e254);
    }
    DeviceMemoryBarrierWithGroupSync();
    GroupMemoryBarrierWithGroupSync();
    uint _e258 = lane;
    uint _e260 = slots[min(uint(_e258), 3u)];
    result = _e260;
    DeviceMemoryBarrierWithGroupSync();
    GroupMemoryBarrierWithGroupSync();
    uint _e265 = lane;
    offset_1 = (((blockIdx.x * 4u) + _e265) * 8u);
    uint _e270 = result;
    uint _e272[2] = output_2;
    uint _e273 = offset_1;
    uint _e276 = phase;
    local_6 = uint(((_e273 + 6u) + _e276));
    local_20 = _e272;
    uint _e281 = local_6;
    uint _e283 = local_20[1];
    local_20[1] = (_e283 + _e281);
    uint _e287 = local_20[0];
    local_21 = uint(_e287);
    uint _e291 = local_20[1];
    output_8.Store(uint(_e291)*4, asuint(_e270));
    uint _e294[2] = output_1;
    phase_1 = ZeroValueuint();
    lane_1 = ZeroValueuint();
    next_1 = ZeroValueuint();
    result_1 = ZeroValueuint();
    offset_2 = ZeroValueuint();
    local_7 = ZeroValueuint();
    output_3 = _e294;
    phase_1 = 1u;
    uint3 _e311 = threadIdx_2;
    lane_1 = _e311.x;
    uint _e314 = phase_1;
    if ((_e314 == 0u)) {
        uint _e322 = lane_1;
        uint _e324 = lane_1;
        slots[min(uint(_e324), 3u)] = ((700u + (blockIdx.x * 16u)) + _e322);
    }
    DeviceMemoryBarrierWithGroupSync();
    GroupMemoryBarrierWithGroupSync();
    uint _e327 = lane_1;
    uint _e334 = slots[min(uint(naga_mod((_e327 + 1u), 4u)), 3u)];
    next_1 = _e334;
    DeviceMemoryBarrierWithGroupSync();
    GroupMemoryBarrierWithGroupSync();
    uint _e336 = phase_1;
    if ((_e336 != 0u)) {
        uint _e339 = next_1;
        uint _e340 = phase_1;
        uint _e342 = lane_1;
        slots[min(uint(_e342), 3u)] = (_e339 + _e340);
    }
    DeviceMemoryBarrierWithGroupSync();
    GroupMemoryBarrierWithGroupSync();
    uint _e344 = lane_1;
    uint _e346 = slots[min(uint(_e344), 3u)];
    result_1 = _e346;
    DeviceMemoryBarrierWithGroupSync();
    GroupMemoryBarrierWithGroupSync();
    uint _e351 = lane_1;
    offset_2 = (((blockIdx.x * 4u) + _e351) * 8u);
    uint _e356 = result_1;
    uint _e358[2] = output_3;
    uint _e359 = offset_2;
    uint _e362 = phase_1;
    local_7 = uint(((_e359 + 6u) + _e362));
    local_22 = _e358;
    uint _e367 = local_7;
    uint _e369 = local_22[1];
    local_22[1] = (_e369 + _e367);
    uint _e373 = local_22[0];
    local_23 = uint(_e373);
    uint _e377 = local_22[1];
    output_8.Store(uint(_e377)*4, asuint(_e356));
}

[numthreads(4, 1, 1)]
void forwarded_shared(uint3 threadIdx_1 : SV_GroupThreadID, uint3 blockIdx_1 : SV_GroupID, uint local_invocation_index_1 : SV_GroupIndex)
{
    [loop]
    for (uint zero_flat_index_5 = local_invocation_index_1; zero_flat_index_5 < 4u; zero_flat_index_5 += 4u) {
        uint zero_index_7 = zero_flat_index_5;
        slots[zero_index_7] = (uint)0;
    }
    if (local_invocation_index_1 == 0) {
        counter = (uint)0;
    }
    [loop]
    for (uint zero_flat_index_6 = local_invocation_index_1; zero_flat_index_6 < 4u; zero_flat_index_6 += 4u) {
        uint zero_index_8 = zero_flat_index_6 / 2u;
        uint zero_index_9 = zero_flat_index_6 % 2u;
        slots_1[zero_index_8][zero_index_9] = (uint)0;
    }
    [loop]
    for (uint zero_flat_index_7 = local_invocation_index_1; zero_flat_index_7 < 4u; zero_flat_index_7 += 4u) {
        uint zero_index_10 = zero_flat_index_7;
        slots_2[zero_index_10] = (uint)0;
    }
    if (local_invocation_index_1 == 0) {
        counter_1 = (uint)0;
    }
    [loop]
    for (uint zero_flat_index_8 = local_invocation_index_1; zero_flat_index_8 < 4u; zero_flat_index_8 += 4u) {
        uint zero_index_11 = zero_flat_index_8 / 2u;
        uint zero_index_12 = zero_flat_index_8 % 2u;
        slots_3[zero_index_11][zero_index_12] = (uint)0;
    }
    [loop]
    for (uint zero_flat_index_9 = local_invocation_index_1; zero_flat_index_9 < 4u; zero_flat_index_9 += 4u) {
        uint zero_index_13 = zero_flat_index_9;
        slots_4[zero_index_13] = (uint)0;
    }
    GroupMemoryBarrierWithGroupSync();
    uint output_4[2] = (uint[2])0;
    uint output_5[2] = (uint[2])0;
    uint value_1 = (uint)0;
    uint offset_3 = (uint)0;
    uint local_24 = (uint)0;
    uint local_25 = (uint)0;
    uint local_26 = (uint)0;
    uint local_27 = (uint)0;
    uint local_28 = (uint)0;
    uint local_29 = (uint)0;
    uint output_6[2] = (uint[2])0;
    uint phase_2 = (uint)0;
    uint lane_2 = (uint)0;
    uint next_2 = (uint)0;
    uint result_2 = (uint)0;
    uint offset_4 = (uint)0;
    uint local_30 = (uint)0;
    uint output_7[2] = (uint[2])0;
    uint phase_3 = (uint)0;
    uint lane_3 = (uint)0;
    uint next_3 = (uint)0;
    uint result_3 = (uint)0;
    uint offset_5 = (uint)0;
    uint local_31 = (uint)0;
    uint local_32[2] = (uint[2])0;
    uint local_33 = (uint)0;
    uint local_34[2] = (uint[2])0;
    uint local_35 = (uint)0;
    uint local_36[2] = (uint[2])0;
    uint local_37 = (uint)0;
    uint local_38[2] = (uint[2])0;
    uint local_39 = (uint)0;
    uint local_40[2] = (uint[2])0;
    uint local_41 = (uint)0;
    uint local_42[2] = (uint[2])0;
    uint local_43 = (uint)0;
    uint local_44[2] = (uint[2])0;
    uint local_45 = (uint)0;
    uint local_46[2] = (uint[2])0;
    uint local_47 = (uint)0;

    output_4 = ZeroValuearray2_uint_();
    output_4[0] = 2u;
    output_4[1] = 0u;
    threadIdx_2 = threadIdx_1;
    blockIdx_2 = blockIdx_1;
    uint _e11[2] = output_4;
    value_1 = ZeroValueuint();
    offset_3 = ZeroValueuint();
    local_24 = ZeroValueuint();
    local_25 = ZeroValueuint();
    local_26 = ZeroValueuint();
    local_27 = ZeroValueuint();
    local_28 = ZeroValueuint();
    local_29 = ZeroValueuint();
    phase_2 = ZeroValueuint();
    lane_2 = ZeroValueuint();
    next_2 = ZeroValueuint();
    result_2 = ZeroValueuint();
    offset_4 = ZeroValueuint();
    local_30 = ZeroValueuint();
    phase_3 = ZeroValueuint();
    lane_3 = ZeroValueuint();
    next_3 = ZeroValueuint();
    result_3 = ZeroValueuint();
    offset_5 = ZeroValueuint();
    local_31 = ZeroValueuint();
    output_5 = _e11;
    uint3 _e57 = threadIdx_2;
    value_1 = ((blockIdx_1.x * 16u) + _e57.x);
    uint3 _e65 = threadIdx_2;
    offset_3 = (((blockIdx_1.x * 4u) + _e65.x) * 8u);
    uint _e71 = value_1;
    const uint _e73 = phase_exchange_10u(0u, _e71);
    uint _e75[2] = output_5;
    uint _e76 = offset_3;
    local_24 = _e76;
    local_32 = _e75;
    uint _e79 = local_24;
    uint _e81 = local_32[1];
    local_32[1] = (_e81 + _e79);
    uint _e85 = local_32[0];
    local_33 = uint(_e85);
    uint _e89 = local_32[1];
    output_9.Store(uint(_e89)*4, asuint(_e73));
    uint _e93 = value_1;
    const uint _e95 = phase_exchange_100u(0u, _e93);
    uint _e96[2] = output_5;
    uint _e97 = offset_3;
    local_25 = uint((_e97 + 1u));
    local_34 = _e96;
    uint _e103 = local_25;
    uint _e105 = local_34[1];
    local_34[1] = (_e105 + _e103);
    uint _e109 = local_34[0];
    local_35 = uint(_e109);
    uint _e113 = local_34[1];
    output_9.Store(uint(_e113)*4, asuint(_e95));
    const uint _e118 = phase_exchange_10u(1u, 0u);
    uint _e119[2] = output_5;
    uint _e120 = offset_3;
    local_26 = uint((_e120 + 2u));
    local_36 = _e119;
    uint _e126 = local_26;
    uint _e128 = local_36[1];
    local_36[1] = (_e128 + _e126);
    uint _e132 = local_36[0];
    local_37 = uint(_e132);
    uint _e136 = local_36[1];
    output_9.Store(uint(_e136)*4, asuint(_e118));
    const uint _e141 = phase_exchange_100u(1u, 0u);
    uint _e142[2] = output_5;
    uint _e143 = offset_3;
    local_27 = uint((_e143 + 3u));
    local_38 = _e142;
    uint _e149 = local_27;
    uint _e151 = local_38[1];
    local_38[1] = (_e151 + _e149);
    uint _e155 = local_38[0];
    local_39 = uint(_e155);
    uint _e159 = local_38[1];
    output_9.Store(uint(_e159)*4, asuint(_e141));
    const uint _e164 = phase_exchange_10u(2u, 0u);
    uint _e165[2] = output_5;
    uint _e166 = offset_3;
    local_28 = uint((_e166 + 4u));
    local_40 = _e165;
    uint _e172 = local_28;
    uint _e174 = local_40[1];
    local_40[1] = (_e174 + _e172);
    uint _e178 = local_40[0];
    local_41 = uint(_e178);
    uint _e182 = local_40[1];
    output_9.Store(uint(_e182)*4, asuint(_e164));
    const uint _e187 = phase_exchange_100u(2u, 0u);
    uint _e188[2] = output_5;
    uint _e189 = offset_3;
    local_29 = uint((_e189 + 5u));
    local_42 = _e188;
    uint _e195 = local_29;
    uint _e197 = local_42[1];
    local_42[1] = (_e197 + _e195);
    uint _e201 = local_42[0];
    local_43 = uint(_e201);
    uint _e205 = local_42[1];
    output_9.Store(uint(_e205)*4, asuint(_e187));
    uint _e208[2] = output_5;
    phase_2 = ZeroValueuint();
    lane_2 = ZeroValueuint();
    next_2 = ZeroValueuint();
    result_2 = ZeroValueuint();
    offset_4 = ZeroValueuint();
    local_30 = ZeroValueuint();
    output_6 = _e208;
    phase_2 = 0u;
    uint3 _e225 = threadIdx_2;
    lane_2 = _e225.x;
    uint _e228 = phase_2;
    if ((_e228 == 0u)) {
        uint _e236 = lane_2;
        uint _e238 = lane_2;
        slots[min(uint(_e238), 3u)] = ((700u + (blockIdx_1.x * 16u)) + _e236);
    }
    DeviceMemoryBarrierWithGroupSync();
    GroupMemoryBarrierWithGroupSync();
    uint _e241 = lane_2;
    uint _e248 = slots[min(uint(naga_mod((_e241 + 1u), 4u)), 3u)];
    next_2 = _e248;
    DeviceMemoryBarrierWithGroupSync();
    GroupMemoryBarrierWithGroupSync();
    uint _e250 = phase_2;
    if ((_e250 != 0u)) {
        uint _e253 = next_2;
        uint _e254 = phase_2;
        uint _e256 = lane_2;
        slots[min(uint(_e256), 3u)] = (_e253 + _e254);
    }
    DeviceMemoryBarrierWithGroupSync();
    GroupMemoryBarrierWithGroupSync();
    uint _e258 = lane_2;
    uint _e260 = slots[min(uint(_e258), 3u)];
    result_2 = _e260;
    DeviceMemoryBarrierWithGroupSync();
    GroupMemoryBarrierWithGroupSync();
    uint _e265 = lane_2;
    offset_4 = (((blockIdx_1.x * 4u) + _e265) * 8u);
    uint _e270 = result_2;
    uint _e272[2] = output_6;
    uint _e273 = offset_4;
    uint _e276 = phase_2;
    local_30 = uint(((_e273 + 6u) + _e276));
    local_44 = _e272;
    uint _e281 = local_30;
    uint _e283 = local_44[1];
    local_44[1] = (_e283 + _e281);
    uint _e287 = local_44[0];
    local_45 = uint(_e287);
    uint _e291 = local_44[1];
    output_9.Store(uint(_e291)*4, asuint(_e270));
    uint _e294[2] = output_5;
    phase_3 = ZeroValueuint();
    lane_3 = ZeroValueuint();
    next_3 = ZeroValueuint();
    result_3 = ZeroValueuint();
    offset_5 = ZeroValueuint();
    local_31 = ZeroValueuint();
    output_7 = _e294;
    phase_3 = 1u;
    uint3 _e311 = threadIdx_2;
    lane_3 = _e311.x;
    uint _e314 = phase_3;
    if ((_e314 == 0u)) {
        uint _e322 = lane_3;
        uint _e324 = lane_3;
        slots[min(uint(_e324), 3u)] = ((700u + (blockIdx_1.x * 16u)) + _e322);
    }
    DeviceMemoryBarrierWithGroupSync();
    GroupMemoryBarrierWithGroupSync();
    uint _e327 = lane_3;
    uint _e334 = slots[min(uint(naga_mod((_e327 + 1u), 4u)), 3u)];
    next_3 = _e334;
    DeviceMemoryBarrierWithGroupSync();
    GroupMemoryBarrierWithGroupSync();
    uint _e336 = phase_3;
    if ((_e336 != 0u)) {
        uint _e339 = next_3;
        uint _e340 = phase_3;
        uint _e342 = lane_3;
        slots[min(uint(_e342), 3u)] = (_e339 + _e340);
    }
    DeviceMemoryBarrierWithGroupSync();
    GroupMemoryBarrierWithGroupSync();
    uint _e344 = lane_3;
    uint _e346 = slots[min(uint(_e344), 3u)];
    result_3 = _e346;
    DeviceMemoryBarrierWithGroupSync();
    GroupMemoryBarrierWithGroupSync();
    uint _e351 = lane_3;
    offset_5 = (((blockIdx_1.x * 4u) + _e351) * 8u);
    uint _e356 = result_3;
    uint _e358[2] = output_7;
    uint _e359 = offset_5;
    uint _e362 = phase_3;
    local_31 = uint(((_e359 + 6u) + _e362));
    local_46 = _e358;
    uint _e367 = local_31;
    uint _e369 = local_46[1];
    local_46[1] = (_e369 + _e367);
    uint _e373 = local_46[0];
    local_47 = uint(_e373);
    uint _e377 = local_46[1];
    output_9.Store(uint(_e377)*4, asuint(_e356));
}
