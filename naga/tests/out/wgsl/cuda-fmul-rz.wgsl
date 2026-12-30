@group(0) @binding(0)
var<storage> input: array<u32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u32>;

fn gen__naga_fmul_rz(left_bits: u32, right_bits: u32) -> u32 {
    let _e8 = (left_bits & 2147483647u);
    let _e9 = (right_bits & 2147483647u);
    let _e11 = ((left_bits ^ right_bits) & 2147483648u);
    if ((_e8 > 2139095040u) || (_e9 > 2139095040u)) {
        return 2143289344u;
    }
    let _e17 = ((_e8 == 2139095040u) || (_e9 == 2139095040u));
    let _e20 = ((_e8 == 0u) || (_e9 == 0u));
    if (_e17 && _e20) {
        return 2143289344u;
    }
    if _e17 {
        return (_e11 | 2139095040u);
    }
    if _e20 {
        return _e11;
    }
    let _e26 = (_e8 >> 23u);
    let _e27 = (_e9 >> 23u);
    let _e28 = (_e26 != 0u);
    let _e29 = (_e27 != 0u);
    let _e34 = ((_e8 & 8388607u) | select(0u, 8388608u, _e28));
    let _e35 = ((_e9 & 8388607u) | select(0u, 8388608u, _e29));
    let _e38 = (_e34 & 4095u);
    let _e39 = (_e35 & 4095u);
    let _e40 = (_e34 >> 12u);
    let _e41 = (_e35 >> 12u);
    let _e42 = (_e38 * _e39);
    let _e47 = (((_e38 * _e41) + (_e40 * _e39)) + (_e42 >> 12u));
    let _e50 = ((_e40 * _e41) + (_e47 >> 12u));
    let _e54 = ((_e42 & 4095u) | ((_e47 & 4095u) << 12u));
    let _e64 = i32(select((31u - countLeadingZeros((_e54 | 1u))), (55u - countLeadingZeros(_e50)), (_e50 != 0u)));
    let _e69 = (i32(select(1u, _e26, _e28)) + i32(select(1u, _e27, _e29)));
    let _e72 = ((_e64 + _e69) - 173i);
    let _e79 = (max((_e64 - 23i), (151i - _e69)) - 3i);
    let _e103 = (u32(min(max(_e79, 0i), 31i)) & 31u);
    let _e131 = (u32(min(max((_e79 - 24i), 0i), 31i)) & 31u);
    let _e153 = (select(select(select(select(u32(((_e50 | _e54) != 0u)), ((_e50 >> _e131) | u32((((_e50 & ((1u << _e131) - 1u)) != 0u) || (_e54 != 0u)))), (_e79 < 48i)), (_e50 | u32((_e54 != 0u))), (_e79 == 24i)), (((_e50 << (u32(min(max((24i - _e79), 0i), 31i)) & 31u)) | (_e54 >> _e103)) | u32(((_e54 & ((1u << _e103) - 1u)) != 0u))), (_e79 < 24i)), (((_e50 << 24u) | _e54) << (u32(min(max((0i - _e79), 0i), 31i)) & 31u)), (_e79 <= 0i)) >> 3u);
    if (_e72 >= 255i) {
        return (_e11 | 2139095039u);
    }
    return (_e11 | ((select(0u, u32(max(_e72, 1i)), (_e153 >= 8388608u)) << 23u) | (_e153 & 8388607u)));
}

fn truncate_product(first: f32, second: f32) -> f32 {
    let _e4 = gen__naga_fmul_rz(bitcast<u32>(first), bitcast<u32>(second));
    return bitcast<f32>(_e4);
}

fn _fmul_rz(first_1: bool, second_1: bool) -> i32 {
    var local_2: i32;

    if first_1 {
        local_2 = 7i;
    } else {
        local_2 = 9i;
    }
    let _e6 = local_2;
    return _e6;
}

fn gen__naga_fabsf(input_bits: u32) -> u32 {
    let _e2 = (input_bits & 2147483647u);
    return select(_e2, 2143289344u, (_e2 > 2139095040u));
}

