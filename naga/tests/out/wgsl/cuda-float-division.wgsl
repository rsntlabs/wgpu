struct Ratio_cuda_record_0_ {
    value: f32,
}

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
    var iteration_1: u32;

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
    iteration_1 = 0u;
    loop {
        let _e83 = iteration_1;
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
            let _e94 = iteration_1;
            iteration_1 = (_e94 + 1u);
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

fn quotient_1(numerator: f32, denominator: f32) -> f32 {
    let _e4 = gen__naga_divide_f32_(bitcast<u32>(numerator), bitcast<u32>(denominator));
    return bitcast<f32>(_e4);
}

fn operator_u002f(left_1: vec4<f32>, right_4: vec4<f32>) -> vec4<f32> {
    var left_2: vec4<f32>;
    var right_5: vec4<f32>;

    left_2 = left_1;
    right_5 = right_4;
    let _e6 = left_2.x;
    let _e7 = right_5.x;
    let _e10 = gen__naga_divide_f32_(bitcast<u32>(_e6), bitcast<u32>(_e7));
    let _e14 = left_2.y;
    let _e15 = right_5.y;
    let _e18 = gen__naga_divide_f32_(bitcast<u32>(_e14), bitcast<u32>(_e15));
    let _e22 = left_2.z;
    let _e23 = right_5.z;
    let _e26 = gen__naga_divide_f32_(bitcast<u32>(_e22), bitcast<u32>(_e23));
    let _e30 = left_2.w;
    let _e31 = right_5.w;
    let _e34 = gen__naga_divide_f32_(bitcast<u32>(_e30), bitcast<u32>(_e31));
    return vec4<f32>(bitcast<f32>(_e10), bitcast<f32>(_e18), bitcast<f32>(_e26), bitcast<f32>(_e34));
}

fn operator_u002f_1(left_3: vec4<f32>, right_6: f32) -> vec4<f32> {
    var left_4: vec4<f32>;

    left_4 = left_3;
    let _e4 = left_4.x;
    let _e7 = gen__naga_divide_f32_(bitcast<u32>(_e4), bitcast<u32>(right_6));
    let _e10 = left_4.y;
    let _e13 = gen__naga_divide_f32_(bitcast<u32>(_e10), bitcast<u32>(right_6));
    let _e16 = left_4.z;
    let _e19 = gen__naga_divide_f32_(bitcast<u32>(_e16), bitcast<u32>(right_6));
    let _e22 = left_4.w;
    let _e25 = gen__naga_divide_f32_(bitcast<u32>(_e22), bitcast<u32>(right_6));
    return vec4<f32>(bitcast<f32>(_e7), bitcast<f32>(_e13), bitcast<f32>(_e19), bitcast<f32>(_e25));
}

fn operator_u002f_2(left_5: f32, right_7: vec4<f32>) -> vec4<f32> {
    var right_8: vec4<f32>;

    right_8 = right_7;
    let _e4 = right_8.x;
    let _e7 = gen__naga_divide_f32_(bitcast<u32>(left_5), bitcast<u32>(_e4));
    let _e10 = right_8.y;
    let _e13 = gen__naga_divide_f32_(bitcast<u32>(left_5), bitcast<u32>(_e10));
    let _e16 = right_8.z;
    let _e19 = gen__naga_divide_f32_(bitcast<u32>(left_5), bitcast<u32>(_e16));
    let _e22 = right_8.w;
    let _e25 = gen__naga_divide_f32_(bitcast<u32>(left_5), bitcast<u32>(_e22));
    return vec4<f32>(bitcast<f32>(_e7), bitcast<f32>(_e13), bitcast<f32>(_e19), bitcast<f32>(_e25));
}

fn operator_u002f_3(left_6: Ratio_cuda_record_0_, right_9: Ratio_cuda_record_0_) -> f32 {
    var left_7: Ratio_cuda_record_0_;
    var right_10: Ratio_cuda_record_0_;

    left_7 = left_6;
    right_10 = right_9;
    let _e6 = left_7.value;
    let _e7 = right_10.value;
    return (_e6 + _e7);
}

fn gen__naga_fabsf(input_bits: u32) -> u32 {
    let _e2 = (input_bits & 2147483647u);
    return select(_e2, 2143289344u, (_e2 > 2139095040u));
}

@compute @workgroup_size(1, 1, 1)
fn divisions() {
    var values: vec4<f32>;
    var divisors: vec4<f32>;
    var divided: vec4<f32>;
    var scalar: f32;
    var bank: array<f32, 2>;
    var index: u32;
    var divisor: f32;
    var first: Ratio_cuda_record_0_;
    var second: Ratio_cuda_record_0_;
    var updated: Ratio_cuda_record_0_;
    var third: f32;
    var left: f32;
    var right: f32;
    var selected_numerator: f32;
    var selected_denominator: f32;
    var choose: bool;
    var local: f32;
    var local_1: bool;
    var local_2: bool;
    var scale: f32;
    var iteration: i32;
    var right_1: vec4<f32>;
    var right_2: f32;
    var right_3: f32;

    let _e4 = input[u32(0i)];
    let numerator_1 = bitcast<f32>(_e4);
    let _e9 = input[u32(1i)];
    let denominator_1 = bitcast<f32>(_e9);
    let _e13 = gen__naga_divide_f32_(bitcast<u32>(numerator_1), bitcast<u32>(denominator_1));
    output[u32(0i)] = bitcast<u32>(bitcast<f32>(_e13));
    let _e20 = quotient_1(numerator_1, denominator_1);
    output[u32(1i)] = bitcast<u32>(_e20);
    let _e29 = gen__naga_divide_f32_(bitcast<u32>(numerator_1), bitcast<u32>(f32(3i)));
    output[u32(2i)] = bitcast<u32>(bitcast<f32>(_e29));
    let _e39 = gen__naga_divide_f32_(bitcast<u32>(f32(3i)), bitcast<u32>(numerator_1));
    output[u32(3i)] = bitcast<u32>(bitcast<f32>(_e39));
    let _e50 = input[u32(3i)];
    values = vec4<f32>(numerator_1, 1f, -(0f), bitcast<f32>(_e50));
    divisors = vec4<f32>(denominator_1, 3f, 3f, 2f);
    let _e60 = values;
    let _e61 = divisors;
    let _e62 = operator_u002f(_e60, _e61);
    divided = _e62;
    let _e65 = divided.x;
    output[u32(4i)] = bitcast<u32>(_e65);
    let _e71 = divided.y;
    output[u32(5i)] = bitcast<u32>(_e71);
    let _e77 = divided.z;
    output[u32(6i)] = bitcast<u32>(_e77);
    let _e83 = divided.w;
    output[u32(7i)] = bitcast<u32>(_e83);
    let _e88 = values;
    let _e90 = operator_u002f_1(_e88, 3f);
    divided = _e90;
    let _e92 = divided.x;
    output[u32(8i)] = bitcast<u32>(_e92);
    let _e98 = divided.y;
    output[u32(9i)] = bitcast<u32>(_e98);
    let _e104 = divided.z;
    output[u32(10i)] = bitcast<u32>(_e104);
    let _e110 = divided.w;
    output[u32(11i)] = bitcast<u32>(_e110);
    let _e115 = divisors;
    let _e117 = operator_u002f_2(3f, _e115);
    divided = _e117;
    let _e119 = divided.x;
    output[u32(12i)] = bitcast<u32>(_e119);
    let _e125 = divided.y;
    output[u32(13i)] = bitcast<u32>(_e125);
    let _e131 = divided.z;
    output[u32(14i)] = bitcast<u32>(_e131);
    let _e137 = divided.w;
    output[u32(15i)] = bitcast<u32>(_e137);
    let _e142 = values;
    divided = _e142;
    let _e143 = divisors;
    right_1 = vec4<f32>();
    right_1 = _e143;
    let _e147 = divided;
    let _e148 = right_1;
    let _e149 = operator_u002f(_e147, _e148);
    divided = _e149;
    let _e151 = divided.x;
    output[u32(16i)] = bitcast<u32>(_e151);
    let _e157 = divided.y;
    output[u32(17i)] = bitcast<u32>(_e157);
    let _e163 = divided.z;
    output[u32(18i)] = bitcast<u32>(_e163);
    let _e169 = divided.w;
    output[u32(19i)] = bitcast<u32>(_e169);
    let _e174 = values;
    divided = _e174;
    right_2 = f32();
    right_2 = 3f;
    let _e179 = divided;
    let _e180 = right_2;
    let _e181 = operator_u002f_1(_e179, _e180);
    divided = _e181;
    let _e183 = divided.x;
    output[u32(20i)] = bitcast<u32>(_e183);
    let _e189 = divided.y;
    output[u32(21i)] = bitcast<u32>(_e189);
    let _e195 = divided.z;
    output[u32(22i)] = bitcast<u32>(_e195);
    let _e201 = divided.w;
    output[u32(23i)] = bitcast<u32>(_e201);
    scalar = numerator_1;
    let _e207 = scalar;
    let _e210 = gen__naga_divide_f32_(bitcast<u32>(_e207), bitcast<u32>(denominator_1));
    scalar = bitcast<f32>(_e210);
    let _e212 = scalar;
    output[u32(24i)] = bitcast<u32>(_e212);
    let _e217 = scalar;
    output[u32(25i)] = bitcast<u32>(_e217);
    bank[0] = numerator_1;
    bank[1] = 7f;
    index = 0u;
    divisor = denominator_1;
    let _e229 = divisor;
    divisor = (_e229 + f32(1i));
    let _e233 = index;
    index = (_e233 + u32(1i));
    let _e238 = bank[_e233];
    let _e241 = gen__naga_divide_f32_(bitcast<u32>(_e238), bitcast<u32>(_e229));
    bank[_e233] = bitcast<f32>(_e241);
    let _e243 = bank[_e233];
    output[u32(26i)] = bitcast<u32>(_e243);
    let _e250 = bank[0i];
    output[u32(27i)] = bitcast<u32>(_e250);
    let _e255 = index;
    output[u32(28i)] = _e255;
    let _e259 = divisor;
    output[u32(29i)] = bitcast<u32>(_e259);
    let _e266 = bank[1i];
    output[u32(30i)] = bitcast<u32>(_e266);
    output[u32(31i)] = u32((-(7i) / 3i));
    output[u32(32i)] = (4294967295u / 3u);
    first.value = 2f;
    second.value = 3f;
    let _e291 = first;
    let _e292 = second;
    let _e293 = operator_u002f_3(_e291, _e292);
    output[u32(33i)] = bitcast<u32>(_e293);
    right_3 = f32();
    right_3 = 3f;
    let _e302 = right_3;
    let _e304 = first.value;
    first.value = (_e304 + _e302);
    let _e307 = first;
    updated = _e307;
    let _e310 = updated.value;
    output[u32(34i)] = bitcast<u32>(_e310);
    let _e316 = first.value;
    output[u32(35i)] = bitcast<u32>(_e316);
    third = 0.33333334f;
    let _e323 = third;
    output[u32(36i)] = bitcast<u32>(_e323);
    left = 2f;
    right = 3f;
    let _e332 = left;
    left = (_e332 + f32(1i));
    let _e336 = right;
    right = (_e336 + f32(1i));
    let _e342 = gen__naga_divide_f32_(bitcast<u32>(_e332), bitcast<u32>(_e336));
    output[u32(37i)] = bitcast<u32>(bitcast<f32>(_e342));
    let _e348 = left;
    output[u32(38i)] = bitcast<u32>(_e348);
    let _e353 = right;
    output[u32(39i)] = bitcast<u32>(_e353);
    selected_numerator = numerator_1;
    selected_denominator = denominator_1;
    choose = false;
    let _e362 = choose;
    if _e362 {
        let _e363 = selected_numerator;
        selected_numerator = (_e363 + f32(1i));
        let _e367 = selected_denominator;
        selected_denominator = (_e367 + f32(1i));
        let _e371 = quotient_1(_e363, _e367);
        local = _e371;
    } else {
        let _e373 = selected_numerator;
        selected_numerator = (_e373 + f32(1i));
        let _e377 = selected_denominator;
        selected_denominator = (_e377 + f32(1i));
        let _e383 = gen__naga_divide_f32_(bitcast<u32>(_e373), bitcast<u32>(_e377));
        local = bitcast<f32>(_e383);
    }
    let _e387 = local;
    output[u32(40i)] = bitcast<u32>(_e387);
    let _e392 = selected_numerator;
    output[u32(41i)] = bitcast<u32>(_e392);
    let _e397 = selected_denominator;
    output[u32(42i)] = bitcast<u32>(_e397);
    local_1 = false;
    if false {
        let _e404 = selected_numerator;
        selected_numerator = (_e404 + f32(1i));
        let _e408 = selected_denominator;
        selected_denominator = (_e408 + f32(1i));
        let _e412 = quotient_1(_e404, _e408);
        let _e414 = gen__naga_fabsf(bitcast<u32>(_e412));
        local_1 = (_e414 != 0u);
    }
    let _e417 = local_1;
    output[u32(43i)] = u32(_e417);
    let _e422 = selected_numerator;
    output[u32(44i)] = bitcast<u32>(_e422);
    local_2 = true;
    if true {
    } else {
        let _e429 = selected_numerator;
        selected_numerator = (_e429 + f32(1i));
        let _e433 = selected_denominator;
        selected_denominator = (_e433 + f32(1i));
        let _e437 = quotient_1(_e429, _e433);
        let _e439 = gen__naga_fabsf(bitcast<u32>(_e437));
        local_2 = (_e439 != 0u);
    }
    let _e442 = local_2;
    output[u32(45i)] = u32(_e442);
    let _e447 = selected_denominator;
    output[u32(46i)] = bitcast<u32>(_e447);
    scale = 6f;
    let _e454 = scale;
    let _e458 = gen__naga_divide_f32_(bitcast<u32>(_e454), bitcast<u32>(2f));
    scale = bitcast<f32>(_e458);
    let _e460 = scale;
    let _e464 = gen__naga_divide_f32_(bitcast<u32>(_e460), bitcast<u32>(3f));
    scale = bitcast<f32>(_e464);
    let _e466 = scale;
    output[u32(47i)] = bitcast<u32>(_e466);
    let _e471 = scale;
    output[u32(48i)] = bitcast<u32>(_e471);
    scale = 8f;
    {
        iteration = 0i;
        loop {
            let _e479 = iteration;
            if (_e479 < 2i) {
            } else {
                break;
            }
            let _e482 = iteration;
            if (_e482 == 0i) {
                continue;
            }
            let _e485 = scale;
            let _e489 = gen__naga_divide_f32_(bitcast<u32>(_e485), bitcast<u32>(2f));
            scale = bitcast<f32>(_e489);
            continuing {
                let _e491 = iteration;
                iteration = (_e491 + 1i);
            }
        }
    }
    let _e494 = scale;
    output[u32(49i)] = bitcast<u32>(_e494);
    left = 2f;
    right = 3f;
    let _e501 = left;
    left = (_e501 + f32(1i));
    let _e505 = right;
    right = (_e505 + f32(1i));
    let _e511 = gen__naga_divide_f32_(bitcast<u32>(_e501), bitcast<u32>(_e505));
    output[u32(50i)] = bitcast<u32>(bitcast<f32>(_e511));
    let _e517 = left;
    output[u32(51i)] = bitcast<u32>(_e517);
    let _e522 = right;
    output[u32(52i)] = bitcast<u32>(_e522);
    let _e529 = gen__naga_divide_f32_(bitcast<u32>(numerator_1), bitcast<u32>(denominator_1));
    let _e534 = gen__naga_divide_f32_(bitcast<u32>(bitcast<f32>(_e529)), bitcast<u32>(3f));
    output[u32(53i)] = bitcast<u32>(bitcast<f32>(_e534));
    let _e543 = gen__naga_divide_f32_(bitcast<u32>(24f), bitcast<u32>(denominator_1));
    let _e548 = gen__naga_divide_f32_(bitcast<u32>(bitcast<f32>(_e543)), bitcast<u32>(2f));
    output[u32(54i)] = bitcast<u32>(bitcast<f32>(_e548));
    let _e557 = gen__naga_divide_f32_(bitcast<u32>(denominator_1), bitcast<u32>(2f));
    let _e562 = gen__naga_divide_f32_(bitcast<u32>(24f), bitcast<u32>(bitcast<f32>(_e557)));
    output[u32(55i)] = bitcast<u32>(bitcast<f32>(_e562));
    let _e572 = gen__naga_divide_f32_(bitcast<u32>(numerator_1), bitcast<u32>(f32(true)));
    output[u32(56i)] = bitcast<u32>(bitcast<f32>(_e572));
    let _e582 = gen__naga_divide_f32_(bitcast<u32>(f32(4294967295u)), bitcast<u32>(denominator_1));
    output[u32(57i)] = bitcast<u32>(bitcast<f32>(_e582));
    let _e591 = input[u32(2i)];
    let _e595 = gen__naga_divide_f32_(bitcast<u32>(numerator_1), bitcast<u32>(bitcast<f32>(_e591)));
    output[u32(58i)] = bitcast<u32>(bitcast<f32>(_e595));
    let _e604 = input[u32(2i)];
    let _e609 = input[u32(2i)];
    let _e613 = gen__naga_divide_f32_(bitcast<u32>(bitcast<f32>(_e604)), bitcast<u32>(bitcast<f32>(_e609)));
    output[u32(59i)] = bitcast<u32>(bitcast<f32>(_e613));
    let _e622 = input[u32(3i)];
    let _e627 = input[u32(3i)];
    let _e631 = gen__naga_divide_f32_(bitcast<u32>(bitcast<f32>(_e622)), bitcast<u32>(bitcast<f32>(_e627)));
    output[u32(60i)] = bitcast<u32>(bitcast<f32>(_e631));
}
