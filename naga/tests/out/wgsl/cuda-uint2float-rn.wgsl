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
    let base = (4u + (index * 9u));
    let value_1 = input[index];
    counter = 0u;
    let _e24 = (31u - countLeadingZeros((value_1 | 1u)));
    let _e26 = min(_e24, 23u);
    let _e28 = (_e24 - _e26);
    let _e30 = ((value_1 << (23u - _e26)) >> _e28);
    let _e37 = (1u << _e28);
    output[base] = bitcast<u32>(bitcast<f32>(select(0u, ((((_e24 + 127u) << 23u) | (_e30 & 8388607u)) + select(0u, 1u, ((((value_1 & (_e37 - 1u)) << 1u) | (_e30 & 1u)) > _e37))), (value_1 != 0u))));
    let _e53 = forward(value_1);
    let _e58 = (31u - countLeadingZeros((_e53 | 1u)));
    let _e60 = min(_e58, 23u);
    let _e62 = (_e58 - _e60);
    let _e64 = ((_e53 << (23u - _e60)) >> _e62);
    let _e71 = (1u << _e62);
    output[u32((base + 1u))] = bitcast<u32>(bitcast<f32>(select(0u, ((((_e58 + 127u) << 23u) | (_e64 & 8388607u)) + select(0u, 1u, ((((_e53 & (_e71 - 1u)) << 1u) | (_e64 & 1u)) > _e71))), (_e53 != 0u))));
    let _e89 = counter;
    counter = (_e89 + u32(1i));
    let _e97 = (31u - countLeadingZeros((value_1 | 1u)));
    let _e99 = min(_e97, 23u);
    let _e101 = (_e97 - _e99);
    let _e103 = ((value_1 << (23u - _e99)) >> _e101);
    let _e110 = (1u << _e101);
    output[u32((base + 2u))] = bitcast<u32>(bitcast<f32>(select(0u, ((((_e97 + 127u) << 23u) | (_e103 & 8388607u)) + select(0u, 1u, ((((value_1 & (_e110 - 1u)) << 1u) | (_e103 & 1u)) > _e110))), (value_1 != 0u))));
    let _e128 = counter;
    output[u32((base + 3u))] = _e128;
    if ((index & 1u) != 0u) {
        let _e137 = counter;
        counter = (_e137 + u32(1i));
        let _e145 = (31u - countLeadingZeros((value_1 | 1u)));
        let _e147 = min(_e145, 23u);
        let _e149 = (_e145 - _e147);
        let _e151 = ((value_1 << (23u - _e147)) >> _e149);
        let _e158 = (1u << _e149);
        local = bitcast<u32>(bitcast<f32>(select(0u, ((((_e145 + 127u) << 23u) | (_e151 & 8388607u)) + select(0u, 1u, ((((value_1 & (_e158 - 1u)) << 1u) | (_e151 & 1u)) > _e158))), (value_1 != 0u))));
    } else {
        let _e173 = counter;
        counter = (_e173 + u32(1i));
        let _e181 = (31u - countLeadingZeros((value_1 | 1u)));
        let _e183 = min(_e181, 23u);
        let _e185 = (_e181 - _e183);
        let _e187 = ((value_1 << (23u - _e183)) >> _e185);
        let _e194 = (1u << _e185);
        local = bitcast<u32>(bitcast<f32>(select(0u, ((((_e181 + 127u) << 23u) | (_e187 & 8388607u)) + select(0u, 1u, ((((value_1 & (_e194 - 1u)) << 1u) | (_e187 & 1u)) > _e194))), (value_1 != 0u))));
    }
    let _e210 = local;
    output[u32((base + 4u))] = _e210;
    let _e215 = counter;
    output[u32((base + 5u))] = _e215;
    let _e222 = u32(-(1i));
    let _e227 = (31u - countLeadingZeros((_e222 | 1u)));
    let _e229 = min(_e227, 23u);
    let _e231 = (_e227 - _e229);
    let _e233 = ((_e222 << (23u - _e229)) >> _e231);
    let _e240 = (1u << _e231);
    output[u32((base + 6u))] = bitcast<u32>(bitcast<f32>(select(0u, ((((_e227 + 127u) << 23u) | (_e233 & 8388607u)) + select(0u, 1u, ((((_e222 & (_e240 - 1u)) << 1u) | (_e233 & 1u)) > _e240))), (_e222 != 0u))));
    let _e259 = u32(3.5f);
    let _e264 = (31u - countLeadingZeros((_e259 | 1u)));
    let _e266 = min(_e264, 23u);
    let _e268 = (_e264 - _e266);
    let _e270 = ((_e259 << (23u - _e266)) >> _e268);
    let _e277 = (1u << _e268);
    output[u32((base + 7u))] = bitcast<u32>(bitcast<f32>(select(0u, ((((_e264 + 127u) << 23u) | (_e270 & 8388607u)) + select(0u, 1u, ((((_e259 & (_e277 - 1u)) << 1u) | (_e270 & 1u)) > _e277))), (_e259 != 0u))));
    let _e299 = (31u - countLeadingZeros((value_1 | 1u)));
    let _e301 = min(_e299, 23u);
    output[u32((base + 8u))] = bitcast<u32>(bitcast<f32>(select(0u, (((_e299 + 127u) << 23u) | (((value_1 << (23u - _e301)) >> (_e299 - _e301)) & 8388607u)), (value_1 != 0u))));
}
