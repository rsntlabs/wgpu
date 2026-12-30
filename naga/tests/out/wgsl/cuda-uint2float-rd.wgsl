struct type_2 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input: array<u32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u32>;
@group(0) @binding(2)
var<uniform> count: type_2;

fn forward(value: u32) -> u32 {
    return value;
}

@compute @workgroup_size(4, 1, 1)
fn convert_values(@builtin(local_invocation_id) threadIdx: vec3<u32>, @builtin(workgroup_id) blockIdx: vec3<u32>) {
    var counter: u32;
    var local: u32;

    let count_1 = count.value;
    let index = (threadIdx.x + (blockIdx.x * 4u));
    if (index >= count_1) {
        return;
    }
    let base = (4u + (index * 10u));
    let value_1 = input[index];
    counter = 0u;
    let _e24 = (31u - countLeadingZeros((value_1 | 1u)));
    let _e26 = min(_e24, 23u);
    output[base] = bitcast<u32>(bitcast<f32>(select(0u, (((_e24 + 127u) << 23u) | (((value_1 << (23u - _e26)) >> (_e24 - _e26)) & 8388607u)), (value_1 != 0u))));
    let _e44 = forward(value_1);
    let _e49 = (31u - countLeadingZeros((_e44 | 1u)));
    let _e51 = min(_e49, 23u);
    output[u32((base + 1u))] = bitcast<u32>(bitcast<f32>(select(0u, (((_e49 + 127u) << 23u) | (((_e44 << (23u - _e51)) >> (_e49 - _e51)) & 8388607u)), (_e44 != 0u))));
    let _e71 = counter;
    counter = (_e71 + u32(1i));
    let _e79 = (31u - countLeadingZeros((value_1 | 1u)));
    let _e81 = min(_e79, 23u);
    output[u32((base + 2u))] = bitcast<u32>(bitcast<f32>(select(0u, (((_e79 + 127u) << 23u) | (((value_1 << (23u - _e81)) >> (_e79 - _e81)) & 8388607u)), (value_1 != 0u))));
    let _e101 = counter;
    output[u32((base + 3u))] = _e101;
    if ((index & 1u) != 0u) {
        let _e110 = counter;
        counter = (_e110 + u32(1i));
        let _e118 = (31u - countLeadingZeros((value_1 | 1u)));
        let _e120 = min(_e118, 23u);
        local = bitcast<u32>(bitcast<f32>(select(0u, (((_e118 + 127u) << 23u) | (((value_1 << (23u - _e120)) >> (_e118 - _e120)) & 8388607u)), (value_1 != 0u))));
    } else {
        let _e137 = counter;
        counter = (_e137 + u32(1i));
        let _e145 = (31u - countLeadingZeros((value_1 | 1u)));
        let _e147 = min(_e145, 23u);
        local = bitcast<u32>(bitcast<f32>(select(0u, (((_e145 + 127u) << 23u) | (((value_1 << (23u - _e147)) >> (_e145 - _e147)) & 8388607u)), (value_1 != 0u))));
    }
    let _e165 = local;
    output[u32((base + 4u))] = _e165;
    let _e170 = counter;
    output[u32((base + 5u))] = _e170;
    let _e177 = u32(-(1i));
    let _e182 = (31u - countLeadingZeros((_e177 | 1u)));
    let _e184 = min(_e182, 23u);
    output[u32((base + 6u))] = bitcast<u32>(bitcast<f32>(select(0u, (((_e182 + 127u) << 23u) | (((_e177 << (23u - _e184)) >> (_e182 - _e184)) & 8388607u)), (_e177 != 0u))));
    let _e205 = u32(3.5f);
    let _e210 = (31u - countLeadingZeros((_e205 | 1u)));
    let _e212 = min(_e210, 23u);
    output[u32((base + 7u))] = bitcast<u32>(bitcast<f32>(select(0u, (((_e210 + 127u) << 23u) | (((_e205 << (23u - _e212)) >> (_e210 - _e212)) & 8388607u)), (_e205 != 0u))));
    let _e236 = (31u - countLeadingZeros((value_1 | 1u)));
    let _e238 = min(_e236, 23u);
    let _e240 = (_e236 - _e238);
    output[u32((base + 8u))] = bitcast<u32>(bitcast<f32>(select(0u, ((((_e236 + 127u) << 23u) | (((value_1 << (23u - _e238)) >> _e240) & 8388607u)) + select(0u, 1u, ((value_1 & ((1u << _e240) - 1u)) != 0u))), (value_1 != 0u))));
    let _e268 = (31u - countLeadingZeros((value_1 | 1u)));
    let _e270 = min(_e268, 23u);
    let _e272 = (_e268 - _e270);
    let _e274 = ((value_1 << (23u - _e270)) >> _e272);
    let _e281 = (1u << _e272);
    output[u32((base + 9u))] = bitcast<u32>(bitcast<f32>(select(0u, ((((_e268 + 127u) << 23u) | (_e274 & 8388607u)) + select(0u, 1u, ((((value_1 & (_e281 - 1u)) << 1u) | (_e274 & 1u)) > _e281))), (value_1 != 0u))));
}
