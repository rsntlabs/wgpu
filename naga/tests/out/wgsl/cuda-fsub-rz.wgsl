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

fn subtract_value(first: f32, second: f32) -> f32 {
    let _e6 = gen__naga_fadd_rz(bitcast<u32>(first), (bitcast<u32>(second) ^ 2147483648u));
    return bitcast<f32>(_e6);
}

fn _fsub_rz(first_1: bool, second_1: bool) -> i32 {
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

@compute @workgroup_size(32, 1, 1)
fn subtract_round_zero(@builtin(local_invocation_id) threadIdx: vec3<u32>, @builtin(workgroup_id) blockIdx: vec3<u32>) {
    var cursor: i32;
    var local: bool;
    var local_1: bool;
    var local_2: f32;

    let index = (threadIdx.x + (blockIdx.x * 32u));
    if (index >= 4096u) {
        return;
    }
    let base = (4u + (index * 10u));
    let _e18 = input[u32((index * 2u))];
    let first_2 = bitcast<f32>(_e18);
    let _e26 = input[u32(((index * 2u) + 1u))];
    let second_2 = bitcast<f32>(_e26);
    let _e32 = gen__naga_fadd_rz(bitcast<u32>(first_2), (bitcast<u32>(second_2) ^ 2147483648u));
    output[base] = bitcast<u32>(bitcast<f32>(_e32));
    let _e37 = subtract_value(first_2, second_2);
    output[u32((base + 1u))] = bitcast<u32>(_e37);
    cursor = 0i;
    let _e47 = cursor;
    cursor = (_e47 + 1i);
    let _e54 = input[u32(((index * 2u) + u32(_e47)))];
    let _e58 = cursor;
    cursor = (_e58 + 1i);
    let _e65 = input[u32(((index * 2u) + u32(_e58)))];
    let _e67 = subtract_value(bitcast<f32>(_e54), bitcast<f32>(_e65));
    output[u32((base + 2u))] = bitcast<u32>(_e67);
    local = false;
    if false {
        let _e75 = cursor;
        cursor = (_e75 + 1i);
        let _e83 = gen__naga_fadd_rz(bitcast<u32>(f32(_e75)), (bitcast<u32>(first_2) ^ 2147483648u));
        let _e86 = gen__naga_fabsf(bitcast<u32>(bitcast<f32>(_e83)));
        local = (_e86 != 0u);
    }
    local_1 = true;
    if true {
    } else {
        let _e91 = cursor;
        cursor = (_e91 + 1i);
        let _e99 = gen__naga_fadd_rz(bitcast<u32>(first_2), (bitcast<u32>(f32(_e91)) ^ 2147483648u));
        let _e102 = gen__naga_fabsf(bitcast<u32>(bitcast<f32>(_e99)));
        local_1 = (_e102 != 0u);
    }
    let _e105 = cursor;
    output[u32((base + 3u))] = u32(_e105);
    let _e119 = gen__naga_fadd_rz(bitcast<u32>(-(0f)), (bitcast<u32>(-(0f)) ^ 2147483648u));
    output[u32((base + 4u))] = bitcast<u32>(bitcast<f32>(_e119));
    let _e133 = gen__naga_fadd_rz(bitcast<u32>(-(0f)), (bitcast<u32>(0f) ^ 2147483648u));
    output[u32((base + 5u))] = bitcast<u32>(bitcast<f32>(_e133));
    let _e144 = subtract_value(f32(1i), f32(2u));
    output[u32((base + 6u))] = bitcast<u32>(_e144);
    let _e152 = _fsub_rz(true, false);
    output[u32((base + 7u))] = u32(_e152);
    if true {
        let _e163 = gen__naga_fadd_rz(bitcast<u32>(first_2), (bitcast<u32>(second_2) ^ 2147483648u));
        local_2 = bitcast<f32>(_e163);
    } else {
        let _e166 = cursor;
        cursor = (_e166 + 1i);
        let _e174 = gen__naga_fadd_rz(bitcast<u32>(f32(_e166)), (bitcast<u32>(first_2) ^ 2147483648u));
        local_2 = bitcast<f32>(_e174);
    }
    let _e178 = local_2;
    output[u32((base + 8u))] = bitcast<u32>(_e178);
    let _e188 = gen__naga_fadd_rn(bitcast<u32>(first_2), (bitcast<u32>(second_2) ^ 2147483648u));
    output[u32((base + 9u))] = bitcast<u32>(bitcast<f32>(_e188));
}
