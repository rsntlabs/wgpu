struct type_11 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input_2: array<array<array<i32, 4>, 2>>;
@group(0) @binding(1)
var<storage, read_write> output_2: array<array<i32, 2>>;
@group(0) @binding(2)
var<uniform> count: type_11;
@group(0) @binding(0)
var<storage> input_3: array<array<array<f32, 4>, 2>>;
@group(0) @binding(1)
var<storage, read_write> output_3: array<array<f32, 2>>;
@group(0) @binding(2)
var<uniform> count_1: type_11;

@compute @workgroup_size(4, 1, 1)
fn portable_indices_int(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var input: array<u32, 2>;
    var output: array<u32, 2>;
    var cursor: u32;
    var row: array<u32, 2>;
    var local: array<i32, 4>;
    var subscript: u32;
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
    var local_13: array<u32, 2>;
    var local_14: u32;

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
    local[0] = 5i;
    local[1] = 11i;
    local[2] = 23i;
    local[3] = 31i;
    subscript = 1u;
    let _e46 = subscript;
    subscript = (_e46 + u32(1i));
    let observed = local[_e46];
    let base = (1u + (lane * 3u));
    let _e57 = row;
    local_1 = u32(0i);
    local_3 = _e57;
    let _e68 = local_1;
    let _e70 = local_3[1];
    local_3[1] = (_e70 + _e68);
    let _e74 = local_3[0];
    local_4 = u32(_e74);
    let _e78 = local_3[1];
    let _e84 = input_2[u32(_e78)][u32(1u)][u32(3u)];
    let _e85 = local[2u];
    let _e88 = output;
    local_5 = _e88;
    let _e93 = local_5[1];
    local_5[1] = (_e93 + base);
    let _e97 = local_5[0];
    local_6 = u32(_e97);
    let _e101 = local_5[1];
    output_2[u32(_e101)][u32(0i)] = (_e84 + _e85);
    let _e106 = row;
    local_2 = u32(0i);
    local_7 = _e106;
    let _e117 = local_2;
    let _e119 = local_7[1];
    local_7[1] = (_e119 + _e117);
    let _e123 = local_7[0];
    local_8 = u32(_e123);
    let _e127 = local_7[1];
    let _e132 = input_2[u32(_e127)][u32(1u)][u32(3u)];
    let _e133 = local[2u];
    let _e135 = output;
    local_9 = _e135;
    let _e140 = local_9[1];
    local_9[1] = (_e140 + base);
    let _e144 = local_9[0];
    local_10 = u32(_e144);
    let _e148 = local_9[1];
    output_2[u32(_e148)][u32(1i)] = (_e132 + _e133);
    let _e152 = cursor;
    let _e154 = output;
    local_11 = _e154;
    let _e162 = local_11[1];
    local_11[1] = (_e162 + u32((base + 1u)));
    let _e166 = local_11[0];
    local_12 = u32(_e166);
    let _e170 = local_11[1];
    output_2[u32(_e170)][u32(0i)] = i32(_e152);
    let _e174 = subscript;
    let _e177 = output;
    local_13 = _e177;
    let _e185 = local_13[1];
    local_13[1] = (_e185 + u32((base + 1u)));
    let _e189 = local_13[0];
    local_14 = u32(_e189);
    let _e193 = local_13[1];
    output_2[u32(_e193)][u32(1i)] = (observed + i32(_e174));
}

@compute @workgroup_size(4, 1, 1)
fn portable_indices_float(@builtin(workgroup_id) blockIdx_1: vec3<u32>, @builtin(local_invocation_id) threadIdx_1: vec3<u32>) {
    var input_1: array<u32, 2>;
    var output_1: array<u32, 2>;
    var cursor_1: u32;
    var row_1: array<u32, 2>;
    var local_15: array<f32, 4>;
    var subscript_1: u32;
    var local_16: u32;
    var local_17: u32;
    var local_18: array<u32, 2>;
    var local_19: u32;
    var local_20: array<u32, 2>;
    var local_21: u32;
    var local_22: array<u32, 2>;
    var local_23: u32;
    var local_24: array<u32, 2>;
    var local_25: u32;
    var local_26: array<u32, 2>;
    var local_27: u32;
    var local_28: array<u32, 2>;
    var local_29: u32;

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
    local_15[0] = f32(5i);
    local_15[1] = f32(11i);
    local_15[2] = f32(23i);
    local_15[3] = f32(31i);
    subscript_1 = 1u;
    let _e50 = subscript_1;
    subscript_1 = (_e50 + u32(1i));
    let observed_1 = local_15[_e50];
    let base_1 = (1u + (lane_1 * 3u));
    let _e61 = row_1;
    local_16 = u32(0i);
    local_18 = _e61;
    let _e72 = local_16;
    let _e74 = local_18[1];
    local_18[1] = (_e74 + _e72);
    let _e78 = local_18[0];
    local_19 = u32(_e78);
    let _e82 = local_18[1];
    let _e88 = input_3[u32(_e82)][u32(1u)][u32(3u)];
    let _e89 = local_15[2u];
    let _e92 = output_1;
    local_20 = _e92;
    let _e97 = local_20[1];
    local_20[1] = (_e97 + base_1);
    let _e101 = local_20[0];
    local_21 = u32(_e101);
    let _e105 = local_20[1];
    output_3[u32(_e105)][u32(0i)] = (_e88 + _e89);
    let _e110 = row_1;
    local_17 = u32(0i);
    local_22 = _e110;
    let _e121 = local_17;
    let _e123 = local_22[1];
    local_22[1] = (_e123 + _e121);
    let _e127 = local_22[0];
    local_23 = u32(_e127);
    let _e131 = local_22[1];
    let _e136 = input_3[u32(_e131)][u32(1u)][u32(3u)];
    let _e137 = local_15[2u];
    let _e139 = output_1;
    local_24 = _e139;
    let _e144 = local_24[1];
    local_24[1] = (_e144 + base_1);
    let _e148 = local_24[0];
    local_25 = u32(_e148);
    let _e152 = local_24[1];
    output_3[u32(_e152)][u32(1i)] = (_e136 + _e137);
    let _e156 = cursor_1;
    let _e158 = output_1;
    local_26 = _e158;
    let _e166 = local_26[1];
    local_26[1] = (_e166 + u32((base_1 + 1u)));
    let _e170 = local_26[0];
    local_27 = u32(_e170);
    let _e174 = local_26[1];
    output_3[u32(_e174)][u32(0i)] = f32(_e156);
    let _e178 = subscript_1;
    let _e181 = output_1;
    local_28 = _e181;
    let _e189 = local_28[1];
    local_28[1] = (_e189 + u32((base_1 + 1u)));
    let _e193 = local_28[0];
    local_29 = u32(_e193);
    let _e197 = local_28[1];
    output_3[u32(_e197)][u32(1i)] = (observed_1 + f32(_e178));
}
