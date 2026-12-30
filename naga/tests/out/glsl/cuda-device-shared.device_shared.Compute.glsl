#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

shared uint slots[4];

uvec3 threadIdx_2 = uvec3(0u);

uvec3 blockIdx_2 = uvec3(0u);

layout(std430) buffer type_3_block_0Compute { uint _group_0_binding_0_cs[]; };

shared uint counter;

shared uint slots_1[2][2];

shared uint slots_2[4];

shared uint counter_1;

shared uint slots_3[2][2];

shared uint slots_4[4];


uint phase_exchange_10u(uint phase_4, uint value_2) {
    uint first = 0u;
    uint second = 0u;
    uint neighbor = 0u;
    uint next_4 = 0u;
    uint next_5 = 0u;
    uint local_48 = 0u;
    uint local_49 = 0u;
    uvec3 _e3 = threadIdx_2;
    uint lane_4 = _e3.x;
    if ((lane_4 == 0u)) {
        if ((phase_4 == 0u)) {
            counter = ((value_2 + 10u) + 40u);
        } else {
            uint _e17 = counter;
            counter = (_e17 + (phase_4 * 3u));
        }
    }
    memoryBarrierBuffer();
    memoryBarrierShared();
    barrier();
    uint saved_counter = counter;
    {
        if ((phase_4 == 0u)) {
            slots_1[(lane_4 / 2u)][(lane_4 - 2u * (lane_4 / 2u))] = (value_2 + 10u);
        }
        memoryBarrierBuffer();
        memoryBarrierShared();
        barrier();
        uint _e33 = (lane_4 + 1u);
        neighbor = (_e33 - 4u * (_e33 / 4u));
        uint _e37 = neighbor;
        uint _e42 = neighbor;
        uint _e46 = slots_1[(_e37 / 2u)][(_e42 - 2u * (_e42 / 2u))];
        next_4 = _e46;
        memoryBarrierBuffer();
        memoryBarrierShared();
        barrier();
        if ((phase_4 != 0u)) {
            uint _e50 = next_4;
            slots_1[(lane_4 / 2u)][(lane_4 - 2u * (lane_4 / 2u))] = (_e50 + phase_4);
        }
        memoryBarrierBuffer();
        memoryBarrierShared();
        barrier();
        uint _e64 = slots_1[(lane_4 / 2u)][(lane_4 - 2u * (lane_4 / 2u))];
        first = _e64;
    }
    {
        if ((phase_4 == 0u)) {
            slots_2[lane_4] = ((value_2 + 10u) + 20u);
        }
        memoryBarrierBuffer();
        memoryBarrierShared();
        barrier();
        uint _e75 = (lane_4 + 3u);
        uint _e80 = slots_2[(_e75 - 4u * (_e75 / 4u))];
        next_5 = _e80;
        memoryBarrierBuffer();
        memoryBarrierShared();
        barrier();
        if ((phase_4 != 0u)) {
            uint _e86 = next_5;
            slots_2[lane_4] = (_e86 + (phase_4 * 2u));
        }
        memoryBarrierBuffer();
        memoryBarrierShared();
        barrier();
        uint _e90 = slots_2[lane_4];
        second = _e90;
    }
    uint _e92 = second;
    local_48 = 8u;
    uint _e95 = local_48;
    uint _e97 = first;
    local_49 = 16u;
    uint _e101 = local_49;
    uint result_4 = ((_e97 | (_e92 << _e95)) | (saved_counter << _e101));
    memoryBarrierBuffer();
    memoryBarrierShared();
    barrier();
    return result_4;
}

