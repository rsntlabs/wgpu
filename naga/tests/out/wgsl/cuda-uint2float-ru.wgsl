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
    let _e28 = (_e24 - _e26);
    output[base] = bitcast<u32>(bitcast<f32>(select(0u, ((((_e24 + 127u) << 23u) | (((value_1 << (23u - _e26)) >> _e28) & 8388607u)) + select(0u, 1u, ((value_1 & ((1u << _e28) - 1u)) != 0u))), (value_1 != 0u))));
    let _e50 = forward(value_1);
    let _e55 = (31u - countLeadingZeros((_e50 | 1u)));
    let _e57 = min(_e55, 23u);
    let _e59 = (_e55 - _e57);
    output[u32((base + 1u))] = bitcast<u32>(bitcast<f32>(select(0u, ((((_e55 + 127u) << 23u) | (((_e50 << (23u - _e57)) >> _e59) & 8388607u)) + select(0u, 1u, ((_e50 & ((1u << _e59) - 1u)) != 0u))), (_e50 != 0u))));
    let _e83 = counter;
    counter = (_e83 + u32(1i));
    let _e91 = (31u - countLeadingZeros((value_1 | 1u)));
    let _e93 = min(_e91, 23u);
    let _e95 = (_e91 - _e93);
    output[u32((base + 2u))] = bitcast<u32>(bitcast<f32>(select(0u, ((((_e91 + 127u) << 23u) | (((value_1 << (23u - _e93)) >> _e95) & 8388607u)) + select(0u, 1u, ((value_1 & ((1u << _e95) - 1u)) != 0u))), (value_1 != 0u))));
    let _e119 = counter;
    output[u32((base + 3u))] = _e119;
    if ((index & 1u) != 0u) {
        let _e128 = counter;
        counter = (_e128 + u32(1i));
        let _e136 = (31u - countLeadingZeros((value_1 | 1u)));
        let _e138 = min(_e136, 23u);
        let _e140 = (_e136 - _e138);
        local = bitcast<u32>(bitcast<f32>(select(0u, ((((_e136 + 127u) << 23u) | (((value_1 << (23u - _e138)) >> _e140) & 8388607u)) + select(0u, 1u, ((value_1 & ((1u << _e140) - 1u)) != 0u))), (value_1 != 0u))));
    } else {
        let _e161 = counter;
        counter = (_e161 + u32(1i));
        let _e169 = (31u - countLeadingZeros((value_1 | 1u)));
        let _e171 = min(_e169, 23u);
        let _e173 = (_e169 - _e171);
        local = bitcast<u32>(bitcast<f32>(select(0u, ((((_e169 + 127u) << 23u) | (((value_1 << (23u - _e171)) >> _e173) & 8388607u)) + select(0u, 1u, ((value_1 & ((1u << _e173) - 1u)) != 0u))), (value_1 != 0u))));
    }
    let _e195 = local;
    output[u32((base + 4u))] = _e195;
    let _e200 = counter;
    output[u32((base + 5u))] = _e200;
    let _e207 = u32(-(1i));
    let _e212 = (31u - countLeadingZeros((_e207 | 1u)));
    let _e214 = min(_e212, 23u);
    let _e216 = (_e212 - _e214);
    output[u32((base + 6u))] = bitcast<u32>(bitcast<f32>(select(0u, ((((_e212 + 127u) << 23u) | (((_e207 << (23u - _e214)) >> _e216) & 8388607u)) + select(0u, 1u, ((_e207 & ((1u << _e216) - 1u)) != 0u))), (_e207 != 0u))));
    let _e241 = u32(3.5f);
    let _e246 = (31u - countLeadingZeros((_e241 | 1u)));
    let _e248 = min(_e246, 23u);
    let _e250 = (_e246 - _e248);
    output[u32((base + 7u))] = bitcast<u32>(bitcast<f32>(select(0u, ((((_e246 + 127u) << 23u) | (((_e241 << (23u - _e248)) >> _e250) & 8388607u)) + select(0u, 1u, ((_e241 & ((1u << _e250) - 1u)) != 0u))), (_e241 != 0u))));
    let _e278 = (31u - countLeadingZeros((value_1 | 1u)));
    let _e280 = min(_e278, 23u);
    output[u32((base + 8u))] = bitcast<u32>(bitcast<f32>(select(0u, (((_e278 + 127u) << 23u) | (((value_1 << (23u - _e280)) >> (_e278 - _e280)) & 8388607u)), (value_1 != 0u))));
    let _e304 = (31u - countLeadingZeros((value_1 | 1u)));
    let _e306 = min(_e304, 23u);
    let _e308 = (_e304 - _e306);
    let _e310 = ((value_1 << (23u - _e306)) >> _e308);
    let _e317 = (1u << _e308);
    output[u32((base + 9u))] = bitcast<u32>(bitcast<f32>(select(0u, ((((_e304 + 127u) << 23u) | (_e310 & 8388607u)) + select(0u, 1u, ((((value_1 & (_e317 - 1u)) << 1u) | (_e310 & 1u)) > _e317))), (value_1 != 0u))));
}
