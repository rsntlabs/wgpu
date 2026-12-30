@group(0) @binding(0)
var<storage> input_4: array<i32>;
@group(0) @binding(1)
var<storage, read_write> output_1: array<u32>;

fn gen__naga_fabsf(input_bits: u32) -> u32 {
    let _e2 = (input_bits & 2147483647u);
    return select(_e2, 2143289344u, (_e2 > 2139095040u));
}

@compute @workgroup_size(4, 1, 1)
fn while_conditions(@builtin(local_invocation_id) threadIdx: vec3<u32>, @builtin(workgroup_id) blockIdx: vec3<u32>) {
    var input: array<u32, 2>;
    var output: array<u32, 2>;
    var cursor: i32;
    var total: i32;
    var entry: i32;
    var inferred_cursor: i32;
    var inferred_total: i32;
    var entry_1: i32;
    var early_cursor: i32;
    var first: i32;
    var entry_2: i32;
    var repeat: i32;
    var fixed: i32;
    var entry_3: i32;
    var nested: i32;
    var entry_4: i32;
    var entry_5: i32;
    var false_count: i32;
    var stopped: i32;
    var fraction: f32;
    var input_1: array<u32, 2>;
    var offset: u32;
    var local: u32;
    var local_1: i32;
    var input_2: array<u32, 2>;
    var offset_1: u32;
    var local_2: u32;
    var local_3: i32;
    var input_3: array<u32, 2>;
    var offset_2: u32;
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
    var local_30: array<u32, 2>;
    var local_31: u32;
    var local_32: array<u32, 2>;
    var local_33: u32;
    var local_34: array<u32, 2>;
    var local_35: u32;
    var local_36: array<u32, 2>;
    var local_37: u32;

    input = array<u32, 2>();
    input[0] = 2u;
    input[1] = 0u;
    output = array<u32, 2>();
    output[0] = 3u;
    output[1] = 0u;
    let lane = (threadIdx.x + (blockIdx.x * 4u));
    if (lane >= 4u) {
        return;
    }
    let offset_3 = (lane * 4u);
    let base = (4u + (lane * 12u));
    cursor = 0i;
    total = 0i;
    loop {
        let _e32 = input;
        offset = u32();
        local = u32();
        local_1 = i32();
        input_1 = _e32;
        offset = offset_3;
        let _e42 = input_1;
        let _e43 = cursor;
        cursor = (_e43 + 1i);
        let _e47 = offset;
        local = u32((_e47 + u32(_e43)));
        local_6 = _e42;
        let _e52 = local;
        let _e54 = local_6[1];
        local_6[1] = (_e54 + _e52);
        let _e58 = local_6[0];
        local_7 = u32(_e58);
        let _e62 = local_6[1];
        let _e66 = input_4[u32(_e62)];
        local_1 = _e66;
        let _e68 = local_1;
        entry = _e68;
        let _e70 = entry;
        if (_e70 != 0i) {
        } else {
            break;
        }
        {
            let _e73 = entry;
            if (_e73 == 1i) {
                entry = 99i;
                continue;
            }
            let _e77 = entry;
            let _e78 = total;
            total = (_e78 + _e77);
        }
    }
    let _e80 = total;
    let _e83 = output;
    local_8 = _e83;
    let _e86 = local_8[1];
    local_8[1] = (_e86 + base);
    let _e90 = local_8[0];
    local_9 = u32(_e90);
    let _e94 = local_8[1];
    output_1[u32(_e94)] = u32(_e80);
    let _e98 = cursor;
    let _e100 = output;
    local_10 = _e100;
    let _e106 = local_10[1];
    local_10[1] = (_e106 + u32((base + 1u)));
    let _e110 = local_10[0];
    local_11 = u32(_e110);
    let _e114 = local_10[1];
    output_1[u32(_e114)] = u32(_e98);
    inferred_cursor = 0i;
    inferred_total = 0i;
    loop {
        let _e122 = input;
        offset_1 = u32();
        local_2 = u32();
        local_3 = i32();
        input_2 = _e122;
        offset_1 = offset_3;
        let _e132 = input_2;
        let _e133 = inferred_cursor;
        inferred_cursor = (_e133 + 1i);
        let _e137 = offset_1;
        local_2 = u32((_e137 + u32(_e133)));
        local_12 = _e132;
        let _e142 = local_2;
        let _e144 = local_12[1];
        local_12[1] = (_e144 + _e142);
        let _e148 = local_12[0];
        local_13 = u32(_e148);
        let _e152 = local_12[1];
        let _e156 = input_4[u32(_e152)];
        local_3 = _e156;
        let _e158 = local_3;
        entry_1 = _e158;
        let _e160 = entry_1;
        if (_e160 != 0i) {
        } else {
            break;
        }
        {
            let _e163 = entry_1;
            switch _e163 {
                case 1: {
                    entry_1 = 77i;
                    continue;
                }
                default: {
                    let _e165 = entry_1;
                    let _e166 = inferred_total;
                    inferred_total = (_e166 + _e165);
                    break;
                }
            }
        }
    }
    let _e168 = inferred_total;
    let _e170 = output;
    local_14 = _e170;
    let _e176 = local_14[1];
    local_14[1] = (_e176 + u32((base + 2u)));
    let _e180 = local_14[0];
    local_15 = u32(_e180);
    let _e184 = local_14[1];
    output_1[u32(_e184)] = u32(_e168);
    let _e187 = inferred_cursor;
    let _e189 = output;
    local_16 = _e189;
    let _e195 = local_16[1];
    local_16[1] = (_e195 + u32((base + 3u)));
    let _e199 = local_16[0];
    local_17 = u32(_e199);
    let _e203 = local_16[1];
    output_1[u32(_e203)] = u32(_e187);
    early_cursor = 0i;
    first = 0i;
    loop {
        let _e211 = input;
        offset_2 = u32();
        local_4 = u32();
        local_5 = i32();
        input_3 = _e211;
        offset_2 = offset_3;
        let _e221 = input_3;
        let _e222 = early_cursor;
        early_cursor = (_e222 + 1i);
        let _e226 = offset_2;
        local_4 = u32((_e226 + u32(_e222)));
        local_18 = _e221;
        let _e231 = local_4;
        let _e233 = local_18[1];
        local_18[1] = (_e233 + _e231);
        let _e237 = local_18[0];
        local_19 = u32(_e237);
        let _e241 = local_18[1];
        let _e245 = input_4[u32(_e241)];
        local_5 = _e245;
        let _e247 = local_5;
        entry_2 = _e247;
        let _e249 = entry_2;
        if (_e249 != 0i) {
        } else {
            break;
        }
        {
            let _e252 = entry_2;
            first = _e252;
            break;
        }
    }
    let _e253 = first;
    let _e255 = output;
    local_20 = _e255;
    let _e261 = local_20[1];
    local_20[1] = (_e261 + u32((base + 4u)));
    let _e265 = local_20[0];
    local_21 = u32(_e265);
    let _e269 = local_20[1];
    output_1[u32(_e269)] = u32(_e253);
    let _e272 = early_cursor;
    let _e274 = output;
    local_22 = _e274;
    let _e280 = local_22[1];
    local_22[1] = (_e280 + u32((base + 5u)));
    let _e284 = local_22[0];
    local_23 = u32(_e284);
    let _e288 = local_22[1];
    output_1[u32(_e288)] = u32(_e272);
    repeat = 0i;
    loop {
        fixed = 1i;
        let _e295 = fixed;
        if (_e295 != 0i) {
        } else {
            break;
        }
        {
            let _e298 = fixed;
            let _e299 = repeat;
            repeat = (_e299 + _e298);
            let _e301 = repeat;
            if (_e301 == 2i) {
                break;
            }
        }
    }
    let _e304 = repeat;
    let _e306 = output;
    local_24 = _e306;
    let _e312 = local_24[1];
    local_24[1] = (_e312 + u32((base + 6u)));
    let _e316 = local_24[0];
    local_25 = u32(_e316);
    let _e320 = local_24[1];
    output_1[u32(_e320)] = u32(_e304);
    entry_3 = 50i;
    nested = 0i;
    loop {
        let _e328 = input;
        local_26 = _e328;
        let _e331 = local_26[1];
        local_26[1] = (_e331 + offset_3);
        let _e335 = local_26[0];
        local_27 = u32(_e335);
        let _e339 = local_26[1];
        let _e343 = input_4[u32(_e339)];
        entry_4 = _e343;
        let _e345 = entry_4;
        if (_e345 != 0i) {
        } else {
            break;
        }
        {
            {
                entry_5 = 9i;
                let _e350 = entry_5;
                let _e351 = nested;
                nested = (_e351 + _e350);
            }
            let _e353 = entry_4;
            let _e354 = nested;
            nested = (_e354 + _e353);
            break;
        }
    }
    let _e356 = nested;
    let _e358 = output;
    local_28 = _e358;
    let _e364 = local_28[1];
    local_28[1] = (_e364 + u32((base + 7u)));
    let _e368 = local_28[0];
    local_29 = u32(_e368);
    let _e372 = local_28[1];
    output_1[u32(_e372)] = u32(_e356);
    let _e375 = entry_3;
    let _e377 = output;
    local_30 = _e377;
    let _e383 = local_30[1];
    local_30[1] = (_e383 + u32((base + 8u)));
    let _e387 = local_30[0];
    local_31 = u32(_e387);
    let _e391 = local_30[1];
    output_1[u32(_e391)] = u32(_e375);
    false_count = 0i;
    loop {
        let _e396 = false_count;
        false_count = (_e396 + 1i);
        stopped = 0i;
        let _e401 = stopped;
        if (_e401 != 0i) {
        } else {
            break;
        }
        {
            let _e404 = total;
            total = (_e404 + 1i);
        }
    }
    let _e407 = false_count;
    let _e409 = output;
    local_32 = _e409;
    let _e415 = local_32[1];
    local_32[1] = (_e415 + u32((base + 9u)));
    let _e419 = local_32[0];
    local_33 = u32(_e419);
    let _e423 = local_32[1];
    output_1[u32(_e423)] = u32(_e407);
    loop {
        fraction = 0.5f;
        let _e428 = fraction;
        let _e430 = gen__naga_fabsf(bitcast<u32>(_e428));
        if (_e430 != 0u) {
        } else {
            break;
        }
        {
            let _e433 = total;
            total = (_e433 + 1i);
            break;
        }
    }
    let _e436 = total;
    let _e438 = output;
    local_34 = _e438;
    let _e444 = local_34[1];
    local_34[1] = (_e444 + u32((base + 10u)));
    let _e448 = local_34[0];
    local_35 = u32(_e448);
    let _e452 = local_34[1];
    output_1[u32(_e452)] = u32(_e436);
    let _e455 = cursor;
    let _e456 = inferred_cursor;
    let _e458 = early_cursor;
    let _e460 = false_count;
    let _e463 = output;
    local_36 = _e463;
    let _e469 = local_36[1];
    local_36[1] = (_e469 + u32((base + 11u)));
    let _e473 = local_36[0];
    local_37 = u32(_e473);
    let _e477 = local_36[1];
    output_1[u32(_e477)] = u32((((_e455 + _e456) + _e458) + _e460));
}
