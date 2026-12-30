struct type_13 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input_2: array<array<array<array<i32, 3>, 1>, 8>>;
@group(0) @binding(1)
var<storage, read_write> output_2: array<array<i32, 2>>;
@group(0) @binding(2)
var<uniform> count: type_13;
@group(0) @binding(0)
var<storage> input_3: array<array<array<array<f32, 3>, 3>, 5>>;
@group(0) @binding(1)
var<storage, read_write> output_3: array<array<f32, 2>>;
@group(0) @binding(2)
var<uniform> count_1: type_13;

@compute @workgroup_size(4, 1, 1)
fn extent_expr_rows_int_3_2_(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var input: array<u32, 2>;
    var output: array<u32, 2>;
    var cursor: u32;
    var row: array<u32, 2>;
    var bytes: u32;
    var slice_bytes: u32;
    var local: u32;
    var local_1: u32;
    var local_2: u32;
    var local_3: array<u32, 2>;
    var local_4: u32;
    var local_5: array<u32, 2>;
    var local_6: u32;
    var local_7: array<u32, 2>;
    var local_8: u32;
    var local_9: array<u32, 2>;
    var local_10: u32;
    var local_11: array<u32, 2>;
    var local_12: u32;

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
    row = _e25;
    let _e32 = row[1];
    row[1] = (_e32 + _e26);
    let base = (1u + (lane * 3u));
    bytes = 96u;
    slice_bytes = 12u;
    let _e44 = row;
    local = u32(0i);
    local_1 = u32((((3i + 1i) * 2i) - 1i));
    local_2 = u32(((3i - 2i) - 1i));
    local_3 = _e44;
    let _e67 = local;
    let _e69 = local_3[1];
    local_3[1] = (_e69 + _e67);
    let _e73 = local_3[0];
    local_4 = u32(_e73);
    let _e77 = local_3[1];
    let _e81 = local_1;
    let _e83 = local_2;
    let _e86 = input_2[u32(_e77)][_e81][_e83][u32(2i)];
    let _e88 = output;
    local_5 = _e88;
    let _e93 = local_5[1];
    local_5[1] = (_e93 + base);
    let _e97 = local_5[0];
    local_6 = u32(_e97);
    let _e101 = local_5[1];
    output_2[u32(_e101)][u32(0i)] = _e86;
    let _e106 = cursor;
    let _e108 = output;
    local_7 = _e108;
    let _e113 = local_7[1];
    local_7[1] = (_e113 + base);
    let _e117 = local_7[0];
    local_8 = u32(_e117);
    let _e121 = local_7[1];
    output_2[u32(_e121)][u32(1i)] = i32(_e106);
    let _e125 = bytes;
    let _e127 = output;
    local_9 = _e127;
    let _e135 = local_9[1];
    local_9[1] = (_e135 + u32((base + 1u)));
    let _e139 = local_9[0];
    local_10 = u32(_e139);
    let _e143 = local_9[1];
    output_2[u32(_e143)][u32(0i)] = i32(_e125);
    let _e147 = slice_bytes;
    let _e149 = output;
    local_11 = _e149;
    let _e157 = local_11[1];
    local_11[1] = (_e157 + u32((base + 1u)));
    let _e161 = local_11[0];
    local_12 = u32(_e161);
    let _e165 = local_11[1];
    output_2[u32(_e165)][u32(1i)] = i32(_e147);
}

@compute @workgroup_size(4, 1, 1)
fn extent_expr_rows_float_4_1_(@builtin(workgroup_id) blockIdx_1: vec3<u32>, @builtin(local_invocation_id) threadIdx_1: vec3<u32>) {
    var input_1: array<u32, 2>;
    var output_1: array<u32, 2>;
    var cursor_1: u32;
    var row_1: array<u32, 2>;
    var bytes_1: u32;
    var slice_bytes_1: u32;
    var local_13: u32;
    var local_14: u32;
    var local_15: u32;
    var local_16: array<u32, 2>;
    var local_17: u32;
    var local_18: array<u32, 2>;
    var local_19: u32;
    var local_20: array<u32, 2>;
    var local_21: u32;
    var local_22: array<u32, 2>;
    var local_23: u32;
    var local_24: array<u32, 2>;
    var local_25: u32;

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
    row_1 = _e25;
    let _e32 = row_1[1];
    row_1[1] = (_e32 + _e26);
    let base_1 = (1u + (lane_1 * 3u));
    bytes_1 = 180u;
    slice_bytes_1 = 36u;
    let _e44 = row_1;
    local_13 = u32(0i);
    local_14 = u32((((4i + 1i) * 1i) - 1i));
    local_15 = u32(((4i - 1i) - 1i));
    local_16 = _e44;
    let _e67 = local_13;
    let _e69 = local_16[1];
    local_16[1] = (_e69 + _e67);
    let _e73 = local_16[0];
    local_17 = u32(_e73);
    let _e77 = local_16[1];
    let _e81 = local_14;
    let _e83 = local_15;
    let _e86 = input_3[u32(_e77)][_e81][_e83][u32(2i)];
    let _e88 = output_1;
    local_18 = _e88;
    let _e93 = local_18[1];
    local_18[1] = (_e93 + base_1);
    let _e97 = local_18[0];
    local_19 = u32(_e97);
    let _e101 = local_18[1];
    output_3[u32(_e101)][u32(0i)] = _e86;
    let _e106 = cursor_1;
    let _e108 = output_1;
    local_20 = _e108;
    let _e113 = local_20[1];
    local_20[1] = (_e113 + base_1);
    let _e117 = local_20[0];
    local_21 = u32(_e117);
    let _e121 = local_20[1];
    output_3[u32(_e121)][u32(1i)] = f32(_e106);
    let _e125 = bytes_1;
    let _e127 = output_1;
    local_22 = _e127;
    let _e135 = local_22[1];
    local_22[1] = (_e135 + u32((base_1 + 1u)));
    let _e139 = local_22[0];
    local_23 = u32(_e139);
    let _e143 = local_22[1];
    output_3[u32(_e143)][u32(0i)] = f32(_e125);
    let _e147 = slice_bytes_1;
    let _e149 = output_1;
    local_24 = _e149;
    let _e157 = local_24[1];
    local_24[1] = (_e157 + u32((base_1 + 1u)));
    let _e161 = local_24[0];
    local_25 = u32(_e161);
    let _e165 = local_24[1];
    output_3[u32(_e165)][u32(1i)] = f32(_e147);
}
