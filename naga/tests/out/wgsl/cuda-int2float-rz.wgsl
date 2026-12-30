struct type_4 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input: array<i32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u32>;
@group(0) @binding(2)
var<uniform> count: type_4;

fn forward(value: i32) -> i32 {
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
    let base = (4u + (index * 8u));
    let value_1 = input[index];
    counter = 0u;
    let _e20 = bitcast<u32>(value_1);
    let _e22 = (_e20 >> 31u);
    let _e28 = ((_e20 ^ select(0u, 4294967295u, (_e22 != 0u))) + _e22);
    let _e32 = (31u - countLeadingZeros((_e28 | 1u)));
    let _e34 = min(_e32, 23u);
    output[base] = bitcast<u32>(bitcast<f32>(select(0u, ((_e22 << 31u) | (((_e32 + 127u) << 23u) | (((_e28 << (23u - _e34)) >> (_e32 - _e34)) & 8388607u))), (_e28 != 0u))));
    let _e53 = forward(value_1);
    let _e54 = bitcast<u32>(_e53);
    let _e56 = (_e54 >> 31u);
    let _e62 = ((_e54 ^ select(0u, 4294967295u, (_e56 != 0u))) + _e56);
    let _e66 = (31u - countLeadingZeros((_e62 | 1u)));
    let _e68 = min(_e66, 23u);
    output[u32((base + 1u))] = bitcast<u32>(bitcast<f32>(select(0u, ((_e56 << 31u) | (((_e66 + 127u) << 23u) | (((_e62 << (23u - _e68)) >> (_e66 - _e68)) & 8388607u))), (_e62 != 0u))));
    let _e89 = counter;
    counter = (_e89 + u32(1i));
    let _e93 = bitcast<u32>(value_1);
    let _e95 = (_e93 >> 31u);
    let _e101 = ((_e93 ^ select(0u, 4294967295u, (_e95 != 0u))) + _e95);
    let _e105 = (31u - countLeadingZeros((_e101 | 1u)));
    let _e107 = min(_e105, 23u);
    output[u32((base + 2u))] = bitcast<u32>(bitcast<f32>(select(0u, ((_e95 << 31u) | (((_e105 + 127u) << 23u) | (((_e101 << (23u - _e107)) >> (_e105 - _e107)) & 8388607u))), (_e101 != 0u))));
    let _e128 = counter;
    output[u32((base + 3u))] = _e128;
    if ((index & 1u) != 0u) {
        let _e137 = counter;
        counter = (_e137 + u32(1i));
        let _e141 = bitcast<u32>(value_1);
        let _e143 = (_e141 >> 31u);
        let _e149 = ((_e141 ^ select(0u, 4294967295u, (_e143 != 0u))) + _e143);
        let _e153 = (31u - countLeadingZeros((_e149 | 1u)));
        let _e155 = min(_e153, 23u);
        local = bitcast<u32>(bitcast<f32>(select(0u, ((_e143 << 31u) | (((_e153 + 127u) << 23u) | (((_e149 << (23u - _e155)) >> (_e153 - _e155)) & 8388607u))), (_e149 != 0u))));
    } else {
        let _e173 = counter;
        counter = (_e173 + u32(1i));
        let _e177 = bitcast<u32>(value_1);
        let _e179 = (_e177 >> 31u);
        let _e185 = ((_e177 ^ select(0u, 4294967295u, (_e179 != 0u))) + _e179);
        let _e189 = (31u - countLeadingZeros((_e185 | 1u)));
        let _e191 = min(_e189, 23u);
        local = bitcast<u32>(bitcast<f32>(select(0u, ((_e179 << 31u) | (((_e189 + 127u) << 23u) | (((_e185 << (23u - _e191)) >> (_e189 - _e191)) & 8388607u))), (_e185 != 0u))));
    }
    let _e210 = local;
    output[u32((base + 4u))] = _e210;
    let _e215 = counter;
    output[u32((base + 5u))] = _e215;
    let _e222 = bitcast<u32>(i32(4294967295u));
    let _e224 = (_e222 >> 31u);
    let _e230 = ((_e222 ^ select(0u, 4294967295u, (_e224 != 0u))) + _e224);
    let _e234 = (31u - countLeadingZeros((_e230 | 1u)));
    let _e236 = min(_e234, 23u);
    output[u32((base + 6u))] = bitcast<u32>(bitcast<f32>(select(0u, ((_e224 << 31u) | (((_e234 + 127u) << 23u) | (((_e230 << (23u - _e236)) >> (_e234 - _e236)) & 8388607u))), (_e230 != 0u))));
    let _e260 = bitcast<u32>(i32(-(3.5f)));
    let _e262 = (_e260 >> 31u);
    let _e268 = ((_e260 ^ select(0u, 4294967295u, (_e262 != 0u))) + _e262);
    let _e272 = (31u - countLeadingZeros((_e268 | 1u)));
    let _e274 = min(_e272, 23u);
    output[u32((base + 7u))] = bitcast<u32>(bitcast<f32>(select(0u, ((_e262 << 31u) | (((_e272 + 127u) << 23u) | (((_e268 << (23u - _e274)) >> (_e272 - _e274)) & 8388607u))), (_e268 != 0u))));
}
