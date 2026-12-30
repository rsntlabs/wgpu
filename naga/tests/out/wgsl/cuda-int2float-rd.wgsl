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
    let base = (4u + (index * 10u));
    let value_1 = input[index];
    counter = 0u;
    let _e20 = bitcast<u32>(value_1);
    let _e22 = (_e20 >> 31u);
    let _e28 = ((_e20 ^ select(0u, 4294967295u, (_e22 != 0u))) + _e22);
    let _e32 = (31u - countLeadingZeros((_e28 | 1u)));
    let _e34 = min(_e32, 23u);
    let _e36 = (_e32 - _e34);
    output[base] = bitcast<u32>(bitcast<f32>(select(0u, ((_e22 << 31u) | ((((_e32 + 127u) << 23u) | (((_e28 << (23u - _e34)) >> _e36) & 8388607u)) + select(0u, _e22, ((_e28 & ((1u << _e36) - 1u)) != 0u)))), (_e28 != 0u))));
    let _e59 = forward(value_1);
    let _e60 = bitcast<u32>(_e59);
    let _e62 = (_e60 >> 31u);
    let _e68 = ((_e60 ^ select(0u, 4294967295u, (_e62 != 0u))) + _e62);
    let _e72 = (31u - countLeadingZeros((_e68 | 1u)));
    let _e74 = min(_e72, 23u);
    let _e76 = (_e72 - _e74);
    output[u32((base + 1u))] = bitcast<u32>(bitcast<f32>(select(0u, ((_e62 << 31u) | ((((_e72 + 127u) << 23u) | (((_e68 << (23u - _e74)) >> _e76) & 8388607u)) + select(0u, _e62, ((_e68 & ((1u << _e76) - 1u)) != 0u)))), (_e68 != 0u))));
    let _e101 = counter;
    counter = (_e101 + u32(1i));
    let _e105 = bitcast<u32>(value_1);
    let _e107 = (_e105 >> 31u);
    let _e113 = ((_e105 ^ select(0u, 4294967295u, (_e107 != 0u))) + _e107);
    let _e117 = (31u - countLeadingZeros((_e113 | 1u)));
    let _e119 = min(_e117, 23u);
    let _e121 = (_e117 - _e119);
    output[u32((base + 2u))] = bitcast<u32>(bitcast<f32>(select(0u, ((_e107 << 31u) | ((((_e117 + 127u) << 23u) | (((_e113 << (23u - _e119)) >> _e121) & 8388607u)) + select(0u, _e107, ((_e113 & ((1u << _e121) - 1u)) != 0u)))), (_e113 != 0u))));
    let _e146 = counter;
    output[u32((base + 3u))] = _e146;
    if ((index & 1u) != 0u) {
        let _e155 = counter;
        counter = (_e155 + u32(1i));
        let _e159 = bitcast<u32>(value_1);
        let _e161 = (_e159 >> 31u);
        let _e167 = ((_e159 ^ select(0u, 4294967295u, (_e161 != 0u))) + _e161);
        let _e171 = (31u - countLeadingZeros((_e167 | 1u)));
        let _e173 = min(_e171, 23u);
        let _e175 = (_e171 - _e173);
        local = bitcast<u32>(bitcast<f32>(select(0u, ((_e161 << 31u) | ((((_e171 + 127u) << 23u) | (((_e167 << (23u - _e173)) >> _e175) & 8388607u)) + select(0u, _e161, ((_e167 & ((1u << _e175) - 1u)) != 0u)))), (_e167 != 0u))));
    } else {
        let _e197 = counter;
        counter = (_e197 + u32(1i));
        let _e201 = bitcast<u32>(value_1);
        let _e203 = (_e201 >> 31u);
        let _e209 = ((_e201 ^ select(0u, 4294967295u, (_e203 != 0u))) + _e203);
        let _e213 = (31u - countLeadingZeros((_e209 | 1u)));
        let _e215 = min(_e213, 23u);
        let _e217 = (_e213 - _e215);
        local = bitcast<u32>(bitcast<f32>(select(0u, ((_e203 << 31u) | ((((_e213 + 127u) << 23u) | (((_e209 << (23u - _e215)) >> _e217) & 8388607u)) + select(0u, _e203, ((_e209 & ((1u << _e217) - 1u)) != 0u)))), (_e209 != 0u))));
    }
    let _e240 = local;
    output[u32((base + 4u))] = _e240;
    let _e245 = counter;
    output[u32((base + 5u))] = _e245;
    let _e252 = bitcast<u32>(i32(4294967295u));
    let _e254 = (_e252 >> 31u);
    let _e260 = ((_e252 ^ select(0u, 4294967295u, (_e254 != 0u))) + _e254);
    let _e264 = (31u - countLeadingZeros((_e260 | 1u)));
    let _e266 = min(_e264, 23u);
    let _e268 = (_e264 - _e266);
    output[u32((base + 6u))] = bitcast<u32>(bitcast<f32>(select(0u, ((_e254 << 31u) | ((((_e264 + 127u) << 23u) | (((_e260 << (23u - _e266)) >> _e268) & 8388607u)) + select(0u, _e254, ((_e260 & ((1u << _e268) - 1u)) != 0u)))), (_e260 != 0u))));
    let _e296 = bitcast<u32>(i32(-(3.5f)));
    let _e298 = (_e296 >> 31u);
    let _e304 = ((_e296 ^ select(0u, 4294967295u, (_e298 != 0u))) + _e298);
    let _e308 = (31u - countLeadingZeros((_e304 | 1u)));
    let _e310 = min(_e308, 23u);
    let _e312 = (_e308 - _e310);
    output[u32((base + 7u))] = bitcast<u32>(bitcast<f32>(select(0u, ((_e298 << 31u) | ((((_e308 + 127u) << 23u) | (((_e304 << (23u - _e310)) >> _e312) & 8388607u)) + select(0u, _e298, ((_e304 & ((1u << _e312) - 1u)) != 0u)))), (_e304 != 0u))));
    let _e337 = bitcast<u32>(value_1);
    let _e339 = (_e337 >> 31u);
    let _e345 = ((_e337 ^ select(0u, 4294967295u, (_e339 != 0u))) + _e339);
    let _e349 = (31u - countLeadingZeros((_e345 | 1u)));
    let _e351 = min(_e349, 23u);
    output[u32((base + 8u))] = bitcast<u32>(bitcast<f32>(select(0u, ((_e339 << 31u) | (((_e349 + 127u) << 23u) | (((_e345 << (23u - _e351)) >> (_e349 - _e351)) & 8388607u))), (_e345 != 0u))));
    let _e372 = bitcast<u32>(value_1);
    let _e374 = (_e372 >> 31u);
    let _e380 = ((_e372 ^ select(0u, 4294967295u, (_e374 != 0u))) + _e374);
    let _e384 = (31u - countLeadingZeros((_e380 | 1u)));
    let _e386 = min(_e384, 23u);
    let _e388 = (_e384 - _e386);
    let _e390 = ((_e380 << (23u - _e386)) >> _e388);
    let _e398 = (1u << _e388);
    output[u32((base + 9u))] = bitcast<u32>(bitcast<f32>(select(0u, ((_e374 << 31u) | ((((_e384 + 127u) << 23u) | (_e390 & 8388607u)) + select(0u, 1u, ((((_e380 & (_e398 - 1u)) << 1u) | (_e390 & 1u)) > _e398)))), (_e380 != 0u))));
}
