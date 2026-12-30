var<workgroup> slots: array<u32, 4>;
var<private> threadIdx_2: vec3<u32>;
var<private> blockIdx_2: vec3<u32>;
@group(0) @binding(0)
var<storage, read_write> output_8: array<u32>;
@group(0) @binding(0)
var<storage, read_write> output_9: array<u32>;
var<workgroup> counter: u32;
var<workgroup> slots_1: array<array<u32, 2>, 2>;
var<workgroup> slots_2: array<u32, 4>;
var<workgroup> counter_1: u32;
var<workgroup> slots_3: array<array<u32, 2>, 2>;
var<workgroup> slots_4: array<u32, 4>;

fn phase_exchange_10u(phase_4: u32, value_2: u32) -> u32 {
    var first: u32;
    var second: u32;
    var neighbor: u32;
    var next_4: u32;
    var next_5: u32;
    var local_48: u32;
    var local_49: u32;

    let _e3 = threadIdx_2;
    let lane_4 = _e3.x;
    if (lane_4 == 0u) {
        if (phase_4 == 0u) {
            counter = ((value_2 + 10u) + 40u);
        } else {
            let _e17 = counter;
            counter = (_e17 + (phase_4 * 3u));
        }
    }
    storageBarrier();
    workgroupBarrier();
    let saved_counter = counter;
    {
        if (phase_4 == 0u) {
            slots_1[(lane_4 / 2u)][(lane_4 % 2u)] = (value_2 + 10u);
        }
        storageBarrier();
        workgroupBarrier();
        neighbor = ((lane_4 + 1u) % 4u);
        let _e37 = neighbor;
        let _e42 = neighbor;
        let _e46 = slots_1[(_e37 / 2u)][(_e42 % 2u)];
        next_4 = _e46;
        storageBarrier();
        workgroupBarrier();
        if (phase_4 != 0u) {
            let _e50 = next_4;
            slots_1[(lane_4 / 2u)][(lane_4 % 2u)] = (_e50 + phase_4);
        }
        storageBarrier();
        workgroupBarrier();
        let _e64 = slots_1[(lane_4 / 2u)][(lane_4 % 2u)];
        first = _e64;
    }
    {
        if (phase_4 == 0u) {
            slots_2[lane_4] = ((value_2 + 10u) + 20u);
        }
        storageBarrier();
        workgroupBarrier();
        let _e80 = slots_2[((lane_4 + 3u) % 4u)];
        next_5 = _e80;
        storageBarrier();
        workgroupBarrier();
        if (phase_4 != 0u) {
            let _e86 = next_5;
            slots_2[lane_4] = (_e86 + (phase_4 * 2u));
        }
        storageBarrier();
        workgroupBarrier();
        let _e90 = slots_2[lane_4];
        second = _e90;
    }
    let _e92 = second;
    local_48 = 8u;
    let _e95 = local_48;
    let _e97 = first;
    local_49 = 16u;
    let _e101 = local_49;
    let result_4 = ((_e97 | (_e92 << _e95)) | (saved_counter << _e101));
    storageBarrier();
    workgroupBarrier();
    return result_4;
}

fn phase_exchange_100u(phase_5: u32, value_3: u32) -> u32 {
    var first_1: u32;
    var second_1: u32;
    var neighbor_1: u32;
    var next_6: u32;
    var next_7: u32;
    var local_50: u32;
    var local_51: u32;

    let _e3 = threadIdx_2;
    let lane_5 = _e3.x;
    if (lane_5 == 0u) {
        if (phase_5 == 0u) {
            counter_1 = ((value_3 + 100u) + 40u);
        } else {
            let _e17 = counter_1;
            counter_1 = (_e17 + (phase_5 * 3u));
        }
    }
    storageBarrier();
    workgroupBarrier();
    let saved_counter_1 = counter_1;
    {
        if (phase_5 == 0u) {
            slots_3[(lane_5 / 2u)][(lane_5 % 2u)] = (value_3 + 100u);
        }
        storageBarrier();
        workgroupBarrier();
        neighbor_1 = ((lane_5 + 1u) % 4u);
        let _e37 = neighbor_1;
        let _e42 = neighbor_1;
        let _e46 = slots_3[(_e37 / 2u)][(_e42 % 2u)];
        next_6 = _e46;
        storageBarrier();
        workgroupBarrier();
        if (phase_5 != 0u) {
            let _e50 = next_6;
            slots_3[(lane_5 / 2u)][(lane_5 % 2u)] = (_e50 + phase_5);
        }
        storageBarrier();
        workgroupBarrier();
        let _e64 = slots_3[(lane_5 / 2u)][(lane_5 % 2u)];
        first_1 = _e64;
    }
    {
        if (phase_5 == 0u) {
            slots_4[lane_5] = ((value_3 + 100u) + 20u);
        }
        storageBarrier();
        workgroupBarrier();
        let _e80 = slots_4[((lane_5 + 3u) % 4u)];
        next_7 = _e80;
        storageBarrier();
        workgroupBarrier();
        if (phase_5 != 0u) {
            let _e86 = next_7;
            slots_4[lane_5] = (_e86 + (phase_5 * 2u));
        }
        storageBarrier();
        workgroupBarrier();
        let _e90 = slots_4[lane_5];
        second_1 = _e90;
    }
    let _e92 = second_1;
    local_50 = 8u;
    let _e95 = local_50;
    let _e97 = first_1;
    local_51 = 16u;
    let _e101 = local_51;
    let result_5 = ((_e97 | (_e92 << _e95)) | (saved_counter_1 << _e101));
    storageBarrier();
    workgroupBarrier();
    return result_5;
}

