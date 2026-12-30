@group(0) @binding(0)
var<storage> input: array<u32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u32>;

fn gen__naga_truncf(input_bits: u32) -> u32 {
    let _e4 = (input_bits & 2147483647u);
    return select(select(select((input_bits & ~(((1u << ((150u - (_e4 >> 23u)) & 31u)) - 1u))), (input_bits & 2147483648u), (_e4 < 1065353216u)), input_bits, (_e4 >= 1258291200u)), 2143289344u, (_e4 > 2139095040u));
}

fn truncated(value: f32) -> f32 {
    let _e2 = gen__naga_truncf(bitcast<u32>(value));
    return bitcast<f32>(_e2);
}

fn truncf(value_1: bool) -> i32 {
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

@compute @workgroup_size(32, 1, 1)
fn truncations(@builtin(local_invocation_id) threadIdx: vec3<u32>, @builtin(workgroup_id) blockIdx: vec3<u32>) {
    var cursor: i32;
    var local: bool;
    var local_1: bool;
    var local_2: f32;

    let index = (threadIdx.x + (blockIdx.x * 32u));
    if (index >= 4096u) {
        return;
    }
    let base = (4u + (index * 12u));
    let _e15 = input[index];
    let value_2 = bitcast<f32>(_e15);
    let _e18 = gen__naga_truncf(bitcast<u32>(value_2));
    output[base] = bitcast<u32>(bitcast<f32>(_e18));
    let _e23 = truncated(value_2);
    output[u32((base + 1u))] = bitcast<u32>(_e23);
    cursor = 0i;
    let _e31 = cursor;
    cursor = (_e31 + 1i);
    let _e38 = input[u32((index + u32(_e31)))];
    let _e40 = truncated(bitcast<f32>(_e38));
    output[u32((base + 2u))] = bitcast<u32>(_e40);
    local = false;
    if false {
        let _e48 = cursor;
        cursor = (_e48 + 1i);
        let _e53 = gen__naga_truncf(bitcast<u32>(f32(_e48)));
        let _e56 = gen__naga_fabsf(bitcast<u32>(bitcast<f32>(_e53)));
        local = (_e56 != 0u);
    }
    local_1 = true;
    if true {
    } else {
        let _e61 = cursor;
        cursor = (_e61 + 1i);
        let _e66 = gen__naga_truncf(bitcast<u32>(f32(_e61)));
        let _e69 = gen__naga_fabsf(bitcast<u32>(bitcast<f32>(_e66)));
        local_1 = (_e69 != 0u);
    }
    let _e72 = cursor;
    output[u32((base + 3u))] = u32(_e72);
    let _e81 = gen__naga_truncf(bitcast<u32>(-(0f)));
    output[u32((base + 4u))] = bitcast<u32>(bitcast<f32>(_e81));
    let _e91 = gen__naga_truncf(bitcast<u32>(-(0.25f)));
    output[u32((base + 5u))] = bitcast<u32>(bitcast<f32>(_e91));
    let _e101 = gen__naga_truncf(bitcast<u32>(-(1.75f)));
    output[u32((base + 6u))] = bitcast<u32>(bitcast<f32>(_e101));
    let _e110 = truncated(f32(3u));
    output[u32((base + 7u))] = bitcast<u32>(_e110);
    let _e117 = truncf(true);
    output[u32((base + 8u))] = u32(_e117);
    if true {
        let _e125 = gen__naga_truncf(bitcast<u32>(value_2));
        local_2 = bitcast<f32>(_e125);
    } else {
        let _e128 = cursor;
        cursor = (_e128 + 1i);
        let _e133 = gen__naga_truncf(bitcast<u32>(f32(_e128)));
        local_2 = bitcast<f32>(_e133);
    }
    let _e137 = local_2;
    output[u32((base + 9u))] = bitcast<u32>(_e137);
    let _e144 = gen__naga_truncf(bitcast<u32>(value_2));
    let _e147 = gen__naga_truncf(bitcast<u32>(bitcast<f32>(_e144)));
    output[u32((base + 10u))] = bitcast<u32>(bitcast<f32>(_e147));
    let _e154 = cursor;
    output[u32((base + 11u))] = u32(_e154);
}
