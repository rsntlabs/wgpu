struct type_4 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input: array<u32>;
@group(0) @binding(1)
var<storage, read_write> output: array<f32>;
@group(0) @binding(2)
var<uniform> count: type_4;

fn gen__naga_truncf(input_bits: u32) -> u32 {
    let _e4 = (input_bits & 2147483647u);
    return select(select(select((input_bits & ~(((1u << ((150u - (_e4 >> 23u)) & 31u)) - 1u))), (input_bits & 2147483648u), (_e4 < 1065353216u)), input_bits, (_e4 >= 1258291200u)), 2143289344u, (_e4 > 2139095040u));
}

fn gen__naga_fadd_rn(left_bits: u32, right_bits: u32) -> u32 {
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

@compute @workgroup_size(4, 1, 1)
fn split_parts(@builtin(local_invocation_id) threadIdx: vec3<u32>, @builtin(workgroup_id) blockIdx: vec3<u32>) {
    var local: u32;
    var alias_: f32;
    var local_1: u32;
    var local_2: u32;
    var cursor: u32;
    var counter: u32;
    var local_3: u32;
    var local_4: u32;
    var local_5: u32;
    var value: f32;

    let count_1 = count.value;
    let index = (threadIdx.x + (blockIdx.x * 4u));
    if (index >= count_1) {
        return;
    }
    let base = (4u + (index * 8u));
    let _e17 = input[index];
    let value_1 = bitcast<f32>(_e17);
    let _e19 = bitcast<u32>(value_1);
    let _e21 = (_e19 & 2147483647u);
    let _e23 = (_e19 & 2147483648u);
    let _e25 = gen__naga_truncf(bitcast<u32>(value_1));
    let _e27 = gen__naga_fadd_rn(_e19, (_e25 ^ 2147483648u));
    let _e32 = (_e21 > 2139095040u);
    let whole = bitcast<f32>(select(_e25, 2143289344u, _e32));
    output[base] = bitcast<f32>(select(select(((_e27 & 2147483647u) | _e23), _e23, (_e21 == 2139095040u)), 2143289344u, _e32));
    local = u32((base + 1u));
    let _e45 = local;
    output[_e45] = whole;
    alias_ = value_1;
    let _e48 = alias_;
    let _e49 = bitcast<u32>(_e48);
    let _e51 = (_e49 & 2147483647u);
    let _e53 = (_e49 & 2147483648u);
    let _e55 = gen__naga_truncf(bitcast<u32>(_e48));
    let _e57 = gen__naga_fadd_rn(_e49, (_e55 ^ 2147483648u));
    let _e62 = (_e51 > 2139095040u);
    alias_ = bitcast<f32>(select(_e55, 2143289344u, _e62));
    local_1 = u32((base + 2u));
    let _e73 = local_1;
    output[_e73] = bitcast<f32>(select(select(((_e57 & 2147483647u) | _e53), _e53, (_e51 == 2139095040u)), 2143289344u, _e62));
    let _e75 = alias_;
    local_2 = u32((base + 3u));
    let _e80 = local_2;
    output[_e80] = _e75;
    cursor = (base + 5u);
    counter = 0u;
    value = f32();
    value = value_1;
    let _e90 = counter;
    counter = (_e90 + u32(1i));
    let _e94 = value;
    let _e95 = cursor;
    cursor = (_e95 + u32(1i));
    let _e99 = bitcast<u32>(_e94);
    let _e101 = (_e99 & 2147483647u);
    let _e103 = (_e99 & 2147483648u);
    let _e105 = gen__naga_truncf(bitcast<u32>(_e94));
    let _e107 = gen__naga_fadd_rn(_e99, (_e105 ^ 2147483648u));
    let _e112 = (_e101 > 2139095040u);
    output[_e95] = bitcast<f32>(select(_e105, 2143289344u, _e112));
    local_3 = u32((base + 4u));
    let _e124 = local_3;
    output[_e124] = bitcast<f32>(select(select(((_e107 & 2147483647u) | _e103), _e103, (_e101 == 2139095040u)), 2143289344u, _e112));
    let _e126 = cursor;
    local_4 = u32((base + 6u));
    let _e132 = local_4;
    output[_e132] = f32(_e126);
    let _e134 = counter;
    local_5 = u32((base + 7u));
    let _e140 = local_5;
    output[_e140] = f32(_e134);
}
