@group(0) @binding(0)
var<storage, read_write> out: array<i32>;

fn local_sum(value: i32) -> i32 {
    var values: array<i32, 3>;

    values = array<i32, 3>();
    values[0i] = value;
    values[1i] = (value + 1i);
    let _e13 = values[0i];
    let _e14 = values[1i];
    values[2i] = (_e13 + _e14);
    let _e20 = values[2i];
    return _e20;
}

fn reset_sum(count: i32) -> i32 {
    var result: i32;
    var i_1: i32;
    var values_1: array<i32, 2>;

    result = 0i;
    {
        i_1 = 0i;
        loop {
            let _e5 = i_1;
            if (_e5 < count) {
            } else {
                break;
            }
            values_1 = array<i32, 2>();
            let _e9 = i_1;
            values_1[1i] = _e9;
            let _e16 = values_1[0i];
            let _e17 = values_1[1i];
            let _e19 = result;
            result = (_e19 + (_e16 + _e17));
            values_1[0i] = 99i;
            continuing {
                let _e24 = i_1;
                i_1 = (_e24 + 1i);
            }
        }
    }
    let _e27 = result;
    return _e27;
}

@compute @workgroup_size(1, 1, 1)
fn local_arrays() {
    var seed: i32;
    var signed_values: array<i32, 3>;
    var words: array<u32, 2>;
    var samples: array<f32, 2>;
    var flags: array<bool, 3>;
    var zeros: array<i32, 2>;
    var zero_flags: array<bool, 2>;
    var local: bool;
    var bank: array<u32, 2>;
    var bank_1: array<f32, 2>;
    var local_1: u32;
    var signed_values_1: array<i32, 2>;
    var local_2: u32;
    var mixed: array<i32, 2>;
    var reset_total: i32;
    var i: i32;
    var reset: array<i32, 2>;
    var total: i32;
    var scratch: array<i32, 2>;
    var j: i32;
    var zero_samples: array<f32, 2>;
    var left: array<i32, 2>;
    var right: array<i32, 2>;
    var temporary: array<i32, 2>;
    var temporary_1: array<i32, 2>;
    var local_3: u32;
    var local_4: u32;
    var index: i32;
    var rhs: i32;
    var local_5: i32;
    var local_6: i32;

    let _e4 = out[u32(0i)];
    seed = _e4;
    let _e6 = seed;
    signed_values[0i] = _e6;
    signed_values[1i] = -(2i);
    signed_values[2i] = 4i;
    let _e21 = signed_values[0i];
    let _e22 = signed_values[1i];
    let _e26 = signed_values[2i];
    out[u32(0i)] = ((_e21 + _e22) + _e26);
    words = array<u32, 2>();
    words[0i] = 4294967295u;
    words[1i] = 1u;
    let _e43 = words[0i];
    let _e44 = words[1i];
    out[u32(1i)] = i32(((_e43 + _e44) == 0u));
    samples = array<f32, 2>();
    samples[0i] = 1.5f;
    samples[1i] = 2.25f;
    let _e64 = samples[0i];
    let _e65 = samples[1i];
    out[u32(2i)] = i32(((_e64 + _e65) * 4f));
    flags = array<bool, 3>();
    let _e75 = seed;
    flags[0i] = (_e75 != 0i);
    flags[2i] = true;
    let _e85 = flags[0i];
    let _e91 = flags[1i];
    let _e98 = flags[2i];
    out[u32(3i)] = (((i32(_e85) * 100i) + (i32(_e91) * 10i)) + i32(_e98));
    zeros = array<i32, 2>();
    let _e110 = zeros[0i];
    let _e111 = zeros[1i];
    out[u32(4i)] = (_e110 + _e111);
    let _e116 = seed;
    let _e117 = local_sum(_e116);
    out[u32(5i)] = _e117;
    let _e122 = reset_sum(3i);
    out[u32(6i)] = _e122;
    zero_flags = array<bool, 2>();
    let _e130 = zero_flags[0i];
    local = _e130;
    if _e130 {
    } else {
        let _e134 = zero_flags[1i];
        local = _e134;
    }
    let _e135 = local;
    out[u32(7i)] = i32(_e135);
    bank = array<u32, 2>();
    bank[0i] = 3u;
    bank[1i] = 4u;
    {
        bank_1 = array<f32, 2>();
        bank_1[1i] = 6.5f;
        let _e157 = bank_1[0i];
        let _e158 = bank_1[1i];
        local_1 = u32(8i);
        let _e164 = local_1;
        out[_e164] = i32((_e157 + _e158));
    }
    let _e170 = bank[0i];
    let _e171 = bank[1i];
    out[u32(9i)] = i32((_e170 + _e171));
    {
        let _e177 = seed;
        signed_values_1[0i] = _e177;
        let _e181 = seed;
        signed_values_1[1i] = _e181;
        let _e188 = signed_values_1[0i];
        let _e189 = signed_values_1[1i];
        local_2 = u32(10i);
        let _e194 = local_2;
        out[_e194] = (_e188 + _e189);
    }
    let _e198 = signed_values[0i];
    out[u32(11i)] = _e198;
    mixed = array<i32, 2>();
    let _e204 = seed;
    seed = (_e204 + 1i);
    let next = seed;
    mixed[0i] = next;
    let _e210 = seed;
    seed = (_e210 + 1i);
    mixed[1i] = _e210;
    let _e217 = mixed[0i];
    let _e222 = mixed[1i];
    out[u32(12i)] = ((_e217 * 10i) + _e222);
    let _e227 = seed;
    out[u32(13i)] = _e227;
    reset_total = 0i;
    {
        i = 0i;
        loop {
            let _e235 = i;
            if (_e235 < 3i) {
            } else {
                break;
            }
            reset = array<i32, 2>();
            let _e240 = i;
            if (_e240 == 1i) {
                reset[0i] = 90i;
                continue;
            }
            let _e248 = reset[0i];
            let _e249 = i;
            let _e251 = reset_total;
            reset_total = (_e251 + (_e248 + _e249));
            reset[0i] = 99i;
            continuing {
                let _e256 = i;
                i = (_e256 + 1i);
            }
        }
    }
    let _e259 = reset_total;
    out[u32(14i)] = _e259;
    total = 0i;
    {
        scratch = array<i32, 2>();
        j = 0i;
        loop {
            let _e269 = j;
            if (_e269 < 3i) {
            } else {
                break;
            }
            let _e272 = j;
            let _e276 = scratch[(_e272 % 2i)];
            scratch[(_e272 % 2i)] = (_e276 + 1i);
            let _e279 = j;
            if (_e279 == 1i) {
                continue;
            }
            let _e284 = scratch[0i];
            let _e289 = scratch[1i];
            let _e291 = total;
            total = (_e291 + ((_e284 * 10i) + _e289));
            continuing {
                let _e293 = j;
                j = (_e293 + 1i);
            }
        }
    }
    let _e296 = total;
    out[u32(15i)] = _e296;
    zero_samples = array<f32, 2>();
    let _e306 = zero_samples[0i];
    let _e307 = zero_samples[1i];
    out[u32(16i)] = i32((_e306 + _e307));
    left = array<i32, 2>();
    right = array<i32, 2>();
    left[0i] = 5i;
    left[1i] = 7i;
    right[0i] = 11i;
    right[1i] = 13i;
    let _e333 = left[0i];
    let _e334 = right[0i];
    out[u32(17i)] = (_e333 + _e334);
    {
        temporary = array<i32, 2>();
        let _e341 = seed;
        temporary[0i] = _e341;
        {
            temporary_1 = array<i32, 2>();
            temporary_1[1i] = 3i;
            let _e353 = temporary_1[0i];
            let _e354 = temporary_1[1i];
            local_3 = u32(18i);
            let _e359 = local_3;
            out[_e359] = (_e353 + _e354);
        }
        let _e363 = temporary[0i];
        local_4 = u32(19i);
        let _e367 = local_4;
        out[_e367] = _e363;
    }
    let _e369 = seed;
    let choose = ((_e369 & 1i) == 0i);
    index = 0i;
    rhs = 20i;
    let _e378 = rhs;
    rhs = (_e378 + 1i);
    let _e381 = rhs;
    if choose {
        let _e382 = index;
        index = (_e382 + 1i);
        let _e386 = left[_e382];
        left[_e382] = (_e386 + _e381);
        let _e388 = left[_e382];
        local_5 = _e388;
    } else {
        let _e390 = index;
        index = (_e390 + 1i);
        let _e394 = right[_e390];
        right[_e390] = (_e394 + _e381);
        let _e396 = right[_e390];
        local_5 = _e396;
    }
    let _e399 = local_5;
    out[u32(20i)] = _e399;
    let _e403 = index;
    out[u32(21i)] = _e403;
    let _e409 = left[0i];
    let _e414 = right[0i];
    out[u32(22i)] = ((_e409 * 100i) + _e414);
    if choose {
        right[1i] = 9i;
        let _e422 = right[1i];
        right[1i] = (_e422 + 1i);
        local_6 = _e422;
    } else {
        left[1i] = 9i;
        let _e429 = left[1i];
        left[1i] = (_e429 + 1i);
        local_6 = _e429;
    }
    let _e434 = local_6;
    out[u32(23i)] = _e434;
    let _e440 = left[1i];
    let _e445 = right[1i];
    out[u32(24i)] = ((_e440 * 100i) + _e445);
}