fn gen__naga_fmul_rn(left_bits_1: u32, right_bits_1: u32) -> u32 {
    let _e8 = (left_bits_1 & 2147483647u);
    let _e9 = (right_bits_1 & 2147483647u);
    let _e11 = ((left_bits_1 ^ right_bits_1) & 2147483648u);
    if ((_e8 > 2139095040u) || (_e9 > 2139095040u)) {
        return 2143289344u;
    }
    let _e17 = ((_e8 == 2139095040u) || (_e9 == 2139095040u));
    let _e20 = ((_e8 == 0u) || (_e9 == 0u));
    if (_e17 && _e20) {
        return 2143289344u;
    }
    let _e22 = (_e11 | 2139095040u);
    if _e17 {
        return _e22;
    }
    if _e20 {
        return _e11;
    }
    let _e26 = (_e8 >> 23u);
    let _e27 = (_e9 >> 23u);
    let _e28 = (_e26 != 0u);
    let _e29 = (_e27 != 0u);
    let _e34 = ((_e8 & 8388607u) | select(0u, 8388608u, _e28));
    let _e35 = ((_e9 & 8388607u) | select(0u, 8388608u, _e29));
    let _e38 = (_e34 & 4095u);
    let _e39 = (_e35 & 4095u);
    let _e40 = (_e34 >> 12u);
    let _e41 = (_e35 >> 12u);
    let _e42 = (_e38 * _e39);
    let _e47 = (((_e38 * _e41) + (_e40 * _e39)) + (_e42 >> 12u));
    let _e50 = ((_e40 * _e41) + (_e47 >> 12u));
    let _e54 = ((_e42 & 4095u) | ((_e47 & 4095u) << 12u));
    let _e64 = i32(select((31u - countLeadingZeros((_e54 | 1u))), (55u - countLeadingZeros(_e50)), (_e50 != 0u)));
    let _e69 = (i32(select(1u, _e26, _e28)) + i32(select(1u, _e27, _e29)));
    let _e79 = (max((_e64 - 23i), (151i - _e69)) - 3i);
    let _e103 = (u32(min(max(_e79, 0i), 31i)) & 31u);
    let _e131 = (u32(min(max((_e79 - 24i), 0i), 31i)) & 31u);
    let _e151 = select(select(select(select(u32(((_e50 | _e54) != 0u)), ((_e50 >> _e131) | u32((((_e50 & ((1u << _e131) - 1u)) != 0u) || (_e54 != 0u)))), (_e79 < 48i)), (_e50 | u32((_e54 != 0u))), (_e79 == 24i)), (((_e50 << (u32(min(max((24i - _e79), 0i), 31i)) & 31u)) | (_e54 >> _e103)) | u32(((_e54 & ((1u << _e103) - 1u)) != 0u))), (_e79 < 24i)), (((_e50 << 24u) | _e54) << (u32(min(max((0i - _e79), 0i), 31i)) & 31u)), (_e79 <= 0i));
    let _e155 = (_e151 & 7u);
    let _e156 = (_e151 >> 3u);
    let _e164 = (_e156 + u32(((_e155 > 4u) || ((_e155 == 4u) && ((_e156 & 1u) != 0u)))));
    let _e166 = (_e164 >= 16777216u);
    let _e168 = select(_e164, (_e164 >> 1u), _e166);
    let _e170 = (((_e64 + _e69) - 173i) + i32(_e166));
    if (_e170 >= 255i) {
        return _e22;
    }
    return (_e11 | ((select(0u, u32(max(_e170, 1i)), (_e168 >= 8388608u)) << 23u) | (_e168 & 8388607u)));
}

