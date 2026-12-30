// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size3;
    uint size4;
};

struct type_1 {
    uint inner[4];
};
typedef uint type_3[1];
struct type_4 {
    uint inner[2];
};
struct type_5 {
    type_4 inner[2];
};

uint naga_div(uint lhs, uint rhs) {
    return lhs / metal::select(rhs, 1u, rhs == 0u);
}

uint naga_mod(uint lhs, uint rhs) {
    return lhs % metal::select(rhs, 1u, rhs == 0u);
}

uint phase_exchange_10u(
    uint phase_4,
    uint value_2,
    thread metal::uint3& threadIdx_2,
    threadgroup uint& counter,
    threadgroup type_5& slots_1,
    threadgroup type_1& slots_2
) {
    uint first = {};
    uint second = {};
    uint neighbor = {};
    uint next_4 = {};
    uint next_5 = {};
    uint local_48 = {};
    uint local_49 = {};
    metal::uint3 _e3 = threadIdx_2;
    uint lane_4 = _e3.x;
    if (lane_4 == 0u) {
        if (phase_4 == 0u) {
            counter = (value_2 + 10u) + 40u;
        } else {
            uint _e17 = counter;
            counter = _e17 + (phase_4 * 3u);
        }
    }
    metal::threadgroup_barrier(metal::mem_flags::mem_device);
    metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
    uint saved_counter = counter;
    {
        if (phase_4 == 0u) {
            slots_1.inner[naga_div(lane_4, 2u)].inner[naga_mod(lane_4, 2u)] = value_2 + 10u;
        }
        metal::threadgroup_barrier(metal::mem_flags::mem_device);
        metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
        neighbor = naga_mod(lane_4 + 1u, 4u);
        uint _e37 = neighbor;
        uint _e42 = neighbor;
        uint _e46 = slots_1.inner[naga_div(_e37, 2u)].inner[naga_mod(_e42, 2u)];
        next_4 = _e46;
        metal::threadgroup_barrier(metal::mem_flags::mem_device);
        metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
        if (phase_4 != 0u) {
            uint _e50 = next_4;
            slots_1.inner[naga_div(lane_4, 2u)].inner[naga_mod(lane_4, 2u)] = _e50 + phase_4;
        }
        metal::threadgroup_barrier(metal::mem_flags::mem_device);
        metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
        uint _e64 = slots_1.inner[naga_div(lane_4, 2u)].inner[naga_mod(lane_4, 2u)];
        first = _e64;
    }
    {
        if (phase_4 == 0u) {
            slots_2.inner[lane_4] = (value_2 + 10u) + 20u;
        }
        metal::threadgroup_barrier(metal::mem_flags::mem_device);
        metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
        uint _e80 = slots_2.inner[naga_mod(lane_4 + 3u, 4u)];
        next_5 = _e80;
        metal::threadgroup_barrier(metal::mem_flags::mem_device);
        metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
        if (phase_4 != 0u) {
            uint _e86 = next_5;
            slots_2.inner[lane_4] = _e86 + (phase_4 * 2u);
        }
        metal::threadgroup_barrier(metal::mem_flags::mem_device);
        metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
        uint _e90 = slots_2.inner[lane_4];
        second = _e90;
    }
    uint _e92 = second;
    local_48 = 8u;
    uint _e95 = local_48;
    uint _e97 = first;
    local_49 = 16u;
    uint _e101 = local_49;
    uint result_4 = (_e97 | (_e92 << _e95)) | (saved_counter << _e101);
    metal::threadgroup_barrier(metal::mem_flags::mem_device);
    metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
    return result_4;
}

