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
    var local: array<u32, 2>;
    var row: array<u32, 2>;
    var bytes: u32;
    var slice_bytes: u32;
    var outer: u32;
    var inner: u32;
    var local_1: array<u32, 2>;
    var local_2: array<u32, 2>;
    var local_3: u32;
    var local_4: u32;
    var local_5: u32;
    var local_6: array<u32, 2>;
    var local_7: array<u32, 2>;
    var local_8: u32;
    var local_9: array<u32, 2>;
    var local_10: u32;
    var local_11: array<u32, 2>;
    var local_12: u32;
    var local_13: u32;
    var local_14: array<u32, 2>;
    var local_15: u32;
    var local_16: u32;
    var local_17: array<u32, 2>;
    var local_18: u32;
    var local_19: u32;
    var local_20: array<u32, 2>;
    var local_21: u32;
    var local_22: u32;
    var local_23: array<u32, 2>;
    var local_24: u32;
    var local_25: u32;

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
    local = _e25;
    let _e27 = cursor;
    cursor = (_e27 + u32(1i));
    let _e31 = local;
    row = _e31;
    let _e34 = row[1];
    row[1] = (_e34 + _e27);
    bytes = 12u;
    slice_bytes = 12u;
    outer = 1u;
    inner = 1u;
    let base = (1u + (lane * 3u));
    let _e50 = row;
    local_2 = _e50;
    local_3 = u32(0i);
    let _e55 = outer;
    local_4 = u32((_e55 - 1u));
    let _e60 = inner;
    local_5 = u32((_e60 - 1u));
    let _e67 = local_2;
    local_11 = _e67;
    let _e69 = local_3;
    let _e71 = local_11[1];
    local_11[1] = (_e71 + _e69);
    let _e75 = local_11[0];
    local_12 = u32(_e75);
    let _e79 = local_11[1];
    local_13 = u32(_e79);
    let _e82 = local_13;
    let _e85 = local_4;
    let _e87 = local_5;
    let _e90 = input_2[_e82][_e85][_e87][u32(2i)];
    let _e91 = sample_value(_e90);
    let _e93 = output;
    local_1 = _e93;
    let _e97 = local_1;
    local_14 = _e97;
    let _e100 = local_14[1];
    local_14[1] = (_e100 + base);
    let _e104 = local_14[0];
    local_15 = u32(_e104);
    let _e108 = local_14[1];
    local_16 = u32(_e108);
    let _e111 = local_16;
    output_2[_e111][u32(0i)] = _e91;
    let _e115 = cursor;
    let _e117 = output;
    local_6 = _e117;
    let _e121 = local_6;
    local_17 = _e121;
    let _e124 = local_17[1];
    local_17[1] = (_e124 + base);
    let _e128 = local_17[0];
    local_18 = u32(_e128);
    let _e132 = local_17[1];
    local_19 = u32(_e132);
    let _e135 = local_19;
    output_2[_e135][u32(1i)] = i32(_e115);
    let _e138 = bytes;
    let _e140 = output;
    local_7 = _e140;
    local_8 = u32((base + 1u));
    let _e148 = local_7;
    local_20 = _e148;
    let _e150 = local_8;
    let _e152 = local_20[1];
    local_20[1] = (_e152 + _e150);
    let _e156 = local_20[0];
    local_21 = u32(_e156);
    let _e160 = local_20[1];
    local_22 = u32(_e160);
    let _e163 = local_22;
    output_2[_e163][u32(0i)] = i32(_e138);
    let _e166 = slice_bytes;
    let _e168 = output;
    local_9 = _e168;
    local_10 = u32((base + 1u));
    let _e176 = local_9;
    local_23 = _e176;
    let _e178 = local_10;
    let _e180 = local_23[1];
    local_23[1] = (_e180 + _e178);
    let _e184 = local_23[0];
    local_24 = u32(_e184);
    let _e188 = local_23[1];
    local_25 = u32(_e188);
    let _e191 = local_25;
    output_2[_e191][u32(1i)] = i32(_e166);
}

