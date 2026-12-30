struct type_7 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input_1: array<vec2<u32>>;
@group(0) @binding(1)
var<storage, read_write> output_1: array<u32>;
@group(0) @binding(2)
var<storage, read_write> quotients_1: array<i32>;
@group(0) @binding(3)
var<uniform> count: type_7;

fn gen__naga_remquof(dividend_bits: u32, divisor_bits: u32) -> vec2<u32> {
    var dividend_significand: u32;
    var dividend_exponent: i32;
    var divisor_significand: u32;
    var divisor_exponent: i32;
    var remainder: u32;
    var remaining_bits: u32;
    var quotient_1: u32;

    let _e8 = (dividend_bits & 2147483647u);
    let _e9 = (divisor_bits & 2147483647u);
    let _e10 = (dividend_bits & 2147483648u);
    if ((_e8 >= 2139095040u) || ((_e9 > 2139095040u) || (_e9 == 0u))) {
        return vec2<u32>(2143289344u, 0u);
    }
    if ((_e8 == 0u) || (_e9 == 2139095040u)) {
        return vec2<u32>(dividend_bits, 0u);
    }
    let _e24 = (((dividend_bits ^ divisor_bits) & 2147483648u) != 0u);
    let _e25 = i32(1u);
    if (_e8 == _e9) {
        return vec2<u32>(_e10, bitcast<u32>(select(_e25, -(_e25), _e24)));
    }
    let _e34 = (_e8 & 8388607u);
    let _e35 = (_e8 >> 23u);
    dividend_significand = (_e34 | 8388608u);
    dividend_exponent = (i32(_e35) - 127i);
    if (_e35 == 0u) {
        let _e45 = (countLeadingZeros(_e34) - 8u);
        dividend_significand = (_e34 << _e45);
        dividend_exponent = (-126i - i32(_e45));
    }
    let _e50 = dividend_significand;
    let _e51 = dividend_exponent;
    let _e56 = (_e9 & 8388607u);
    let _e57 = (_e9 >> 23u);
    divisor_significand = (_e56 | 8388608u);
    divisor_exponent = (i32(_e57) - 127i);
    if (_e57 == 0u) {
        let _e67 = (countLeadingZeros(_e56) - 8u);
        divisor_significand = (_e56 << _e67);
        divisor_exponent = (-126i - i32(_e67));
    }
    let _e72 = divisor_significand;
    let _e73 = divisor_exponent;
    remainder = _e50;
    let _e76 = (_e51 - _e73);
    if (_e76 < -1i) {
        return vec2<u32>(dividend_bits, 0u);
    }
    let _e81 = (_e76 == -1i);
    let _e83 = select(_e72, (_e72 << 1u), _e81);
    remaining_bits = u32(select(_e76, 0i, _e81));
    quotient_1 = 0u;
    loop {
        let _e89 = remaining_bits;
        if (_e89 == 0u) {
            break;
        }
        let _e91 = remainder;
        let _e92 = (_e91 >= _e83);
        let _e95 = quotient_1;
        quotient_1 = (((_e95 << 1u) | select(0u, 1u, _e92)) & 7u);
        remainder = (select(_e91, (_e91 - _e83), _e92) << 1u);
        remaining_bits = (_e89 - 1u);
    }
    let _e102 = remainder;
    let _e103 = (_e102 >= _e83);
    let _e105 = select(_e102, (_e102 - _e83), _e103);
    let _e106 = (_e105 + _e105);
    let _e110 = ((_e106 > _e83) || ((_e106 == _e83) && _e103));
    let _e114 = select(_e105, (_e83 - _e105), _e110);
    let _e115 = select(_e10, (_e10 ^ 2147483648u), _e110);
    let _e116 = quotient_1;
    quotient_1 = (((_e116 << 1u) | select(0u, 1u, _e103)) & 7u);
    let _e121 = quotient_1;
    let _e125 = i32(((_e121 + select(0u, 1u, _e110)) & 7u));
    let _e128 = bitcast<u32>(select(_e125, -(_e125), _e24));
    if (_e114 == 0u) {
        return vec2<u32>(_e115, _e128);
    }
    let _e133 = (countLeadingZeros(_e114) - 8u);
    let _e134 = (_e114 << _e133);
    let _e136 = (select(_e73, _e51, _e81) - i32(_e133));
    return vec2<u32>((_e115 | select((_e134 >> (u32((-126i - _e136)) & 31u)), ((u32((_e136 + 127i)) << 23u) | (_e134 & 8388607u)), (_e136 >= -126i))), _e128);
}

