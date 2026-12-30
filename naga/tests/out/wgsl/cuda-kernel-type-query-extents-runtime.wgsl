struct type_12 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input_2: array<array<array<array<i32, 3>, 1>, 1>>;
@group(0) @binding(1)
var<storage, read_write> output_2: array<array<i32, 2>>;
@group(0) @binding(2)
var<uniform> count: type_12;
@group(0) @binding(0)
var<storage> input_3: array<array<array<array<vec2<f32>, 3>, 2>, 2>>;
@group(0) @binding(1)
var<storage, read_write> output_3: array<array<i32, 2>>;
@group(0) @binding(2)
var<uniform> count_1: type_12;

fn sample_value(value: i32) -> i32 {
    return value;
}

fn sample_value_1(value_1: vec2<f32>) -> i32 {
    var value_2: vec2<f32>;

    value_2 = value_1;
    let _e4 = value_2.x;
    let _e5 = value_2.y;
    return i32((_e4 + _e5));
}

@compute @workgroup_size(4, 1, 1)
fn query_extent_rows_int(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var input: array<u32, 2>;
    var output: array<u32, 2>;
    var cursor: u32;
    var row: array<u32, 2>;
    var bytes: u32;
    var slice_bytes: u32;
    var outer: u32;
    var inner: u32;
    var local: u32;
    var local_1: array<u32, 2>;
    var local_2: u32;
    var local_3: array<u32, 2>;
    var local_4: u32;
    var local_5: array<u32, 2>;
    var local_6: u32;
    var local_7: array<u32, 2>;
    var local_8: u32;
    var local_9: array<u32, 2>;
    var local_10: u32;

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
    bytes = 12u;
    slice_bytes = 12u;
    outer = 1u;
    inner = 1u;
    let base = (1u + (lane * 3u));
    let _e48 = row;
    local = u32(0i);
    let _e52 = outer;
    let _e56 = inner;
    local_1 = _e48;
    let _e63 = local;
    let _e65 = local_1[1];
    local_1[1] = (_e65 + _e63);
    let _e69 = local_1[0];
    local_2 = u32(_e69);
    let _e73 = local_1[1];
    let _e80 = input_2[u32(_e73)][u32((_e52 - 1u))][u32((_e56 - 1u))][u32(2i)];
    let _e81 = sample_value(_e80);
    let _e83 = output;
    local_3 = _e83;
    let _e88 = local_3[1];
    local_3[1] = (_e88 + base);
    let _e92 = local_3[0];
    local_4 = u32(_e92);
    let _e96 = local_3[1];
    output_2[u32(_e96)][u32(0i)] = _e81;
    let _e101 = cursor;
    let _e103 = output;
    local_5 = _e103;
    let _e108 = local_5[1];
    local_5[1] = (_e108 + base);
    let _e112 = local_5[0];
    local_6 = u32(_e112);
    let _e116 = local_5[1];
    output_2[u32(_e116)][u32(1i)] = i32(_e101);
    let _e120 = bytes;
    let _e122 = output;
    local_7 = _e122;
    let _e130 = local_7[1];
    local_7[1] = (_e130 + u32((base + 1u)));
    let _e134 = local_7[0];
    local_8 = u32(_e134);
    let _e138 = local_7[1];
    output_2[u32(_e138)][u32(0i)] = i32(_e120);
    let _e142 = slice_bytes;
    let _e144 = output;
    local_9 = _e144;
    let _e152 = local_9[1];
    local_9[1] = (_e152 + u32((base + 1u)));
    let _e156 = local_9[0];
    local_10 = u32(_e156);
    let _e160 = local_9[1];
    output_2[u32(_e160)][u32(1i)] = i32(_e142);
}

@compute @workgroup_size(4, 1, 1)
fn query_extent_rows_float2_(@builtin(workgroup_id) blockIdx_1: vec3<u32>, @builtin(local_invocation_id) threadIdx_1: vec3<u32>) {
    var input_1: array<u32, 2>;
    var output_1: array<u32, 2>;
    var cursor_1: u32;
    var row_1: array<u32, 2>;
    var bytes_1: u32;
    var slice_bytes_1: u32;
    var outer_1: u32;
    var inner_1: u32;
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
    bytes_1 = 96u;
    slice_bytes_1 = 48u;
    outer_1 = 2u;
    inner_1 = 2u;
    let base_1 = (1u + (lane_1 * 3u));
    let _e48 = row_1;
    local_11 = u32(0i);
    let _e52 = outer_1;
    let _e56 = inner_1;
    local_12 = _e48;
    let _e63 = local_11;
    let _e65 = local_12[1];
    local_12[1] = (_e65 + _e63);
    let _e69 = local_12[0];
    local_13 = u32(_e69);
    let _e73 = local_12[1];
    let _e80 = input_3[u32(_e73)][u32((_e52 - 1u))][u32((_e56 - 1u))][u32(2i)];
    let _e81 = sample_value_1(_e80);
    let _e83 = output_1;
    local_14 = _e83;
    let _e88 = local_14[1];
    local_14[1] = (_e88 + base_1);
    let _e92 = local_14[0];
    local_15 = u32(_e92);
    let _e96 = local_14[1];
    output_3[u32(_e96)][u32(0i)] = _e81;
    let _e101 = cursor_1;
    let _e103 = output_1;
    local_16 = _e103;
    let _e108 = local_16[1];
    local_16[1] = (_e108 + base_1);
    let _e112 = local_16[0];
    local_17 = u32(_e112);
    let _e116 = local_16[1];
    output_3[u32(_e116)][u32(1i)] = i32(_e101);
    let _e120 = bytes_1;
    let _e122 = output_1;
    local_18 = _e122;
    let _e130 = local_18[1];
    local_18[1] = (_e130 + u32((base_1 + 1u)));
    let _e134 = local_18[0];
    local_19 = u32(_e134);
    let _e138 = local_18[1];
    output_3[u32(_e138)][u32(0i)] = i32(_e120);
    let _e142 = slice_bytes_1;
    let _e144 = output_1;
    local_20 = _e144;
    let _e152 = local_20[1];
    local_20[1] = (_e152 + u32((base_1 + 1u)));
    let _e156 = local_20[0];
    local_21 = u32(_e156);
    let _e160 = local_20[1];
    output_3[u32(_e160)][u32(1i)] = i32(_e142);
}
