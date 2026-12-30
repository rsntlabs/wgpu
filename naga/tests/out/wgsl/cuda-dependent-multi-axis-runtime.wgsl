struct type_17 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input_2: array<array<array<array<array<array<i32, 3>, 2>, 3>, 2>, 2>>;
@group(0) @binding(1)
var<storage, read_write> output_2: array<array<i32, 2>>;
@group(0) @binding(2)
var<uniform> count: type_17;
@group(0) @binding(0)
var<storage> input_3: array<array<array<array<array<array<f32, 3>, 3>, 2>, 3>, 2>>;
@group(0) @binding(1)
var<storage, read_write> output_3: array<array<f32, 2>>;
@group(0) @binding(2)
var<uniform> count_1: type_17;

@compute @workgroup_size(4, 1, 1)
fn multi_axis_rows_int_2_3_(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var input: array<u32, 2>;
    var output: array<u32, 2>;
    var cursor: u32;
    var bytes: u32;
    var local: i32;
    var rows: array<u32, 2>;
    var local_1: u32;
    var local_2: u32;
    var local_3: u32;
    var local_4: u32;
    var local_5: u32;
    var local_6: u32;
    var local_7: i32;
    var rows_1: array<u32, 2>;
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

    input = array<u32, 2>();
    input[0] = 2u;
    input[1] = 0u;
    output = array<u32, 2>();
    output[0] = 3u;
    output[1] = 0u;
    let count_2 = count.value;
    let lane = ((blockIdx.x * 4u) + threadIdx.x);
    if (lane >= count_2) {
        return;
    }
    cursor = lane;
    let _e25 = input;
    let _e26 = cursor;
    cursor = (_e26 + u32(1i));
    local_1 = u32();
    local_2 = u32();
    local_3 = u32();
    local_4 = u32();
    local_5 = u32();
    local_6 = u32();
    local_7 = i32();
    rows = _e25;
    let _e46 = rows[1];
    rows[1] = (_e46 + _e26);
    let _e50 = rows;
    local_1 = u32(0i);
    local_2 = u32(1i);
    local_3 = u32((2i - 1i));
    local_4 = u32((3i - 1i));
    local_5 = u32((2i - 1i));
    local_6 = u32(2i);
    local_8 = _e50;
    let _e76 = local_1;
    let _e78 = local_8[1];
    local_8[1] = (_e78 + _e76);
    let _e82 = local_8[0];
    local_9 = u32(_e82);
    let _e86 = local_8[1];
    let _e90 = local_2;
    let _e92 = local_3;
    let _e94 = local_4;
    let _e96 = local_5;
    let _e98 = local_6;
    let _e100 = input_2[u32(_e86)][_e90][_e92][_e94][_e96][_e98];
    local_7 = _e100;
    let sample = local_7;
    let base = (1u + (lane * 3u));
    bytes = 288u;
    let _e110 = output;
    local_10 = _e110;
    let _e115 = local_10[1];
    local_10[1] = (_e115 + base);
    let _e119 = local_10[0];
    local_11 = u32(_e119);
    let _e123 = local_10[1];
    output_2[u32(_e123)][u32(0i)] = sample;
    let _e128 = cursor;
    let _e130 = output;
    local_12 = _e130;
    let _e135 = local_12[1];
    local_12[1] = (_e135 + base);
    let _e139 = local_12[0];
    local_13 = u32(_e139);
    let _e143 = local_12[1];
    output_2[u32(_e143)][u32(1i)] = i32(_e128);
    let _e147 = input;
    rows_1 = _e147;
    local = ((10i * 2i) + 3i);
    let _e155 = local;
    let _e156 = output;
    local_14 = _e156;
    let _e164 = local_14[1];
    local_14[1] = (_e164 + u32((base + 1u)));
    let _e168 = local_14[0];
    local_15 = u32(_e168);
    let _e172 = local_14[1];
    output_2[u32(_e172)][u32(0i)] = _e155;
    let _e176 = bytes;
    let _e178 = output;
    local_16 = _e178;
    let _e186 = local_16[1];
    local_16[1] = (_e186 + u32((base + 1u)));
    let _e190 = local_16[0];
    local_17 = u32(_e190);
    let _e194 = local_16[1];
    output_2[u32(_e194)][u32(1i)] = i32(_e176);
}