@compute @workgroup_size(4, 1, 1)
fn query_extent_rows_float2_(@builtin(workgroup_id) blockIdx_1: vec3<u32>, @builtin(local_invocation_id) threadIdx_1: vec3<u32>) {
    var input_1: array<u32, 2>;
    var output_1: array<u32, 2>;
    var cursor_1: u32;
    var local_26: array<u32, 2>;
    var row_1: array<u32, 2>;
    var bytes_1: u32;
    var slice_bytes_1: u32;
    var outer_1: u32;
    var inner_1: u32;
    var local_27: array<u32, 2>;
    var local_28: array<u32, 2>;
    var local_29: u32;
    var local_30: u32;
    var local_31: u32;
    var local_32: array<u32, 2>;
    var local_33: array<u32, 2>;
    var local_34: u32;
    var local_35: array<u32, 2>;
    var local_36: u32;
    var local_37: vec2<f32>;
    var local_38: array<u32, 2>;
    var local_39: u32;
    var local_40: u32;
    var local_41: vec2<f32>;
    var local_42: array<u32, 2>;
    var local_43: u32;
    var local_44: u32;
    var local_45: array<u32, 2>;
    var local_46: u32;
    var local_47: u32;
    var local_48: array<u32, 2>;
    var local_49: u32;
    var local_50: u32;
    var local_51: array<u32, 2>;
    var local_52: u32;
    var local_53: u32;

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
    local_26 = _e25;
    let _e27 = cursor_1;
    cursor_1 = (_e27 + u32(1i));
    let _e31 = local_26;
    row_1 = _e31;
    let _e34 = row_1[1];
    row_1[1] = (_e34 + _e27);
    bytes_1 = 96u;
    slice_bytes_1 = 48u;
    outer_1 = 2u;
    inner_1 = 2u;
    let base_1 = (1u + (lane_1 * 3u));
    let _e50 = row_1;
    local_28 = _e50;
    local_29 = u32(0i);
    let _e55 = outer_1;
    local_30 = u32((_e55 - 1u));
    let _e60 = inner_1;
    local_31 = u32((_e60 - 1u));
    let _e67 = local_28;
    local_38 = _e67;
    let _e69 = local_29;
    let _e71 = local_38[1];
    local_38[1] = (_e71 + _e69);
    let _e75 = local_38[0];
    local_39 = u32(_e75);
    let _e79 = local_38[1];
    local_40 = u32(_e79);
    let _e82 = local_40;
    let _e85 = local_30;
    let _e87 = local_31;
    let _e90 = input_3[_e82][_e85][_e87][u32(2i)];
    local_41 = _e90;
    let _e92 = local_41;
    local_37 = _e92;
    let _e94 = local_37;
    let _e95 = sample_value_1(_e94);
    let _e97 = output_1;
    local_27 = _e97;
    let _e101 = local_27;
    local_42 = _e101;
    let _e104 = local_42[1];
    local_42[1] = (_e104 + base_1);
    let _e108 = local_42[0];
    local_43 = u32(_e108);
    let _e112 = local_42[1];
    local_44 = u32(_e112);
    let _e115 = local_44;
    output_3[_e115][u32(0i)] = _e95;
    let _e119 = cursor_1;
    let _e121 = output_1;
    local_32 = _e121;
    let _e125 = local_32;
    local_45 = _e125;
    let _e128 = local_45[1];
    local_45[1] = (_e128 + base_1);
    let _e132 = local_45[0];
    local_46 = u32(_e132);
    let _e136 = local_45[1];
    local_47 = u32(_e136);
    let _e139 = local_47;
    output_3[_e139][u32(1i)] = i32(_e119);
    let _e142 = bytes_1;
    let _e144 = output_1;
    local_33 = _e144;
    local_34 = u32((base_1 + 1u));
    let _e152 = local_33;
    local_48 = _e152;
    let _e154 = local_34;
    let _e156 = local_48[1];
    local_48[1] = (_e156 + _e154);
    let _e160 = local_48[0];
    local_49 = u32(_e160);
    let _e164 = local_48[1];
    local_50 = u32(_e164);
    let _e167 = local_50;
    output_3[_e167][u32(0i)] = i32(_e142);
    let _e170 = slice_bytes_1;
    let _e172 = output_1;
    local_35 = _e172;
    local_36 = u32((base_1 + 1u));
    let _e180 = local_35;
    local_51 = _e180;
    let _e182 = local_36;
    let _e184 = local_51[1];
    local_51[1] = (_e184 + _e182);
    let _e188 = local_51[0];
    local_52 = u32(_e188);
    let _e192 = local_51[1];
    local_53 = u32(_e192);
    let _e195 = local_53;
    output_3[_e195][u32(1i)] = i32(_e170);
}