fn gen__naga_fmul_rd(left_bits_2: u32, right_bits_2: u32) -> u32 {
    let _e8 = (left_bits_2 & 2147483647u);
    let _e9 = (right_bits_2 & 2147483647u);
    let _e11 = ((left_bits_2 ^ right_bits_2) & 2147483648u);
    if ((_e8 > 2139095040u) || (_e9 > 2139095040u)) {
        return 2143289344u;
    }
    let _e17 = ((_e8 == 2139095040u) || (_e9 == 2139095040u));
    let _e20 = ((_e8 == 0u) || (_e9 == 0u));
    if (_e17 && _e20) {
        return 2143289344u;
    }
    let _e22 = (_e11 | 2139095040u);
    if _e17 {
        return _e22;
    }
    if _e20 {
        return _e11;
    }
    let _e26 = (_e8 >> 23u);
    let _e27 = (_e9 >> 23u);
    let _e28 = (_e26 != 0u);
    let _e29 = (_e27 != 0u);
    let _e34 = ((_e8 & 8388607u) | select(0u, 8388608u, _e28));
    let _e35 = ((_e9 & 8388607u) | select(0u, 8388608u, _e29));
    let _e38 = (_e34 & 4095u);
    let _e39 = (_e35 & 4095u);
    let _e40 = (_e34 >> 12u);
    let _e41 = (_e35 >> 12u);
    let _e42 = (_e38 * _e39);
    let _e47 = (((_e38 * _e41) + (_e40 * _e39)) + (_e42 >> 12u));
    let _e50 = ((_e40 * _e41) + (_e47 >> 12u));
    let _e54 = ((_e42 & 4095u) | ((_e47 & 4095u) << 12u));
    let _e64 = i32(select((31u - countLeadingZeros((_e54 | 1u))), (55u - countLeadingZeros(_e50)), (_e50 != 0u)));
    let _e69 = (i32(select(1u, _e26, _e28)) + i32(select(1u, _e27, _e29)));
    let _e79 = (max((_e64 - 23i), (151i - _e69)) - 3i);
    let _e103 = (u32(min(max(_e79, 0i), 31i)) & 31u);
    let _e131 = (u32(min(max((_e79 - 24i), 0i), 31i)) & 31u);
    let _e151 = select(select(select(select(u32(((_e50 | _e54) != 0u)), ((_e50 >> _e131) | u32((((_e50 & ((1u << _e131) - 1u)) != 0u) || (_e54 != 0u)))), (_e79 < 48i)), (_e50 | u32((_e54 != 0u))), (_e79 == 24i)), (((_e50 << (u32(min(max((24i - _e79), 0i), 31i)) & 31u)) | (_e54 >> _e103)) | u32(((_e54 & ((1u << _e103) - 1u)) != 0u))), (_e79 < 24i)), (((_e50 << 24u) | _e54) << (u32(min(max((0i - _e79), 0i), 31i)) & 31u)), (_e79 <= 0i));
    let _e152 = (_e11 != 0u);
    let _e160 = ((_e151 >> 3u) + u32((_e152 && ((_e151 & 7u) > 0u))));
    let _e162 = (_e160 >= 16777216u);
    let _e164 = select(_e160, (_e160 >> 1u), _e162);
    let _e166 = (((_e64 + _e69) - 173i) + i32(_e162));
    if (_e166 >= 255i) {
        return select((_e11 | 2139095039u), _e22, _e152);
    }
    return (_e11 | ((select(0u, u32(max(_e166, 1i)), (_e164 >= 8388608u)) << 23u) | (_e164 & 8388607u)));
}