uint phase_exchange_100u(uint phase_5, uint value_3) {
    uint first_1 = 0u;
    uint second_1 = 0u;
    uint neighbor_1 = 0u;
    uint next_6 = 0u;
    uint next_7 = 0u;
    uint local_50 = 0u;
    uint local_51 = 0u;
    uvec3 _e3 = threadIdx_2;
    uint lane_5 = _e3.x;
    if ((lane_5 == 0u)) {
        if ((phase_5 == 0u)) {
            counter_1 = ((value_3 + 100u) + 40u);
        } else {
            uint _e17 = counter_1;
            counter_1 = (_e17 + (phase_5 * 3u));
        }
    }
    memoryBarrierBuffer();
    memoryBarrierShared();
    barrier();
    uint saved_counter_1 = counter_1;
    {
        if ((phase_5 == 0u)) {
            slots_3[(lane_5 / 2u)][(lane_5 - 2u * (lane_5 / 2u))] = (value_3 + 100u);
        }
        memoryBarrierBuffer();
        memoryBarrierShared();
        barrier();
        uint _e33 = (lane_5 + 1u);
        neighbor_1 = (_e33 - 4u * (_e33 / 4u));
        uint _e37 = neighbor_1;
        uint _e42 = neighbor_1;
        uint _e46 = slots_3[(_e37 / 2u)][(_e42 - 2u * (_e42 / 2u))];
        next_6 = _e46;
        memoryBarrierBuffer();
        memoryBarrierShared();
        barrier();
        if ((phase_5 != 0u)) {
            uint _e50 = next_6;
            slots_3[(lane_5 / 2u)][(lane_5 - 2u * (lane_5 / 2u))] = (_e50 + phase_5);
        }
        memoryBarrierBuffer();
        memoryBarrierShared();
        barrier();
        uint _e64 = slots_3[(lane_5 / 2u)][(lane_5 - 2u * (lane_5 / 2u))];
        first_1 = _e64;
    }
    {
        if ((phase_5 == 0u)) {
            slots_4[lane_5] = ((value_3 + 100u) + 20u);
        }
        memoryBarrierBuffer();
        memoryBarrierShared();
        barrier();
        uint _e75 = (lane_5 + 3u);
        uint _e80 = slots_4[(_e75 - 4u * (_e75 / 4u))];
        next_7 = _e80;
        memoryBarrierBuffer();
        memoryBarrierShared();
        barrier();
        if ((phase_5 != 0u)) {
            uint _e86 = next_7;
            slots_4[lane_5] = (_e86 + (phase_5 * 2u));
        }
        memoryBarrierBuffer();
        memoryBarrierShared();
        barrier();
        uint _e90 = slots_4[lane_5];
        second_1 = _e90;
    }
    uint _e92 = second_1;
    local_50 = 8u;
    uint _e95 = local_50;
    uint _e97 = first_1;
    local_51 = 16u;
    uint _e101 = local_51;
    uint result_5 = ((_e97 | (_e92 << _e95)) | (saved_counter_1 << _e101));
    memoryBarrierBuffer();
    memoryBarrierShared();
    barrier();
    return result_5;
}

