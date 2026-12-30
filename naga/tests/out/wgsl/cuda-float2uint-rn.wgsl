struct type_4 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input: array<u32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u32>;
@group(0) @binding(2)
var<uniform> count: type_4;

fn forward(value: f32) -> f32 {
    return value;
}

fn gen__naga_rintf(input_bits: u32) -> u32 {
    let _e5 = (input_bits & 2147483647u);
    let _e13 = (1u << ((150u - (_e5 >> 23u)) & 31u));
    let _e14 = (_e13 - 1u);
    let _e15 = (input_bits & _e14);
    let _e18 = (input_bits & ~(_e14));
    let _e20 = (_e13 >> 1u);
    return select(select(select(select(_e18, (_e18 + _e13), (((_e15 > _e20) || ((_e15 == _e20) && ((_e18 & _e13) != 0u))) && (_e15 != 0u))), select(((input_bits & 2147483648u) | (select(0u, 1u, (_e5 > 1056964608u)) * 1065353216u)), input_bits, (_e5 == 0u)), (_e5 < 1065353216u)), input_bits, (_e5 >= 1258291200u)), 2143289344u, (_e5 > 2139095040u));
}

@compute @workgroup_size(4, 1, 1)
fn convert_values(@builtin(local_invocation_id) threadIdx: vec3<u32>, @builtin(workgroup_id) blockIdx: vec3<u32>) {
    var counter: u32;
    var local: u32;
    var local_1: i32;
    var extra: i32;

    let count_1 = count.value;
    let index = (threadIdx.x + (blockIdx.x * 4u));
    if (index >= count_1) {
        return;
    }
    let base = (4u + (index * 8u));
    let _e17 = input[index];
    let value_1 = bitcast<f32>(_e17);
    counter = 0u;
    let _e22 = gen__naga_rintf(bitcast<u32>(value_1));
    output[base] = u32(bitcast<f32>(_e22));
    let _e27 = forward(value_1);
    let _e29 = gen__naga_rintf(bitcast<u32>(_e27));
    output[u32((base + 1u))] = u32(bitcast<f32>(_e29));
    let _e36 = counter;
    counter = (_e36 + u32(1i));
    let _e41 = gen__naga_rintf(bitcast<u32>(value_1));
    output[u32((base + 2u))] = u32(bitcast<f32>(_e41));
    let _e48 = counter;
    output[u32((base + 3u))] = u32(i32(_e48));
    if ((index & 1u) != 0u) {
        let _e59 = counter;
        counter = (_e59 + u32(1i));
        let _e64 = gen__naga_rintf(bitcast<u32>(value_1));
        local = u32(bitcast<f32>(_e64));
    } else {
        let _e68 = counter;
        counter = (_e68 + u32(1i));
        let _e73 = gen__naga_rintf(bitcast<u32>(value_1));
        local = u32(bitcast<f32>(_e73));
    }
    let _e78 = local;
    output[u32((base + 4u))] = _e78;
    let _e83 = counter;
    output[u32((base + 5u))] = u32(i32(_e83));
    let _e93 = gen__naga_rintf(bitcast<u32>(f32(16777217u)));
    output[u32((base + 6u))] = u32(bitcast<f32>(_e93));
    local_1 = 7i;
    extra = i32();
    extra = 3i;
    let _e106 = local_1;
    let _e107 = extra;
    output[u32((base + 7u))] = u32((_e106 + _e107));
}
