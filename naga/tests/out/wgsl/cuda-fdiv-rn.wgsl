@group(0) @binding(0)
var<storage> input: array<u32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u32>;

fn gen__naga_divide_f32_(numerator_bits: u32, denominator_bits: u32) -> u32 {
    var numerator_significand: u32;
    var numerator_exponent: i32;
    var denominator_significand: u32;
    var denominator_exponent: i32;
    var quotient: u32;
    var remainder: u32;
    var iteration: u32;

    let _e8 = (numerator_bits & 2147483647u);
    let _e9 = (denominator_bits & 2147483647u);
    let _e11 = ((numerator_bits ^ denominator_bits) & 2147483648u);
    let _e12 = (_e11 | 2139095040u);
    let _e16 = (_e8 == 0u);
    let _e17 = (_e9 == 0u);
    let _e19 = (_e8 == 2139095040u);
    let _e20 = (_e9 == 2139095040u);
    if ((((_e8 > 2139095040u) || (_e9 > 2139095040u)) || (_e16 && _e17)) || (_e19 && _e20)) {
        return 2143289344u;
    }
    if (_e19 || _e17) {
        return _e12;
    }
    if (_e16 || _e20) {
        return _e11;
    }
    let _e30 = (_e8 & 8388607u);
    let _e31 = (_e8 >> 23u);
    numerator_significand = (_e30 | 8388608u);
    numerator_exponent = (i32(_e31) - 127i);
    if (_e31 == 0u) {
        let _e41 = (countLeadingZeros(_e30) - 8u);
        numerator_significand = (_e30 << _e41);
        numerator_exponent = (-126i - i32(_e41));
    }
    let _e46 = numerator_significand;
    let _e47 = numerator_exponent;
    let _e52 = (_e9 & 8388607u);
    let _e53 = (_e9 >> 23u);
    denominator_significand = (_e52 | 8388608u);
    denominator_exponent = (i32(_e53) - 127i);
    if (_e53 == 0u) {
        let _e63 = (countLeadingZeros(_e52) - 8u);
        denominator_significand = (_e52 << _e63);
        denominator_exponent = (-126i - i32(_e63));
    }
    let _e68 = denominator_significand;
    let _e69 = denominator_exponent;
    let _e70 = (_e46 < _e68);
    let _e75 = ((_e47 - _e69) - i32(_e70));
    if (_e75 < -150i) {
        return _e11;
    }
    quotient = 1u;
    remainder = (select(_e46, (_e46 << 1u), _e70) - _e68);
    iteration = 0u;
    loop {
        let _e83 = iteration;
        if (_e83 >= 23u) {
            break;
        }
        let _e85 = remainder;
        let _e86 = quotient;
        let _e87 = (_e85 << 1u);
        let _e88 = (_e87 >= _e68);
        remainder = select(_e87, (_e87 - _e68), _e88);
        quotient = ((_e86 << 1u) | select(0u, 1u, _e88));
        continuing {
            let _e94 = iteration;
            iteration = (_e94 + 1u);
        }
    }
    let _e96 = quotient;
    let _e97 = remainder;
    if (_e75 < -126i) {
        let _e103 = (u32((-126i - _e75)) & 31u);
        let _e104 = (1u << _e103);
        let _e106 = (_e96 & (_e104 - 1u));
        let _e107 = (_e104 >> 1u);
        let _e108 = (_e96 >> _e103);
        return (_e11 | (_e108 + select(0u, 1u, ((_e106 > _e107) || ((_e106 == _e107) && ((_e97 != 0u) || ((_e108 & 1u) != 0u)))))));
    }
    let _e120 = (_e97 << 1u);
    let _e128 = (_e96 + select(0u, 1u, ((_e120 > _e68) || ((_e120 == _e68) && ((_e96 & 1u) != 0u)))));
    let _e130 = (_e128 >> 24u);
    let _e133 = (_e75 + i32(_e130));
    if (_e133 > 127i) {
        return _e12;
    }
    return (_e11 | ((u32((_e133 + 127i)) << 23u) | ((_e128 >> _e130) & 8388607u)));
}

fn quotient_value(first: f32, second: f32) -> f32 {
    let _e4 = gen__naga_divide_f32_(bitcast<u32>(first), bitcast<u32>(second));
    return bitcast<f32>(_e4);
}

fn _fdiv_rn(first_1: bool, second_1: bool) -> i32 {
    var local_8: i32;

    if first_1 {
        local_8 = 7i;
    } else {
        local_8 = 9i;
    }
    let _e6 = local_8;
    return _e6;
}

fn gen__naga_fabsf(input_bits: u32) -> u32 {
    let _e2 = (input_bits & 2147483647u);
    return select(_e2, 2143289344u, (_e2 > 2139095040u));
}

