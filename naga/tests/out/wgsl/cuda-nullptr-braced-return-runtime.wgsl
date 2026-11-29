struct type_3 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input: array<u32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u32>;
@group(0) @binding(2)
var<uniform> count: type_3;

fn null_return_empty() {
    return;
}

fn null_return_copy() {
    return;
}

fn null_return_tag() -> u32 {
    return 17u;
}

fn null_return_template_decltype_u0028_nullptr_u0029_() {
    return;
}

@compute @workgroup_size(4, 1, 1)
fn nullptr_braced_return(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var local: u32;
    var local_1: u32;
    var counter: u32;
    var local_2: u32;
    var local_3: u32;
    var local_4: u32;
    var local_5: u32;
    var local_6: u32;
    var local_7: u32;
    var local_8: u32;
    var local_9: u32;
    var local_10: u32;
    var early: bool;
    var local_11: bool;
    var local_12: u32;
    var local_13: u32;
    var local_14: u32;
    var early_1: bool;
    var local_15: bool;
    var local_16: u32;
    var local_17: u32;
    var local_18: u32;
    var early_2: bool;
    var local_19: bool;
    var local_20: u32;
    var local_21: u32;
    var local_22: u32;

    let count_1 = count.value;
    let lane = ((blockIdx.x * 4u) + threadIdx.x);
    if (lane >= count_1) {
        return;
    }
    let base = (4u + (lane * 16u));
    null_return_empty();
    output[base] = u32(true);
    null_return_copy();
    local = u32((base + 1u));
    let _e25 = local;
    output[_e25] = u32(true);
    null_return_template_decltype_u0028_nullptr_u0029_();
    local_1 = u32((base + 2u));
    let _e33 = local_1;
    output[_e33] = u32(true);
    counter = 0u;
    let _e39 = input[lane];
    early = bool();
    local_11 = false;
    loop {
        early = ((_e39 & 1u) != 0u);
        let _e49 = early;
        if _e49 {
            let _e50 = counter;
            local_12 = _e50;
            let _e52 = local_12;
            counter = (_e52 + u32(1i));
            local_11 = true;
            break;
        }
        let _e57 = counter;
        local_13 = _e57;
        let _e59 = local_13;
        counter = (_e59 + 3u);
        let _e62 = counter;
        local_14 = _e62;
        let _e64 = local_14;
        counter = (_e64 + u32(1i));
        local_11 = true;
        break;
        break;
    }
    local_2 = u32((base + 3u));
    let _e75 = local_2;
    output[_e75] = u32(true);
    let _e77 = counter;
    local_3 = u32((base + 4u));
    let _e82 = local_3;
    output[_e82] = _e77;
    early_1 = bool();
    local_15 = false;
    loop {
        early_1 = false;
        let _e90 = early_1;
        if _e90 {
            let _e91 = counter;
            local_16 = _e91;
            let _e93 = local_16;
            counter = (_e93 + u32(1i));
            local_15 = true;
            break;
        }
        let _e98 = counter;
        local_17 = _e98;
        let _e100 = local_17;
        counter = (_e100 + 3u);
        let _e103 = counter;
        local_18 = _e103;
        let _e105 = local_18;
        counter = (_e105 + u32(1i));
        local_15 = true;
        break;
        break;
    }
    local_4 = u32((base + 5u));
    let _e116 = local_4;
    output[_e116] = u32(true);
    let _e118 = counter;
    local_5 = u32((base + 6u));
    let _e123 = local_5;
    output[_e123] = _e118;
    let _e125 = counter;
    counter = (_e125 + u32(1i));
    local_6 = u32((base + 7u));
    let _e135 = local_6;
    output[_e135] = u32(true);
    let _e137 = counter;
    local_7 = u32((base + 8u));
    let _e142 = local_7;
    output[_e142] = _e137;
    early_2 = bool();
    local_19 = false;
    loop {
        early_2 = true;
        let _e150 = early_2;
        if _e150 {
            let _e151 = counter;
            local_20 = _e151;
            let _e153 = local_20;
            counter = (_e153 + u32(1i));
            local_19 = true;
            break;
        }
        let _e158 = counter;
        local_21 = _e158;
        let _e160 = local_21;
        counter = (_e160 + 3u);
        let _e163 = counter;
        local_22 = _e163;
        let _e165 = local_22;
        counter = (_e165 + u32(1i));
        local_19 = true;
        break;
        break;
    }
    let _e170 = null_return_tag();
    local_8 = u32((base + 9u));
    let _e175 = local_8;
    output[_e175] = _e170;
    let _e177 = counter;
    local_9 = u32((base + 10u));
    let _e182 = local_9;
    output[_e182] = _e177;
    null_return_copy();
    local_10 = u32((base + 11u));
    let _e190 = local_10;
    output[_e190] = u32(true);
}