uint phase_exchange_100u(
    uint phase_5,
    uint value_3,
    thread metal::uint3& threadIdx_2,
    threadgroup uint& counter_1,
    threadgroup type_5& slots_3,
    threadgroup type_1& slots_4
) {
    uint first_1 = {};
    uint second_1 = {};
    uint neighbor_1 = {};
    uint next_6 = {};
    uint next_7 = {};
    uint local_50 = {};
    uint local_51 = {};
    metal::uint3 _e3 = threadIdx_2;
    uint lane_5 = _e3.x;
    if (lane_5 == 0u) {
        if (phase_5 == 0u) {
            counter_1 = (value_3 + 100u) + 40u;
        } else {
            uint _e17 = counter_1;
            counter_1 = _e17 + (phase_5 * 3u);
        }
    }
    metal::threadgroup_barrier(metal::mem_flags::mem_device);
    metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
    uint saved_counter_1 = counter_1;
    {
        if (phase_5 == 0u) {
            slots_3.inner[naga_div(lane_5, 2u)].inner[naga_mod(lane_5, 2u)] = value_3 + 100u;
        }
        metal::threadgroup_barrier(metal::mem_flags::mem_device);
        metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
        neighbor_1 = naga_mod(lane_5 + 1u, 4u);
        uint _e37 = neighbor_1;
        uint _e42 = neighbor_1;
        uint _e46 = slots_3.inner[naga_div(_e37, 2u)].inner[naga_mod(_e42, 2u)];
        next_6 = _e46;
        metal::threadgroup_barrier(metal::mem_flags::mem_device);
        metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
        if (phase_5 != 0u) {
            uint _e50 = next_6;
            slots_3.inner[naga_div(lane_5, 2u)].inner[naga_mod(lane_5, 2u)] = _e50 + phase_5;
        }
        metal::threadgroup_barrier(metal::mem_flags::mem_device);
        metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
        uint _e64 = slots_3.inner[naga_div(lane_5, 2u)].inner[naga_mod(lane_5, 2u)];
        first_1 = _e64;
    }
    {
        if (phase_5 == 0u) {
            slots_4.inner[lane_5] = (value_3 + 100u) + 20u;
        }
        metal::threadgroup_barrier(metal::mem_flags::mem_device);
        metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
        uint _e80 = slots_4.inner[naga_mod(lane_5 + 3u, 4u)];
        next_7 = _e80;
        metal::threadgroup_barrier(metal::mem_flags::mem_device);
        metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
        if (phase_5 != 0u) {
            uint _e86 = next_7;
            slots_4.inner[lane_5] = _e86 + (phase_5 * 2u);
        }
        metal::threadgroup_barrier(metal::mem_flags::mem_device);
        metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
        uint _e90 = slots_4.inner[lane_5];
        second_1 = _e90;
    }
    uint _e92 = second_1;
    local_50 = 8u;
    uint _e95 = local_50;
    uint _e97 = first_1;
    local_51 = 16u;
    uint _e101 = local_51;
    uint result_5 = (_e97 | (_e92 << _e95)) | (saved_counter_1 << _e101);
    metal::threadgroup_barrier(metal::mem_flags::mem_device);
    metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
    return result_5;
}

