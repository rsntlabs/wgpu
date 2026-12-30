@group(0) @binding(0)
var<storage, read_write> output: array<u32>;
@group(0) @binding(1)
var<storage> input: array<u32>;

@compute @workgroup_size(64, 1, 1)
fn packed_half_sums(@builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var row: u32;
    var a: u32;
    var b: u32;
    var value: u32;
    var local: u32;
    var local_1: bool;
    var local_2: bool;
    var index: u32;
    var scale: u32;
    var bias: u32;
    var scale_1: u32;
    var bias_1: u32;
    var scale_2: u32;
    var bias_2: u32;
    var scale_3: u32;
    var bias_3: u32;

    let lane = threadIdx.x;
    let count = input[u32(0i)];
    {
        row = lane;
        loop {
            let _e8 = row;
            if (_e8 < count) {
            } else {
                break;
            }
            let _e10 = row;
            let _e17 = input[u32((1u + (_e10 * 2u)))];
            a = _e17;
            let _e19 = row;
            let _e26 = input[u32((2u + (_e19 * 2u)))];
            b = _e26;
            let _e28 = a;
            let _e29 = b;
            let _e47 = row;
            output[u32((4u + (_e47 * 2u)))] = (((((_e28 & 65535u) + (_e29 & 65535u)) >> 1u) & 65535u) | ((((((_e28 >> 16u) & 65535u) + ((_e29 >> 16u) & 65535u)) >> 1u) & 65535u) << 16u));
            let _e55 = a;
            let _e56 = b;
            let _e94 = row;
            output[u32((5u + (_e94 * 2u)))] = (((((((_e55 & 255u) + (_e56 & 255u)) >> 1u) & 255u) | ((((((_e55 >> 8u) & 255u) + ((_e56 >> 8u) & 255u)) >> 1u) & 255u) << 8u)) | ((((((_e55 >> 16u) & 255u) + ((_e56 >> 16u) & 255u)) >> 1u) & 255u) << 16u)) | ((((((_e55 >> 24u) & 255u) + ((_e56 >> 24u) & 255u)) >> 1u) & 255u) << 24u));
            continuing {
                let _e101 = row;
                row = (_e101 + 64u);
            }
        }
    }
    let base = ((4u + (count * 2u)) + (lane * 13u));
    value = 1u;
    scale = u32();
    bias = u32();
    scale = 16909060u;
    bias = 2164195711u;
    let _e121 = value;
    value = (_e121 + u32(1i));
    let _e125 = scale;
    let _e127 = bias;
    let _e128 = ((_e121 * _e125) ^ _e127);
    scale_1 = u32();
    bias_1 = u32();
    scale_1 = 50661129u;
    bias_1 = 4261576960u;
    let _e137 = value;
    value = (_e137 + u32(1i));
    let _e141 = scale_1;
    let _e143 = bias_1;
    let _e144 = ((_e137 * _e141) ^ _e143);
    output[base] = (((((_e128 & 65535u) + (_e144 & 65535u)) >> 1u) & 65535u) | ((((((_e128 >> 16u) & 65535u) + ((_e144 >> 16u) & 65535u)) >> 1u) & 65535u) << 16u));
    scale_2 = u32();
    bias_2 = u32();
    scale_2 = 16909060u;
    bias_2 = 2164195711u;
    let _e172 = value;
    value = (_e172 + u32(1i));
    let _e176 = scale_2;
    let _e178 = bias_2;
    let _e179 = ((_e172 * _e176) ^ _e178);
    scale_3 = u32();
    bias_3 = u32();
    scale_3 = 50661129u;
    bias_3 = 4261576960u;
    let _e188 = value;
    value = (_e188 + u32(1i));
    let _e192 = scale_3;
    let _e194 = bias_3;
    let _e195 = ((_e188 * _e192) ^ _e194);
    output[u32((base + 1u))] = (((((((_e179 & 255u) + (_e195 & 255u)) >> 1u) & 255u) | ((((((_e179 >> 8u) & 255u) + ((_e195 >> 8u) & 255u)) >> 1u) & 255u) << 8u)) | ((((((_e179 >> 16u) & 255u) + ((_e195 >> 16u) & 255u)) >> 1u) & 255u) << 16u)) | ((((((_e179 >> 24u) & 255u) + ((_e195 >> 24u) & 255u)) >> 1u) & 255u) << 24u));
    let _e237 = value;
    value = (_e237 + u32(1i));
    let _e258 = (((((_e237 & 65535u) + (1u & 65535u)) >> 1u) & 65535u) | ((((((_e237 >> 16u) & 65535u) + ((1u >> 16u) & 65535u)) >> 1u) & 65535u) << 16u));
    output[u32((base + 2u))] = (((((_e258 & 65535u) + (1u & 65535u)) >> 1u) & 65535u) | ((((((_e258 >> 16u) & 65535u) + ((1u >> 16u) & 65535u)) >> 1u) & 65535u) << 16u));
    let _e281 = value;
    output[u32((base + 3u))] = _e281;
    if ((lane & 1u) == 0u) {
        let _e290 = value;
        value = (_e290 + u32(1i));
        let _e294 = value;
        value = (_e294 + u32(1i));
        local = (((((((_e290 & 255u) + (_e294 & 255u)) >> 1u) & 255u) | ((((((_e290 >> 8u) & 255u) + ((_e294 >> 8u) & 255u)) >> 1u) & 255u) << 8u)) | ((((((_e290 >> 16u) & 255u) + ((_e294 >> 16u) & 255u)) >> 1u) & 255u) << 16u)) | ((((((_e290 >> 24u) & 255u) + ((_e294 >> 24u) & 255u)) >> 1u) & 255u) << 24u));
    } else {
        local = 0u;
    }
    let _e338 = value;
    output[u32((base + 4u))] = _e338;
    local_1 = false;
    if false {
        let _e345 = value;
        value = (_e345 + u32(1i));
        let _e349 = value;
        value = (_e349 + u32(1i));
        local_1 = ((((((_e345 & 65535u) + (_e349 & 65535u)) >> 1u) & 65535u) | ((((((_e345 >> 16u) & 65535u) + ((_e349 >> 16u) & 65535u)) >> 1u) & 65535u) << 16u)) != 0u);
    }
    local_2 = true;
    if true {
    } else {
        let _e374 = value;
        value = (_e374 + u32(1i));
        let _e378 = value;
        value = (_e378 + u32(1i));
        local_2 = ((((((((_e374 & 255u) + (_e378 & 255u)) >> 1u) & 255u) | ((((((_e374 >> 8u) & 255u) + ((_e378 >> 8u) & 255u)) >> 1u) & 255u) << 8u)) | ((((((_e374 >> 16u) & 255u) + ((_e378 >> 16u) & 255u)) >> 1u) & 255u) << 16u)) | ((((((_e374 >> 24u) & 255u) + ((_e378 >> 24u) & 255u)) >> 1u) & 255u) << 24u)) != 0u);
    }
    let _e421 = value;
    value = (_e421 + u32(1i));
    let _e425 = value;
    value = (_e425 + u32(1i));
    let _e429 = value;
    output[u32((base + 5u))] = _e429;
    index = 1u;
    let _e436 = index;
    index = (_e436 + u32(1i));
    let _e441 = input[_e436];
    let _e442 = index;
    index = (_e442 + u32(1i));
    let _e447 = input[_e442];
    output[u32((base + 6u))] = (((((((_e441 & 255u) + (_e447 & 255u)) >> 1u) & 255u) | ((((((_e441 >> 8u) & 255u) + ((_e447 >> 8u) & 255u)) >> 1u) & 255u) << 8u)) | ((((((_e441 >> 16u) & 255u) + ((_e447 >> 16u) & 255u)) >> 1u) & 255u) << 16u)) | ((((((_e441 >> 24u) & 255u) + ((_e447 >> 24u) & 255u)) >> 1u) & 255u) << 24u));
    let _e489 = index;
    output[u32((base + 7u))] = _e489;
    output[u32((base + 8u))] = (((((4294967295u & 65535u) + (4294967295u & 65535u)) >> 1u) & 65535u) | ((((((4294967295u >> 16u) & 65535u) + ((4294967295u >> 16u) & 65535u)) >> 1u) & 65535u) << 16u));
    output[u32((base + 9u))] = (((((((4294967295u & 255u) + (0u & 255u)) >> 1u) & 255u) | ((((((4294967295u >> 8u) & 255u) + ((0u >> 8u) & 255u)) >> 1u) & 255u) << 8u)) | ((((((4294967295u >> 16u) & 255u) + ((0u >> 16u) & 255u)) >> 1u) & 255u) << 16u)) | ((((((4294967295u >> 24u) & 255u) + ((0u >> 24u) & 255u)) >> 1u) & 255u) << 24u));
    output[u32((base + 10u))] = (((((4294967295u & 65535u) + (0u & 65535u)) >> 1u) & 65535u) | ((((((4294967295u >> 16u) & 65535u) + ((0u >> 16u) & 65535u)) >> 1u) & 65535u) << 16u));
    output[u32((base + 11u))] = (((((((0u & 255u) + (16843009u & 255u)) >> 1u) & 255u) | ((((((0u >> 8u) & 255u) + ((16843009u >> 8u) & 255u)) >> 1u) & 255u) << 8u)) | ((((((0u >> 16u) & 255u) + ((16843009u >> 16u) & 255u)) >> 1u) & 255u) << 16u)) | ((((((0u >> 24u) & 255u) + ((16843009u >> 24u) & 255u)) >> 1u) & 255u) << 24u));
    output[u32((base + 12u))] = (((((4294901761u & 65535u) + (131071u & 65535u)) >> 1u) & 65535u) | ((((((4294901761u >> 16u) & 65535u) + ((131071u >> 16u) & 65535u)) >> 1u) & 65535u) << 16u));
}
