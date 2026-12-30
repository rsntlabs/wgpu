struct type_13 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input_2: array<array<array<array<i32, 3>, 3>, 2>>;
@group(0) @binding(1)
var<storage, read_write> output_2: array<array<i32, 2>>;
@group(0) @binding(2)
var<uniform> count: type_13;
@group(0) @binding(0)
var<storage> input_3: array<array<array<array<f32, 3>, 4>, 2>>;
@group(0) @binding(1)
var<storage, read_write> output_3: array<array<f32, 2>>;
@group(0) @binding(2)
var<uniform> count_1: type_13;

@compute @workgroup_size(4, 1, 1)
fn inner_axis_rows_int_3_(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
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
    var local_5: i32;
    var rows_1: array<u32, 2>;
    var local_6: array<u32, 2>;
    var local_7: u32;
    var local_8: array<u32, 2>;
    var local_9: u32;
    var local_10: array<u32, 2>;
    var local_11: u32;
    var local_12: array<u32, 2>;
    var local_13: u32;
    var local_14: array<u32, 2>;
    var local_15: u32;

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
    local_5 = i32();
    rows = _e25;
    let _e42 = rows[1];
    rows[1] = (_e42 + _e26);
    let _e46 = rows;
    local_1 = u32(0i);
    local_2 = u32(1i);
    local_3 = u32((3i - 1i));
    local_4 = u32(2i);
    local_6 = _e46;
    let _e62 = local_1;
    let _e64 = local_6[1];
    local_6[1] = (_e64 + _e62);
    let _e68 = local_6[0];
    local_7 = u32(_e68);
    let _e72 = local_6[1];
    let _e76 = local_2;
    let _e78 = local_3;
    let _e80 = local_4;
    let _e82 = input_2[u32(_e72)][_e76][_e78][_e80];
    local_5 = _e82;
    let sample = local_5;
    let base = (1u + (lane * 3u));
    bytes = 72u;
    let _e92 = output;
    local_8 = _e92;
    let _e97 = local_8[1];
    local_8[1] = (_e97 + base);
    let _e101 = local_8[0];
    local_9 = u32(_e101);
    let _e105 = local_8[1];
    output_2[u32(_e105)][u32(0i)] = sample;
    let _e110 = cursor;
    let _e112 = output;
    local_10 = _e112;
    let _e117 = local_10[1];
    local_10[1] = (_e117 + base);
    let _e121 = local_10[0];
    local_11 = u32(_e121);
    let _e125 = local_10[1];
    output_2[u32(_e125)][u32(1i)] = i32(_e110);
    let _e129 = input;
    rows_1 = _e129;
    local = 3i;
    let _e133 = local;
    let _e134 = output;
    local_12 = _e134;
    let _e142 = local_12[1];
    local_12[1] = (_e142 + u32((base + 1u)));
    let _e146 = local_12[0];
    local_13 = u32(_e146);
    let _e150 = local_12[1];
    output_2[u32(_e150)][u32(0i)] = _e133;
    let _e154 = bytes;
    let _e156 = output;
    local_14 = _e156;
    let _e164 = local_14[1];
    local_14[1] = (_e164 + u32((base + 1u)));
    let _e168 = local_14[0];
    local_15 = u32(_e168);
    let _e172 = local_14[1];
    output_2[u32(_e172)][u32(1i)] = i32(_e154);
}

@compute @workgroup_size(4, 1, 1)
fn inner_axis_rows_float_4_(@builtin(workgroup_id) blockIdx_1: vec3<u32>, @builtin(local_invocation_id) threadIdx_1: vec3<u32>) {
    var input_1: array<u32, 2>;
    var output_1: array<u32, 2>;
    var cursor_1: u32;
    var bytes_1: u32;
    var local_16: i32;
    var rows_2: array<u32, 2>;
    var local_17: u32;
    var local_18: u32;
    var local_19: u32;
    var local_20: u32;
    var local_21: f32;
    var rows_3: array<u32, 2>;
    var local_22: array<u32, 2>;
    var local_23: u32;
    var local_24: array<u32, 2>;
    var local_25: u32;
    var local_26: array<u32, 2>;
    var local_27: u32;
    var local_28: array<u32, 2>;
    var local_29: u32;
    var local_30: array<u32, 2>;
    var local_31: u32;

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
    local_17 = u32();
    local_18 = u32();
    local_19 = u32();
    local_20 = u32();
    local_21 = f32();
    rows_2 = _e25;
    let _e42 = rows_2[1];
    rows_2[1] = (_e42 + _e26);
    let _e46 = rows_2;
    local_17 = u32(0i);
    local_18 = u32(1i);
    local_19 = u32((4i - 1i));
    local_20 = u32(2i);
    local_22 = _e46;
    let _e62 = local_17;
    let _e64 = local_22[1];
    local_22[1] = (_e64 + _e62);
    let _e68 = local_22[0];
    local_23 = u32(_e68);
    let _e72 = local_22[1];
    let _e76 = local_18;
    let _e78 = local_19;
    let _e80 = local_20;
    let _e82 = input_3[u32(_e72)][_e76][_e78][_e80];
    local_21 = _e82;
    let sample_1 = local_21;
    let base_1 = (1u + (lane_1 * 3u));
    bytes_1 = 96u;
    let _e92 = output_1;
    local_24 = _e92;
    let _e97 = local_24[1];
    local_24[1] = (_e97 + base_1);
    let _e101 = local_24[0];
    local_25 = u32(_e101);
    let _e105 = local_24[1];
    output_3[u32(_e105)][u32(0i)] = sample_1;
    let _e110 = cursor_1;
    let _e112 = output_1;
    local_26 = _e112;
    let _e117 = local_26[1];
    local_26[1] = (_e117 + base_1);
    let _e121 = local_26[0];
    local_27 = u32(_e121);
    let _e125 = local_26[1];
    output_3[u32(_e125)][u32(1i)] = f32(_e110);
    let _e129 = input_1;
    rows_3 = _e129;
    local_16 = 4i;
    let _e133 = local_16;
    let _e135 = output_1;
    local_28 = _e135;
    let _e143 = local_28[1];
    local_28[1] = (_e143 + u32((base_1 + 1u)));
    let _e147 = local_28[0];
    local_29 = u32(_e147);
    let _e151 = local_28[1];
    output_3[u32(_e151)][u32(0i)] = f32(_e133);
    let _e155 = bytes_1;
    let _e157 = output_1;
    local_30 = _e157;
    let _e165 = local_30[1];
    local_30[1] = (_e165 + u32((base_1 + 1u)));
    let _e169 = local_30[0];
    local_31 = u32(_e169);
    let _e173 = local_30[1];
    output_3[u32(_e173)][u32(1i)] = f32(_e155);
}