@compute @workgroup_size(4, 1, 1)
fn multi_axis_rows_float_3_2_(@builtin(workgroup_id) blockIdx_1: vec3<u32>, @builtin(local_invocation_id) threadIdx_1: vec3<u32>) {
    var input_1: array<u32, 2>;
    var output_1: array<u32, 2>;
    var cursor_1: u32;
    var bytes_1: u32;
    var local_18: i32;
    var rows_2: array<u32, 2>;
    var local_19: u32;
    var local_20: u32;
    var local_21: u32;
    var local_22: u32;
    var local_23: u32;
    var local_24: u32;
    var local_25: f32;
    var rows_3: array<u32, 2>;
    var local_26: array<u32, 2>;
    var local_27: u32;
    var local_28: array<u32, 2>;
    var local_29: u32;
    var local_30: array<u32, 2>;
    var local_31: u32;
    var local_32: array<u32, 2>;
    var local_33: u32;
    var local_34: array<u32, 2>;
    var local_35: u32;

    input_1 = array<u32, 2>();
    input_1[0] = 2u;
    input_1[1] = 0u;
    output_1 = array<u32, 2>();
    output_1[0] = 3u;
    output_1[1] = 0u;
    let count_3 = count_1.value;
    let lane_1 = ((blockIdx_1.x * 4u) + threadIdx_1.x);
    if (lane_1 >= count_3) {
        return;
    }
    cursor_1 = lane_1;
    let _e25 = input_1;
    let _e26 = cursor_1;
    cursor_1 = (_e26 + u32(1i));
    local_19 = u32();
    local_20 = u32();
    local_21 = u32();
    local_22 = u32();
    local_23 = u32();
    local_24 = u32();
    local_25 = f32();
    rows_2 = _e25;
    let _e46 = rows_2[1];
    rows_2[1] = (_e46 + _e26);
    let _e50 = rows_2;
    local_19 = u32(0i);
    local_20 = u32(1i);
    local_21 = u32((3i - 1i));
    local_22 = u32((2i - 1i));
    local_23 = u32((3i - 1i));
    local_24 = u32(2i);
    local_26 = _e50;
    let _e76 = local_19;
    let _e78 = local_26[1];
    local_26[1] = (_e78 + _e76);
    let _e82 = local_26[0];
    local_27 = u32(_e82);
    let _e86 = local_26[1];
    let _e90 = local_20;
    let _e92 = local_21;
    let _e94 = local_22;
    let _e96 = local_23;
    let _e98 = local_24;
    let _e100 = input_3[u32(_e86)][_e90][_e92][_e94][_e96][_e98];
    local_25 = _e100;
    let sample_1 = local_25;
    let base_1 = (1u + (lane_1 * 3u));
    bytes_1 = 432u;
    let _e110 = output_1;
    local_28 = _e110;
    let _e115 = local_28[1];
    local_28[1] = (_e115 + base_1);
    let _e119 = local_28[0];
    local_29 = u32(_e119);
    let _e123 = local_28[1];
    output_3[u32(_e123)][u32(0i)] = sample_1;
    let _e128 = cursor_1;
    let _e130 = output_1;
    local_30 = _e130;
    let _e135 = local_30[1];
    local_30[1] = (_e135 + base_1);
    let _e139 = local_30[0];
    local_31 = u32(_e139);
    let _e143 = local_30[1];
    output_3[u32(_e143)][u32(1i)] = f32(_e128);
    let _e147 = input_1;
    rows_3 = _e147;
    local_18 = ((10i * 3i) + 2i);
    let _e155 = local_18;
    let _e157 = output_1;
    local_32 = _e157;
    let _e165 = local_32[1];
    local_32[1] = (_e165 + u32((base_1 + 1u)));
    let _e169 = local_32[0];
    local_33 = u32(_e169);
    let _e173 = local_32[1];
    output_3[u32(_e173)][u32(0i)] = f32(_e155);
    let _e177 = bytes_1;
    let _e179 = output_1;
    local_34 = _e179;
    let _e187 = local_34[1];
    local_34[1] = (_e187 + u32((base_1 + 1u)));
    let _e191 = local_34[0];
    local_35 = u32(_e191);
    let _e195 = local_34[1];
    output_3[u32(_e195)][u32(1i)] = f32(_e177);
}
