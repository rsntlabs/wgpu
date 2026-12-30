struct Settings_cuda_record_0_ {
    scale: u32,
    bias: u32,
}

struct type_3 {
    value: u32,
}

@group(1) @binding(0)
var<storage> addend: u32;
@group(1) @binding(1)
var<storage> weights: array<u32, 4>;
@group(1) @binding(2)
var<storage> settings: Settings_cuda_record_0_;
@group(0) @binding(0)
var<storage, read_write> output_2: array<u32>;
@group(0) @binding(1)
var<storage> input_3: array<u32>;
@group(0) @binding(2)
var<uniform> count: type_3;
@group(0) @binding(0)
var<storage, read_write> output_3: array<u32>;
@group(0) @binding(1)
var<storage> input_4: array<u32>;
@group(0) @binding(2)
var<uniform> count_1: type_3;

fn weighted_unsigned(input_2: u32, index_1: u32) -> u32 {
    var index_2: u32;
    var local_16: u32;
    var local_17: u32;

    let _e4 = settings.scale;
    index_2 = u32();
    local_16 = u32();
    local_17 = u32();
    index_2 = index_1;
    let _e13 = index_2;
    local_16 = _e13;
    let _e15 = local_16;
    let _e18 = weights[_e15];
    local_17 = _e18;
    let _e20 = local_17;
    let _e23 = addend;
    return (((input_2 * _e4) + _e20) + _e23);
}

@compute @workgroup_size(4, 1, 1)
fn constant_memory(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var output: array<u32, 2>;
    var input: array<u32, 2>;
    var local: u32;
    var local_1: u32;
    var value: array<u32, 2>;
    var local_2: array<u32, 2>;
    var local_3: u32;
    var local_4: array<u32, 2>;
    var local_5: u32;

    output = array<u32, 2>();
    output[0] = 2u;
    output[1] = 0u;
    input = array<u32, 2>();
    input[0] = 3u;
    input[1] = 0u;
    let count_2 = count.value;
    let index_3 = ((blockIdx.x * 4u) + threadIdx.x);
    if (index_3 < count_2) {
        let _e24 = input;
        local_2 = _e24;
        let _e27 = local_2[1];
        local_2[1] = (_e27 + index_3);
        let _e31 = local_2[0];
        local_3 = u32(_e31);
        let _e35 = local_2[1];
        let _e39 = input_3[u32(_e35)];
        let _e42 = weighted_unsigned(_e39, (index_3 % 4u));
        let _e45 = settings.bias;
        value = array<u32, 2>();
        value[0] = 4u;
        value[1] = 0u;
        local = 31u;
        let _e55 = local;
        local_1 = 41u;
        let _e59 = local_1;
        let _e62 = output;
        local_4 = _e62;
        let _e65 = local_4[1];
        local_4[1] = (_e65 + index_3);
        let _e69 = local_4[0];
        local_5 = u32(_e69);
        let _e73 = local_4[1];
        output_2[u32(_e73)] = (((_e42 + _e45) + _e55) + _e59);
    }
}

@compute @workgroup_size(4, 1, 1)
fn constant_references(@builtin(workgroup_id) blockIdx_1: vec3<u32>, @builtin(local_invocation_id) threadIdx_1: vec3<u32>) {
    var output_1: array<u32, 2>;
    var input_1: array<u32, 2>;
    var current: Settings_cuda_record_0_;
    var view: array<u32, 2>;
    var local_6: u32;
    var local_7: u32;
    var values: array<u32, 2>;
    var index: u32;
    var local_8: u32;
    var local_9: u32;
    var value_1: array<u32, 2>;
    var local_10: array<u32, 2>;
    var local_11: u32;
    var local_12: array<u32, 2>;
    var local_13: u32;
    var local_14: array<u32, 2>;
    var local_15: u32;

    output_1 = array<u32, 2>();
    output_1[0] = 2u;
    output_1[1] = 0u;
    input_1 = array<u32, 2>();
    input_1[0] = 3u;
    input_1[1] = 0u;
    let count_3 = count_1.value;
    let index_4 = ((blockIdx_1.x * 4u) + threadIdx_1.x);
    if (index_4 >= count_3) {
        return;
    }
    let _e24 = settings;
    current = _e24;
    view = array<u32, 2>();
    view[0] = 4u;
    view[1] = 0u;
    let _e33 = input_1;
    index = u32();
    local_8 = u32();
    local_9 = u32();
    values = array<u32, 2>();
    values[0] = 4u;
    values[1] = 0u;
    index = ((index_4 + 1u) % 4u);
    let _e52 = values;
    let _e53 = index;
    local_8 = _e53;
    local_10 = _e52;
    let _e56 = local_8;
    let _e58 = local_10[1];
    local_10[1] = (_e58 + _e56);
    let _e62 = local_10[0];
    local_11 = u32(_e62);
    let _e66 = local_10[1];
    let _e70 = weights[u32(_e66)];
    local_9 = _e70;
    let _e72 = local_9;
    local_12 = _e33;
    let _e75 = local_12[1];
    local_12[1] = (_e75 + index_4);
    let _e79 = local_12[0];
    local_13 = u32(_e79);
    let _e83 = local_12[1];
    let _e87 = input_4[u32(_e83)];
    let _e90 = addend;
    let _e93 = current.scale;
    let _e96 = current.bias;
    let _e99 = view;
    value_1 = _e99;
    local_6 = 37u;
    let _e103 = local_6;
    local_7 = 43u;
    let _e107 = local_7;
    let _e110 = output_1;
    local_14 = _e110;
    let _e113 = local_14[1];
    local_14[1] = (_e113 + index_4);
    let _e117 = local_14[0];
    local_15 = u32(_e117);
    let _e121 = local_14[1];
    output_3[u32(_e121)] = ((((((_e87 + _e72) + _e90) + _e93) + _e96) + _e103) + _e107);
}