@compute @workgroup_size(32, 1, 1)
fn divide_round_nearest(@builtin(local_invocation_id) threadIdx: vec3<u32>, @builtin(workgroup_id) blockIdx: vec3<u32>) {
    var cursor: i32;
    var local: bool;
    var local_1: bool;
    var fast_cursor: i32;
    var local_2: u32;
    var local_3: u32;
    var local_4: u32;
    var local_5: u32;
    var local_6: u32;
    var local_7: u32;

    let index = (threadIdx.x + (blockIdx.x * 32u));
    if (index >= 4096u) {
        return;
    }
    let base = (4u + (index * 16u));
    let _e18 = input[u32((index * 2u))];
    let first_2 = bitcast<f32>(_e18);
    let _e26 = input[u32(((index * 2u) + 1u))];
    let second_2 = bitcast<f32>(_e26);
    let _e30 = gen__naga_divide_f32_(bitcast<u32>(first_2), bitcast<u32>(second_2));
    output[base] = bitcast<u32>(bitcast<f32>(_e30));
    let _e35 = quotient_value(first_2, second_2);
    output[u32((base + 1u))] = bitcast<u32>(_e35);
    cursor = 0i;
    let _e45 = cursor;
    cursor = (_e45 + 1i);
    let _e52 = input[u32(((index * 2u) + u32(_e45)))];
    let _e56 = cursor;
    cursor = (_e56 + 1i);
    let _e63 = input[u32(((index * 2u) + u32(_e56)))];
    let _e65 = quotient_value(bitcast<f32>(_e52), bitcast<f32>(_e63));
    output[u32((base + 2u))] = bitcast<u32>(_e65);
    local = false;
    if false {
        let _e73 = cursor;
        cursor = (_e73 + 1i);
        let _e79 = gen__naga_divide_f32_(bitcast<u32>(f32(_e73)), bitcast<u32>(first_2));
        let _e82 = gen__naga_fabsf(bitcast<u32>(bitcast<f32>(_e79)));
        local = (_e82 != 0u);
    }
    local_1 = true;
    if true {
    } else {
        let _e87 = cursor;
        cursor = (_e87 + 1i);
        let _e93 = gen__naga_divide_f32_(bitcast<u32>(first_2), bitcast<u32>(f32(_e87)));
        let _e96 = gen__naga_fabsf(bitcast<u32>(bitcast<f32>(_e93)));
        local_1 = (_e96 != 0u);
    }
    let _e99 = cursor;
    output[u32((base + 3u))] = u32(_e99);
    let _e111 = gen__naga_divide_f32_(bitcast<u32>(-(0f)), bitcast<u32>(-(0f)));
    output[u32((base + 4u))] = bitcast<u32>(bitcast<f32>(_e111));
    let _e123 = gen__naga_divide_f32_(bitcast<u32>(-(0f)), bitcast<u32>(0f));
    output[u32((base + 5u))] = bitcast<u32>(bitcast<f32>(_e123));
    let _e134 = quotient_value(f32(2i), f32(3u));
    output[u32((base + 6u))] = bitcast<u32>(_e134);
    let _e142 = _fdiv_rn(true, false);
    output[u32((base + 7u))] = u32(_e142);
    let _e150 = gen__naga_divide_f32_(bitcast<u32>(second_2), bitcast<u32>(first_2));
    output[u32((base + 8u))] = bitcast<u32>(bitcast<f32>(_e150));
    let _e159 = quotient_value(1f, 3f);
    output[u32((base + 9u))] = bitcast<u32>(_e159);
    let _e166 = bitcast<u32>(second_2);
    let _e168 = (_e166 & 2147483647u);
    let _e178 = gen__naga_divide_f32_(bitcast<u32>(first_2), select(_e166, ((_e166 & 2147483648u) | 2139095040u), ((_e168 > 2122317824u) && (_e168 < 2139095040u))));
    output[u32((base + 10u))] = bitcast<u32>(bitcast<f32>(_e178));
    fast_cursor = 0i;
    let _e189 = fast_cursor;
    fast_cursor = (_e189 + 1i);
    let _e196 = input[u32(((index * 2u) + u32(_e189)))];
    let _e200 = fast_cursor;
    fast_cursor = (_e200 + 1i);
    let _e207 = input[u32(((index * 2u) + u32(_e200)))];
    let _e210 = bitcast<u32>(bitcast<f32>(_e207));
    let _e212 = (_e210 & 2147483647u);
    let _e222 = gen__naga_divide_f32_(bitcast<u32>(bitcast<f32>(_e196)), select(_e210, ((_e210 & 2147483648u) | 2139095040u), ((_e212 > 2122317824u) && (_e212 < 2139095040u))));
    output[u32((base + 11u))] = bitcast<u32>(bitcast<f32>(_e222));
    let _e229 = fast_cursor;
    output[u32((base + 12u))] = u32(_e229);
    local_2 = 2122317824u;
    let _e237 = local_2;
    local_3 = 2122317823u;
    let _e241 = local_3;
    let _e244 = bitcast<u32>(bitcast<f32>(_e241));
    let _e246 = (_e244 & 2147483647u);
    let _e256 = gen__naga_divide_f32_(bitcast<u32>(bitcast<f32>(_e237)), select(_e244, ((_e244 & 2147483648u) | 2139095040u), ((_e246 > 2122317824u) && (_e246 < 2139095040u))));
    output[u32((base + 13u))] = bitcast<u32>(bitcast<f32>(_e256));
    local_4 = 2122317824u;
    let _e265 = local_4;
    local_5 = 2122317824u;
    let _e269 = local_5;
    let _e272 = bitcast<u32>(bitcast<f32>(_e269));
    let _e274 = (_e272 & 2147483647u);
    let _e284 = gen__naga_divide_f32_(bitcast<u32>(bitcast<f32>(_e265)), select(_e272, ((_e272 & 2147483648u) | 2139095040u), ((_e274 > 2122317824u) && (_e274 < 2139095040u))));
    output[u32((base + 14u))] = bitcast<u32>(bitcast<f32>(_e284));
    local_6 = 2122317824u;
    let _e293 = local_6;
    local_7 = 2122317825u;
    let _e297 = local_7;
    let _e300 = bitcast<u32>(bitcast<f32>(_e297));
    let _e302 = (_e300 & 2147483647u);
    let _e312 = gen__naga_divide_f32_(bitcast<u32>(bitcast<f32>(_e293)), select(_e300, ((_e300 & 2147483648u) | 2139095040u), ((_e302 > 2122317824u) && (_e302 < 2139095040u))));
    output[u32((base + 15u))] = bitcast<u32>(bitcast<f32>(_e312));
}