struct device_sharedInput {
};
kernel void device_shared(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, uint __local_invocation_index [[thread_index_in_threadgroup]]
, threadgroup type_1& slots
, device type_3& output_8 [[user(fake0)]]
, threadgroup uint& counter
, threadgroup type_5& slots_1
, threadgroup type_1& slots_2
, threadgroup uint& counter_1
, threadgroup type_5& slots_3
, threadgroup type_1& slots_4
, constant _mslBufferSizes& _buffer_sizes [[user(fake0)]]
) {
    metal::uint3 threadIdx_2 = {};
    metal::uint3 blockIdx_2 = {};
    if (__local_invocation_index == 0u) {
        slots = {};
        counter = {};
        slots_1 = {};
        slots_2 = {};
        counter_1 = {};
        slots_3 = {};
        slots_4 = {};
    }
    metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
    type_4 output = {};
    type_4 output_1 = {};
    uint value = {};
    uint offset = {};
    uint local = {};
    uint local_1 = {};
    uint local_2 = {};
    uint local_3 = {};
    uint local_4 = {};
    uint local_5 = {};
    type_4 output_2 = {};
    uint phase = {};
    uint lane = {};
    uint next = {};
    uint result = {};
    uint offset_1 = {};
    uint local_6 = {};
    type_4 output_3 = {};
    uint phase_1 = {};
    uint lane_1 = {};
    uint next_1 = {};
    uint result_1 = {};
    uint offset_2 = {};
    uint local_7 = {};
    type_4 local_8 = {};
    uint local_9 = {};
    type_4 local_10 = {};
    uint local_11 = {};
    type_4 local_12 = {};
    uint local_13 = {};
    type_4 local_14 = {};
    uint local_15 = {};
    type_4 local_16 = {};
    uint local_17 = {};
    type_4 local_18 = {};
    uint local_19 = {};
    type_4 local_20 = {};
    uint local_21 = {};
    type_4 local_22 = {};
    uint local_23 = {};
    output = type_4 {};
    output.inner[0] = 2u;
    output.inner[1] = 0u;
    threadIdx_2 = threadIdx;
    blockIdx_2 = blockIdx;
    type_4 _e11 = output;
    value = uint {};
    offset = uint {};
    local = uint {};
    local_1 = uint {};
    local_2 = uint {};
    local_3 = uint {};
    local_4 = uint {};
    local_5 = uint {};
    phase = uint {};
    lane = uint {};
    next = uint {};
    result = uint {};
    offset_1 = uint {};
    local_6 = uint {};
    phase_1 = uint {};
    lane_1 = uint {};
    next_1 = uint {};
    result_1 = uint {};
    offset_2 = uint {};
    local_7 = uint {};
    output_1 = _e11;
    metal::uint3 _e57 = threadIdx_2;
    value = (blockIdx.x * 16u) + _e57.x;
    metal::uint3 _e65 = threadIdx_2;
    offset = ((blockIdx.x * 4u) + _e65.x) * 8u;
    uint _e71 = value;
    uint _e73 = phase_exchange_10u(0u, _e71, threadIdx_2, counter, slots_1, slots_2);
    type_4 _e75 = output_1;
    uint _e76 = offset;
    local = _e76;
    local_8 = _e75;
    uint _e79 = local;
    uint _e81 = local_8.inner[1];
    local_8.inner[1] = _e81 + _e79;
    uint _e85 = local_8.inner[0];
    local_9 = static_cast<uint>(_e85);
    uint _e89 = local_8.inner[1];
    output_8[static_cast<uint>(_e89)] = _e73;
    uint _e93 = value;
    uint _e95 = phase_exchange_100u(0u, _e93, threadIdx_2, counter_1, slots_3, slots_4);
    type_4 _e96 = output_1;
    uint _e97 = offset;
    local_1 = static_cast<uint>(_e97 + 1u);
    local_10 = _e96;
    uint _e103 = local_1;
    uint _e105 = local_10.inner[1];
    local_10.inner[1] = _e105 + _e103;
    uint _e109 = local_10.inner[0];
    local_11 = static_cast<uint>(_e109);
    uint _e113 = local_10.inner[1];
    output_8[static_cast<uint>(_e113)] = _e95;
    uint _e118 = phase_exchange_10u(1u, 0u, threadIdx_2, counter, slots_1, slots_2);
    type_4 _e119 = output_1;
    uint _e120 = offset;
    local_2 = static_cast<uint>(_e120 + 2u);
    local_12 = _e119;
    uint _e126 = local_2;
    uint _e128 = local_12.inner[1];
    local_12.inner[1] = _e128 + _e126;
    uint _e132 = local_12.inner[0];
    local_13 = static_cast<uint>(_e132);
    uint _e136 = local_12.inner[1];
    output_8[static_cast<uint>(_e136)] = _e118;
    uint _e141 = phase_exchange_100u(1u, 0u, threadIdx_2, counter_1, slots_3, slots_4);
    type_4 _e142 = output_1;
    uint _e143 = offset;
    local_3 = static_cast<uint>(_e143 + 3u);
    local_14 = _e142;
    uint _e149 = local_3;
    uint _e151 = local_14.inner[1];
    local_14.inner[1] = _e151 + _e149;
    uint _e155 = local_14.inner[0];
    local_15 = static_cast<uint>(_e155);
    uint _e159 = local_14.inner[1];
    output_8[static_cast<uint>(_e159)] = _e141;
    uint _e164 = phase_exchange_10u(2u, 0u, threadIdx_2, counter, slots_1, slots_2);
    type_4 _e165 = output_1;
    uint _e166 = offset;
    local_4 = static_cast<uint>(_e166 + 4u);
    local_16 = _e165;
    uint _e172 = local_4;
    uint _e174 = local_16.inner[1];
    local_16.inner[1] = _e174 + _e172;
    uint _e178 = local_16.inner[0];
    local_17 = static_cast<uint>(_e178);
    uint _e182 = local_16.inner[1];
    output_8[static_cast<uint>(_e182)] = _e164;
    uint _e187 = phase_exchange_100u(2u, 0u, threadIdx_2, counter_1, slots_3, slots_4);
    type_4 _e188 = output_1;
    uint _e189 = offset;
    local_5 = static_cast<uint>(_e189 + 5u);
    local_18 = _e188;
    uint _e195 = local_5;
    uint _e197 = local_18.inner[1];
    local_18.inner[1] = _e197 + _e195;
    uint _e201 = local_18.inner[0];
    local_19 = static_cast<uint>(_e201);
    uint _e205 = local_18.inner[1];
    output_8[static_cast<uint>(_e205)] = _e187;
    type_4 _e208 = output_1;
    phase = uint {};
    lane = uint {};
    next = uint {};
    result = uint {};
    offset_1 = uint {};
    local_6 = uint {};
    output_2 = _e208;
    phase = 0u;
    metal::uint3 _e225 = threadIdx_2;
    lane = _e225.x;
    uint _e228 = phase;
    if (_e228 == 0u) {
        uint _e236 = lane;
        uint _e238 = lane;
        slots.inner[_e238] = (700u + (blockIdx.x * 16u)) + _e236;
    }
    metal::threadgroup_barrier(metal::mem_flags::mem_device);
    metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
    uint _e241 = lane;
    uint _e248 = slots.inner[naga_mod(_e241 + 1u, 4u)];
    next = _e248;
    metal::threadgroup_barrier(metal::mem_flags::mem_device);
    metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
    uint _e250 = phase;
    if (_e250 != 0u) {
        uint _e253 = next;
        uint _e254 = phase;
        uint _e256 = lane;
        slots.inner[_e256] = _e253 + _e254;
    }
    metal::threadgroup_barrier(metal::mem_flags::mem_device);
    metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
    uint _e258 = lane;
    uint _e260 = slots.inner[_e258];
    result = _e260;
    metal::threadgroup_barrier(metal::mem_flags::mem_device);
    metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
    uint _e265 = lane;
    offset_1 = ((blockIdx.x * 4u) + _e265) * 8u;
    uint _e270 = result;
    type_4 _e272 = output_2;
    uint _e273 = offset_1;
    uint _e276 = phase;
    local_6 = static_cast<uint>((_e273 + 6u) + _e276);
    local_20 = _e272;
    uint _e281 = local_6;
    uint _e283 = local_20.inner[1];
    local_20.inner[1] = _e283 + _e281;
    uint _e287 = local_20.inner[0];
    local_21 = static_cast<uint>(_e287);
    uint _e291 = local_20.inner[1];
    output_8[static_cast<uint>(_e291)] = _e270;
    type_4 _e294 = output_1;
    phase_1 = uint {};
    lane_1 = uint {};
    next_1 = uint {};
    result_1 = uint {};
    offset_2 = uint {};
    local_7 = uint {};
    output_3 = _e294;
    phase_1 = 1u;
    metal::uint3 _e311 = threadIdx_2;
    lane_1 = _e311.x;
    uint _e314 = phase_1;
    if (_e314 == 0u) {
        uint _e322 = lane_1;
        uint _e324 = lane_1;
        slots.inner[_e324] = (700u + (blockIdx.x * 16u)) + _e322;
    }
    metal::threadgroup_barrier(metal::mem_flags::mem_device);
    metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
    uint _e327 = lane_1;
    uint _e334 = slots.inner[naga_mod(_e327 + 1u, 4u)];
    next_1 = _e334;
    metal::threadgroup_barrier(metal::mem_flags::mem_device);
    metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
    uint _e336 = phase_1;
    if (_e336 != 0u) {
        uint _e339 = next_1;
        uint _e340 = phase_1;
        uint _e342 = lane_1;
        slots.inner[_e342] = _e339 + _e340;
    }
    metal::threadgroup_barrier(metal::mem_flags::mem_device);
    metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
    uint _e344 = lane_1;
    uint _e346 = slots.inner[_e344];
    result_1 = _e346;
    metal::threadgroup_barrier(metal::mem_flags::mem_device);
    metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
    uint _e351 = lane_1;
    offset_2 = ((blockIdx.x * 4u) + _e351) * 8u;
    uint _e356 = result_1;
    type_4 _e358 = output_3;
    uint _e359 = offset_2;
    uint _e362 = phase_1;
    local_7 = static_cast<uint>((_e359 + 6u) + _e362);
    local_22 = _e358;
    uint _e367 = local_7;
    uint _e369 = local_22.inner[1];
    local_22.inner[1] = _e369 + _e367;
    uint _e373 = local_22.inner[0];
    local_23 = static_cast<uint>(_e373);
    uint _e377 = local_22.inner[1];
    output_8[static_cast<uint>(_e377)] = _e356;
}


