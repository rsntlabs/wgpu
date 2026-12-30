struct type_5 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input_1: array<array<i32, 3>>;
@group(0) @binding(1)
var<storage, read_write> output_1: array<u32>;
@group(0) @binding(2)
var<uniform> count: type_5;

@compute @workgroup_size(4, 1, 1)
fn grouped_row_pointers_runtime(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var input: array<u32, 2>;
    var output: array<u32, 2>;
    var readonly_: array<u32, 2>;
    var local: u32;
    var a: array<array<i32, 3>, 2>;
    var b: array<array<i32, 3>, 2>;
    var row: array<u32, 2>;
    var saved: array<u32, 2>;
    var local_1: u32;
    var local_2: u32;
    var cursor: u32;
    var local_3: u32;
    var local_4: array<u32, 2>;
    var local_5: u32;
    var local_6: u32;
    var chosen: array<u32, 2>;
    var local_7: u32;
    var local_8: u32;
    var local_9: u32;
    var local_10: array<u32, 2>;
    var local_11: u32;
    var local_12: array<u32, 2>;
    var local_13: array<u32, 2>;
    var local_14: i32;
    var local_15: array<u32, 2>;
    var local_16: u32;
    var local_17: array<u32, 2>;
    var local_18: i32;
    var local_19: array<u32, 2>;
    var local_20: u32;
    var local_21: array<u32, 2>;
    var local_22: array<u32, 2>;
    var local_23: i32;
    var local_24: array<u32, 2>;
    var local_25: u32;
    var local_26: array<u32, 2>;
    var local_27: u32;
    var local_28: array<u32, 2>;
    var local_29: i32;
    var local_30: array<u32, 2>;
    var local_31: u32;
    var local_32: u32;
    var local_33: array<u32, 2>;
    var local_34: array<u32, 2>;
    var local_35: u32;
    var local_36: array<u32, 2>;
    var local_37: u32;
    var local_38: array<u32, 2>;
    var local_39: u32;
    var local_40: array<u32, 2>;
    var local_41: u32;
    var local_42: array<u32, 2>;
    var local_43: array<u32, 2>;
    var local_44: array<u32, 2>;
    var local_45: u32;
    var local_46: array<u32, 2>;
    var local_47: i32;
    var local_48: array<u32, 2>;
    var local_49: u32;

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
    readonly_ = _e24;
    let _e27 = readonly_[1];
    readonly_[1] = (_e27 + lane);
    let _e31 = readonly_;
    local = u32(0i);
    local_10 = _e31;
    let _e38 = local;
    let _e40 = local_10[1];
    local_10[1] = (_e40 + _e38);
    let _e44 = local_10[0];
    local_11 = u32(_e44);
    let _e48 = local_10[1];
    let seed = input_1[u32(_e48)][u32(0i)];
    a[0][0] = seed;
    a[0][1] = (seed + 1i);
    a[0][2] = (seed + 2i);
    a[1][0] = (seed + 3i);
    a[1][1] = (seed + 4i);
    a[1][2] = (seed + 5i);
    b[0][0] = (seed + 10i);
    b[0][1] = (seed + 11i);
    b[0][2] = (seed + 12i);
    b[1][0] = (seed + 13i);
    b[1][1] = (seed + 14i);
    b[1][2] = (seed + 15i);
    row = array<u32, 2>();
    row[0] = 4u;
    row[1] = 0u;
    let _e101 = row;
    saved = _e101;
    local_12 = array<u32, 2>();
    local_12[0] = 5u;
    local_12[1] = 0u;
    let _e109 = local_12;
    row = _e109;
    let base = (4u + (lane * 16u));
    let _e115 = saved;
    local_1 = u32(1i);
    let _e120 = u32(2i);
    local_13 = _e115;
    let _e122 = local_1;
    let _e124 = local_13[1];
    local_13[1] = (_e124 + _e122);
    let _e128 = local_13[0];
    let _e131 = local_13[1];
    let _e132 = u32(_e131);
    local_14 = i32();
    switch u32(_e128) {
        case 4u: {
            let _e137 = a[_e132][_e120];
            local_14 = _e137;
        }
        case 5u: {
            let _e140 = b[_e132][_e120];
            local_14 = _e140;
        }
        default: {
        }
    }
    let _e141 = local_14;
    let _e144 = output;
    local_15 = _e144;
    let _e147 = local_15[1];
    local_15[1] = (_e147 + base);
    let _e151 = local_15[0];
    local_16 = u32(_e151);
    let _e155 = local_15[1];
    output_1[u32(_e155)] = u32(_e141);
    let _e159 = row;
    local_2 = u32(1i);
    let _e164 = u32(2i);
    local_17 = _e159;
    let _e166 = local_2;
    let _e168 = local_17[1];
    local_17[1] = (_e168 + _e166);
    let _e172 = local_17[0];
    let _e175 = local_17[1];
    let _e176 = u32(_e175);
    local_18 = i32();
    switch u32(_e172) {
        case 4u: {
            let _e181 = a[_e176][_e164];
            local_18 = _e181;
        }
        case 5u: {
            let _e184 = b[_e176][_e164];
            local_18 = _e184;
        }
        default: {
        }
    }
    let _e185 = local_18;
    let _e187 = output;
    local_19 = _e187;
    let _e193 = local_19[1];
    local_19[1] = (_e193 + u32((base + 1u)));
    let _e197 = local_19[0];
    local_20 = u32(_e197);
    let _e201 = local_19[1];
    output_1[u32(_e201)] = u32(_e185);
    cursor = 0u;
    let _e206 = cursor;
    cursor = (_e206 + u32(1i));
    local_21 = array<u32, 2>();
    local_21[0] = 4u;
    local_21[1] = 0u;
    let _e217 = local_21[1];
    local_21[1] = (_e217 + _e206);
    let _e220 = local_21;
    row = _e220;
    let _e221 = row;
    local_3 = u32(0i);
    let _e226 = u32(2i);
    local_22 = _e221;
    let _e228 = local_3;
    let _e230 = local_22[1];
    local_22[1] = (_e230 + _e228);
    let _e234 = local_22[0];
    let _e237 = local_22[1];
    let _e238 = u32(_e237);
    local_23 = i32();
    switch u32(_e234) {
        case 4u: {
            let _e243 = a[_e238][_e226];
            local_23 = _e243;
        }
        case 5u: {
            let _e246 = b[_e238][_e226];
            local_23 = _e246;
        }
        default: {
        }
    }
    let _e247 = local_23;
    let _e249 = output;
    local_24 = _e249;
    let _e255 = local_24[1];
    local_24[1] = (_e255 + u32((base + 2u)));
    let _e259 = local_24[0];
    local_25 = u32(_e259);
    let _e263 = local_24[1];
    output_1[u32(_e263)] = u32(_e247);
    let _e266 = cursor;
    let _e267 = output;
    local_26 = _e267;
    let _e273 = local_26[1];
    local_26[1] = (_e273 + u32((base + 3u)));
    let _e277 = local_26[0];
    local_27 = u32(_e277);
    let _e281 = local_26[1];
    output_1[u32(_e281)] = _e266;
    let _e284 = row;
    local_4 = _e284;
    let _e287 = row[1];
    row[1] = (_e287 + 1u);
    let _e291 = row;
    local_5 = u32(0i);
    let _e296 = u32(0i);
    local_28 = _e291;
    let _e298 = local_5;
    let _e300 = local_28[1];
    local_28[1] = (_e300 + _e298);
    let _e304 = local_28[0];
    let _e307 = local_28[1];
    let _e308 = u32(_e307);
    local_29 = i32();
    switch u32(_e304) {
        case 4u: {
            let _e313 = a[_e308][_e296];
            local_29 = _e313;
        }
        case 5u: {
            let _e316 = b[_e308][_e296];
            local_29 = _e316;
        }
        default: {
        }
    }
    let _e317 = local_29;
    let _e319 = output;
    local_30 = _e319;
    let _e325 = local_30[1];
    local_30[1] = (_e325 + u32((base + 4u)));
    let _e329 = local_30[0];
    local_31 = u32(_e329);
    let _e333 = local_30[1];
    output_1[u32(_e333)] = u32(_e317);
    if ((lane & 1u) != 0u) {
        local_6 = 5u;
    } else {
        local_6 = 8u;
    }
    let _e345 = local_6;
    switch _e345 {
        case 5u: {
            local_9 = 5u;
        }
        default: {
            local_9 = 7u;
        }
    }
    let _e351 = local_9;
    switch _e351 {
        case 5u: {
            local_32 = 5u;
        }
        default: {
            local_32 = 7u;
        }
    }
    let _e357 = local_32;
    switch _e357 {
        case 5u: {
            chosen = array<u32, 2>();
            chosen[0] = 4u;
            chosen[1] = 0u;
        }
        default: {
            chosen = array<u32, 2>();
            chosen[0] = 5u;
            chosen[1] = 0u;
        }
    }
    let _e372 = i32((70u + lane));
    let _e374 = chosen;
    let _e376 = u32(1i);
    local_33 = _e374;
    let _e379 = local_33[0];
    let _e382 = local_33[1];
    let _e383 = u32(_e382);
    switch u32(_e379) {
        case 4u: {
            a[_e383][_e376] = _e372;
        }
        default: {
            b[_e383][_e376] = _e372;
        }
    }
    let _e392 = a[0i][1i];
    let _e394 = output;
    local_34 = _e394;
    let _e400 = local_34[1];
    local_34[1] = (_e400 + u32((base + 5u)));
    let _e404 = local_34[0];
    local_35 = u32(_e404);
    let _e408 = local_34[1];
    output_1[u32(_e408)] = u32(_e392);
    let _e415 = b[0i][1i];
    let _e417 = output;
    local_36 = _e417;
    let _e423 = local_36[1];
    local_36[1] = (_e423 + u32((base + 6u)));
    let _e427 = local_36[0];
    local_37 = u32(_e427);
    let _e431 = local_36[1];
    output_1[u32(_e431)] = u32(_e415);
    let _e434 = readonly_;
    local_7 = u32(0i);
    local_38 = _e434;
    let _e441 = local_7;
    let _e443 = local_38[1];
    local_38[1] = (_e443 + _e441);
    let _e447 = local_38[0];
    local_39 = u32(_e447);
    let _e451 = local_38[1];
    let _e455 = input_1[u32(_e451)][u32(2i)];
    let _e457 = output;
    local_40 = _e457;
    let _e463 = local_40[1];
    local_40[1] = (_e463 + u32((base + 7u)));
    let _e467 = local_40[0];
    local_41 = u32(_e467);
    let _e471 = local_40[1];
    output_1[u32(_e471)] = u32(_e455);
    local_42 = array<u32, 2>();
    local_42[0] = 1u;
    let _e478 = local_42;
    row = _e478;
    let _e479 = row;
    local_43 = _e479;
    let _e482 = local_43[0];
    let _e486 = output;
    local_44 = _e486;
    let _e492 = local_44[1];
    local_44[1] = (_e492 + u32((base + 8u)));
    let _e496 = local_44[0];
    local_45 = u32(_e496);
    let _e500 = local_44[1];
    output_1[u32(_e500)] = u32((_e482 == 1u));
    let _e503 = saved;
    local_8 = u32(0i);
    let _e508 = u32(0i);
    local_46 = _e503;
    let _e510 = local_8;
    let _e512 = local_46[1];
    local_46[1] = (_e512 + _e510);
    let _e516 = local_46[0];
    let _e519 = local_46[1];
    let _e520 = u32(_e519);
    local_47 = i32();
    switch u32(_e516) {
        case 4u: {
            let _e525 = a[_e520][_e508];
            local_47 = _e525;
        }
        case 5u: {
            let _e528 = b[_e520][_e508];
            local_47 = _e528;
        }
        default: {
        }
    }
    let _e529 = local_47;
    let _e531 = output;
    local_48 = _e531;
    let _e537 = local_48[1];
    local_48[1] = (_e537 + u32((base + 9u)));
    let _e541 = local_48[0];
    local_49 = u32(_e541);
    let _e545 = local_48[1];
    output_1[u32(_e545)] = u32(_e529);
}
