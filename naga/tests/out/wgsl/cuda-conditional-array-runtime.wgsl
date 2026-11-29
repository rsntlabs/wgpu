struct type_2 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input: array<u32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u32>;
@group(0) @binding(2)
var<uniform> count: type_2;

@compute @workgroup_size(4, 1, 1)
fn conditional_array_runtime(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var flag: bool;
    var a: array<u32, 4>;
    var b: array<u32, 4>;
    var c: u32;
    var local: u32;
    var local_1: u32;
    var i: u32;
    var local_2: u32;
    var local_3: u32;
    var local_4: u32;
    var local_5: u32;
    var local_6: u32;
    var next: u32;
    var local_7: u32;
    var local_8: u32;
    var local_9: u32;
    var local_10: u32;
    var local_11: u32;
    var local_12: u32;
    var local_13: u32;
    var local_14: u32;
    var local_15: u32;
    var local_16: u32;
    var local_17: u32;
    var local_18: u32;
    var local_19: u32;
    var local_20: u32;
    var local_21: u32;
    var local_22: u32;
    var local_23: u32;
    var local_24: u32;
    var local_25: u32;
    var local_26: u32;
    var local_27: u32;

    let count_1 = count.value;
    let lane = ((blockIdx.x * 4u) + threadIdx.x);
    if (lane >= count_1) {
        return;
    }
    let _e13 = input[lane];
    let seed = ((_e13 & 1u) != 0u);
    flag = seed;
    a[0] = 10u;
    a[1] = 11u;
    a[2] = 12u;
    a[3] = 13u;
    b[0] = 20u;
    b[1] = 21u;
    b[2] = 22u;
    b[3] = 23u;
    c = 0u;
    let _e39 = flag;
    if _e39 {
        let _e40 = c;
        c = (_e40 + u32(1i));
        local = 4u;
    } else {
        let _e46 = c;
        c = (_e46 + 2u);
        local = 5u;
    }
    let _e51 = c;
    c = (_e51 + u32(1i));
    let _e56 = local;
    switch _e56 {
        case 4u: {
            local_22 = 4u;
        }
        default: {
            local_22 = 5u;
        }
    }
    let _e62 = local_22;
    switch _e62 {
        case 4u: {
            let _e64 = a[_e51];
            local_23 = _e64;
        }
        default: {
            let _e67 = b[_e51];
            local_23 = _e67;
        }
    }
    let got = local_23;
    let base = (4u + (lane * 20u));
    output[base] = got;
    let _e77 = c;
    local_1 = u32((base + 1u));
    let _e82 = local_1;
    output[_e82] = _e77;
    i = 0u;
    let _e86 = flag;
    if _e86 {
        local_2 = 4u;
    } else {
        local_2 = 5u;
    }
    let _e91 = i;
    i = (_e91 + u32(1i));
    let _e95 = i;
    local_3 = u32((base + 17u));
    let _e100 = local_3;
    output[_e100] = _e95;
    let _e102 = flag;
    flag = !(_e102);
    i = 3u;
    let _e106 = (70u + lane);
    let _e108 = local_2;
    switch _e108 {
        case 4u: {
            local_24 = 4u;
        }
        default: {
            local_24 = 5u;
        }
    }
    let _e114 = local_24;
    switch _e114 {
        case 4u: {
            a[_e91] = _e106;
        }
        default: {
            b[_e91] = _e106;
        }
    }
    let _e119 = a[0i];
    local_4 = u32((base + 2u));
    let _e124 = local_4;
    output[_e124] = _e119;
    let _e128 = b[0i];
    local_5 = u32((base + 3u));
    let _e133 = local_5;
    output[_e133] = _e128;
    let _e135 = i;
    local_6 = u32((base + 4u));
    let _e140 = local_6;
    output[_e140] = _e135;
    flag = seed;
    next = 1u;
    let _e144 = flag;
    if _e144 {
        local_7 = 4u;
    } else {
        local_7 = 5u;
    }
    let _e149 = flag;
    flag = !(_e149);
    let _e151 = next;
    next = (_e151 + u32(1i));
    let _e156 = local_7;
    switch _e156 {
        case 4u: {
            local_25 = 4u;
        }
        default: {
            local_25 = 5u;
        }
    }
    let _e162 = local_25;
    switch _e162 {
        case 4u: {
            let _e164 = a[_e151];
            local_26 = _e164;
        }
        default: {
            let _e167 = b[_e151];
            local_26 = _e167;
        }
    }
    let _e170 = local_26;
    let _e172 = (_e170 + 5u);
    let _e173 = local_25;
    switch _e173 {
        case 4u: {
            a[_e151] = _e172;
        }
        default: {
            b[_e151] = _e172;
        }
    }
    let _e176 = next;
    local_8 = u32((base + 18u));
    let _e181 = local_8;
    output[_e181] = _e176;
    let _e183 = flag;
    local_9 = u32((base + 5u));
    let _e189 = local_9;
    output[_e189] = u32(_e183);
    let _e193 = a[1i];
    local_10 = u32((base + 6u));
    let _e198 = local_10;
    output[_e198] = _e193;
    let _e202 = b[1i];
    local_11 = u32((base + 7u));
    let _e207 = local_11;
    output[_e207] = _e202;
    flag = seed;
    c = 0u;
    let _e211 = (90u + lane);
    let _e212 = flag;
    if _e212 {
        let _e213 = c;
        c = (_e213 + u32(1i));
        local_12 = 4u;
    } else {
        let _e219 = c;
        c = (_e219 + 2u);
        local_12 = 5u;
    }
    let _e224 = c;
    c = (_e224 + u32(1i));
    let _e229 = local_12;
    switch _e229 {
        case 4u: {
            local_27 = 4u;
        }
        default: {
            local_27 = 5u;
        }
    }
    let _e235 = local_27;
    switch _e235 {
        case 4u: {
            a[_e224] = _e211;
        }
        default: {
            b[_e224] = _e211;
        }
    }
    let _e238 = c;
    local_13 = u32((base + 8u));
    let _e243 = local_13;
    output[_e243] = _e238;
    let _e247 = a[0i];
    local_14 = u32((base + 9u));
    let _e252 = local_14;
    output[_e252] = _e247;
    let _e256 = a[1i];
    local_15 = u32((base + 10u));
    let _e261 = local_15;
    output[_e261] = _e256;
    let _e265 = a[2i];
    local_16 = u32((base + 11u));
    let _e270 = local_16;
    output[_e270] = _e265;
    let _e274 = a[3i];
    local_17 = u32((base + 12u));
    let _e279 = local_17;
    output[_e279] = _e274;
    let _e283 = b[0i];
    local_18 = u32((base + 13u));
    let _e288 = local_18;
    output[_e288] = _e283;
    let _e292 = b[1i];
    local_19 = u32((base + 14u));
    let _e297 = local_19;
    output[_e297] = _e292;
    let _e301 = b[2i];
    local_20 = u32((base + 15u));
    let _e306 = local_20;
    output[_e306] = _e301;
    let _e310 = b[3i];
    local_21 = u32((base + 16u));
    let _e315 = local_21;
    output[_e315] = _e310;
}
