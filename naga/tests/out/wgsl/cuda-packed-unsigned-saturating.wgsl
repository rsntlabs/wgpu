@group(0) @binding(0)
var<storage, read_write> output: array<u32>;
@group(0) @binding(1)
var<storage> input: array<u32>;

@compute @workgroup_size(64, 1, 1)
fn packed_unsigned_saturating(@builtin(local_invocation_id) threadIdx: vec3<u32>) {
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
            let _e52 = base;
            output[_e52] = ((min(((_e34 & 65535u) + (_e35 & 65535u)), 65535u) & 65535u) | ((min((((_e34 >> 16u) & 65535u) + ((_e35 >> 16u) & 65535u)), 65535u) & 65535u) << 16u));
            let _e55 = a;
            let _e56 = b;
            let _e93 = base;
            output[u32((_e93 + 1u))] = ((((min(((_e55 & 255u) + (_e56 & 255u)), 255u) & 255u) | ((min((((_e55 >> 8u) & 255u) + ((_e56 >> 8u) & 255u)), 255u) & 255u) << 8u)) | ((min((((_e55 >> 16u) & 255u) + ((_e56 >> 16u) & 255u)), 255u) & 255u) << 16u)) | ((min((((_e55 >> 24u) & 255u) + ((_e56 >> 24u) & 255u)), 255u) & 255u) << 24u));
            let _e98 = a;
            let _e99 = b;
            let _e102 = (_e99 & 65535u);
            let _e110 = ((_e99 >> 16u) & 65535u);
            let _e116 = base;
            output[u32((_e116 + 2u))] = (((max((_e98 & 65535u), _e102) - _e102) & 65535u) | (((max(((_e98 >> 16u) & 65535u), _e110) - _e110) & 65535u) << 16u));
            let _e121 = a;
            let _e122 = b;
            let _e125 = (_e122 & 255u);
            let _e133 = ((_e122 >> 8u) & 255u);
            let _e143 = ((_e122 >> 16u) & 255u);
            let _e153 = ((_e122 >> 24u) & 255u);
            let _e159 = base;
            output[u32((_e159 + 3u))] = (((((max((_e121 & 255u), _e125) - _e125) & 255u) | (((max(((_e121 >> 8u) & 255u), _e133) - _e133) & 255u) << 8u)) | (((max(((_e121 >> 16u) & 255u), _e143) - _e143) & 255u) << 16u)) | (((max(((_e121 >> 24u) & 255u), _e153) - _e153) & 255u) << 24u));
            continuing {
                let _e164 = row;
                row = (_e164 + 64u);
            }
        }
    }
    let base_1 = ((4u + (count * 4u)) + (lane * 12u));
    value = 1u;
    scale = u32();
    bias = u32();
    scale = 16909060u;
    bias = 2164195711u;
    let _e184 = value;
    value = (_e184 + u32(1i));
    let _e188 = scale;
    let _e190 = bias;
    let _e191 = ((_e184 * _e188) ^ _e190);
    scale_1 = u32();
    bias_1 = u32();
    scale_1 = 50661129u;
    bias_1 = 4261576960u;
    let _e200 = value;
    value = (_e200 + u32(1i));
    let _e204 = scale_1;
    let _e206 = bias_1;
    let _e207 = ((_e200 * _e204) ^ _e206);
    output[base_1] = ((min(((_e191 & 65535u) + (_e207 & 65535u)), 65535u) & 65535u) | ((min((((_e191 >> 16u) & 65535u) + ((_e207 >> 16u) & 65535u)), 65535u) & 65535u) << 16u));
    scale_2 = u32();
    bias_2 = u32();
    scale_2 = 16909060u;
    bias_2 = 2164195711u;
    let _e234 = value;
    value = (_e234 + u32(1i));
    let _e238 = scale_2;
    let _e240 = bias_2;
    let _e241 = ((_e234 * _e238) ^ _e240);
    scale_3 = u32();
    bias_3 = u32();
    scale_3 = 50661129u;
    bias_3 = 4261576960u;
    let _e250 = value;
    value = (_e250 + u32(1i));
    let _e254 = scale_3;
    let _e256 = bias_3;
    let _e257 = ((_e250 * _e254) ^ _e256);
    output[u32((base_1 + 1u))] = ((((min(((_e241 & 255u) + (_e257 & 255u)), 255u) & 255u) | ((min((((_e241 >> 8u) & 255u) + ((_e257 >> 8u) & 255u)), 255u) & 255u) << 8u)) | ((min((((_e241 >> 16u) & 255u) + ((_e257 >> 16u) & 255u)), 255u) & 255u) << 16u)) | ((min((((_e241 >> 24u) & 255u) + ((_e257 >> 24u) & 255u)), 255u) & 255u) << 24u));
    scale_4 = u32();
    bias_4 = u32();
    scale_4 = 16909060u;
    bias_4 = 2164195711u;
    let _e306 = value;
    value = (_e306 + u32(1i));
    let _e310 = scale_4;
    let _e312 = bias_4;
    let _e313 = ((_e306 * _e310) ^ _e312);
    scale_5 = u32();
    bias_5 = u32();
    scale_5 = 50661129u;
    bias_5 = 4261576960u;
    let _e322 = value;
    value = (_e322 + u32(1i));
    let _e326 = scale_5;
    let _e328 = bias_5;
    let _e329 = ((_e322 * _e326) ^ _e328);
    let _e332 = (_e329 & 65535u);
    let _e340 = ((_e329 >> 16u) & 65535u);
    output[u32((base_1 + 2u))] = (((max((_e313 & 65535u), _e332) - _e332) & 65535u) | (((max(((_e313 >> 16u) & 65535u), _e340) - _e340) & 65535u) << 16u));
    scale_6 = u32();
    bias_6 = u32();
    scale_6 = 16909060u;
    bias_6 = 2164195711u;
    let _e358 = value;
    value = (_e358 + u32(1i));
    let _e362 = scale_6;
    let _e364 = bias_6;
    let _e365 = ((_e358 * _e362) ^ _e364);
    scale_7 = u32();
    bias_7 = u32();
    scale_7 = 50661129u;
    bias_7 = 4261576960u;
    let _e374 = value;
    value = (_e374 + u32(1i));
    let _e378 = scale_7;
    let _e380 = bias_7;
    let _e381 = ((_e374 * _e378) ^ _e380);
    let _e384 = (_e381 & 255u);
    let _e392 = ((_e381 >> 8u) & 255u);
    let _e402 = ((_e381 >> 16u) & 255u);
    let _e412 = ((_e381 >> 24u) & 255u);
    output[u32((base_1 + 3u))] = (((((max((_e365 & 255u), _e384) - _e384) & 255u) | (((max(((_e365 >> 8u) & 255u), _e392) - _e392) & 255u) << 8u)) | (((max(((_e365 >> 16u) & 255u), _e402) - _e402) & 255u) << 16u)) | (((max(((_e365 >> 24u) & 255u), _e412) - _e412) & 255u) << 24u));
    if ((lane & 1u) == 0u) {
        let _e426 = value;
        value = (_e426 + u32(1i));
        let _e430 = value;
        value = (_e430 + u32(1i));
        local = ((min(((_e426 & 65535u) + (_e430 & 65535u)), 65535u) & 65535u) | ((min((((_e426 >> 16u) & 65535u) + ((_e430 >> 16u) & 65535u)), 65535u) & 65535u) << 16u));
    } else {
        local = 0u;
    }
    let _e453 = value;
    output[u32((base_1 + 4u))] = _e453;
    local_1 = false;
    if false {
        let _e460 = value;
        value = (_e460 + u32(1i));
        let _e464 = value;
        value = (_e464 + u32(1i));
        let _e470 = (_e464 & 65535u);
        let _e478 = ((_e464 >> 16u) & 65535u);
        local_1 = ((((max((_e460 & 65535u), _e470) - _e470) & 65535u) | (((max(((_e460 >> 16u) & 65535u), _e478) - _e478) & 65535u) << 16u)) != 0u);
    }
    local_2 = true;
    if true {
    } else {
        let _e488 = value;
        value = (_e488 + u32(1i));
        let _e492 = value;
        value = (_e492 + u32(1i));
        local_2 = (((((min(((_e488 & 255u) + (_e492 & 255u)), 255u) & 255u) | ((min((((_e488 >> 8u) & 255u) + ((_e492 >> 8u) & 255u)), 255u) & 255u) << 8u)) | ((min((((_e488 >> 16u) & 255u) + ((_e492 >> 16u) & 255u)), 255u) & 255u) << 16u)) | ((min((((_e488 >> 24u) & 255u) + ((_e492 >> 24u) & 255u)), 255u) & 255u) << 24u)) != 0u);
    }
    let _e534 = value;
    value = (_e534 + u32(1i));
    let _e538 = value;
    value = (_e538 + u32(1i));
    let _e542 = value;
    output[u32((base_1 + 5u))] = _e542;
    index = 1u;
    let _e549 = index;
    index = (_e549 + u32(1i));
    let _e554 = input[_e549];
    let _e555 = index;
    index = (_e555 + u32(1i));
    let _e560 = input[_e555];
    let _e563 = (_e560 & 255u);
    let _e571 = ((_e560 >> 8u) & 255u);
    let _e581 = ((_e560 >> 16u) & 255u);
    let _e591 = ((_e560 >> 24u) & 255u);
    output[u32((base_1 + 6u))] = (((((max((_e554 & 255u), _e563) - _e563) & 255u) | (((max(((_e554 >> 8u) & 255u), _e571) - _e571) & 255u) << 8u)) | (((max(((_e554 >> 16u) & 255u), _e581) - _e581) & 255u) << 16u)) | (((max(((_e554 >> 24u) & 255u), _e591) - _e591) & 255u) << 24u));
    let _e601 = index;
    output[u32((base_1 + 7u))] = _e601;
    output[u32((base_1 + 8u))] = ((min(((4294967295u & 65535u) + (65537u & 65535u)), 65535u) & 65535u) | ((min((((4294967295u >> 16u) & 65535u) + ((65537u >> 16u) & 65535u)), 65535u) & 65535u) << 16u));
    output[u32((base_1 + 9u))] = ((((min(((4294967295u & 255u) + (16843009u & 255u)), 255u) & 255u) | ((min((((4294967295u >> 8u) & 255u) + ((16843009u >> 8u) & 255u)), 255u) & 255u) << 8u)) | ((min((((4294967295u >> 16u) & 255u) + ((16843009u >> 16u) & 255u)), 255u) & 255u) << 16u)) | ((min((((4294967295u >> 24u) & 255u) + ((16843009u >> 24u) & 255u)), 255u) & 255u) << 24u));
    let _e674 = (65537u & 65535u);
    let _e682 = ((65537u >> 16u) & 65535u);
    output[u32((base_1 + 10u))] = (((max((0u & 65535u), _e674) - _e674) & 65535u) | (((max(((0u >> 16u) & 65535u), _e682) - _e682) & 65535u) << 16u));
    let _e696 = (16843009u & 255u);
    let _e704 = ((16843009u >> 8u) & 255u);
    let _e714 = ((16843009u >> 16u) & 255u);
    let _e724 = ((16843009u >> 24u) & 255u);
    output[u32((base_1 + 11u))] = (((((max((0u & 255u), _e696) - _e696) & 255u) | (((max(((0u >> 8u) & 255u), _e704) - _e704) & 255u) << 8u)) | (((max(((0u >> 16u) & 255u), _e714) - _e714) & 255u) << 16u)) | (((max(((0u >> 24u) & 255u), _e724) - _e724) & 255u) << 24u));
}
