@group(0) @binding(0)
var<storage, read_write> output: array<u32>;
@group(0) @binding(1)
var<storage> input: array<u32>;

@compute @workgroup_size(64, 1, 1)
fn packed_arithmetic(@builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var row: u32;
    var a: u32;
    var b: u32;
    var base: u32;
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
    var scale_4: u32;
    var bias_4: u32;
    var scale_5: u32;
    var bias_5: u32;
    var scale_6: u32;
    var bias_6: u32;
    var scale_7: u32;
    var bias_7: u32;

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
            let _e28 = row;
            base = (4u + (_e28 * 4u));
            let _e34 = a;
            let _e35 = b;
            let _e50 = base;
            output[_e50] = ((((_e34 & 65535u) + (_e35 & 65535u)) & 65535u) | (((((_e34 >> 16u) & 65535u) + ((_e35 >> 16u) & 65535u)) & 65535u) << 16u));
            let _e53 = a;
            let _e54 = b;
            let _e87 = base;
            output[u32((_e87 + 1u))] = ((((((_e53 & 255u) + (_e54 & 255u)) & 255u) | (((((_e53 >> 8u) & 255u) + ((_e54 >> 8u) & 255u)) & 255u) << 8u)) | (((((_e53 >> 16u) & 255u) + ((_e54 >> 16u) & 255u)) & 255u) << 16u)) | (((((_e53 >> 24u) & 255u) + ((_e54 >> 24u) & 255u)) & 255u) << 24u));
            let _e92 = a;
            let _e93 = b;
            let _e111 = base;
            output[u32((_e111 + 2u))] = (((((_e92 & 65535u) + 65536u) - (_e93 & 65535u)) & 65535u) | ((((((_e92 >> 16u) & 65535u) + 65536u) - ((_e93 >> 16u) & 65535u)) & 65535u) << 16u));
            let _e116 = a;
            let _e117 = b;
            let _e155 = base;
            output[u32((_e155 + 3u))] = (((((((_e116 & 255u) + 256u) - (_e117 & 255u)) & 255u) | ((((((_e116 >> 8u) & 255u) + 256u) - ((_e117 >> 8u) & 255u)) & 255u) << 8u)) | ((((((_e116 >> 16u) & 255u) + 256u) - ((_e117 >> 16u) & 255u)) & 255u) << 16u)) | ((((((_e116 >> 24u) & 255u) + 256u) - ((_e117 >> 24u) & 255u)) & 255u) << 24u));
            continuing {
                let _e160 = row;
                row = (_e160 + 64u);
            }
        }
    }
    let base_1 = ((4u + (count * 4u)) + (lane * 12u));
    value = 1u;
    scale = u32();
    bias = u32();
    scale = 16909060u;
    bias = 2164195711u;
    let _e180 = value;
    value = (_e180 + u32(1i));
    let _e184 = scale;
    let _e186 = bias;
    let _e187 = ((_e180 * _e184) ^ _e186);
    scale_1 = u32();
    bias_1 = u32();
    scale_1 = 50661129u;
    bias_1 = 4261576960u;
    let _e196 = value;
    value = (_e196 + u32(1i));
    let _e200 = scale_1;
    let _e202 = bias_1;
    let _e203 = ((_e196 * _e200) ^ _e202);
    output[base_1] = ((((_e187 & 65535u) + (_e203 & 65535u)) & 65535u) | (((((_e187 >> 16u) & 65535u) + ((_e203 >> 16u) & 65535u)) & 65535u) << 16u));
    scale_2 = u32();
    bias_2 = u32();
    scale_2 = 16909060u;
    bias_2 = 2164195711u;
    let _e228 = value;
    value = (_e228 + u32(1i));
    let _e232 = scale_2;
    let _e234 = bias_2;
    let _e235 = ((_e228 * _e232) ^ _e234);
    scale_3 = u32();
    bias_3 = u32();
    scale_3 = 50661129u;
    bias_3 = 4261576960u;
    let _e244 = value;
    value = (_e244 + u32(1i));
    let _e248 = scale_3;
    let _e250 = bias_3;
    let _e251 = ((_e244 * _e248) ^ _e250);
    output[u32((base_1 + 1u))] = ((((((_e235 & 255u) + (_e251 & 255u)) & 255u) | (((((_e235 >> 8u) & 255u) + ((_e251 >> 8u) & 255u)) & 255u) << 8u)) | (((((_e235 >> 16u) & 255u) + ((_e251 >> 16u) & 255u)) & 255u) << 16u)) | (((((_e235 >> 24u) & 255u) + ((_e251 >> 24u) & 255u)) & 255u) << 24u));
    scale_4 = u32();
    bias_4 = u32();
    scale_4 = 16909060u;
    bias_4 = 2164195711u;
    let _e296 = value;
    value = (_e296 + u32(1i));
    let _e300 = scale_4;
    let _e302 = bias_4;
    let _e303 = ((_e296 * _e300) ^ _e302);
    scale_5 = u32();
    bias_5 = u32();
    scale_5 = 50661129u;
    bias_5 = 4261576960u;
    let _e312 = value;
    value = (_e312 + u32(1i));
    let _e316 = scale_5;
    let _e318 = bias_5;
    let _e319 = ((_e312 * _e316) ^ _e318);
    output[u32((base_1 + 2u))] = (((((_e303 & 65535u) + 65536u) - (_e319 & 65535u)) & 65535u) | ((((((_e303 >> 16u) & 65535u) + 65536u) - ((_e319 >> 16u) & 65535u)) & 65535u) << 16u));
    scale_6 = u32();
    bias_6 = u32();
    scale_6 = 16909060u;
    bias_6 = 2164195711u;
    let _e349 = value;
    value = (_e349 + u32(1i));
    let _e353 = scale_6;
    let _e355 = bias_6;
    let _e356 = ((_e349 * _e353) ^ _e355);
    scale_7 = u32();
    bias_7 = u32();
    scale_7 = 50661129u;
    bias_7 = 4261576960u;
    let _e365 = value;
    value = (_e365 + u32(1i));
    let _e369 = scale_7;
    let _e371 = bias_7;
    let _e372 = ((_e365 * _e369) ^ _e371);
    output[u32((base_1 + 3u))] = (((((((_e356 & 255u) + 256u) - (_e372 & 255u)) & 255u) | ((((((_e356 >> 8u) & 255u) + 256u) - ((_e372 >> 8u) & 255u)) & 255u) << 8u)) | ((((((_e356 >> 16u) & 255u) + 256u) - ((_e372 >> 16u) & 255u)) & 255u) << 16u)) | ((((((_e356 >> 24u) & 255u) + 256u) - ((_e372 >> 24u) & 255u)) & 255u) << 24u));
    if ((lane & 1u) == 0u) {
        let _e418 = value;
        value = (_e418 + u32(1i));
        let _e422 = value;
        value = (_e422 + u32(1i));
        local = ((((_e418 & 65535u) + (_e422 & 65535u)) & 65535u) | (((((_e418 >> 16u) & 65535u) + ((_e422 >> 16u) & 65535u)) & 65535u) << 16u));
    } else {
        local = 0u;
    }
    let _e443 = value;
    output[u32((base_1 + 4u))] = _e443;
    local_1 = false;
    if false {
        let _e450 = value;
        value = (_e450 + u32(1i));
        let _e454 = value;
        value = (_e454 + u32(1i));
        local_1 = ((((((_e450 & 65535u) + 65536u) - (_e454 & 65535u)) & 65535u) | ((((((_e450 >> 16u) & 65535u) + 65536u) - ((_e454 >> 16u) & 65535u)) & 65535u) << 16u)) != 0u);
    }
    local_2 = true;
    if true {
    } else {
        let _e479 = value;
        value = (_e479 + u32(1i));
        let _e483 = value;
        value = (_e483 + u32(1i));
        local_2 = (((((((_e479 & 255u) + (_e483 & 255u)) & 255u) | (((((_e479 >> 8u) & 255u) + ((_e483 >> 8u) & 255u)) & 255u) << 8u)) | (((((_e479 >> 16u) & 255u) + ((_e483 >> 16u) & 255u)) & 255u) << 16u)) | (((((_e479 >> 24u) & 255u) + ((_e483 >> 24u) & 255u)) & 255u) << 24u)) != 0u);
    }
    let _e521 = value;
    value = (_e521 + u32(1i));
    let _e525 = value;
    value = (_e525 + u32(1i));
    let _e529 = value;
    output[u32((base_1 + 5u))] = _e529;
    index = 1u;
    let _e536 = index;
    index = (_e536 + u32(1i));
    let _e541 = input[_e536];
    let _e542 = index;
    index = (_e542 + u32(1i));
    let _e547 = input[_e542];
    output[u32((base_1 + 6u))] = (((((((_e541 & 255u) + 256u) - (_e547 & 255u)) & 255u) | ((((((_e541 >> 8u) & 255u) + 256u) - ((_e547 >> 8u) & 255u)) & 255u) << 8u)) | ((((((_e541 >> 16u) & 255u) + 256u) - ((_e547 >> 16u) & 255u)) & 255u) << 16u)) | ((((((_e541 >> 24u) & 255u) + 256u) - ((_e547 >> 24u) & 255u)) & 255u) << 24u));
    let _e589 = index;
    output[u32((base_1 + 7u))] = _e589;
    output[u32((base_1 + 8u))] = ((((4294967295u & 65535u) + (65537u & 65535u)) & 65535u) | (((((4294967295u >> 16u) & 65535u) + ((65537u >> 16u) & 65535u)) & 65535u) << 16u));
    output[u32((base_1 + 9u))] = ((((((4294967295u & 255u) + (16843009u & 255u)) & 255u) | (((((4294967295u >> 8u) & 255u) + ((16843009u >> 8u) & 255u)) & 255u) << 8u)) | (((((4294967295u >> 16u) & 255u) + ((16843009u >> 16u) & 255u)) & 255u) << 16u)) | (((((4294967295u >> 24u) & 255u) + ((16843009u >> 24u) & 255u)) & 255u) << 24u));
    output[u32((base_1 + 10u))] = (((((0u & 65535u) + 65536u) - (65537u & 65535u)) & 65535u) | ((((((0u >> 16u) & 65535u) + 65536u) - ((65537u >> 16u) & 65535u)) & 65535u) << 16u));
    output[u32((base_1 + 11u))] = (((((((0u & 255u) + 256u) - (16843009u & 255u)) & 255u) | ((((((0u >> 8u) & 255u) + 256u) - ((16843009u >> 8u) & 255u)) & 255u) << 8u)) | ((((((0u >> 16u) & 255u) + 256u) - ((16843009u >> 16u) & 255u)) & 255u) << 16u)) | ((((((0u >> 24u) & 255u) + 256u) - ((16843009u >> 24u) & 255u)) & 255u) << 24u));
}