struct forwarded_sharedInput {
};
kernel void forwarded_shared(
  metal::uint3 threadIdx_1 [[thread_position_in_threadgroup]]
, metal::uint3 blockIdx_1 [[threadgroup_position_in_grid]]
, uint __local_invocation_index [[thread_index_in_threadgroup]]
, threadgroup type_1& slots
, device type_3& output_9 [[user(fake0)]]
, threadgroup uint& counter
, threadgroup type_5& slots_1
, threadgroup type_1& slots_2
, threadgroup uint& counter_1
, threadgroup type_5& slots_3
, threadgroup type_1& slots_4
, constant _mslBufferSizes& _buffer_sizes [[user(fake0)]]
) {
    metal::uint3 threadIdx_2 = {};
    metal::uint3 blockIdx_2 = {};
    if (__local_invocation_index == 0u) {
        slots = {};
        counter = {};
        slots_1 = {};
        slots_2 = {};
        counter_1 = {};
        slots_3 = {};
        slots_4 = {};
    }
    metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
    type_4 output_4 = {};
    type_4 output_5 = {};
    uint value_1 = {};
    uint offset_3 = {};
    uint local_24 = {};
    uint local_25 = {};
    uint local_26 = {};
    uint local_27 = {};
    uint local_28 = {};
    uint local_29 = {};
    type_4 output_6 = {};
    uint phase_2 = {};
    uint lane_2 = {};
    uint next_2 = {};
    uint result_2 = {};
    uint offset_4 = {};
    uint local_30 = {};
    type_4 output_7 = {};
    uint phase_3 = {};
    uint lane_3 = {};
    uint next_3 = {};
    uint result_3 = {};
    uint offset_5 = {};
    uint local_31 = {};
    type_4 local_32 = {};
    uint local_33 = {};
    type_4 local_34 = {};
    uint local_35 = {};
    type_4 local_36 = {};
    uint local_37 = {};
    type_4 local_38 = {};
    uint local_39 = {};
    type_4 local_40 = {};
    uint local_41 = {};
    type_4 local_42 = {};
    uint local_43 = {};
    type_4 local_44 = {};
    uint local_45 = {};
    type_4 local_46 = {};
    uint local_47 = {};
    output_4 = type_4 {};
    output_4.inner[0] = 2u;
    output_4.inner[1] = 0u;
    threadIdx_2 = threadIdx_1;
    blockIdx_2 = blockIdx_1;
    type_4 _e11 = output_4;
    value_1 = uint {};
    offset_3 = uint {};
    local_24 = uint {};
    local_25 = uint {};
    local_26 = uint {};
    local_27 = uint {};
    local_28 = uint {};
    local_29 = uint {};
    phase_2 = uint {};
    lane_2 = uint {};
    next_2 = uint {};
    result_2 = uint {};
    offset_4 = uint {};
    local_30 = uint {};
    phase_3 = uint {};
    lane_3 = uint {};
    next_3 = uint {};
    result_3 = uint {};
    offset_5 = uint {};
    local_31 = uint {};
    output_5 = _e11;
    metal::uint3 _e57 = threadIdx_2;
    value_1 = (blockIdx_1.x * 16u) + _e57.x;
    metal::uint3 _e65 = threadIdx_2;
    offset_3 = ((blockIdx_1.x * 4u) + _e65.x) * 8u;
    uint _e71 = value_1;
    uint _e73 = phase_exchange_10u(0u, _e71, threadIdx_2, counter, slots_1, slots_2);
    type_4 _e75 = output_5;
    uint _e76 = offset_3;
    local_24 = _e76;
    local_32 = _e75;
    uint _e79 = local_24;
    uint _e81 = local_32.inner[1];
    local_32.inner[1] = _e81 + _e79;
    uint _e85 = local_32.inner[0];
    local_33 = static_cast<uint>(_e85);
    uint _e89 = local_32.inner[1];
    output_9[static_cast<uint>(_e89)] = _e73;
    uint _e93 = value_1;
    uint _e95 = phase_exchange_100u(0u, _e93, threadIdx_2, counter_1, slots_3, slots_4);
    type_4 _e96 = output_5;
    uint _e97 = offset_3;
    local_25 = static_cast<uint>(_e97 + 1u);
    local_34 = _e96;
    uint _e103 = local_25;
    uint _e105 = local_34.inner[1];
    local_34.inner[1] = _e105 + _e103;
    uint _e109 = local_34.inner[0];
    local_35 = static_cast<uint>(_e109);
    uint _e113 = local_34.inner[1];
    output_9[static_cast<uint>(_e113)] = _e95;
    uint _e118 = phase_exchange_10u(1u, 0u, threadIdx_2, counter, slots_1, slots_2);
    type_4 _e119 = output_5;
    uint _e120 = offset_3;
    local_26 = static_cast<uint>(_e120 + 2u);
    local_36 = _e119;
    uint _e126 = local_26;
    uint _e128 = local_36.inner[1];
    local_36.inner[1] = _e128 + _e126;
    uint _e132 = local_36.inner[0];
    local_37 = static_cast<uint>(_e132);
    uint _e136 = local_36.inner[1];
    output_9[static_cast<uint>(_e136)] = _e118;
    uint _e141 = phase_exchange_100u(1u, 0u, threadIdx_2, counter_1, slots_3, slots_4);
    type_4 _e142 = output_5;
    uint _e143 = offset_3;
    local_27 = static_cast<uint>(_e143 + 3u);
    local_38 = _e142;
    uint _e149 = local_27;
    uint _e151 = local_38.inner[1];
    local_38.inner[1] = _e151 + _e149;
    uint _e155 = local_38.inner[0];
    local_39 = static_cast<uint>(_e155);
    uint _e159 = local_38.inner[1];
    output_9[static_cast<uint>(_e159)] = _e141;
    uint _e164 = phase_exchange_10u(2u, 0u, threadIdx_2, counter, slots_1, slots_2);
    type_4 _e165 = output_5;
    uint _e166 = offset_3;
    local_28 = static_cast<uint>(_e166 + 4u);
    local_40 = _e165;
    uint _e172 = local_28;
    uint _e174 = local_40.inner[1];
    local_40.inner[1] = _e174 + _e172;
    uint _e178 = local_40.inner[0];
    local_41 = static_cast<uint>(_e178);
    uint _e182 = local_40.inner[1];
    output_9[static_cast<uint>(_e182)] = _e164;
    uint _e187 = phase_exchange_100u(2u, 0u, threadIdx_2, counter_1, slots_3, slots_4);
    type_4 _e188 = output_5;
    uint _e189 = offset_3;
    local_29 = static_cast<uint>(_e189 + 5u);
    local_42 = _e188;
    uint _e195 = local_29;
    uint _e197 = local_42.inner[1];
    local_42.inner[1] = _e197 + _e195;
    uint _e201 = local_42.inner[0];
    local_43 = static_cast<uint>(_e201);
    uint _e205 = local_42.inner[1];
    output_9[static_cast<uint>(_e205)] = _e187;
    type_4 _e208 = output_5;
    phase_2 = uint {};
    lane_2 = uint {};
    next_2 = uint {};
    result_2 = uint {};
    offset_4 = uint {};
    local_30 = uint {};
    output_6 = _e208;
    phase_2 = 0u;
    metal::uint3 _e225 = threadIdx_2;
    lane_2 = _e225.x;
    uint _e228 = phase_2;
    if (_e228 == 0u) {
        uint _e236 = lane_2;
        uint _e238 = lane_2;
        slots.inner[_e238] = (700u + (blockIdx_1.x * 16u)) + _e236;
    }
    metal::threadgroup_barrier(metal::mem_flags::mem_device);
    metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
    uint _e241 = lane_2;
    uint _e248 = slots.inner[naga_mod(_e241 + 1u, 4u)];
    next_2 = _e248;
    metal::threadgroup_barrier(metal::mem_flags::mem_device);
    metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
    uint _e250 = phase_2;
    if (_e250 != 0u) {
        uint _e253 = next_2;
        uint _e254 = phase_2;
        uint _e256 = lane_2;
        slots.inner[_e256] = _e253 + _e254;
    }
    metal::threadgroup_barrier(metal::mem_flags::mem_device);
    metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
    uint _e258 = lane_2;
    uint _e260 = slots.inner[_e258];
    result_2 = _e260;
    metal::threadgroup_barrier(metal::mem_flags::mem_device);
    metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
    uint _e265 = lane_2;
    offset_4 = ((blockIdx_1.x * 4u) + _e265) * 8u;
    uint _e270 = result_2;
    type_4 _e272 = output_6;
    uint _e273 = offset_4;
    uint _e276 = phase_2;
    local_30 = static_cast<uint>((_e273 + 6u) + _e276);
    local_44 = _e272;
    uint _e281 = local_30;
    uint _e283 = local_44.inner[1];
    local_44.inner[1] = _e283 + _e281;
    uint _e287 = local_44.inner[0];
    local_45 = static_cast<uint>(_e287);
    uint _e291 = local_44.inner[1];
    output_9[static_cast<uint>(_e291)] = _e270;
    type_4 _e294 = output_5;
    phase_3 = uint {};
    lane_3 = uint {};
    next_3 = uint {};
    result_3 = uint {};
    offset_5 = uint {};
    local_31 = uint {};
    output_7 = _e294;
    phase_3 = 1u;
    metal::uint3 _e311 = threadIdx_2;
    lane_3 = _e311.x;
    uint _e314 = phase_3;
    if (_e314 == 0u) {
        uint _e322 = lane_3;
        uint _e324 = lane_3;
        slots.inner[_e324] = (700u + (blockIdx_1.x * 16u)) + _e322;
    }
    metal::threadgroup_barrier(metal::mem_flags::mem_device);
    metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
    uint _e327 = lane_3;
    uint _e334 = slots.inner[naga_mod(_e327 + 1u, 4u)];
    next_3 = _e334;
    metal::threadgroup_barrier(metal::mem_flags::mem_device);
    metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
    uint _e336 = phase_3;
    if (_e336 != 0u) {
        uint _e339 = next_3;
        uint _e340 = phase_3;
        uint _e342 = lane_3;
        slots.inner[_e342] = _e339 + _e340;
    }
    metal::threadgroup_barrier(metal::mem_flags::mem_device);
    metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
    uint _e344 = lane_3;
    uint _e346 = slots.inner[_e344];
    result_3 = _e346;
    metal::threadgroup_barrier(metal::mem_flags::mem_device);
    metal::threadgroup_barrier(metal::mem_flags::mem_threadgroup);
    uint _e351 = lane_3;
    offset_5 = ((blockIdx_1.x * 4u) + _e351) * 8u;
    uint _e356 = result_3;
    type_4 _e358 = output_7;
    uint _e359 = offset_5;
    uint _e362 = phase_3;
    local_31 = static_cast<uint>((_e359 + 6u) + _e362);
    local_46 = _e358;
    uint _e367 = local_31;
    uint _e369 = local_46.inner[1];
    local_46.inner[1] = _e369 + _e367;
    uint _e373 = local_46.inner[0];
    local_47 = static_cast<uint>(_e373);
    uint _e377 = local_46.inner[1];
    output_9[static_cast<uint>(_e377)] = _e356;
}