fn gen__naga_fmul_ru(left_bits_3: u32, right_bits_3: u32) -> u32 {
    let _e8 = (left_bits_3 & 2147483647u);
    let _e9 = (right_bits_3 & 2147483647u);
    let _e11 = ((left_bits_3 ^ right_bits_3) & 2147483648u);
    if ((_e8 > 2139095040u) || (_e9 > 2139095040u)) {
        return 2143289344u;
    }
    let _e17 = ((_e8 == 2139095040u) || (_e9 == 2139095040u));
    let _e20 = ((_e8 == 0u) || (_e9 == 0u));
    if (_e17 && _e20) {
        return 2143289344u;
    }
    let _e22 = (_e11 | 2139095040u);
    if _e17 {
        return _e22;
    }
    if _e20 {
        return _e11;
    }
    let _e26 = (_e8 >> 23u);
    let _e27 = (_e9 >> 23u);
    let _e28 = (_e26 != 0u);
    let _e29 = (_e27 != 0u);
    let _e34 = ((_e8 & 8388607u) | select(0u, 8388608u, _e28));
    let _e35 = ((_e9 & 8388607u) | select(0u, 8388608u, _e29));
    let _e38 = (_e34 & 4095u);
    let _e39 = (_e35 & 4095u);
    let _e40 = (_e34 >> 12u);
    let _e41 = (_e35 >> 12u);
    let _e42 = (_e38 * _e39);
    let _e47 = (((_e38 * _e41) + (_e40 * _e39)) + (_e42 >> 12u));
    let _e50 = ((_e40 * _e41) + (_e47 >> 12u));
    let _e54 = ((_e42 & 4095u) | ((_e47 & 4095u) << 12u));
    let _e64 = i32(select((31u - countLeadingZeros((_e54 | 1u))), (55u - countLeadingZeros(_e50)), (_e50 != 0u)));
    let _e69 = (i32(select(1u, _e26, _e28)) + i32(select(1u, _e27, _e29)));
    let _e79 = (max((_e64 - 23i), (151i - _e69)) - 3i);
    let _e103 = (u32(min(max(_e79, 0i), 31i)) & 31u);
    let _e131 = (u32(min(max((_e79 - 24i), 0i), 31i)) & 31u);
    let _e151 = select(select(select(select(u32(((_e50 | _e54) != 0u)), ((_e50 >> _e131) | u32((((_e50 & ((1u << _e131) - 1u)) != 0u) || (_e54 != 0u)))), (_e79 < 48i)), (_e50 | u32((_e54 != 0u))), (_e79 == 24i)), (((_e50 << (u32(min(max((24i - _e79), 0i), 31i)) & 31u)) | (_e54 >> _e103)) | u32(((_e54 & ((1u << _e103) - 1u)) != 0u))), (_e79 < 24i)), (((_e50 << 24u) | _e54) << (u32(min(max((0i - _e79), 0i), 31i)) & 31u)), (_e79 <= 0i));
    let _e152 = (_e11 == 0u);
    let _e160 = ((_e151 >> 3u) + u32((_e152 && ((_e151 & 7u) > 0u))));
    let _e162 = (_e160 >= 16777216u);
    let _e164 = select(_e160, (_e160 >> 1u), _e162);
    let _e166 = (((_e64 + _e69) - 173i) + i32(_e162));
    if (_e166 >= 255i) {
        return select((_e11 | 2139095039u), _e22, _e152);
    }
    return (_e11 | ((select(0u, u32(max(_e166, 1i)), (_e164 >= 8388608u)) << 23u) | (_e164 & 8388607u)));
}