fn gen__naga_remainderf(dividend_bits_1: u32, divisor_bits_1: u32) -> u32 {
    var dividend_significand_1: u32;
    var dividend_exponent_1: i32;
    var divisor_significand_1: u32;
    var divisor_exponent_1: i32;
    var remainder_1: u32;
    var remaining_bits_1: u32;

    let _e8 = (dividend_bits_1 & 2147483647u);
    let _e9 = (divisor_bits_1 & 2147483647u);
    let _e10 = (dividend_bits_1 & 2147483648u);
    if ((_e8 >= 2139095040u) || ((_e9 > 2139095040u) || (_e9 == 0u))) {
        return 2143289344u;
    }
    if ((_e8 == 0u) || (_e9 == 2139095040u)) {
        return dividend_bits_1;
    }
    if (_e8 == _e9) {
        return _e10;
    }
    let _e24 = (_e8 & 8388607u);
    let _e25 = (_e8 >> 23u);
    dividend_significand_1 = (_e24 | 8388608u);
    dividend_exponent_1 = (i32(_e25) - 127i);
    if (_e25 == 0u) {
        let _e35 = (countLeadingZeros(_e24) - 8u);
        dividend_significand_1 = (_e24 << _e35);
        dividend_exponent_1 = (-126i - i32(_e35));
    }
    let _e40 = dividend_significand_1;
    let _e41 = dividend_exponent_1;
    let _e46 = (_e9 & 8388607u);
    let _e47 = (_e9 >> 23u);
    divisor_significand_1 = (_e46 | 8388608u);
    divisor_exponent_1 = (i32(_e47) - 127i);
    if (_e47 == 0u) {
        let _e57 = (countLeadingZeros(_e46) - 8u);
        divisor_significand_1 = (_e46 << _e57);
        divisor_exponent_1 = (-126i - i32(_e57));
    }
    let _e62 = divisor_significand_1;
    let _e63 = divisor_exponent_1;
    remainder_1 = _e40;
    let _e66 = (_e41 - _e63);
    if (_e66 < -1i) {
        return dividend_bits_1;
    }
    let _e70 = (_e66 == -1i);
    let _e72 = select(_e62, (_e62 << 1u), _e70);
    remaining_bits_1 = u32(select(_e66, 0i, _e70));
    loop {
        let _e76 = remaining_bits_1;
        if (_e76 == 0u) {
            break;
        }
        let _e78 = remainder_1;
        remainder_1 = (select(_e78, (_e78 - _e72), (_e78 >= _e72)) << 1u);
        remaining_bits_1 = (_e76 - 1u);
    }
    let _e84 = remainder_1;
    let _e85 = (_e84 >= _e72);
    let _e87 = select(_e84, (_e84 - _e72), _e85);
    let _e88 = (_e87 + _e87);
    let _e92 = ((_e88 > _e72) || ((_e88 == _e72) && _e85));
    let _e96 = select(_e87, (_e72 - _e87), _e92);
    let _e97 = select(_e10, (_e10 ^ 2147483648u), _e92);
    if (_e96 == 0u) {
        return _e97;
    }
    let _e101 = (countLeadingZeros(_e96) - 8u);
    let _e102 = (_e96 << _e101);
    let _e104 = (select(_e63, _e41, _e70) - i32(_e101));
    return (_e97 | select((_e102 >> (u32((-126i - _e104)) & 31u)), ((u32((_e104 + 127i)) << 23u) | (_e102 & 8388607u)), (_e104 >= -126i)));
}

