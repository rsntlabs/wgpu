struct type_3 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input: array<u32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u32>;
@group(0) @binding(2)
var<uniform> count: type_3;

fn kind(value_1: f32) -> u32 {
    return 1u;
}

@compute @workgroup_size(4, 1, 1)
fn exponent_values(@builtin(local_invocation_id) threadIdx: vec3<u32>, @builtin(workgroup_id) blockIdx: vec3<u32>) {
    var counter: u32;
    var value: f32;

    let count_1 = count.value;
    let index = (threadIdx.x + (blockIdx.x * 4u));
    if (index >= count_1) {
        return;
    }
    let base = (4u + (index * 4u));
    let _e17 = input[index];
    let value_2 = bitcast<f32>(_e17);
    counter = 0u;
    let _e23 = (bitcast<u32>(value_2) & 2147483647u);
    let _e25 = (_e23 >> 23u);
    let _e38 = (_e23 > 2139095040u);
    output[base] = bitcast<u32>(bitcast<f32>(select(select(bitcast<u32>(f32(select((i32(_e25) - 127i), (-118i - i32(countLeadingZeros(_e23))), (_e25 == 0u)))), 2139095040u, (_e23 == 2139095040u)), select(4286578688u, 2143289344u, _e38), ((_e23 == 0u) || _e38))));
    value = f32();
    value = value_2;
    let _e56 = counter;
    counter = (_e56 + u32(1i));
    let _e60 = value;
    let _e63 = (bitcast<u32>(_e60) & 2147483647u);
    let _e65 = (_e63 >> 23u);
    let _e78 = (_e63 > 2139095040u);
    output[u32((base + 1u))] = bitcast<u32>(bitcast<f32>(select(select(bitcast<u32>(f32(select((i32(_e65) - 127i), (-118i - i32(countLeadingZeros(_e63))), (_e65 == 0u)))), 2139095040u, (_e63 == 2139095040u)), select(4286578688u, 2143289344u, _e78), ((_e63 == 0u) || _e78))));
    let _e95 = counter;
    output[u32((base + 2u))] = _e95;
    let _e102 = (bitcast<u32>(value_2) & 2147483647u);
    let _e104 = (_e102 >> 23u);
    let _e117 = (_e102 > 2139095040u);
    let _e129 = kind(bitcast<f32>(select(select(bitcast<u32>(f32(select((i32(_e104) - 127i), (-118i - i32(countLeadingZeros(_e102))), (_e104 == 0u)))), 2139095040u, (_e102 == 2139095040u)), select(4286578688u, 2143289344u, _e117), ((_e102 == 0u) || _e117))));
    output[u32((base + 3u))] = _e129;
}
