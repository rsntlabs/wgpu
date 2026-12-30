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

fn rounded_even(value: f32) -> f32 {
    let _e2 = gen__naga_rintf(bitcast<u32>(value));
    return bitcast<f32>(_e2);
}

fn rintf(value_1: bool) -> i32 {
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
fn nearest_even(@builtin(local_invocation_id) threadIdx: vec3<u32>, @builtin(workgroup_id) blockIdx: vec3<u32>) {
    var cursor: i32;
    var local: bool;
    var local_1: bool;
    var local_2: f32;

    let index = (threadIdx.x + (blockIdx.x * 32u));
    if (index >= 4096u) {
        return;
    }
    let base = (4u + (index * 14u));
    let _e15 = input[index];
    let value_2 = bitcast<f32>(_e15);
    let _e18 = gen__naga_rintf(bitcast<u32>(value_2));
    output[base] = bitcast<u32>(bitcast<f32>(_e18));
    let _e23 = rounded_even(value_2);
    output[u32((base + 1u))] = bitcast<u32>(_e23);
    cursor = 0i;
    let _e31 = cursor;
    cursor = (_e31 + 1i);
    let _e38 = input[u32((index + u32(_e31)))];
    let _e40 = rounded_even(bitcast<f32>(_e38));
    output[u32((base + 2u))] = bitcast<u32>(_e40);
    local = false;
    if false {
        let _e48 = cursor;
        cursor = (_e48 + 1i);
        let _e53 = gen__naga_rintf(bitcast<u32>(f32(_e48)));
        let _e56 = gen__naga_fabsf(bitcast<u32>(bitcast<f32>(_e53)));
        local = (_e56 != 0u);
    }
    local_1 = true;
    if true {
    } else {
        let _e61 = cursor;
        cursor = (_e61 + 1i);
        let _e66 = gen__naga_rintf(bitcast<u32>(f32(_e61)));
        let _e69 = gen__naga_fabsf(bitcast<u32>(bitcast<f32>(_e66)));
        local_1 = (_e69 != 0u);
    }
    let _e72 = cursor;
    output[u32((base + 3u))] = u32(_e72);
    let _e81 = gen__naga_rintf(bitcast<u32>(-(0.5f)));
    output[u32((base + 4u))] = bitcast<u32>(bitcast<f32>(_e81));
    let _e90 = gen__naga_rintf(bitcast<u32>(0.5f));
    output[u32((base + 5u))] = bitcast<u32>(bitcast<f32>(_e90));
    let _e99 = gen__naga_rintf(bitcast<u32>(2.5f));
    output[u32((base + 6u))] = bitcast<u32>(bitcast<f32>(_e99));
    let _e108 = gen__naga_roundf(bitcast<u32>(2.5f));
    output[u32((base + 7u))] = bitcast<u32>(bitcast<f32>(_e108));
    let _e118 = gen__naga_rintf(bitcast<u32>(-(2.5f)));
    output[u32((base + 8u))] = bitcast<u32>(bitcast<f32>(_e118));
    let _e128 = gen__naga_roundf(bitcast<u32>(-(2.5f)));
    output[u32((base + 9u))] = bitcast<u32>(bitcast<f32>(_e128));
    let _e137 = rounded_even(f32(3u));
    output[u32((base + 10u))] = bitcast<u32>(_e137);
    let _e144 = rintf(true);
    output[u32((base + 11u))] = u32(_e144);
    if true {
        let _e152 = gen__naga_rintf(bitcast<u32>(value_2));
        let _e155 = gen__naga_rintf(bitcast<u32>(bitcast<f32>(_e152)));
        local_2 = bitcast<f32>(_e155);
    } else {
        let _e158 = cursor;
        cursor = (_e158 + 1i);
        let _e163 = gen__naga_rintf(bitcast<u32>(f32(_e158)));
        local_2 = bitcast<f32>(_e163);
    }
    let _e167 = local_2;
    output[u32((base + 12u))] = bitcast<u32>(_e167);
    let _e173 = cursor;
    output[u32((base + 13u))] = u32(_e173);
}