@compute @workgroup_size(4, 1, 1)
fn device_shared(@builtin(local_invocation_id) threadIdx: vec3<u32>, @builtin(workgroup_id) blockIdx: vec3<u32>) {
    var output: array<u32, 2>;
    var output_1: array<u32, 2>;
    var value: u32;
    var offset: u32;
    var local: u32;
    var local_1: u32;
    var local_2: u32;
    var local_3: u32;
    var local_4: u32;
    var local_5: u32;
    var output_2: array<u32, 2>;
    var phase: u32;
    var lane: u32;
    var next: u32;
    var result: u32;
    var offset_1: u32;
    var local_6: u32;
    var output_3: array<u32, 2>;
    var phase_1: u32;
    var lane_1: u32;
    var next_1: u32;
    var result_1: u32;
    var offset_2: u32;
    var local_7: u32;
    var local_8: array<u32, 2>;
    var local_9: u32;
    var local_10: array<u32, 2>;
    var local_11: u32;
    var local_12: array<u32, 2>;
    var local_13: u32;
    var local_14: array<u32, 2>;
    var local_15: u32;
    var local_16: array<u32, 2>;
    var local_17: u32;
    var local_18: array<u32, 2>;
    var local_19: u32;
    var local_20: array<u32, 2>;
    var local_21: u32;
    var local_22: array<u32, 2>;
    var local_23: u32;

    output = array<u32, 2>();
    output[0] = 2u;
    output[1] = 0u;
    threadIdx_2 = threadIdx;
    blockIdx_2 = blockIdx;
    let _e11 = output;
    value = u32();
    offset = u32();
    local = u32();
    local_1 = u32();
    local_2 = u32();
    local_3 = u32();
    local_4 = u32();
    local_5 = u32();
    phase = u32();
    lane = u32();
    next = u32();
    result = u32();
    offset_1 = u32();
    local_6 = u32();
    phase_1 = u32();
    lane_1 = u32();
    next_1 = u32();
    result_1 = u32();
    offset_2 = u32();
    local_7 = u32();
    output_1 = _e11;
    let _e57 = threadIdx_2;
    value = ((blockIdx.x * 16u) + _e57.x);
    let _e65 = threadIdx_2;
    offset = (((blockIdx.x * 4u) + _e65.x) * 8u);
    let _e71 = value;
    let _e73 = phase_exchange_10u(0u, _e71);
    let _e75 = output_1;
    let _e76 = offset;
    local = _e76;
    local_8 = _e75;
    let _e79 = local;
    let _e81 = local_8[1];
    local_8[1] = (_e81 + _e79);
    let _e85 = local_8[0];
    local_9 = u32(_e85);
    let _e89 = local_8[1];
    output_8[u32(_e89)] = _e73;
    let _e93 = value;
    let _e95 = phase_exchange_100u(0u, _e93);
    let _e96 = output_1;
    let _e97 = offset;
    local_1 = u32((_e97 + 1u));
    local_10 = _e96;
    let _e103 = local_1;
    let _e105 = local_10[1];
    local_10[1] = (_e105 + _e103);
    let _e109 = local_10[0];
    local_11 = u32(_e109);
    let _e113 = local_10[1];
    output_8[u32(_e113)] = _e95;
    let _e118 = phase_exchange_10u(1u, 0u);
    let _e119 = output_1;
    let _e120 = offset;
    local_2 = u32((_e120 + 2u));
    local_12 = _e119;
    let _e126 = local_2;
    let _e128 = local_12[1];
    local_12[1] = (_e128 + _e126);
    let _e132 = local_12[0];
    local_13 = u32(_e132);
    let _e136 = local_12[1];
    output_8[u32(_e136)] = _e118;
    let _e141 = phase_exchange_100u(1u, 0u);
    let _e142 = output_1;
    let _e143 = offset;
    local_3 = u32((_e143 + 3u));
    local_14 = _e142;
    let _e149 = local_3;
    let _e151 = local_14[1];
    local_14[1] = (_e151 + _e149);
    let _e155 = local_14[0];
    local_15 = u32(_e155);
    let _e159 = local_14[1];
    output_8[u32(_e159)] = _e141;
    let _e164 = phase_exchange_10u(2u, 0u);
    let _e165 = output_1;
    let _e166 = offset;
    local_4 = u32((_e166 + 4u));
    local_16 = _e165;
    let _e172 = local_4;
    let _e174 = local_16[1];
    local_16[1] = (_e174 + _e172);
    let _e178 = local_16[0];
    local_17 = u32(_e178);
    let _e182 = local_16[1];
    output_8[u32(_e182)] = _e164;
    let _e187 = phase_exchange_100u(2u, 0u);
    let _e188 = output_1;
    let _e189 = offset;
    local_5 = u32((_e189 + 5u));
    local_18 = _e188;
    let _e195 = local_5;
    let _e197 = local_18[1];
    local_18[1] = (_e197 + _e195);
    let _e201 = local_18[0];
    local_19 = u32(_e201);
    let _e205 = local_18[1];
    output_8[u32(_e205)] = _e187;
    let _e208 = output_1;
    phase = u32();
    lane = u32();
    next = u32();
    result = u32();
    offset_1 = u32();
    local_6 = u32();
    output_2 = _e208;
    phase = 0u;
    let _e225 = threadIdx_2;
    lane = _e225.x;
    let _e228 = phase;
    if (_e228 == 0u) {
        let _e236 = lane;
        let _e238 = lane;
        slots[_e238] = ((700u + (blockIdx.x * 16u)) + _e236);
    }
    storageBarrier();
    workgroupBarrier();
    let _e241 = lane;
    let _e248 = slots[((_e241 + 1u) % 4u)];
    next = _e248;
    storageBarrier();
    workgroupBarrier();
    let _e250 = phase;
    if (_e250 != 0u) {
        let _e253 = next;
        let _e254 = phase;
        let _e256 = lane;
        slots[_e256] = (_e253 + _e254);
    }
    storageBarrier();
    workgroupBarrier();
    let _e258 = lane;
    let _e260 = slots[_e258];
    result = _e260;
    storageBarrier();
    workgroupBarrier();
    let _e265 = lane;
    offset_1 = (((blockIdx.x * 4u) + _e265) * 8u);
    let _e270 = result;
    let _e272 = output_2;
    let _e273 = offset_1;
    let _e276 = phase;
    local_6 = u32(((_e273 + 6u) + _e276));
    local_20 = _e272;
    let _e281 = local_6;
    let _e283 = local_20[1];
    local_20[1] = (_e283 + _e281);
    let _e287 = local_20[0];
    local_21 = u32(_e287);
    let _e291 = local_20[1];
    output_8[u32(_e291)] = _e270;
    let _e294 = output_1;
    phase_1 = u32();
    lane_1 = u32();
    next_1 = u32();
    result_1 = u32();
    offset_2 = u32();
    local_7 = u32();
    output_3 = _e294;
    phase_1 = 1u;
    let _e311 = threadIdx_2;
    lane_1 = _e311.x;
    let _e314 = phase_1;
    if (_e314 == 0u) {
        let _e322 = lane_1;
        let _e324 = lane_1;
        slots[_e324] = ((700u + (blockIdx.x * 16u)) + _e322);
    }
    storageBarrier();
    workgroupBarrier();
    let _e327 = lane_1;
    let _e334 = slots[((_e327 + 1u) % 4u)];
    next_1 = _e334;
    storageBarrier();
    workgroupBarrier();
    let _e336 = phase_1;
    if (_e336 != 0u) {
        let _e339 = next_1;
        let _e340 = phase_1;
        let _e342 = lane_1;
        slots[_e342] = (_e339 + _e340);
    }
    storageBarrier();
    workgroupBarrier();
    let _e344 = lane_1;
    let _e346 = slots[_e344];
    result_1 = _e346;
    storageBarrier();
    workgroupBarrier();
    let _e351 = lane_1;
    offset_2 = (((blockIdx.x * 4u) + _e351) * 8u);
    let _e356 = result_1;
    let _e358 = output_3;
    let _e359 = offset_2;
    let _e362 = phase_1;
    local_7 = u32(((_e359 + 6u) + _e362));
    local_22 = _e358;
    let _e367 = local_7;
    let _e369 = local_22[1];
    local_22[1] = (_e369 + _e367);
    let _e373 = local_22[0];
    local_23 = u32(_e373);
    let _e377 = local_22[1];
    output_8[u32(_e377)] = _e356;
}