@compute @workgroup_size(32, 1, 1)
fn multiply_round_zero(@builtin(local_invocation_id) threadIdx: vec3<u32>, @builtin(workgroup_id) blockIdx: vec3<u32>) {
    var cursor: i32;
    var local: bool;
    var local_1: bool;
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
    let base = (4u + (index * 26u));
    let _e18 = input[u32((index * 2u))];
    let first_2 = bitcast<f32>(_e18);
    let _e26 = input[u32(((index * 2u) + 1u))];
    let second_2 = bitcast<f32>(_e26);
    let _e30 = gen__naga_fmul_rz(bitcast<u32>(first_2), bitcast<u32>(second_2));
    output[base] = bitcast<u32>(bitcast<f32>(_e30));
    let _e35 = truncate_product(first_2, second_2);
    output[u32((base + 1u))] = bitcast<u32>(_e35);
    cursor = 0i;
    let _e45 = cursor;
    cursor = (_e45 + 1i);
    let _e52 = input[u32(((index * 2u) + u32(_e45)))];
    let _e56 = cursor;
    cursor = (_e56 + 1i);
    let _e63 = input[u32(((index * 2u) + u32(_e56)))];
    let _e65 = truncate_product(bitcast<f32>(_e52), bitcast<f32>(_e63));
    output[u32((base + 2u))] = bitcast<u32>(_e65);
    local = false;
    if false {
        let _e73 = cursor;
        cursor = (_e73 + 1i);
        let _e79 = gen__naga_fmul_rz(bitcast<u32>(f32(_e73)), bitcast<u32>(first_2));
        let _e82 = gen__naga_fabsf(bitcast<u32>(bitcast<f32>(_e79)));
        local = (_e82 != 0u);
    }
    local_1 = true;
    if true {
    } else {
        let _e87 = cursor;
        cursor = (_e87 + 1i);
        let _e93 = gen__naga_fmul_rz(bitcast<u32>(first_2), bitcast<u32>(f32(_e87)));
        let _e96 = gen__naga_fabsf(bitcast<u32>(bitcast<f32>(_e93)));
        local_1 = (_e96 != 0u);
    }
    let _e99 = cursor;
    output[u32((base + 3u))] = u32(_e99);
    let _e111 = gen__naga_fmul_rz(bitcast<u32>(-(0f)), bitcast<u32>(-(0f)));
    output[u32((base + 4u))] = bitcast<u32>(bitcast<f32>(_e111));
    let _e123 = gen__naga_fmul_rz(bitcast<u32>(-(0f)), bitcast<u32>(0f));
    output[u32((base + 5u))] = bitcast<u32>(bitcast<f32>(_e123));
    let _e134 = truncate_product(f32(2i), f32(3u));
    output[u32((base + 6u))] = bitcast<u32>(_e134);
    let _e142 = _fmul_rz(true, false);
    output[u32((base + 7u))] = u32(_e142);
    let _e150 = gen__naga_fmul_rz(bitcast<u32>(second_2), bitcast<u32>(first_2));
    output[u32((base + 8u))] = bitcast<u32>(bitcast<f32>(_e150));
    let _e159 = gen__naga_fmul_rn(bitcast<u32>(first_2), bitcast<u32>(second_2));
    output[u32((base + 9u))] = bitcast<u32>(bitcast<f32>(_e159));
    directed_cursor = 0i;
    let _e170 = directed_cursor;
    directed_cursor = (_e170 + 1i);
    let _e177 = input[u32(((index * 2u) + u32(_e170)))];
    let _e181 = directed_cursor;
    directed_cursor = (_e181 + 1i);
    let _e188 = input[u32(((index * 2u) + u32(_e181)))];
    let _e192 = gen__naga_fmul_rd(bitcast<u32>(bitcast<f32>(_e177)), bitcast<u32>(bitcast<f32>(_e188)));
    output[u32((base + 10u))] = bitcast<u32>(bitcast<f32>(_e192));
    let _e199 = directed_cursor;
    output[u32((base + 11u))] = u32(_e199);
    directed_cursor = 0i;
    let _e208 = directed_cursor;
    directed_cursor = (_e208 + 1i);
    let _e215 = input[u32(((index * 2u) + u32(_e208)))];
    let _e219 = directed_cursor;
    directed_cursor = (_e219 + 1i);
    let _e226 = input[u32(((index * 2u) + u32(_e219)))];
    let _e230 = gen__naga_fmul_ru(bitcast<u32>(bitcast<f32>(_e215)), bitcast<u32>(bitcast<f32>(_e226)));
    output[u32((base + 12u))] = bitcast<u32>(bitcast<f32>(_e230));
    let _e237 = directed_cursor;
    output[u32((base + 13u))] = u32(_e237);
    let other = (index ^ 1u);
    let _e249 = input[u32((other * 2u))];
    pair_first = vec2<f32>(first_2, bitcast<f32>(_e249));
    let _e259 = input[u32(((other * 2u) + 1u))];
    pair_second = vec2<f32>(second_2, bitcast<f32>(_e259));
    directed_cursor = 0i;
    let _e264 = pair_first;
    value = vec2<f32>();
    value = _e264;
    let _e268 = directed_cursor;
    directed_cursor = (_e268 + 1i);
    let _e271 = value;
    let _e272 = pair_second;
    value_1 = vec2<f32>();
    value_1 = _e272;
    let _e276 = directed_cursor;
    directed_cursor = (_e276 + 1i);
    let _e279 = value_1;
    let _e284 = gen__naga_fmul_rn(bitcast<u32>(_e271.x), bitcast<u32>(_e279.x));
    let _e290 = gen__naga_fmul_rn(bitcast<u32>(_e271.y), bitcast<u32>(_e279.y));
    pair_rn = vec2<f32>(bitcast<f32>(_e284), bitcast<f32>(_e290));
    let _e295 = pair_rn.x;
    output[u32((base + 14u))] = bitcast<u32>(_e295);
    let _e302 = pair_rn.y;
    output[u32((base + 15u))] = bitcast<u32>(_e302);
    let _e308 = directed_cursor;
    output[u32((base + 16u))] = u32(_e308);
    directed_cursor = 0i;
    let _e315 = pair_first;
    value_2 = vec2<f32>();
    value_2 = _e315;
    let _e319 = directed_cursor;
    directed_cursor = (_e319 + 1i);
    let _e322 = value_2;
    let _e323 = pair_second;
    value_3 = vec2<f32>();
    value_3 = _e323;
    let _e327 = directed_cursor;
    directed_cursor = (_e327 + 1i);
    let _e330 = value_3;
    let _e335 = gen__naga_fmul_rz(bitcast<u32>(_e322.x), bitcast<u32>(_e330.x));
    let _e341 = gen__naga_fmul_rz(bitcast<u32>(_e322.y), bitcast<u32>(_e330.y));
    pair_rz = vec2<f32>(bitcast<f32>(_e335), bitcast<f32>(_e341));
    let _e346 = pair_rz.x;
    output[u32((base + 17u))] = bitcast<u32>(_e346);
    let _e353 = pair_rz.y;
    output[u32((base + 18u))] = bitcast<u32>(_e353);
    let _e359 = directed_cursor;
    output[u32((base + 19u))] = u32(_e359);
    directed_cursor = 0i;
    let _e366 = pair_first;
    value_4 = vec2<f32>();
    value_4 = _e366;
    let _e370 = directed_cursor;
    directed_cursor = (_e370 + 1i);
    let _e373 = value_4;
    let _e374 = pair_second;
    value_5 = vec2<f32>();
    value_5 = _e374;
    let _e378 = directed_cursor;
    directed_cursor = (_e378 + 1i);
    let _e381 = value_5;
    let _e386 = gen__naga_fmul_rd(bitcast<u32>(_e373.x), bitcast<u32>(_e381.x));
    let _e392 = gen__naga_fmul_rd(bitcast<u32>(_e373.y), bitcast<u32>(_e381.y));
    pair_rd = vec2<f32>(bitcast<f32>(_e386), bitcast<f32>(_e392));
    let _e397 = pair_rd.x;
    output[u32((base + 20u))] = bitcast<u32>(_e397);
    let _e404 = pair_rd.y;
    output[u32((base + 21u))] = bitcast<u32>(_e404);
    let _e410 = directed_cursor;
    output[u32((base + 22u))] = u32(_e410);
    directed_cursor = 0i;
    let _e417 = pair_first;
    value_6 = vec2<f32>();
    value_6 = _e417;
    let _e421 = directed_cursor;
    directed_cursor = (_e421 + 1i);
    let _e424 = value_6;
    let _e425 = pair_second;
    value_7 = vec2<f32>();
    value_7 = _e425;
    let _e429 = directed_cursor;
    directed_cursor = (_e429 + 1i);
    let _e432 = value_7;
    let _e437 = gen__naga_fmul_ru(bitcast<u32>(_e424.x), bitcast<u32>(_e432.x));
    let _e443 = gen__naga_fmul_ru(bitcast<u32>(_e424.y), bitcast<u32>(_e432.y));
    pair_ru = vec2<f32>(bitcast<f32>(_e437), bitcast<f32>(_e443));
    let _e448 = pair_ru.x;
    output[u32((base + 23u))] = bitcast<u32>(_e448);
    let _e455 = pair_ru.y;
    output[u32((base + 24u))] = bitcast<u32>(_e455);
    let _e461 = directed_cursor;
    output[u32((base + 25u))] = u32(_e461);
}
