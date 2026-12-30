@group(0) @binding(0)
var<storage> input: array<u32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u32>;

fn gen__naga_fmaf_rn(left_bits: u32, right_bits: u32, addend_bits: u32) -> u32 {
    var stage: u32;
    var stage_1: u32;
    var stage_2: u32;
    var stage_3: u32;
    var stage_4: u32;
    var stage_5: u32;
    var stage_6: i32;
    var stage_7: i32;
    var stage_8: u32;
    var stage_9: i32;
    var stage_10: u32;
    var stage_11: u32;
    var stage_12: u32;
    var stage_13: u32;
    var stage_14: i32;
    var stage_15: i32;
    var stage_16: u32;
    var stage_17: u32;

    let _e12 = (left_bits & 2147483647u);
    let _e14 = (_e12 == 2139095040u);
    let _e15 = (_e12 == 0u);
    let _e16 = (right_bits & 2147483647u);
    let _e18 = (_e16 == 2139095040u);
    let _e19 = (_e16 == 0u);
    let _e20 = (addend_bits & 2147483647u);
    let _e22 = (_e20 == 2139095040u);
    let _e23 = (_e20 == 0u);
    if (((_e12 > 2139095040u) || (_e16 > 2139095040u)) || (_e20 > 2139095040u)) {
        return 2143289344u;
    }
    if ((_e15 && _e18) || (_e19 && _e14)) {
        return 2143289344u;
    }
    let _e30 = ((left_bits ^ right_bits) & 2147483648u);
    let _e31 = (addend_bits & 2147483648u);
    let _e32 = (_e30 != _e31);
    let _e33 = (_e14 || _e18);
    if (_e33 && (_e22 && _e32)) {
        return 2143289344u;
    }
    if _e33 {
        return (_e30 | 2139095040u);
    }
    if _e22 {
        return addend_bits;
    }
    let _e37 = (_e15 || _e19);
    if (_e37 && _e23) {
        return (_e30 & _e31);
    }
    if _e37 {
        return addend_bits;
    }
    let _e40 = (_e12 >> 23u);
    let _e41 = (_e40 != 0u);
    let _e44 = ((_e12 & 8388607u) | select(0u, 8388608u, _e41));
    let _e49 = (_e16 >> 23u);
    let _e50 = (_e49 != 0u);
    let _e53 = ((_e16 & 8388607u) | select(0u, 8388608u, _e50));
    let _e58 = (_e20 >> 23u);
    let _e59 = (_e58 != 0u);
    let _e62 = ((_e20 & 8388607u) | select(0u, 8388608u, _e59));
    let _e69 = (_e44 & 4095u);
    let _e70 = (_e44 >> 12u);
    let _e71 = (_e53 & 4095u);
    let _e72 = (_e53 >> 12u);
    let _e73 = (_e69 * _e71);
    let _e78 = (((_e69 * _e72) + (_e70 * _e71)) + (_e73 >> 12u));
    let _e81 = ((_e70 * _e72) + (_e78 >> 12u));
    stage = (((_e73 & 4095u) | ((_e78 & 4095u) << 12u)) | (_e81 << 24u));
    let _e92 = stage;
    stage_1 = (_e81 >> 8u);
    let _e94 = stage_1;
    let _e107 = i32(select((31u - countLeadingZeros((_e92 | 1u))), (63u - countLeadingZeros((_e94 | 1u))), (_e94 != 0u)));
    let _e109 = (50i - _e107);
    let _e119 = (u32(min(max(_e109, 0i), 31i)) & 31u);
    let _e143 = (_e109 < 32i);
    stage_2 = select(0u, (_e92 << _e119), _e143);
    let _e147 = stage_2;
    stage_3 = select((_e92 << (u32(min(max((_e109 - 32i), 0i), 31i)) & 31u)), ((_e94 << _e119) | select(0u, (_e92 >> (u32(min(max((32i - _e109), 0i), 31i)) & 31u)), (_e109 > 0i))), _e143);
    let _e149 = stage_3;
    let _e151 = (((i32(select(1u, _e40, _e41)) - 150i) + (i32(select(1u, _e49, _e50)) - 150i)) + _e107);
    let _e164 = i32(select((31u - countLeadingZeros((_e62 | 1u))), (63u - countLeadingZeros((0u | 1u))), (0u != 0u)));
    let _e165 = (50i - _e164);
    let _e175 = (u32(min(max(_e165, 0i), 31i)) & 31u);
    let _e199 = (_e165 < 32i);
    stage_4 = select(0u, (_e62 << _e175), _e199);
    let _e203 = stage_4;
    stage_5 = select((_e62 << (u32(min(max((_e165 - 32i), 0i), 31i)) & 31u)), ((0u << _e175) | select(0u, (_e62 >> (u32(min(max((32i - _e165), 0i), 31i)) & 31u)), (_e165 > 0i))), _e199);
    let _e205 = stage_5;
    let _e207 = select(((i32(select(1u, _e58, _e59)) - 150i) + _e164), _e151, _e23);
    let _e216 = ((_e151 < _e207) || ((_e151 == _e207) && ((_e149 < _e205) || ((_e149 == _e205) && (_e147 < _e203)))));
    let _e217 = select(_e147, _e203, _e216);
    let _e218 = select(_e149, _e205, _e216);
    let _e219 = select(_e203, _e147, _e216);
    let _e220 = select(_e205, _e149, _e216);
    stage_6 = select(_e151, _e207, _e216);
    let _e225 = stage_6;
    stage_7 = select(_e207, _e151, _e216);
    let _e227 = stage_7;
    stage_8 = select(_e30, _e31, _e216);
    let _e229 = stage_8;
    stage_9 = (_e225 - _e227);
    let _e232 = stage_9;
    let _e244 = (u32(min(max(_e232, 0i), 31i)) & 31u);
    let _e272 = (u32(min(max((_e232 - 32i), 0i), 31i)) & 31u);
    let _e281 = (_e232 < 32i);
    let _e287 = (_e232 < 64i);
    let _e290 = (0i - _e232);
    let _e300 = (u32(min(max(_e290, 0i), 31i)) & 31u);
    let _e324 = (_e290 < 32i);
    let _e327 = (_e232 <= 0i);
    stage_10 = select(select(u32(((_e220 | _e219) != 0u)), select(((_e220 >> _e272) | u32((((_e220 & ((1u << _e272) - 1u)) | _e219) != 0u))), (((_e219 >> _e244) | select(0u, (_e220 << (u32(min(max((32i - _e232), 0i), 31i)) & 31u)), (_e232 > 0i))) | u32(((_e219 & ((1u << _e244) - 1u)) != 0u))), _e281), _e287), select(0u, (_e219 << _e300), _e324), _e327);
    let _e331 = stage_10;
    stage_11 = select(select(0u, select(0u, (_e220 >> _e244), _e281), _e287), select((_e219 << (u32(min(max((_e290 - 32i), 0i), 31i)) & 31u)), ((_e220 << _e300) | select(0u, (_e219 >> (u32(min(max((32i - _e290), 0i), 31i)) & 31u)), (_e290 > 0i))), _e324), _e327);
    let _e333 = stage_11;
    let _e334 = (_e217 + _e331);
    stage_12 = select(_e334, (_e217 - _e331), _e32);
    let _e347 = stage_12;
    stage_13 = select(((_e218 + _e333) + u32((_e334 < _e217))), ((_e218 - _e333) - u32((_e217 < _e331))), _e32);
    let _e349 = stage_13;
    if ((_e347 | _e349) == 0u) {
        return 0u;
    }
    let _e365 = (_e225 - 50i);
    let _e370 = max(((i32(select((31u - countLeadingZeros((_e347 | 1u))), (63u - countLeadingZeros((_e349 | 1u))), (_e349 != 0u))) + _e365) - 23i), -149i);
    stage_14 = _e370;
    let _e375 = stage_14;
    stage_15 = ((_e370 - _e365) - 3i);
    let _e377 = stage_15;
    let _e389 = (u32(min(max(_e377, 0i), 31i)) & 31u);
    let _e417 = (u32(min(max((_e377 - 32i), 0i), 31i)) & 31u);
    let _e426 = (_e377 < 32i);
    let _e432 = (_e377 < 64i);
    let _e435 = (0i - _e377);
    let _e445 = (u32(min(max(_e435, 0i), 31i)) & 31u);
    let _e469 = (_e435 < 32i);
    let _e472 = (_e377 <= 0i);
    stage_16 = select(select(u32(((_e349 | _e347) != 0u)), select(((_e349 >> _e417) | u32((((_e349 & ((1u << _e417) - 1u)) | _e347) != 0u))), (((_e347 >> _e389) | select(0u, (_e349 << (u32(min(max((32i - _e377), 0i), 31i)) & 31u)), (_e377 > 0i))) | u32(((_e347 & ((1u << _e389) - 1u)) != 0u))), _e426), _e432), select(0u, (_e347 << _e445), _e469), _e472);
    let _e476 = stage_16;
    stage_17 = select(select(0u, select(0u, (_e349 >> _e389), _e426), _e432), select((_e347 << (u32(min(max((_e435 - 32i), 0i), 31i)) & 31u)), ((_e349 << _e445) | select(0u, (_e347 >> (u32(min(max((32i - _e435), 0i), 31i)) & 31u)), (_e435 > 0i))), _e469), _e472);
    let _e481 = (_e476 >> 3u);
    let _e482 = (_e476 & 7u);
    let _e490 = (_e481 + u32(((_e482 > 4u) || ((_e482 == 4u) && ((_e481 & 1u) != 0u)))));
    let _e492 = (_e490 >= 16777216u);
    let _e494 = select(_e490, (_e490 >> 1u), _e492);
    let _e498 = ((_e375 + i32(_e492)) + 150i);
    if (_e498 >= 255i) {
        return (_e229 | 2139095040u);
    }
    return (_e229 | ((select(0u, u32(max(_e498, 0i)), (_e494 >= 8388608u)) << 23u) | (_e494 & 8388607u)));
}