@compute @workgroup_size(4, 1, 1)
fn forwarded_shared(@builtin(local_invocation_id) threadIdx_1: vec3<u32>, @builtin(workgroup_id) blockIdx_1: vec3<u32>) {
    var output_4: array<u32, 2>;
    var output_5: array<u32, 2>;
    var value_1: u32;
    var offset_3: u32;
    var local_24: u32;
    var local_25: u32;
    var local_26: u32;
    var local_27: u32;
    var local_28: u32;
    var local_29: u32;
    var output_6: array<u32, 2>;
    var phase_2: u32;
    var lane_2: u32;
    var next_2: u32;
    var result_2: u32;
    var offset_4: u32;
    var local_30: u32;
    var output_7: array<u32, 2>;
    var phase_3: u32;
    var lane_3: u32;
    var next_3: u32;
    var result_3: u32;
    var offset_5: u32;
    var local_31: u32;
    var local_32: array<u32, 2>;
    var local_33: u32;
    var local_34: array<u32, 2>;
    var local_35: u32;
    var local_36: array<u32, 2>;
    var local_37: u32;
    var local_38: array<u32, 2>;
    var local_39: u32;
    var local_40: array<u32, 2>;
    var local_41: u32;
    var local_42: array<u32, 2>;
    var local_43: u32;
    var local_44: array<u32, 2>;
    var local_45: u32;
    var local_46: array<u32, 2>;
    var local_47: u32;

    output_4 = array<u32, 2>();
    output_4[0] = 2u;
    output_4[1] = 0u;
    threadIdx_2 = threadIdx_1;
    blockIdx_2 = blockIdx_1;
    let _e11 = output_4;
    value_1 = u32();
    offset_3 = u32();
    local_24 = u32();
    local_25 = u32();
    local_26 = u32();
    local_27 = u32();
    local_28 = u32();
    local_29 = u32();
    phase_2 = u32();
    lane_2 = u32();
    next_2 = u32();
    result_2 = u32();
    offset_4 = u32();
    local_30 = u32();
    phase_3 = u32();
    lane_3 = u32();
    next_3 = u32();
    result_3 = u32();
    offset_5 = u32();
    local_31 = u32();
    output_5 = _e11;
    let _e57 = threadIdx_2;
    value_1 = ((blockIdx_1.x * 16u) + _e57.x);
    let _e65 = threadIdx_2;
    offset_3 = (((blockIdx_1.x * 4u) + _e65.x) * 8u);
    let _e71 = value_1;
    let _e73 = phase_exchange_10u(0u, _e71);
    let _e75 = output_5;
    let _e76 = offset_3;
    local_24 = _e76;
    local_32 = _e75;
    let _e79 = local_24;
    let _e81 = local_32[1];
    local_32[1] = (_e81 + _e79);
    let _e85 = local_32[0];
    local_33 = u32(_e85);
    let _e89 = local_32[1];
    output_9[u32(_e89)] = _e73;
    let _e93 = value_1;
    let _e95 = phase_exchange_100u(0u, _e93);
    let _e96 = output_5;
    let _e97 = offset_3;
    local_25 = u32((_e97 + 1u));
    local_34 = _e96;
    let _e103 = local_25;
    let _e105 = local_34[1];
    local_34[1] = (_e105 + _e103);
    let _e109 = local_34[0];
    local_35 = u32(_e109);
    let _e113 = local_34[1];
    output_9[u32(_e113)] = _e95;
    let _e118 = phase_exchange_10u(1u, 0u);
    let _e119 = output_5;
    let _e120 = offset_3;
    local_26 = u32((_e120 + 2u));
    local_36 = _e119;
    let _e126 = local_26;
    let _e128 = local_36[1];
    local_36[1] = (_e128 + _e126);
    let _e132 = local_36[0];
    local_37 = u32(_e132);
    let _e136 = local_36[1];
    output_9[u32(_e136)] = _e118;
    let _e141 = phase_exchange_100u(1u, 0u);
    let _e142 = output_5;
    let _e143 = offset_3;
    local_27 = u32((_e143 + 3u));
    local_38 = _e142;
    let _e149 = local_27;
    let _e151 = local_38[1];
    local_38[1] = (_e151 + _e149);
    let _e155 = local_38[0];
    local_39 = u32(_e155);
    let _e159 = local_38[1];
    output_9[u32(_e159)] = _e141;
    let _e164 = phase_exchange_10u(2u, 0u);
    let _e165 = output_5;
    let _e166 = offset_3;
    local_28 = u32((_e166 + 4u));
    local_40 = _e165;
    let _e172 = local_28;
    let _e174 = local_40[1];
    local_40[1] = (_e174 + _e172);
    let _e178 = local_40[0];
    local_41 = u32(_e178);
    let _e182 = local_40[1];
    output_9[u32(_e182)] = _e164;
    let _e187 = phase_exchange_100u(2u, 0u);
    let _e188 = output_5;
    let _e189 = offset_3;
    local_29 = u32((_e189 + 5u));
    local_42 = _e188;
    let _e195 = local_29;
    let _e197 = local_42[1];
    local_42[1] = (_e197 + _e195);
    let _e201 = local_42[0];
    local_43 = u32(_e201);
    let _e205 = local_42[1];
    output_9[u32(_e205)] = _e187;
    let _e208 = output_5;
    phase_2 = u32();
    lane_2 = u32();
    next_2 = u32();
    result_2 = u32();
    offset_4 = u32();
    local_30 = u32();
    output_6 = _e208;
    phase_2 = 0u;
    let _e225 = threadIdx_2;
    lane_2 = _e225.x;
    let _e228 = phase_2;
    if (_e228 == 0u) {
        let _e236 = lane_2;
        let _e238 = lane_2;
        slots[_e238] = ((700u + (blockIdx_1.x * 16u)) + _e236);
    }
    storageBarrier();
    workgroupBarrier();
    let _e241 = lane_2;
    let _e248 = slots[((_e241 + 1u) % 4u)];
    next_2 = _e248;
    storageBarrier();
    workgroupBarrier();
    let _e250 = phase_2;
    if (_e250 != 0u) {
        let _e253 = next_2;
        let _e254 = phase_2;
        let _e256 = lane_2;
        slots[_e256] = (_e253 + _e254);
    }
    storageBarrier();
    workgroupBarrier();
    let _e258 = lane_2;
    let _e260 = slots[_e258];
    result_2 = _e260;
    storageBarrier();
    workgroupBarrier();
    let _e265 = lane_2;
    offset_4 = (((blockIdx_1.x * 4u) + _e265) * 8u);
    let _e270 = result_2;
    let _e272 = output_6;
    let _e273 = offset_4;
    let _e276 = phase_2;
    local_30 = u32(((_e273 + 6u) + _e276));
    local_44 = _e272;
    let _e281 = local_30;
    let _e283 = local_44[1];
    local_44[1] = (_e283 + _e281);
    let _e287 = local_44[0];
    local_45 = u32(_e287);
    let _e291 = local_44[1];
    output_9[u32(_e291)] = _e270;
    let _e294 = output_5;
    phase_3 = u32();
    lane_3 = u32();
    next_3 = u32();
    result_3 = u32();
    offset_5 = u32();
    local_31 = u32();
    output_7 = _e294;
    phase_3 = 1u;
    let _e311 = threadIdx_2;
    lane_3 = _e311.x;
    let _e314 = phase_3;
    if (_e314 == 0u) {
        let _e322 = lane_3;
        let _e324 = lane_3;
        slots[_e324] = ((700u + (blockIdx_1.x * 16u)) + _e322);
    }
    storageBarrier();
    workgroupBarrier();
    let _e327 = lane_3;
    let _e334 = slots[((_e327 + 1u) % 4u)];
    next_3 = _e334;
    storageBarrier();
    workgroupBarrier();
    let _e336 = phase_3;
    if (_e336 != 0u) {
        let _e339 = next_3;
        let _e340 = phase_3;
        let _e342 = lane_3;
        slots[_e342] = (_e339 + _e340);
    }
    storageBarrier();
    workgroupBarrier();
    let _e344 = lane_3;
    let _e346 = slots[_e344];
    result_3 = _e346;
    storageBarrier();
    workgroupBarrier();
    let _e351 = lane_3;
    offset_5 = (((blockIdx_1.x * 4u) + _e351) * 8u);
    let _e356 = result_3;
    let _e358 = output_7;
    let _e359 = offset_5;
    let _e362 = phase_3;
    local_31 = u32(((_e359 + 6u) + _e362));
    local_46 = _e358;
    let _e367 = local_31;
    let _e369 = local_46[1];
    local_46[1] = (_e369 + _e367);
    let _e373 = local_46[0];
    local_47 = u32(_e373);
    let _e377 = local_46[1];
    output_9[u32(_e377)] = _e356;
}
