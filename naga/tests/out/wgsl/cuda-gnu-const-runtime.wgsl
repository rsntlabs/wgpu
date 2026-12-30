struct type_4 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input_1: array<i32>;
@group(0) @binding(1)
var<storage, read_write> output_1: array<u32>;
@group(0) @binding(2)
var<uniform> count: type_4;

fn gnu_const_copy_int(value_3: i32) -> i32 {
    return value_3;
}

@compute @workgroup_size(4, 1, 1)
fn gnu_const_runtime(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var input: array<u32, 2>;
    var output: array<u32, 2>;
    var value: i32;
    var fixed: array<u32, 2>;
    var alias_: array<u32, 2>;
    var local: u32;
    var local_1: u32;
    var value_1: array<u32, 2>;
    var local_2: u32;
    var local_3: i32;
    var value_2: array<u32, 2>;
    var local_4: u32;
    var local_5: i32;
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
    var local_16: array<u32, 2>;
    var local_17: u32;
    var local_18: u32;
    var local_19: array<u32, 2>;
    var local_20: u32;
    var local_21: array<u32, 2>;
    var local_22: u32;
    var local_23: array<u32, 2>;
    var local_24: u32;
    var local_25: array<u32, 2>;
    var local_26: u32;

    input = array<u32, 2>();
    input[0] = 2u;
    input[1] = 0u;
    output = array<u32, 2>();
    output[0] = 3u;
    output[1] = 0u;
    let count_1 = count.value;
    let lane = ((blockIdx.x * 4u) + threadIdx.x);
    if (lane >= count_1) {
        return;
    }
    let _e24 = input;
    local_6 = _e24;
    let _e27 = local_6[1];
    local_6[1] = (_e27 + lane);
    let _e31 = local_6[0];
    local_7 = u32(_e31);
    let _e35 = local_6[1];
    let frozen = input_1[u32(_e35)];
    value = frozen;
    fixed = array<u32, 2>();
    fixed[0] = 4u;
    fixed[1] = 0u;
    let _e47 = input;
    alias_ = _e47;
    let _e50 = alias_[1];
    alias_[1] = (_e50 + lane);
    let base = (4u + (lane * 12u));
    let _e58 = alias_;
    local_2 = u32();
    local_3 = i32();
    value_1 = _e58;
    let _e65 = value_1;
    local_2 = u32(0i);
    local_8 = _e65;
    let _e70 = local_2;
    let _e72 = local_8[1];
    local_8[1] = (_e72 + _e70);
    let _e76 = local_8[0];
    local_9 = u32(_e76);
    let _e80 = local_8[1];
    let _e83 = input_1[u32(_e80)];
    local_3 = _e83;
    let _e85 = local_3;
    let _e88 = output;
    local_10 = _e88;
    let _e91 = local_10[1];
    local_10[1] = (_e91 + base);
    let _e95 = local_10[0];
    local_11 = u32(_e95);
    let _e99 = local_10[1];
    output_1[u32(_e99)] = u32(_e85);
    local = 1u;
    let _e105 = local;
    let _e106 = output;
    local_12 = _e106;
    let _e112 = local_12[1];
    local_12[1] = (_e112 + u32((base + 1u)));
    let _e116 = local_12[0];
    local_13 = u32(_e116);
    let _e120 = local_12[1];
    output_1[u32(_e120)] = _e105;
    local_1 = 2u;
    let _e125 = local_1;
    let _e126 = output;
    local_14 = _e126;
    let _e132 = local_14[1];
    local_14[1] = (_e132 + u32((base + 2u)));
    let _e136 = local_14[0];
    local_15 = u32(_e136);
    let _e140 = local_14[1];
    output_1[u32(_e140)] = _e125;
    let _e144 = fixed;
    local_16 = _e144;
    let _e147 = local_16[0];
    local_17 = u32(_e147);
    let _e151 = local_16[1];
    local_18 = u32(_e151);
    let _e154 = value;
    value = (_e154 + 1i);
    let _e157 = value;
    let _e159 = output;
    local_19 = _e159;
    let _e165 = local_19[1];
    local_19[1] = (_e165 + u32((base + 3u)));
    let _e169 = local_19[0];
    local_20 = u32(_e169);
    let _e173 = local_19[1];
    output_1[u32(_e173)] = u32(_e157);
    let _e176 = gnu_const_copy_int(frozen);
    let _e178 = output;
    local_21 = _e178;
    let _e184 = local_21[1];
    local_21[1] = (_e184 + u32((base + 4u)));
    let _e188 = local_21[0];
    local_22 = u32(_e188);
    let _e192 = local_21[1];
    output_1[u32(_e192)] = u32(_e176);
    let _e195 = input;
    local_4 = u32();
    local_5 = i32();
    value_2 = _e195;
    let _e202 = value_2[1];
    value_2[1] = (_e202 + lane);
    let _e206 = value_2;
    local_4 = u32(0i);
    local_23 = _e206;
    let _e211 = local_4;
    let _e213 = local_23[1];
    local_23[1] = (_e213 + _e211);
    let _e217 = local_23[0];
    local_24 = u32(_e217);
    let _e221 = local_23[1];
    let _e224 = input_1[u32(_e221)];
    local_5 = _e224;
    let _e226 = local_5;
    let _e228 = output;
    local_25 = _e228;
    let _e234 = local_25[1];
    local_25[1] = (_e234 + u32((base + 5u)));
    let _e238 = local_25[0];
    local_26 = u32(_e238);
    let _e242 = local_25[1];
    output_1[u32(_e242)] = u32(_e226);
}
