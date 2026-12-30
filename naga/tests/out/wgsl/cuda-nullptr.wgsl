@group(0) @binding(0)
var<storage, read_write> output_1: array<u32>;
var<workgroup> values: array<u32, 4>;

fn synchronize() {
    storageBarrier();
    workgroupBarrier();
    return;
}

fn selected() -> u32 {
    return 7u;
}

fn selected_1(value: i32) -> u32 {
    return 13u;
}

fn copied_decltype_u0028_nullptr_u0029_() {
    return;
}

@compute @workgroup_size(4, 1, 1)
fn source_null(@builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var output: array<u32, 2>;
    var counter: u32;
    var pointer: array<u32, 2>;
    var local: array<u32, 2>;
    var local_1: u32;
    var local_2: array<u32, 2>;
    var local_3: u32;
    var local_4: array<u32, 2>;
    var local_5: u32;
    var local_6: array<u32, 2>;
    var local_7: array<u32, 2>;
    var local_8: u32;
    var local_9: array<u32, 2>;
    var local_10: u32;
    var local_11: array<u32, 2>;
    var local_12: u32;
    var local_13: array<u32, 2>;
    var local_14: u32;
    var local_15: array<u32, 2>;
    var local_16: u32;

    output = array<u32, 2>();
    output[0] = 2u;
    output[1] = 0u;
    let lane = threadIdx.x;
    counter = 0u;
    copied_decltype_u0028_nullptr_u0029_();
    let _e10 = counter;
    counter = (_e10 + u32(1i));
    pointer = array<u32, 2>();
    pointer[0] = 1u;
    values[lane] = (lane + 3u);
    synchronize();
    let base = (lane * 8u);
    let _e27 = values[(3u - lane)];
    let _e29 = output;
    local = _e29;
    let _e32 = local[1];
    local[1] = (_e32 + base);
    let _e36 = local[0];
    local_1 = u32(_e36);
    let _e40 = local[1];
    output_1[u32(_e40)] = _e27;
    let _e44 = selected();
    let _e45 = output;
    local_2 = _e45;
    let _e51 = local_2[1];
    local_2[1] = (_e51 + u32((base + 1u)));
    let _e55 = local_2[0];
    local_3 = u32(_e55);
    let _e59 = local_2[1];
    output_1[u32(_e59)] = _e44;
    let _e63 = selected_1(0i);
    let _e64 = output;
    local_4 = _e64;
    let _e70 = local_4[1];
    local_4[1] = (_e70 + u32((base + 2u)));
    let _e74 = local_4[0];
    local_5 = u32(_e74);
    let _e78 = local_4[1];
    output_1[u32(_e78)] = _e63;
    let _e82 = pointer;
    local_6 = _e82;
    let _e85 = local_6[0];
    let _e89 = output;
    local_7 = _e89;
    let _e95 = local_7[1];
    local_7[1] = (_e95 + u32((base + 3u)));
    let _e99 = local_7[0];
    local_8 = u32(_e99);
    let _e103 = local_7[1];
    output_1[u32(_e103)] = u32((_e85 == 1u));
    let _e106 = counter;
    let _e107 = output;
    local_9 = _e107;
    let _e113 = local_9[1];
    local_9[1] = (_e113 + u32((base + 4u)));
    let _e117 = local_9[0];
    local_10 = u32(_e117);
    let _e121 = local_9[1];
    output_1[u32(_e121)] = _e106;
    copied_decltype_u0028_nullptr_u0029_();
    let _e124 = selected();
    let _e125 = output;
    local_11 = _e125;
    let _e131 = local_11[1];
    local_11[1] = (_e131 + u32((base + 5u)));
    let _e135 = local_11[0];
    local_12 = u32(_e135);
    let _e139 = local_11[1];
    output_1[u32(_e139)] = _e124;
    let _e142 = selected();
    let _e143 = output;
    local_13 = _e143;
    let _e149 = local_13[1];
    local_13[1] = (_e149 + u32((base + 6u)));
    let _e153 = local_13[0];
    local_14 = u32(_e153);
    let _e157 = local_13[1];
    output_1[u32(_e157)] = _e142;
    let _e162 = output;
    local_15 = _e162;
    let _e168 = local_15[1];
    local_15[1] = (_e168 + u32((base + 7u)));
    let _e172 = local_15[0];
    local_16 = u32(_e172);
    let _e176 = local_15[1];
    output_1[u32(_e176)] = u32(false);
}
