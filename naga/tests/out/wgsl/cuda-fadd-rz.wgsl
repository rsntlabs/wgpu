@group(0) @binding(0)
var<storage> input: array<u32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u32>;

fn gen__naga_fadd_rz(left_bits: u32, right_bits: u32) -> u32 {
    let _e9 = (left_bits & 2147483647u);
    let _e10 = (right_bits & 2147483647u);
    let _e11 = (left_bits & 2147483648u);
    let _e12 = (right_bits & 2147483648u);
    if ((_e9 > 2139095040u) || (_e10 > 2139095040u)) {
        return 2143289344u;
    }
    let _e16 = (_e9 == 2139095040u);
    let _e17 = (_e10 == 2139095040u);
    if ((_e16 && _e17) && (_e11 != _e12)) {
        return 2143289344u;
    }
    if _e16 {
        return left_bits;
    }
    if _e17 {
        return right_bits;
    }
    let _e22 = (_e9 >= _e10);
    let _e23 = select(_e10, _e9, _e22);
    let _e24 = select(_e9, _e10, _e22);
    let _e25 = select(_e12, _e11, _e22);
    let _e29 = (_e23 >> 23u);
    let _e30 = (_e24 >> 23u);
    let _e31 = (_e29 != 0u);
    let _e32 = (_e30 != 0u);
    let _e39 = (((_e23 & 8388607u) | select(0u, 8388608u, _e31)) << 3u);
    let _e40 = (((_e24 & 8388607u) | select(0u, 8388608u, _e32)) << 3u);
    let _e41 = select(1u, _e29, _e31);
    let _e43 = (_e41 - select(1u, _e30, _e32));
    let _e48 = (_e43 & 31u);
    let _e59 = select(u32((_e40 != 0u)), ((_e40 >> _e48) | u32(((_e40 & ((1u << _e48) - 1u)) != 0u))), (_e43 < 32u));
    let _e62 = select((_e39 - _e59), (_e39 + _e59), (_e11 == _e12));
    if (_e62 == 0u) {
        return (_e11 & _e12);
    }
    let _e66 = (_e62 >= 134217728u);
    let _e71 = (1u & 31u);
    let _e83 = select(_e62, select(u32((_e62 != 0u)), ((_e62 >> _e71) | u32(((_e62 & ((1u << _e71) - 1u)) != 0u))), (1u < 32u)), _e66);
    let _e85 = (_e41 + u32(_e66));
    let _e90 = min((countLeadingZeros(_e83) - 5u), (_e85 - 1u));
    let _e92 = (_e85 - _e90);
    let _e93 = ((_e83 << _e90) >> 3u);
    if (_e92 >= 255u) {
        return (_e25 | 2139095039u);
    }
    return (_e25 | ((select(0u, _e92, (_e93 >= 8388608u)) << 23u) | (_e93 & 8388607u)));
}

fn truncate_value(first: f32, second: f32) -> f32 {
    let _e4 = gen__naga_fadd_rz(bitcast<u32>(first), bitcast<u32>(second));
    return bitcast<f32>(_e4);
}