void main() {
    if (gl_LocalInvocationID == uvec3(0u)) {
        slots = uint[4](0u, 0u, 0u, 0u);
        counter = 0u;
        slots_1 = uint[2][2](uint[2](0u, 0u), uint[2](0u, 0u));
        slots_2 = uint[4](0u, 0u, 0u, 0u);
        counter_1 = 0u;
        slots_3 = uint[2][2](uint[2](0u, 0u), uint[2](0u, 0u));
        slots_4 = uint[4](0u, 0u, 0u, 0u);
    }
    memoryBarrierShared();
    barrier();
    uvec3 threadIdx = gl_LocalInvocationID;
    uvec3 blockIdx = gl_WorkGroupID;
    uint output_[2] = uint[2](0u, 0u);
    uint output_1[2] = uint[2](0u, 0u);
    uint value = 0u;
    uint offset = 0u;
    uint local = 0u;
    uint local_1 = 0u;
    uint local_2 = 0u;
    uint local_3 = 0u;
    uint local_4 = 0u;
    uint local_5 = 0u;
    uint output_2[2] = uint[2](0u, 0u);
    uint phase = 0u;
    uint lane = 0u;
    uint next = 0u;
    uint result = 0u;
    uint offset_1 = 0u;
    uint local_6 = 0u;
    uint output_3[2] = uint[2](0u, 0u);
    uint phase_1 = 0u;
    uint lane_1 = 0u;
    uint next_1 = 0u;
    uint result_1 = 0u;
    uint offset_2 = 0u;
    uint local_7 = 0u;
    uint local_8[2] = uint[2](0u, 0u);
    uint local_9 = 0u;
    uint local_10[2] = uint[2](0u, 0u);
    uint local_11 = 0u;
    uint local_12[2] = uint[2](0u, 0u);
    uint local_13 = 0u;
    uint local_14[2] = uint[2](0u, 0u);
    uint local_15 = 0u;
    uint local_16[2] = uint[2](0u, 0u);
    uint local_17 = 0u;
    uint local_18[2] = uint[2](0u, 0u);
    uint local_19 = 0u;
    uint local_20[2] = uint[2](0u, 0u);
    uint local_21 = 0u;
    uint local_22[2] = uint[2](0u, 0u);
    uint local_23 = 0u;
    output_ = uint[2](0u, 0u);
    output_[0] = 2u;
    output_[1] = 0u;
    threadIdx_2 = threadIdx;
    blockIdx_2 = blockIdx;
    uint _e11[2] = output_;
    value = 0u;
    offset = 0u;
    local = 0u;
    local_1 = 0u;
    local_2 = 0u;
    local_3 = 0u;
    local_4 = 0u;
    local_5 = 0u;
    phase = 0u;
    lane = 0u;
    next = 0u;
    result = 0u;
    offset_1 = 0u;
    local_6 = 0u;
    phase_1 = 0u;
    lane_1 = 0u;
    next_1 = 0u;
    result_1 = 0u;
    offset_2 = 0u;
    local_7 = 0u;
    output_1 = _e11;
    uvec3 _e57 = threadIdx_2;
    value = ((blockIdx.x * 16u) + _e57.x);
    uvec3 _e65 = threadIdx_2;
    offset = (((blockIdx.x * 4u) + _e65.x) * 8u);
    uint _e71 = value;
    uint _e73 = phase_exchange_10u(0u, _e71);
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
    _group_0_binding_0_cs[uint(_e89)] = _e73;
    uint _e93 = value;
    uint _e95 = phase_exchange_100u(0u, _e93);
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
    _group_0_binding_0_cs[uint(_e113)] = _e95;
    uint _e118 = phase_exchange_10u(1u, 0u);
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
    _group_0_binding_0_cs[uint(_e136)] = _e118;
    uint _e141 = phase_exchange_100u(1u, 0u);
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
    _group_0_binding_0_cs[uint(_e159)] = _e141;
    uint _e164 = phase_exchange_10u(2u, 0u);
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
    _group_0_binding_0_cs[uint(_e182)] = _e164;
    uint _e187 = phase_exchange_100u(2u, 0u);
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
    _group_0_binding_0_cs[uint(_e205)] = _e187;
    uint _e208[2] = output_1;
    phase = 0u;
    lane = 0u;
    next = 0u;
    result = 0u;
    offset_1 = 0u;
    local_6 = 0u;
    output_2 = _e208;
    phase = 0u;
    uvec3 _e225 = threadIdx_2;
    lane = _e225.x;
    uint _e228 = phase;
    if ((_e228 == 0u)) {
        uint _e236 = lane;
        uint _e238 = lane;
        slots[_e238] = ((700u + (blockIdx.x * 16u)) + _e236);
    }
    memoryBarrierBuffer();
    memoryBarrierShared();
    barrier();
    uint _e241 = lane;
    uint _e243 = (_e241 + 1u);
    uint _e248 = slots[(_e243 - 4u * (_e243 / 4u))];
    next = _e248;
    memoryBarrierBuffer();
    memoryBarrierShared();
    barrier();
    uint _e250 = phase;
    if ((_e250 != 0u)) {
        uint _e253 = next;
        uint _e254 = phase;
        uint _e256 = lane;
        slots[_e256] = (_e253 + _e254);
    }
    memoryBarrierBuffer();
    memoryBarrierShared();
    barrier();
    uint _e258 = lane;
    uint _e260 = slots[_e258];
    result = _e260;
    memoryBarrierBuffer();
    memoryBarrierShared();
    barrier();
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
    _group_0_binding_0_cs[uint(_e291)] = _e270;
    uint _e294[2] = output_1;
    phase_1 = 0u;
    lane_1 = 0u;
    next_1 = 0u;
    result_1 = 0u;
    offset_2 = 0u;
    local_7 = 0u;
    output_3 = _e294;
    phase_1 = 1u;
    uvec3 _e311 = threadIdx_2;
    lane_1 = _e311.x;
    uint _e314 = phase_1;
    if ((_e314 == 0u)) {
        uint _e322 = lane_1;
        uint _e324 = lane_1;
        slots[_e324] = ((700u + (blockIdx.x * 16u)) + _e322);
    }
    memoryBarrierBuffer();
    memoryBarrierShared();
    barrier();
    uint _e327 = lane_1;
    uint _e329 = (_e327 + 1u);
    uint _e334 = slots[(_e329 - 4u * (_e329 / 4u))];
    next_1 = _e334;
    memoryBarrierBuffer();
    memoryBarrierShared();
    barrier();
    uint _e336 = phase_1;
    if ((_e336 != 0u)) {
        uint _e339 = next_1;
        uint _e340 = phase_1;
        uint _e342 = lane_1;
        slots[_e342] = (_e339 + _e340);
    }
    memoryBarrierBuffer();
    memoryBarrierShared();
    barrier();
    uint _e344 = lane_1;
    uint _e346 = slots[_e344];
    result_1 = _e346;
    memoryBarrierBuffer();
    memoryBarrierShared();
    barrier();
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
    _group_0_binding_0_cs[uint(_e377)] = _e356;
}

