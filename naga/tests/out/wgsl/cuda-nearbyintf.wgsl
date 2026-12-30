@group(0) @binding(0)
var<storage> input: array<u32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u32>;

fn gen__naga_rintf(input_bits: u32) -> u32 {
    let _e5 = (input_bits & 2147483647u);
    let _e13 = (1u << ((150u - (_e5 >> 23u)) & 31u));
    let _e14 = (_e13 - 1u);
    let _e15 = (input_bits & _e14);
    let _e18 = (input_bits & ~(_e14));
    let _e20 = (_e13 >> 1u);
    return select(select(select(select(_e18, (_e18 + _e13), (((_e15 > _e20) || ((_e15 == _e20) && ((_e18 & _e13) != 0u))) && (_e15 != 0u))), select(((input_bits & 2147483648u) | (select(0u, 1u, (_e5 > 1056964608u)) * 1065353216u)), input_bits, (_e5 == 0u)), (_e5 < 1065353216u)), input_bits, (_e5 >= 1258291200u)), 2143289344u, (_e5 > 2139095040u));
}

fn nearby_value(value: f32) -> f32 {
    let _e2 = gen__naga_rintf(bitcast<u32>(value));
    return bitcast<f32>(_e2);
}

fn nearbyintf(value_1: bool) -> i32 {
    var local_3: i32;

    if value_1 {
        local_3 = 7i;
    } else {
        local_3 = 9i;
    }
    let _e6 = local_3;
    return _e6;
}

fn gen__naga_fabsf(input_bits_1: u32) -> u32 {
    let _e2 = (input_bits_1 & 2147483647u);
    return select(_e2, 2143289344u, (_e2 > 2139095040u));
}

fn gen__naga_roundf(input_bits_2: u32) -> u32 {
    let _e5 = (input_bits_2 & 2147483647u);
    let _e6 = (input_bits_2 & 2147483648u);
    let _e13 = (1u << ((150u - (_e5 >> 23u)) & 31u));
    let _e14 = (_e13 - 1u);
    let _e15 = (input_bits_2 & _e14);
    let _e18 = (input_bits_2 & ~(_e14));
    return select(select(select(select(_e18, (_e18 + _e13), ((_e15 >= (_e13 >> 1u)) && (_e15 != 0u))), select(select(_e6, (_e6 | 1065353216u), (_e5 >= 1056964608u)), input_bits_2, (_e5 == 0u)), (_e5 < 1065353216u)), input_bits_2, (_e5 >= 1258291200u)), 2143289344u, (_e5 > 2139095040u));
}

@compute @workgroup_size(32, 1, 1)
fn nearby_integers(@builtin(local_invocation_id) threadIdx: vec3<u32>, @builtin(workgroup_id) blockIdx: vec3<u32>) {
    var cursor: i32;
    var local: bool;
    var local_1: bool;
    var local_2: f32;

    let index = (threadIdx.x + (blockIdx.x * 32u));
    if (index >= 32u) {
        return;
    }
    let base = (4u + (index * 12u));
    let _e15 = input[index];
    let value_2 = bitcast<f32>(_e15);
    let _e18 = gen__naga_rintf(bitcast<u32>(value_2));
    output[base] = bitcast<u32>(bitcast<f32>(_e18));
    let _e24 = gen__naga_rintf(bitcast<u32>(value_2));
    output[u32((base + 1u))] = bitcast<u32>(bitcast<f32>(_e24));
    let _e31 = nearby_value(value_2);
    output[u32((base + 2u))] = bitcast<u32>(_e31);
    cursor = 0i;
    let _e39 = cursor;
    cursor = (_e39 + 1i);
    let _e46 = input[u32((index + u32(_e39)))];
    let _e48 = nearby_value(bitcast<f32>(_e46));
    output[u32((base + 3u))] = bitcast<u32>(_e48);
    local = false;
    if false {
        let _e56 = cursor;
        cursor = (_e56 + 1i);
        let _e61 = gen__naga_rintf(bitcast<u32>(f32(_e56)));
        let _e64 = gen__naga_fabsf(bitcast<u32>(bitcast<f32>(_e61)));
        local = (_e64 != 0u);
    }
    local_1 = true;
    if true {
    } else {
        let _e69 = cursor;
        cursor = (_e69 + 1i);
        let _e74 = gen__naga_rintf(bitcast<u32>(f32(_e69)));
        let _e77 = gen__naga_fabsf(bitcast<u32>(bitcast<f32>(_e74)));
        local_1 = (_e77 != 0u);
    }
    let _e80 = cursor;
    output[u32((base + 4u))] = u32(_e80);
    let _e89 = gen__naga_rintf(bitcast<u32>(-(0.5f)));
    output[u32((base + 5u))] = bitcast<u32>(bitcast<f32>(_e89));
    let _e98 = gen__naga_rintf(bitcast<u32>(2.5f));
    output[u32((base + 6u))] = bitcast<u32>(bitcast<f32>(_e98));
    let _e107 = gen__naga_roundf(bitcast<u32>(2.5f));
    output[u32((base + 7u))] = bitcast<u32>(bitcast<f32>(_e107));
    let _e116 = nearby_value(f32(3u));
    output[u32((base + 8u))] = bitcast<u32>(_e116);
    let _e123 = nearbyintf(true);
    output[u32((base + 9u))] = u32(_e123);
    if true {
        let _e131 = gen__naga_rintf(bitcast<u32>(value_2));
        let _e134 = gen__naga_rintf(bitcast<u32>(bitcast<f32>(_e131)));
        local_2 = bitcast<f32>(_e134);
    } else {
        let _e137 = cursor;
        cursor = (_e137 + 1i);
        let _e142 = gen__naga_rintf(bitcast<u32>(f32(_e137)));
        local_2 = bitcast<f32>(_e142);
    }
    let _e146 = local_2;
    output[u32((base + 10u))] = bitcast<u32>(_e146);
    let _e152 = cursor;
    output[u32((base + 11u))] = u32(_e152);
}