fn _fadd_rz(first_1: bool, second_1: bool) -> i32 {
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

fn gen__naga_fadd_rn(left_bits_1: u32, right_bits_1: u32) -> u32 {
    let _e9 = (left_bits_1 & 2147483647u);
    let _e10 = (right_bits_1 & 2147483647u);
    let _e11 = (left_bits_1 & 2147483648u);
    let _e12 = (right_bits_1 & 2147483648u);
    if ((_e9 > 2139095040u) || (_e10 > 2139095040u)) {
        return 2143289344u;
    }
    let _e16 = (_e9 == 2139095040u);
    let _e17 = (_e10 == 2139095040u);
    if ((_e16 && _e17) && (_e11 != _e12)) {
        return 2143289344u;
    }
    if _e16 {
        return left_bits_1;
    }
    if _e17 {
        return right_bits_1;
    }
    let _e22 = (_e9 >= _e10);
    let _e23 = select(_e10, _e9, _e22);
    let _e24 = select(_e9, _e10, _e22);
    let _e25 = select(_e12, _e11, _e22);
    let _e29 = (_e23 >> 23u);
    let _e30 = (_e24 >> 23u);
    let _e31 = (_e29 != 0u);
    let _e32 = (_e30 != 0u);
    let _e39 = (((_e23 & 8388607u) | select(0u, 8388608u, _e31)) << 3u);
    let _e40 = (((_e24 & 8388607u) | select(0u, 8388608u, _e32)) << 3u);
    let _e41 = select(1u, _e29, _e31);
    let _e43 = (_e41 - select(1u, _e30, _e32));
    let _e48 = (_e43 & 31u);
    let _e59 = select(u32((_e40 != 0u)), ((_e40 >> _e48) | u32(((_e40 & ((1u << _e48) - 1u)) != 0u))), (_e43 < 32u));
    let _e62 = select((_e39 - _e59), (_e39 + _e59), (_e11 == _e12));
    if (_e62 == 0u) {
        return (_e11 & _e12);
    }
    let _e66 = (_e62 >= 134217728u);
    let _e71 = (1u & 31u);
    let _e83 = select(_e62, select(u32((_e62 != 0u)), ((_e62 >> _e71) | u32(((_e62 & ((1u << _e71) - 1u)) != 0u))), (1u < 32u)), _e66);
    let _e85 = (_e41 + u32(_e66));
    let _e90 = min((countLeadingZeros(_e83) - 5u), (_e85 - 1u));
    let _e91 = (_e83 << _e90);
    let _e95 = (_e91 & 7u);
    let _e96 = (_e91 >> 3u);
    let _e104 = (_e96 + u32(((_e95 > 4u) || ((_e95 == 4u) && ((_e96 & 1u) != 0u)))));
    let _e106 = (_e104 >= 16777216u);
    let _e108 = select(_e104, (_e104 >> 1u), _e106);
    let _e110 = ((_e85 - _e90) + u32(_e106));
    if (_e110 >= 255u) {
        return (_e25 | 2139095040u);
    }
    return (_e25 | ((select(0u, _e110, (_e108 >= 8388608u)) << 23u) | (_e108 & 8388607u)));
}

fn gen__naga_fadd_rd(left_bits_2: u32, right_bits_2: u32) -> u32 {
    let _e9 = (left_bits_2 & 2147483647u);
    let _e10 = (right_bits_2 & 2147483647u);
    let _e11 = (left_bits_2 & 2147483648u);
    let _e12 = (right_bits_2 & 2147483648u);
    if ((_e9 > 2139095040u) || (_e10 > 2139095040u)) {
        return 2143289344u;
    }
    let _e16 = (_e9 == 2139095040u);
    let _e17 = (_e10 == 2139095040u);
    if ((_e16 && _e17) && (_e11 != _e12)) {
        return 2143289344u;
    }
    if _e16 {
        return left_bits_2;
    }
    if _e17 {
        return right_bits_2;
    }
    let _e22 = (_e9 >= _e10);
    let _e23 = select(_e10, _e9, _e22);
    let _e24 = select(_e9, _e10, _e22);
    let _e25 = select(_e12, _e11, _e22);
    let _e29 = (_e23 >> 23u);
    let _e30 = (_e24 >> 23u);
    let _e31 = (_e29 != 0u);
    let _e32 = (_e30 != 0u);
    let _e39 = (((_e23 & 8388607u) | select(0u, 8388608u, _e31)) << 3u);
    let _e40 = (((_e24 & 8388607u) | select(0u, 8388608u, _e32)) << 3u);
    let _e41 = select(1u, _e29, _e31);
    let _e43 = (_e41 - select(1u, _e30, _e32));
    let _e48 = (_e43 & 31u);
    let _e59 = select(u32((_e40 != 0u)), ((_e40 >> _e48) | u32(((_e40 & ((1u << _e48) - 1u)) != 0u))), (_e43 < 32u));
    let _e62 = select((_e39 - _e59), (_e39 + _e59), (_e11 == _e12));
    if (_e62 == 0u) {
        return (_e11 | _e12);
    }
    let _e66 = (_e62 >= 134217728u);
    let _e71 = (1u & 31u);
    let _e83 = select(_e62, select(u32((_e62 != 0u)), ((_e62 >> _e71) | u32(((_e62 & ((1u << _e71) - 1u)) != 0u))), (1u < 32u)), _e66);
    let _e85 = (_e41 + u32(_e66));
    let _e90 = min((countLeadingZeros(_e83) - 5u), (_e85 - 1u));
    let _e91 = (_e83 << _e90);
    let _e93 = (_e25 != 0u);
    let _e100 = ((_e91 >> 3u) + u32((_e93 && ((_e91 & 7u) > 0u))));
    let _e102 = (_e100 >= 16777216u);
    let _e104 = select(_e100, (_e100 >> 1u), _e102);
    let _e106 = ((_e85 - _e90) + u32(_e102));
    if (_e106 >= 255u) {
        return (_e25 | select(2139095039u, 2139095040u, _e93));
    }
    return (_e25 | ((select(0u, _e106, (_e104 >= 8388608u)) << 23u) | (_e104 & 8388607u)));
}

fn gen__naga_fadd_ru(left_bits_3: u32, right_bits_3: u32) -> u32 {
    let _e9 = (left_bits_3 & 2147483647u);
    let _e10 = (right_bits_3 & 2147483647u);
    let _e11 = (left_bits_3 & 2147483648u);
    let _e12 = (right_bits_3 & 2147483648u);
    if ((_e9 > 2139095040u) || (_e10 > 2139095040u)) {
        return 2143289344u;
    }
    let _e16 = (_e9 == 2139095040u);
    let _e17 = (_e10 == 2139095040u);
    if ((_e16 && _e17) && (_e11 != _e12)) {
        return 2143289344u;
    }
    if _e16 {
        return left_bits_3;
    }
    if _e17 {
        return right_bits_3;
    }
    let _e22 = (_e9 >= _e10);
    let _e23 = select(_e10, _e9, _e22);
    let _e24 = select(_e9, _e10, _e22);
    let _e25 = select(_e12, _e11, _e22);
    let _e29 = (_e23 >> 23u);
    let _e30 = (_e24 >> 23u);
    let _e31 = (_e29 != 0u);
    let _e32 = (_e30 != 0u);
    let _e39 = (((_e23 & 8388607u) | select(0u, 8388608u, _e31)) << 3u);
    let _e40 = (((_e24 & 8388607u) | select(0u, 8388608u, _e32)) << 3u);
    let _e41 = select(1u, _e29, _e31);
    let _e43 = (_e41 - select(1u, _e30, _e32));
    let _e48 = (_e43 & 31u);
    let _e59 = select(u32((_e40 != 0u)), ((_e40 >> _e48) | u32(((_e40 & ((1u << _e48) - 1u)) != 0u))), (_e43 < 32u));
    let _e62 = select((_e39 - _e59), (_e39 + _e59), (_e11 == _e12));
    if (_e62 == 0u) {
        return (_e11 & _e12);
    }
    let _e66 = (_e62 >= 134217728u);
    let _e71 = (1u & 31u);
    let _e83 = select(_e62, select(u32((_e62 != 0u)), ((_e62 >> _e71) | u32(((_e62 & ((1u << _e71) - 1u)) != 0u))), (1u < 32u)), _e66);
    let _e85 = (_e41 + u32(_e66));
    let _e90 = min((countLeadingZeros(_e83) - 5u), (_e85 - 1u));
    let _e91 = (_e83 << _e90);
    let _e93 = (_e25 == 0u);
    let _e100 = ((_e91 >> 3u) + u32((_e93 && ((_e91 & 7u) > 0u))));
    let _e102 = (_e100 >= 16777216u);
    let _e104 = select(_e100, (_e100 >> 1u), _e102);
    let _e106 = ((_e85 - _e90) + u32(_e102));
    if (_e106 >= 255u) {
        return (_e25 | select(2139095039u, 2139095040u, _e93));
    }
    return (_e25 | ((select(0u, _e106, (_e104 >= 8388608u)) << 23u) | (_e104 & 8388607u)));
}

@compute @workgroup_size(32, 1, 1)
fn add_round_zero(@builtin(local_invocation_id) threadIdx: vec3<u32>, @builtin(workgroup_id) blockIdx: vec3<u32>) {
    var cursor: i32;
    var local: bool;
    var local_1: bool;
    var local_2: f32;
    var directed_cursor: i32;
    var pair_first: vec2<f32>;
    var pair_second: vec2<f32>;
    var pair_rn: vec2<f32>;
    var pair_rz: vec2<f32>;
    var pair_rd: vec2<f32>;
    var pair_ru: vec2<f32>;
    var value: vec2<f32>;
    var value_1: vec2<f32>;
    var value_2: vec2<f32>;
    var value_3: vec2<f32>;
    var value_4: vec2<f32>;
    var value_5: vec2<f32>;
    var value_6: vec2<f32>;
    var value_7: vec2<f32>;

    let index = (threadIdx.x + (blockIdx.x * 32u));
    if (index >= 4096u) {
        return;
    }
    let base = (4u + (index * 30u));
    let _e18 = input[u32((index * 2u))];
    let first_2 = bitcast<f32>(_e18);
    let _e26 = input[u32(((index * 2u) + 1u))];
    let second_2 = bitcast<f32>(_e26);
    let _e30 = gen__naga_fadd_rz(bitcast<u32>(first_2), bitcast<u32>(second_2));
    output[base] = bitcast<u32>(bitcast<f32>(_e30));
    let _e35 = truncate_value(first_2, second_2);
    output[u32((base + 1u))] = bitcast<u32>(_e35);
    cursor = 0i;
    let _e45 = cursor;
    cursor = (_e45 + 1i);
    let _e52 = input[u32(((index * 2u) + u32(_e45)))];
    let _e56 = cursor;
    cursor = (_e56 + 1i);
    let _e63 = input[u32(((index * 2u) + u32(_e56)))];
    let _e65 = truncate_value(bitcast<f32>(_e52), bitcast<f32>(_e63));
    output[u32((base + 2u))] = bitcast<u32>(_e65);
    local = false;
    if false {
        let _e73 = cursor;
        cursor = (_e73 + 1i);
        let _e79 = gen__naga_fadd_rz(bitcast<u32>(f32(_e73)), bitcast<u32>(first_2));
        let _e82 = gen__naga_fabsf(bitcast<u32>(bitcast<f32>(_e79)));
        local = (_e82 != 0u);
    }
    local_1 = true;
    if true {
    } else {
        let _e87 = cursor;
        cursor = (_e87 + 1i);
        let _e93 = gen__naga_fadd_rz(bitcast<u32>(first_2), bitcast<u32>(f32(_e87)));
        let _e96 = gen__naga_fabsf(bitcast<u32>(bitcast<f32>(_e93)));
        local_1 = (_e96 != 0u);
    }
    let _e99 = cursor;
    output[u32((base + 3u))] = u32(_e99);
    let _e111 = gen__naga_fadd_rz(bitcast<u32>(-(0f)), bitcast<u32>(-(0f)));
    output[u32((base + 4u))] = bitcast<u32>(bitcast<f32>(_e111));
    let _e123 = gen__naga_fadd_rz(bitcast<u32>(-(0f)), bitcast<u32>(0f));
    output[u32((base + 5u))] = bitcast<u32>(bitcast<f32>(_e123));
    let _e134 = truncate_value(f32(1i), f32(2u));
    output[u32((base + 6u))] = bitcast<u32>(_e134);
    let _e142 = _fadd_rz(true, false);
    output[u32((base + 7u))] = u32(_e142);
    if true {
        let _e151 = gen__naga_fadd_rz(bitcast<u32>(first_2), bitcast<u32>(second_2));
        local_2 = bitcast<f32>(_e151);
    } else {
        let _e154 = cursor;
        cursor = (_e154 + 1i);
        let _e160 = gen__naga_fadd_rz(bitcast<u32>(f32(_e154)), bitcast<u32>(first_2));
        local_2 = bitcast<f32>(_e160);
    }
    let _e164 = local_2;
    output[u32((base + 8u))] = bitcast<u32>(_e164);
    let _e172 = gen__naga_fadd_rn(bitcast<u32>(first_2), bitcast<u32>(second_2));
    output[u32((base + 9u))] = bitcast<u32>(bitcast<f32>(_e172));
    directed_cursor = 0i;
    let _e183 = directed_cursor;
    directed_cursor = (_e183 + 1i);
    let _e190 = input[u32(((index * 2u) + u32(_e183)))];
    let _e194 = directed_cursor;
    directed_cursor = (_e194 + 1i);
    let _e201 = input[u32(((index * 2u) + u32(_e194)))];
    let _e205 = gen__naga_fadd_rd(bitcast<u32>(bitcast<f32>(_e190)), bitcast<u32>(bitcast<f32>(_e201)));
    output[u32((base + 10u))] = bitcast<u32>(bitcast<f32>(_e205));
    let _e212 = directed_cursor;
    output[u32((base + 11u))] = u32(_e212);
    directed_cursor = 0i;
    let _e221 = directed_cursor;
    directed_cursor = (_e221 + 1i);
    let _e228 = input[u32(((index * 2u) + u32(_e221)))];
    let _e232 = directed_cursor;
    directed_cursor = (_e232 + 1i);
    let _e239 = input[u32(((index * 2u) + u32(_e232)))];
    let _e243 = gen__naga_fadd_ru(bitcast<u32>(bitcast<f32>(_e228)), bitcast<u32>(bitcast<f32>(_e239)));
    output[u32((base + 12u))] = bitcast<u32>(bitcast<f32>(_e243));
    let _e250 = directed_cursor;
    output[u32((base + 13u))] = u32(_e250);
    directed_cursor = 0i;
    let _e259 = directed_cursor;
    directed_cursor = (_e259 + 1i);
    let _e266 = input[u32(((index * 2u) + u32(_e259)))];
    let _e270 = directed_cursor;
    directed_cursor = (_e270 + 1i);
    let _e277 = input[u32(((index * 2u) + u32(_e270)))];
    let _e283 = gen__naga_fadd_rd(bitcast<u32>(bitcast<f32>(_e266)), (bitcast<u32>(bitcast<f32>(_e277)) ^ 2147483648u));
    output[u32((base + 14u))] = bitcast<u32>(bitcast<f32>(_e283));
    let _e290 = directed_cursor;
    output[u32((base + 15u))] = u32(_e290);
    directed_cursor = 0i;
    let _e299 = directed_cursor;
    directed_cursor = (_e299 + 1i);
    let _e306 = input[u32(((index * 2u) + u32(_e299)))];
    let _e310 = directed_cursor;
    directed_cursor = (_e310 + 1i);
    let _e317 = input[u32(((index * 2u) + u32(_e310)))];
    let _e323 = gen__naga_fadd_ru(bitcast<u32>(bitcast<f32>(_e306)), (bitcast<u32>(bitcast<f32>(_e317)) ^ 2147483648u));
    output[u32((base + 16u))] = bitcast<u32>(bitcast<f32>(_e323));
    let _e330 = directed_cursor;
    output[u32((base + 17u))] = u32(_e330);
    let other = (index ^ 1u);
    let _e342 = input[u32((other * 2u))];
    pair_first = vec2<f32>(first_2, bitcast<f32>(_e342));
    let _e352 = input[u32(((other * 2u) + 1u))];
    pair_second = vec2<f32>(second_2, bitcast<f32>(_e352));
    directed_cursor = 0i;
    let _e357 = pair_first;
    value = vec2<f32>();
    value = _e357;
    let _e361 = directed_cursor;
    directed_cursor = (_e361 + 1i);
    let _e364 = value;
    let _e365 = pair_second;
    value_1 = vec2<f32>();
    value_1 = _e365;
    let _e369 = directed_cursor;
    directed_cursor = (_e369 + 1i);
    let _e372 = value_1;
    let _e377 = gen__naga_fadd_rn(bitcast<u32>(_e364.x), bitcast<u32>(_e372.x));
    let _e383 = gen__naga_fadd_rn(bitcast<u32>(_e364.y), bitcast<u32>(_e372.y));
    pair_rn = vec2<f32>(bitcast<f32>(_e377), bitcast<f32>(_e383));
    let _e388 = pair_rn.x;
    output[u32((base + 18u))] = bitcast<u32>(_e388);
    let _e395 = pair_rn.y;
    output[u32((base + 19u))] = bitcast<u32>(_e395);
    let _e401 = directed_cursor;
    output[u32((base + 20u))] = u32(_e401);
    directed_cursor = 0i;
    let _e408 = pair_first;
    value_2 = vec2<f32>();
    value_2 = _e408;
    let _e412 = directed_cursor;
    directed_cursor = (_e412 + 1i);
    let _e415 = value_2;
    let _e416 = pair_second;
    value_3 = vec2<f32>();
    value_3 = _e416;
    let _e420 = directed_cursor;
    directed_cursor = (_e420 + 1i);
    let _e423 = value_3;
    let _e428 = gen__naga_fadd_rz(bitcast<u32>(_e415.x), bitcast<u32>(_e423.x));
    let _e434 = gen__naga_fadd_rz(bitcast<u32>(_e415.y), bitcast<u32>(_e423.y));
    pair_rz = vec2<f32>(bitcast<f32>(_e428), bitcast<f32>(_e434));
    let _e439 = pair_rz.x;
    output[u32((base + 21u))] = bitcast<u32>(_e439);
    let _e446 = pair_rz.y;
    output[u32((base + 22u))] = bitcast<u32>(_e446);
    let _e452 = directed_cursor;
    output[u32((base + 23u))] = u32(_e452);
    directed_cursor = 0i;
    let _e459 = pair_first;
    value_4 = vec2<f32>();
    value_4 = _e459;
    let _e463 = directed_cursor;
    directed_cursor = (_e463 + 1i);
    let _e466 = value_4;
    let _e467 = pair_second;
    value_5 = vec2<f32>();
    value_5 = _e467;
    let _e471 = directed_cursor;
    directed_cursor = (_e471 + 1i);
    let _e474 = value_5;
    let _e479 = gen__naga_fadd_rd(bitcast<u32>(_e466.x), bitcast<u32>(_e474.x));
    let _e485 = gen__naga_fadd_rd(bitcast<u32>(_e466.y), bitcast<u32>(_e474.y));
    pair_rd = vec2<f32>(bitcast<f32>(_e479), bitcast<f32>(_e485));
    let _e490 = pair_rd.x;
    output[u32((base + 24u))] = bitcast<u32>(_e490);
    let _e497 = pair_rd.y;
    output[u32((base + 25u))] = bitcast<u32>(_e497);
    let _e503 = directed_cursor;
    output[u32((base + 26u))] = u32(_e503);
    directed_cursor = 0i;
    let _e510 = pair_first;
    value_6 = vec2<f32>();
    value_6 = _e510;
    let _e514 = directed_cursor;
    directed_cursor = (_e514 + 1i);
    let _e517 = value_6;
    let _e518 = pair_second;
    value_7 = vec2<f32>();
    value_7 = _e518;
    let _e522 = directed_cursor;
    directed_cursor = (_e522 + 1i);
    let _e525 = value_7;
    let _e530 = gen__naga_fadd_ru(bitcast<u32>(_e517.x), bitcast<u32>(_e525.x));
    let _e536 = gen__naga_fadd_ru(bitcast<u32>(_e517.y), bitcast<u32>(_e525.y));
    pair_ru = vec2<f32>(bitcast<f32>(_e530), bitcast<f32>(_e536));
    let _e541 = pair_ru.x;
    output[u32((base + 27u))] = bitcast<u32>(_e541);
    let _e548 = pair_ru.y;
    output[u32((base + 28u))] = bitcast<u32>(_e548);
    let _e554 = directed_cursor;
    output[u32((base + 29u))] = u32(_e554);
}
