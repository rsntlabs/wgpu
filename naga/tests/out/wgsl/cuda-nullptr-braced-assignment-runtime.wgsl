struct type_2 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input: array<u32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u32>;
@group(0) @binding(2)
var<uniform> count: type_2;

fn null_assign_copy_decltype_u0028_nullptr_u0029_() {
    return;
}

@compute @workgroup_size(4, 1, 1)
fn nullptr_braced_assignment(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var local: u32;
    var local_1: u32;
    var local_2: u32;
    var order: u32;
    var counter: u32;
    var left_hits: u32;
    var right_hits: u32;
    var flag: bool;
    var local_3: u32;
    var local_4: u32;
    var local_5: u32;
    var local_6: u32;
    var local_7: u32;
    var local_8: u32;
    var local_9: u32;
    var local_10: u32;
    var local_11: u32;
    var local_12: u32;
    var local_13: u32;
    var local_14: u32;

    let count_1 = count.value;
    let lane = ((blockIdx.x * 4u) + threadIdx.x);
    if (lane >= count_1) {
        return;
    }
    let base = (4u + (lane * 20u));
    output[base] = u32(true);
    local = u32((base + 1u));
    let _e25 = local;
    output[_e25] = u32(true);
    local_1 = u32((base + 2u));
    let _e33 = local_1;
    output[_e33] = u32(true);
    local_2 = u32((base + 3u));
    let _e41 = local_2;
    output[_e41] = u32(true);
    order = 0u;
    counter = 0u;
    left_hits = 0u;
    right_hits = 0u;
    let _e53 = input[lane];
    flag = ((_e53 & 1u) != 0u);
    let _e59 = order;
    order = ((_e59 * 10u) + 2u);
    let _e64 = flag;
    flag = !(_e64);
    let _e66 = counter;
    counter = (_e66 + u32(1i));
    let _e70 = order;
    order = ((_e70 * 10u) + 1u);
    let _e75 = flag;
    if _e75 {
        let _e76 = left_hits;
        left_hits = (_e76 + u32(1i));
    } else {
        let _e80 = right_hits;
        right_hits = (_e80 + u32(1i));
    }
    let _e84 = order;
    local_3 = u32((base + 4u));
    let _e89 = local_3;
    output[_e89] = _e84;
    let _e91 = counter;
    local_4 = u32((base + 5u));
    let _e96 = local_4;
    output[_e96] = _e91;
    let _e98 = left_hits;
    local_5 = u32((base + 6u));
    let _e103 = local_5;
    output[_e103] = _e98;
    let _e105 = right_hits;
    local_6 = u32((base + 7u));
    let _e110 = local_6;
    output[_e110] = _e105;
    let _e112 = flag;
    local_7 = u32((base + 8u));
    let _e118 = local_7;
    output[_e118] = u32(_e112);
    let _e120 = flag;
    if _e120 {
    }
    local_8 = u32((base + 9u));
    let _e127 = local_8;
    output[_e127] = u32(true);
    local_14 = u32();
    let _e131 = counter;
    local_14 = _e131;
    let _e133 = local_14;
    counter = (_e133 + u32(1i));
    let _e137 = counter;
    local_9 = u32((base + 10u));
    let _e142 = local_9;
    output[_e142] = _e137;
    local_10 = u32((base + 11u));
    let _e150 = local_10;
    output[_e150] = u32(true);
    null_assign_copy_decltype_u0028_nullptr_u0029_();
    local_11 = u32((base + 12u));
    let _e158 = local_11;
    output[_e158] = u32(true);
    let _e160 = counter;
    counter = (_e160 + u32(1i));
    let _e164 = counter;
    local_12 = u32((base + 13u));
    let _e169 = local_12;
    output[_e169] = _e164;
    local_13 = u32((base + 14u));
    let _e177 = local_13;
    output[_e177] = u32(true);
}
