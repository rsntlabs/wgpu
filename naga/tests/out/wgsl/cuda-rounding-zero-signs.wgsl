@group(0) @binding(0)
var<storage> input: array<u32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u32>;

fn gen__naga_floorf(input_bits: u32) -> u32 {
    let _e5 = (input_bits & 2147483647u);
    let _e6 = (input_bits & 2147483648u);
    let _e14 = (1u << ((150u - (_e5 >> 23u)) & 31u));
    let _e15 = (_e14 - 1u);
    let _e19 = (input_bits & ~(_e15));
    return select(select(select(select(_e19, (_e19 + _e14), ((_e6 != 0u) && ((input_bits & _e15) != 0u))), select((_e6 | ((_e6 >> 31u) * 1065353216u)), input_bits, (_e5 == 0u)), (_e5 < 1065353216u)), input_bits, (_e5 >= 1258291200u)), 2143289344u, (_e5 > 2139095040u));
}

fn floor_value(value: f32) -> f32 {
    let _e2 = gen__naga_floorf(bitcast<u32>(value));
    return bitcast<f32>(_e2);
}

fn gen__naga_ceilf(input_bits_1: u32) -> u32 {
    let _e5 = (input_bits_1 & 2147483647u);
    let _e6 = (input_bits_1 & 2147483648u);
    let _e13 = (1u << ((150u - (_e5 >> 23u)) & 31u));
    let _e14 = (_e13 - 1u);
    let _e18 = (input_bits_1 & ~(_e14));
    return select(select(select(select(_e18, (_e18 + _e13), ((_e6 == 0u) && ((input_bits_1 & _e14) != 0u))), select((_e6 | ((1u - (_e6 >> 31u)) * 1065353216u)), input_bits_1, (_e5 == 0u)), (_e5 < 1065353216u)), input_bits_1, (_e5 >= 1258291200u)), 2143289344u, (_e5 > 2139095040u));
}

fn ceil_value(value_1: f32) -> f32 {
    let _e2 = gen__naga_ceilf(bitcast<u32>(value_1));
    return bitcast<f32>(_e2);
}

@compute @workgroup_size(12, 1, 1)
fn rounding_zero_signs(@builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var cursor: i32;

    let index = threadIdx.x;
    let bits = input[index];
    let base = (4u + (index * 14u));
    let _e11 = gen__naga_floorf(bitcast<u32>(bitcast<f32>(bits)));
    output[base] = bitcast<u32>(bitcast<f32>(_e11));
    let _e18 = gen__naga_ceilf(bitcast<u32>(bitcast<f32>(bits)));
    output[u32((base + 1u))] = bitcast<u32>(bitcast<f32>(_e18));
    let _e26 = floor_value(bitcast<f32>(bits));
    output[u32((base + 2u))] = bitcast<u32>(_e26);
    let _e33 = ceil_value(bitcast<f32>(bits));
    output[u32((base + 3u))] = bitcast<u32>(_e33);
    let _e41 = gen__naga_floorf(bitcast<u32>(0f));
    output[u32((base + 4u))] = bitcast<u32>(bitcast<f32>(_e41));
    let _e51 = gen__naga_floorf(bitcast<u32>(-(0f)));
    output[u32((base + 5u))] = bitcast<u32>(bitcast<f32>(_e51));
    let _e60 = gen__naga_ceilf(bitcast<u32>(0f));
    output[u32((base + 6u))] = bitcast<u32>(bitcast<f32>(_e60));
    let _e70 = gen__naga_ceilf(bitcast<u32>(-(0f)));
    output[u32((base + 7u))] = bitcast<u32>(bitcast<f32>(_e70));
    let _e79 = gen__naga_floorf(bitcast<u32>(0.25f));
    output[u32((base + 8u))] = bitcast<u32>(bitcast<f32>(_e79));
    let _e89 = gen__naga_ceilf(bitcast<u32>(-(0.25f)));
    output[u32((base + 9u))] = bitcast<u32>(bitcast<f32>(_e89));
    cursor = 0i;
    let _e98 = cursor;
    cursor = (_e98 + 1i);
    let _e105 = input[u32((index + u32(_e98)))];
    let _e107 = floor_value(bitcast<f32>(_e105));
    output[u32((base + 10u))] = bitcast<u32>(_e107);
    let _e113 = cursor;
    cursor = (_e113 + 1i);
    let _e117 = ceil_value(f32(_e113));
    output[u32((base + 11u))] = bitcast<u32>(_e117);
    let _e123 = cursor;
    output[u32((base + 12u))] = u32((_e123 - 1i));
    let _e131 = cursor;
    output[u32((base + 13u))] = u32(_e131);
}