fn plain_fused_value(first: f32, second: f32, third: f32) -> f32 {
    let _e6 = gen__naga_fmaf_rn(bitcast<u32>(first), bitcast<u32>(second), bitcast<u32>(third));
    return bitcast<f32>(_e6);
}

fn fmaf(first_1: bool, second_1: bool, third_1: bool) -> i32 {
    var local_3: i32;

    if first_1 {
        local_3 = 7i;
    } else {
        local_3 = 9i;
    }
    let _e6 = local_3;
    return _e6;
}

fn gen__naga_fabsf(input_bits: u32) -> u32 {
    let _e2 = (input_bits & 2147483647u);
    return select(_e2, 2143289344u, (_e2 > 2139095040u));
}

@compute @workgroup_size(32, 1, 1)
fn plain_fused(@builtin(local_invocation_id) threadIdx: vec3<u32>, @builtin(workgroup_id) blockIdx: vec3<u32>) {
    var cursor: i32;
    var local: bool;
    var local_1: bool;
    var local_2: f32;

    let index = (threadIdx.x + (blockIdx.x * 32u));
    if (index >= 4096u) {
        return;
    }
    let base = (4u + (index * 11u));
    let _e18 = input[u32((index * 3u))];
    let first_2 = bitcast<f32>(_e18);
    let _e26 = input[u32(((index * 3u) + 1u))];
    let second_2 = bitcast<f32>(_e26);
    let _e34 = input[u32(((index * 3u) + 2u))];
    let third_2 = bitcast<f32>(_e34);
    let _e39 = gen__naga_fmaf_rn(bitcast<u32>(first_2), bitcast<u32>(second_2), bitcast<u32>(third_2));
    output[base] = bitcast<u32>(bitcast<f32>(_e39));
    let _e44 = plain_fused_value(first_2, second_2, third_2);
    output[u32((base + 1u))] = bitcast<u32>(_e44);
    cursor = 0i;
    let _e54 = cursor;
    cursor = (_e54 + 1i);
    let _e61 = input[u32(((index * 3u) + u32(_e54)))];
    let _e65 = cursor;
    cursor = (_e65 + 1i);
    let _e72 = input[u32(((index * 3u) + u32(_e65)))];
    let _e76 = cursor;
    cursor = (_e76 + 1i);
    let _e83 = input[u32(((index * 3u) + u32(_e76)))];
    let _e85 = plain_fused_value(bitcast<f32>(_e61), bitcast<f32>(_e72), bitcast<f32>(_e83));
    output[u32((base + 2u))] = bitcast<u32>(_e85);
    local = false;
    if false {
        let _e93 = cursor;
        cursor = (_e93 + 1i);
        let _e100 = gen__naga_fmaf_rn(bitcast<u32>(f32(_e93)), bitcast<u32>(first_2), bitcast<u32>(second_2));
        let _e103 = gen__naga_fabsf(bitcast<u32>(bitcast<f32>(_e100)));
        local = (_e103 != 0u);
    }
    local_1 = true;
    if true {
    } else {
        let _e108 = cursor;
        cursor = (_e108 + 1i);
        let _e115 = gen__naga_fmaf_rn(bitcast<u32>(first_2), bitcast<u32>(f32(_e108)), bitcast<u32>(second_2));
        let _e118 = gen__naga_fabsf(bitcast<u32>(bitcast<f32>(_e115)));
        local_1 = (_e118 != 0u);
    }
    let _e121 = cursor;
    output[u32((base + 3u))] = u32(_e121);
    let _e135 = gen__naga_fmaf_rn(bitcast<u32>(-(0f)), bitcast<u32>(1f), bitcast<u32>(-(0f)));
    output[u32((base + 4u))] = bitcast<u32>(bitcast<f32>(_e135));
    let _e149 = gen__naga_fmaf_rn(bitcast<u32>(-(0f)), bitcast<u32>(1f), bitcast<u32>(0f));
    output[u32((base + 5u))] = bitcast<u32>(bitcast<f32>(_e149));
    let _e162 = plain_fused_value(f32(2i), f32(3u), f32(4i));
    output[u32((base + 6u))] = bitcast<u32>(_e162);
    let _e171 = fmaf(true, false, true);
    output[u32((base + 7u))] = u32(_e171);
    if true {
        let _e181 = gen__naga_fmaf_rn(bitcast<u32>(first_2), bitcast<u32>(second_2), bitcast<u32>(third_2));
        local_2 = bitcast<f32>(_e181);
    } else {
        let _e184 = cursor;
        cursor = (_e184 + 1i);
        let _e191 = gen__naga_fmaf_rn(bitcast<u32>(f32(_e184)), bitcast<u32>(first_2), bitcast<u32>(second_2));
        local_2 = bitcast<f32>(_e191);
    }
    let _e195 = local_2;
    output[u32((base + 8u))] = bitcast<u32>(_e195);
    let _e201 = cursor;
    output[u32((base + 9u))] = u32(_e201);
    let _e210 = gen__naga_fmaf_rn(bitcast<u32>(first_2), bitcast<u32>(second_2), bitcast<u32>(third_2));
    output[u32((base + 10u))] = bitcast<u32>(bitcast<f32>(_e210));
}
