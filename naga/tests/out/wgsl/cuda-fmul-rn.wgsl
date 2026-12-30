@group(0) @binding(0)
var<storage> input: array<u32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u32>;

fn gen__naga_fmul_rn(left_bits: u32, right_bits: u32) -> u32 {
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

fn product_value(first: f32, second: f32) -> f32 {
    let _e4 = gen__naga_fmul_rn(bitcast<u32>(first), bitcast<u32>(second));
    return bitcast<f32>(_e4);
}

fn _fmul_rn(first_1: bool, second_1: bool) -> i32 {
    var local_4: i32;

    if first_1 {
        local_4 = 7i;
    } else {
        local_4 = 9i;
    }
    let _e6 = local_4;
    return _e6;
}

fn gen__naga_fabsf(input_bits: u32) -> u32 {
    let _e2 = (input_bits & 2147483647u);
    return select(_e2, 2143289344u, (_e2 > 2139095040u));
}

@compute @workgroup_size(32, 1, 1)
fn multiply_round_nearest(@builtin(local_invocation_id) threadIdx: vec3<u32>, @builtin(workgroup_id) blockIdx: vec3<u32>) {
    var cursor: i32;
    var local: bool;
    var local_1: bool;
    var local_2: u32;
    var local_3: u32;

    let index = (threadIdx.x + (blockIdx.x * 32u));
    if (index >= 4096u) {
        return;
    }
    let base = (4u + (index * 10u));
    let _e18 = input[u32((index * 2u))];
    let first_2 = bitcast<f32>(_e18);
    let _e26 = input[u32(((index * 2u) + 1u))];
    let second_2 = bitcast<f32>(_e26);
    let _e30 = gen__naga_fmul_rn(bitcast<u32>(first_2), bitcast<u32>(second_2));
    output[base] = bitcast<u32>(bitcast<f32>(_e30));
    let _e35 = product_value(first_2, second_2);
    output[u32((base + 1u))] = bitcast<u32>(_e35);
    cursor = 0i;
    let _e45 = cursor;
    cursor = (_e45 + 1i);
    let _e52 = input[u32(((index * 2u) + u32(_e45)))];
    let _e56 = cursor;
    cursor = (_e56 + 1i);
    let _e63 = input[u32(((index * 2u) + u32(_e56)))];
    let _e65 = product_value(bitcast<f32>(_e52), bitcast<f32>(_e63));
    output[u32((base + 2u))] = bitcast<u32>(_e65);
    local = false;
    if false {
        let _e73 = cursor;
        cursor = (_e73 + 1i);
        let _e79 = gen__naga_fmul_rn(bitcast<u32>(f32(_e73)), bitcast<u32>(first_2));
        let _e82 = gen__naga_fabsf(bitcast<u32>(bitcast<f32>(_e79)));
        local = (_e82 != 0u);
    }
    local_1 = true;
    if true {
    } else {
        let _e87 = cursor;
        cursor = (_e87 + 1i);
        let _e93 = gen__naga_fmul_rn(bitcast<u32>(first_2), bitcast<u32>(f32(_e87)));
        let _e96 = gen__naga_fabsf(bitcast<u32>(bitcast<f32>(_e93)));
        local_1 = (_e96 != 0u);
    }
    let _e99 = cursor;
    output[u32((base + 3u))] = u32(_e99);
    let _e111 = gen__naga_fmul_rn(bitcast<u32>(-(0f)), bitcast<u32>(-(0f)));
    output[u32((base + 4u))] = bitcast<u32>(bitcast<f32>(_e111));
    let _e123 = gen__naga_fmul_rn(bitcast<u32>(-(0f)), bitcast<u32>(0f));
    output[u32((base + 5u))] = bitcast<u32>(bitcast<f32>(_e123));
    let _e134 = product_value(f32(2i), f32(3u));
    output[u32((base + 6u))] = bitcast<u32>(_e134);
    let _e142 = _fmul_rn(true, false);
    output[u32((base + 7u))] = u32(_e142);
    let _e150 = gen__naga_fmul_rn(bitcast<u32>(second_2), bitcast<u32>(first_2));
    output[u32((base + 8u))] = bitcast<u32>(bitcast<f32>(_e150));
    local_2 = 1065353217u;
    let _e159 = local_2;
    local_3 = 1065353214u;
    let _e163 = local_3;
    let _e167 = gen__naga_fmul_rn(bitcast<u32>(bitcast<f32>(_e159)), bitcast<u32>(bitcast<f32>(_e163)));
    output[u32((base + 9u))] = bitcast<u32>((bitcast<f32>(_e167) - 1f));
}
