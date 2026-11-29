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
    var local: array<u32, 2>;
    var local_1: array<u32, 2>;
    var local_2: array<u32, 2>;
    var local_3: array<u32, 2>;
    var local_4: u32;
    var local_5: array<u32, 2>;
    var local_6: u32;
    var local_7: array<u32, 2>;
    var local_8: f32;
    var local_9: array<u32, 2>;
    var local_10: u32;
    var local_11: array<u32, 2>;
    var cursor: u32;
    var counter: u32;
    var local_12: array<u32, 2>;
    var local_13: u32;
    var local_14: array<u32, 2>;
    var local_15: array<u32, 2>;
    var local_16: u32;
    var local_17: array<u32, 2>;
    var local_18: array<u32, 2>;
    var local_19: u32;
    var local_20: array<u32, 2>;
    var local_21: u32;
    var local_22: array<u32, 2>;
    var local_23: u32;
    var local_24: array<u32, 2>;
    var local_25: u32;
    var x: f32;
    var y: f32;
    var quotient: array<u32, 2>;
    var local_26: array<u32, 2>;
    var value: f32;
    var value_1: f32;
    var local_27: array<u32, 2>;
    var local_28: u32;
    var local_29: u32;
    var local_30: array<u32, 2>;
    var local_31: u32;
    var local_32: u32;
    var local_33: array<u32, 2>;
    var local_34: u32;
    var local_35: u32;
    var local_36: array<u32, 2>;
    var local_37: u32;
    var local_38: u32;
    var local_39: array<u32, 2>;
    var local_40: u32;
    var local_41: u32;
    var local_42: array<u32, 2>;
    var local_43: u32;
    var local_44: u32;
    var local_45: array<u32, 2>;
    var local_46: u32;
    var local_47: u32;
    var local_48: array<u32, 2>;
    var local_49: u32;
    var local_50: u32;
    var local_51: array<u32, 2>;
    var local_52: u32;
    var local_53: u32;
    var local_54: array<u32, 2>;
    var local_55: u32;
    var local_56: u32;
    var local_57: array<u32, 2>;
    var local_58: u32;
    var local_59: u32;
    var local_60: array<u32, 2>;
    var local_61: u32;
    var local_62: u32;
    var local_63: array<u32, 2>;
    var local_64: u32;
    var local_65: u32;
    var local_66: array<u32, 2>;
    var local_67: u32;
    var local_68: u32;
    var local_69: array<u32, 2>;
    var local_70: u32;
    var local_71: u32;
    var local_72: array<u32, 2>;
    var local_73: u32;
    var local_74: u32;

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
    let _e36 = local;
    local_27 = _e36;
    let _e39 = local_27[1];
    local_27[1] = (_e39 + index);
    let _e43 = local_27[0];
    local_28 = u32(_e43);
    let _e47 = local_27[1];
    local_29 = u32(_e47);
    let _e50 = local_29;
    let _e54 = input_1[_e50].x;
    let x_1 = bitcast<f32>(_e54);
    let _e56 = input;
    local_1 = _e56;
    let _e58 = local_1;
    local_30 = _e58;
    let _e61 = local_30[1];
    local_30[1] = (_e61 + index);
    let _e65 = local_30[0];
    local_31 = u32(_e65);
    let _e69 = local_30[1];
    local_32 = u32(_e69);
    let _e72 = local_32;
    let _e75 = input_1[_e72].y;
    let y_1 = bitcast<f32>(_e75);
    let _e79 = gen__naga_remquof(bitcast<u32>(x_1), bitcast<u32>(y_1));
    let quotient_2 = bitcast<i32>(_e79.y);
    let _e86 = output;
    local_2 = _e86;
    let _e88 = local_2;
    local_33 = _e88;
    let _e91 = local_33[1];
    local_33[1] = (_e91 + base);
    let _e95 = local_33[0];
    local_34 = u32(_e95);
    let _e99 = local_33[1];
    local_35 = u32(_e99);
    let _e102 = local_35;
    output_1[_e102] = bitcast<u32>(bitcast<f32>(_e79.x));
    let _e106 = output;
    local_3 = _e106;
    local_4 = u32((base + 1u));
    let _e112 = local_3;
    local_36 = _e112;
    let _e114 = local_4;
    let _e116 = local_36[1];
    local_36[1] = (_e116 + _e114);
    let _e120 = local_36[0];
    local_37 = u32(_e120);
    let _e124 = local_36[1];
    local_38 = u32(_e124);
    let _e127 = local_38;
    output_1[_e127] = u32(quotient_2);
    let _e130 = quotients;
    local_7 = _e130;
    x = f32();
    y = f32();
    x = x_1;
    y = y_1;
    let _e138 = local_7;
    quotient = _e138;
    let _e141 = quotient[1];
    quotient[1] = (_e141 + index);
    let _e144 = x;
    let _e145 = y;
    let _e147 = quotient;
    local_26 = _e147;
    let _e151 = gen__naga_remquof(bitcast<u32>(_e144), bitcast<u32>(_e145));
    let _e156 = local_26;
    local_39 = _e156;
    let _e159 = local_39[0];
    local_40 = u32(_e159);
    let _e163 = local_39[1];
    local_41 = u32(_e163);
    let _e166 = local_41;
    quotients_1[_e166] = bitcast<i32>(_e151.y);
    local_8 = bitcast<f32>(_e151.x);
    let _e170 = local_8;
    let _e172 = output;
    local_5 = _e172;
    local_6 = u32((base + 2u));
    let _e178 = local_5;
    local_42 = _e178;
    let _e180 = local_6;
    let _e182 = local_42[1];
    local_42[1] = (_e182 + _e180);
    let _e186 = local_42[0];
    local_43 = u32(_e186);
    let _e190 = local_42[1];
    local_44 = u32(_e190);
    let _e193 = local_44;
    output_1[_e193] = bitcast<u32>(_e170);
    let _e195 = quotients;
    local_11 = _e195;
    let _e197 = local_11;
    local_45 = _e197;
    let _e200 = local_45[1];
    local_45[1] = (_e200 + index);
    let _e204 = local_45[0];
    local_46 = u32(_e204);
    let _e208 = local_45[1];
    local_47 = u32(_e208);
    let _e211 = local_47;
    let _e213 = quotients_1[_e211];
    let _e215 = output;
    local_9 = _e215;
    local_10 = u32((base + 3u));
    let _e221 = local_9;
    local_48 = _e221;
    let _e223 = local_10;
    let _e225 = local_48[1];
    local_48[1] = (_e225 + _e223);
    let _e229 = local_48[0];
    local_49 = u32(_e229);
    let _e233 = local_48[1];
    local_50 = u32(_e233);
    let _e236 = local_50;
    output_1[_e236] = u32(_e213);
    cursor = index;
    counter = 0u;
    value = f32();
    value = x_1;
    let _e244 = counter;
    counter = (_e244 + u32(1i));
    let _e248 = value;
    value_1 = f32();
    value_1 = y_1;
    let _e252 = counter;
    counter = (_e252 + u32(1i));
    let _e256 = value_1;
    let _e257 = quotients;
    local_14 = _e257;
    let _e259 = cursor;
    cursor = (_e259 + u32(1i));
    let _e265 = gen__naga_remquof(bitcast<u32>(_e248), bitcast<u32>(_e256));
    let _e270 = local_14;
    local_51 = _e270;
    let _e273 = local_51[1];
    local_51[1] = (_e273 + _e259);
    let _e277 = local_51[0];
    local_52 = u32(_e277);
    let _e281 = local_51[1];
    local_53 = u32(_e281);
    let _e284 = local_53;
    quotients_1[_e284] = bitcast<i32>(_e265.y);
    let _e287 = output;
    local_12 = _e287;
    local_13 = u32((base + 4u));
    let _e293 = local_12;
    local_54 = _e293;
    let _e295 = local_13;
    let _e297 = local_54[1];
    local_54[1] = (_e297 + _e295);
    let _e301 = local_54[0];
    local_55 = u32(_e301);
    let _e305 = local_54[1];
    local_56 = u32(_e305);
    let _e308 = local_56;
    output_1[_e308] = bitcast<u32>(bitcast<f32>(_e265.x));
    let _e310 = quotients;
    local_17 = _e310;
    let _e312 = local_17;
    local_57 = _e312;
    let _e315 = local_57[1];
    local_57[1] = (_e315 + index);
    let _e319 = local_57[0];
    local_58 = u32(_e319);
    let _e323 = local_57[1];
    local_59 = u32(_e323);
    let _e326 = local_59;
    let _e328 = quotients_1[_e326];
    let _e330 = output;
    local_15 = _e330;
    local_16 = u32((base + 5u));
    let _e336 = local_15;
    local_60 = _e336;
    let _e338 = local_16;
    let _e340 = local_60[1];
    local_60[1] = (_e340 + _e338);
    let _e344 = local_60[0];
    local_61 = u32(_e344);
    let _e348 = local_60[1];
    local_62 = u32(_e348);
    let _e351 = local_62;
    output_1[_e351] = u32(_e328);
    let _e353 = counter;
    let _e354 = output;
    local_18 = _e354;
    local_19 = u32((base + 6u));
    let _e360 = local_18;
    local_63 = _e360;
    let _e362 = local_19;
    let _e364 = local_63[1];
    local_63[1] = (_e364 + _e362);
    let _e368 = local_63[0];
    local_64 = u32(_e368);
    let _e372 = local_63[1];
    local_65 = u32(_e372);
    let _e375 = local_65;
    output_1[_e375] = _e353;
    let _e377 = cursor;
    let _e378 = output;
    local_20 = _e378;
    local_21 = u32((base + 7u));
    let _e384 = local_20;
    local_66 = _e384;
    let _e386 = local_21;
    let _e388 = local_66[1];
    local_66[1] = (_e388 + _e386);
    let _e392 = local_66[0];
    local_67 = u32(_e392);
    let _e396 = local_66[1];
    local_68 = u32(_e396);
    let _e399 = local_68;
    output_1[_e399] = _e377;
    let _e403 = gen__naga_remainderf(bitcast<u32>(x_1), bitcast<u32>(y_1));
    let _e406 = output;
    local_22 = _e406;
    local_23 = u32((base + 8u));
    let _e412 = local_22;
    local_69 = _e412;
    let _e414 = local_23;
    let _e416 = local_69[1];
    local_69[1] = (_e416 + _e414);
    let _e420 = local_69[0];
    local_70 = u32(_e420);
    let _e424 = local_69[1];
    local_71 = u32(_e424);
    let _e427 = local_71;
    output_1[_e427] = bitcast<u32>(bitcast<f32>(_e403));
    let _e432 = output;
    local_24 = _e432;
    local_25 = u32((base + 9u));
    let _e438 = local_24;
    local_72 = _e438;
    let _e440 = local_25;
    let _e442 = local_72[1];
    local_72[1] = (_e442 + _e440);
    let _e446 = local_72[0];
    local_73 = u32(_e446);
    let _e450 = local_72[1];
    local_74 = u32(_e450);
    let _e453 = local_74;
    output_1[_e453] = u32((quotient_2 < 0i));
}