@compute @workgroup_size(4, 1, 1)
fn remainder_parts(@builtin(local_invocation_id) threadIdx: vec3<u32>, @builtin(workgroup_id) blockIdx: vec3<u32>) {
    var input: array<u32, 2>;
    var output: array<u32, 2>;
    var quotients: array<u32, 2>;
    var cursor: u32;
    var counter: u32;
    var x: f32;
    var y: f32;
    var quotient: array<u32, 2>;
    var value: f32;
    var value_1: f32;
    var local: array<u32, 2>;
    var local_1: u32;
    var local_2: array<u32, 2>;
    var local_3: u32;
    var local_4: array<u32, 2>;
    var local_5: u32;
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

    input = array<u32, 2>();
    input[0] = 2u;
    input[1] = 0u;
    output = array<u32, 2>();
    output[0] = 3u;
    output[1] = 0u;
    quotients = array<u32, 2>();
    quotients[0] = 4u;
    quotients[1] = 0u;
    let count_1 = count.value;
    let index = (threadIdx.x + (blockIdx.x * 4u));
    if (index >= count_1) {
        return;
    }
    let base = (4u + (index * 10u));
    let _e34 = input;
    local = _e34;
    let _e37 = local[1];
    local[1] = (_e37 + index);
    let _e41 = local[0];
    local_1 = u32(_e41);
    let _e45 = local[1];
    let _e50 = input_1[u32(_e45)].x;
    let x_1 = bitcast<f32>(_e50);
    let _e52 = input;
    local_2 = _e52;
    let _e55 = local_2[1];
    local_2[1] = (_e55 + index);
    let _e59 = local_2[0];
    local_3 = u32(_e59);
    let _e63 = local_2[1];
    let _e67 = input_1[u32(_e63)].y;
    let y_1 = bitcast<f32>(_e67);
    let _e71 = gen__naga_remquof(bitcast<u32>(x_1), bitcast<u32>(y_1));
    let quotient_2 = bitcast<i32>(_e71.y);
    let _e78 = output;
    local_4 = _e78;
    let _e81 = local_4[1];
    local_4[1] = (_e81 + base);
    let _e85 = local_4[0];
    local_5 = u32(_e85);
    let _e89 = local_4[1];
    output_1[u32(_e89)] = bitcast<u32>(bitcast<f32>(_e71.x));
    let _e94 = output;
    local_6 = _e94;
    let _e100 = local_6[1];
    local_6[1] = (_e100 + u32((base + 1u)));
    let _e104 = local_6[0];
    local_7 = u32(_e104);
    let _e108 = local_6[1];
    output_1[u32(_e108)] = u32(quotient_2);
    let _e112 = quotients;
    x = f32();
    y = f32();
    x = x_1;
    y = y_1;
    quotient = _e112;
    let _e121 = quotient[1];
    quotient[1] = (_e121 + index);
    let _e124 = x;
    let _e125 = y;
    let _e127 = quotient;
    let _e130 = gen__naga_remquof(bitcast<u32>(_e124), bitcast<u32>(_e125));
    local_8 = _e127;
    let _e137 = local_8[0];
    local_9 = u32(_e137);
    let _e141 = local_8[1];
    quotients_1[u32(_e141)] = bitcast<i32>(_e130.y);
    let _e146 = output;
    local_10 = _e146;
    let _e152 = local_10[1];
    local_10[1] = (_e152 + u32((base + 2u)));
    let _e156 = local_10[0];
    local_11 = u32(_e156);
    let _e160 = local_10[1];
    output_1[u32(_e160)] = bitcast<u32>(bitcast<f32>(_e130.x));
    let _e163 = quotients;
    local_12 = _e163;
    let _e166 = local_12[1];
    local_12[1] = (_e166 + index);
    let _e170 = local_12[0];
    local_13 = u32(_e170);
    let _e174 = local_12[1];
    let _e177 = quotients_1[u32(_e174)];
    let _e179 = output;
    local_14 = _e179;
    let _e185 = local_14[1];
    local_14[1] = (_e185 + u32((base + 3u)));
    let _e189 = local_14[0];
    local_15 = u32(_e189);
    let _e193 = local_14[1];
    output_1[u32(_e193)] = u32(_e177);
    cursor = index;
    counter = 0u;
    value = f32();
    value = x_1;
    let _e202 = counter;
    counter = (_e202 + u32(1i));
    let _e206 = value;
    value_1 = f32();
    value_1 = y_1;
    let _e210 = counter;
    counter = (_e210 + u32(1i));
    let _e214 = value_1;
    let _e215 = quotients;
    let _e216 = cursor;
    cursor = (_e216 + u32(1i));
    let _e222 = gen__naga_remquof(bitcast<u32>(_e206), bitcast<u32>(_e214));
    local_16 = _e215;
    let _e229 = local_16[1];
    local_16[1] = (_e229 + _e216);
    let _e233 = local_16[0];
    local_17 = u32(_e233);
    let _e237 = local_16[1];
    quotients_1[u32(_e237)] = bitcast<i32>(_e222.y);
    let _e241 = output;
    local_18 = _e241;
    let _e247 = local_18[1];
    local_18[1] = (_e247 + u32((base + 4u)));
    let _e251 = local_18[0];
    local_19 = u32(_e251);
    let _e255 = local_18[1];
    output_1[u32(_e255)] = bitcast<u32>(bitcast<f32>(_e222.x));
    let _e258 = quotients;
    local_20 = _e258;
    let _e261 = local_20[1];
    local_20[1] = (_e261 + index);
    let _e265 = local_20[0];
    local_21 = u32(_e265);
    let _e269 = local_20[1];
    let _e272 = quotients_1[u32(_e269)];
    let _e274 = output;
    local_22 = _e274;
    let _e280 = local_22[1];
    local_22[1] = (_e280 + u32((base + 5u)));
    let _e284 = local_22[0];
    local_23 = u32(_e284);
    let _e288 = local_22[1];
    output_1[u32(_e288)] = u32(_e272);
    let _e291 = counter;
    let _e292 = output;
    local_24 = _e292;
    let _e298 = local_24[1];
    local_24[1] = (_e298 + u32((base + 6u)));
    let _e302 = local_24[0];
    local_25 = u32(_e302);
    let _e306 = local_24[1];
    output_1[u32(_e306)] = _e291;
    let _e309 = cursor;
    let _e310 = output;
    local_26 = _e310;
    let _e316 = local_26[1];
    local_26[1] = (_e316 + u32((base + 7u)));
    let _e320 = local_26[0];
    local_27 = u32(_e320);
    let _e324 = local_26[1];
    output_1[u32(_e324)] = _e309;
    let _e329 = gen__naga_remainderf(bitcast<u32>(x_1), bitcast<u32>(y_1));
    let _e332 = output;
    local_28 = _e332;
    let _e338 = local_28[1];
    local_28[1] = (_e338 + u32((base + 8u)));
    let _e342 = local_28[0];
    local_29 = u32(_e342);
    let _e346 = local_28[1];
    output_1[u32(_e346)] = bitcast<u32>(bitcast<f32>(_e329));
    let _e352 = output;
    local_30 = _e352;
    let _e358 = local_30[1];
    local_30[1] = (_e358 + u32((base + 9u)));
    let _e362 = local_30[0];
    local_31 = u32(_e362);
    let _e366 = local_30[1];
    output_1[u32(_e366)] = u32((quotient_2 < 0i));
}
