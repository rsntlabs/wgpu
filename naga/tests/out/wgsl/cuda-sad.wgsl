@group(0) @binding(0)
var<storage, read_write> output: array<u32>;
@group(0) @binding(1)
var<storage> input: array<u32>;

@compute @workgroup_size(4, 1, 1)
fn sad(@builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var row: u32;
    var a: u32;
    var b: u32;
    var accumulator: u32;
    var value: u32;
    var local: u32;
    var local_1: bool;
    var local_2: bool;
    var index: u32;
    var scale: u32;
    var scale_1: u32;
    var scale_2: u32;
    var scale_3: u32;
    var scale_4: u32;
    var scale_5: u32;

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
            let _e17 = input[u32((1u + (_e10 * 3u)))];
            a = _e17;
            let _e19 = row;
            let _e26 = input[u32((2u + (_e19 * 3u)))];
            b = _e26;
            let _e28 = row;
            let _e35 = input[u32((3u + (_e28 * 3u)))];
            accumulator = _e35;
            let _e37 = a;
            let _e39 = b;
            let _e41 = accumulator;
            let _e44 = (bitcast<u32>(i32(_e37)) ^ 2147483648u);
            let _e46 = (bitcast<u32>(i32(_e39)) ^ 2147483648u);
            let _e49 = (max(_e44, _e46) - min(_e44, _e46));
            let _e53 = ((_e49 & 65535u) + (_e41 & 65535u));
            let _e64 = row;
            output[u32((4u + (_e64 * 2u)))] = ((((((_e49 >> 16u) + (_e41 >> 16u)) + (_e53 >> 16u)) & 65535u) << 16u) | (_e53 & 65535u));
            let _e72 = a;
            let _e73 = b;
            let _e74 = accumulator;
            let _e77 = (max(_e72, _e73) - min(_e72, _e73));
            let _e81 = ((_e77 & 65535u) + (_e74 & 65535u));
            let _e92 = row;
            output[u32((5u + (_e92 * 2u)))] = ((((((_e77 >> 16u) + (_e74 >> 16u)) + (_e81 >> 16u)) & 65535u) << 16u) | (_e81 & 65535u));
            continuing {
                let _e99 = row;
                row = (_e99 + 4u);
            }
        }
    }
    let base = ((4u + (count * 2u)) + (lane * 10u));
    value = 1u;
    scale = u32();
    scale = 3u;
    let _e115 = value;
    value = (_e115 + u32(1i));
    let _e119 = scale;
    scale_1 = u32();
    scale_1 = 5u;
    let _e126 = value;
    value = (_e126 + u32(1i));
    let _e130 = scale_1;
    scale_2 = u32();
    scale_2 = 7u;
    let _e137 = value;
    value = (_e137 + u32(1i));
    let _e141 = scale_2;
    let _e145 = u32(-(i32((_e137 * _e141))));
    let _e148 = (bitcast<u32>(i32((_e115 * _e119))) ^ 2147483648u);
    let _e150 = (bitcast<u32>(i32((_e126 * _e130))) ^ 2147483648u);
    let _e153 = (max(_e148, _e150) - min(_e148, _e150));
    let _e157 = ((_e153 & 65535u) + (_e145 & 65535u));
    output[base] = ((((((_e153 >> 16u) + (_e145 >> 16u)) + (_e157 >> 16u)) & 65535u) << 16u) | (_e157 & 65535u));
    scale_3 = u32();
    scale_3 = 3u;
    let _e174 = value;
    value = (_e174 + u32(1i));
    let _e178 = scale_3;
    let _e179 = (_e174 * _e178);
    scale_4 = u32();
    scale_4 = 5u;
    let _e184 = value;
    value = (_e184 + u32(1i));
    let _e188 = scale_4;
    let _e189 = (_e184 * _e188);
    scale_5 = u32();
    scale_5 = 7u;
    let _e194 = value;
    value = (_e194 + u32(1i));
    let _e198 = scale_5;
    let _e202 = u32(-(i32((_e194 * _e198))));
    let _e205 = (max(_e179, _e189) - min(_e179, _e189));
    let _e209 = ((_e205 & 65535u) + (_e202 & 65535u));
    output[u32((base + 1u))] = ((((((_e205 >> 16u) + (_e202 >> 16u)) + (_e209 >> 16u)) & 65535u) << 16u) | (_e209 & 65535u));
    if ((lane & 1u) == 0u) {
        let _e228 = value;
        value = (_e228 + u32(1i));
        let _e233 = value;
        value = (_e233 + u32(1i));
        let _e238 = value;
        value = (_e238 + u32(1i));
        let _e244 = (bitcast<u32>(i32(_e228)) ^ 2147483648u);
        let _e246 = (bitcast<u32>(i32(_e233)) ^ 2147483648u);
        let _e249 = (max(_e244, _e246) - min(_e244, _e246));
        let _e253 = ((_e249 & 65535u) + (_e238 & 65535u));
        local = ((((((_e249 >> 16u) + (_e238 >> 16u)) + (_e253 >> 16u)) & 65535u) << 16u) | (_e253 & 65535u));
    } else {
        local = 0u;
    }
    let _e267 = value;
    output[u32((base + 2u))] = _e267;
    local_1 = false;
    if false {
        let _e274 = value;
        value = (_e274 + u32(1i));
        let _e279 = value;
        value = (_e279 + u32(1i));
        let _e284 = value;
        value = (_e284 + u32(1i));
        let _e290 = (bitcast<u32>(i32(_e274)) ^ 2147483648u);
        let _e292 = (bitcast<u32>(i32(_e279)) ^ 2147483648u);
        let _e295 = (max(_e290, _e292) - min(_e290, _e292));
        let _e299 = ((_e295 & 65535u) + (_e284 & 65535u));
        local_1 = (((((((_e295 >> 16u) + (_e284 >> 16u)) + (_e299 >> 16u)) & 65535u) << 16u) | (_e299 & 65535u)) != 0u);
    }
    local_2 = true;
    if true {
    } else {
        let _e314 = value;
        value = (_e314 + u32(1i));
        let _e318 = value;
        value = (_e318 + u32(1i));
        let _e322 = value;
        value = (_e322 + u32(1i));
        let _e328 = (max(_e314, _e318) - min(_e314, _e318));
        let _e332 = ((_e328 & 65535u) + (_e322 & 65535u));
        local_2 = (((((((_e328 >> 16u) + (_e322 >> 16u)) + (_e332 >> 16u)) & 65535u) << 16u) | (_e332 & 65535u)) != 0u);
    }
    let _e345 = value;
    value = (_e345 + u32(1i));
    let _e349 = value;
    value = (_e349 + u32(1i));
    let _e353 = value;
    value = (_e353 + u32(1i));
    let _e357 = value;
    output[u32((base + 3u))] = _e357;
    index = 1u;
    let _e364 = index;
    index = (_e364 + u32(1i));
    let _e369 = input[_e364];
    let _e370 = index;
    index = (_e370 + u32(1i));
    let _e375 = input[_e370];
    let _e376 = index;
    index = (_e376 + u32(1i));
    let _e381 = input[_e376];
    let _e384 = (max(_e369, _e375) - min(_e369, _e375));
    let _e388 = ((_e384 & 65535u) + (_e381 & 65535u));
    output[u32((base + 4u))] = ((((((_e384 >> 16u) + (_e381 >> 16u)) + (_e388 >> 16u)) & 65535u) << 16u) | (_e388 & 65535u));
    let _e403 = index;
    output[u32((base + 5u))] = _e403;
    let _e414 = (bitcast<u32>((-(2147483647i) - 1i)) ^ 2147483648u);
    let _e417 = (bitcast<u32>(2147483647i) ^ 2147483648u);
    let _e420 = (max(_e414, _e417) - min(_e414, _e417));
    let _e425 = ((_e420 & 65535u) + (1u & 65535u));
    output[u32((base + 6u))] = ((((((_e420 >> 16u) + (1u >> 16u)) + (_e425 >> 16u)) & 65535u) << 16u) | (_e425 & 65535u));
    let _e444 = (bitcast<u32>(-(1i)) ^ 2147483648u);
    let _e447 = (bitcast<u32>(0i) ^ 2147483648u);
    let _e450 = (max(_e444, _e447) - min(_e444, _e447));
    let _e455 = ((_e450 & 65535u) + (4294967295u & 65535u));
    output[u32((base + 7u))] = ((((((_e450 >> 16u) + (4294967295u >> 16u)) + (_e455 >> 16u)) & 65535u) << 16u) | (_e455 & 65535u));
    let _e474 = (max(0u, 4294967295u) - min(0u, 4294967295u));
    let _e479 = ((_e474 & 65535u) + (4294967295u & 65535u));
    output[u32((base + 8u))] = ((((((_e474 >> 16u) + (4294967295u >> 16u)) + (_e479 >> 16u)) & 65535u) << 16u) | (_e479 & 65535u));
    let _e500 = (bitcast<u32>(i32(4294967295u)) ^ 2147483648u);
    let _e502 = (bitcast<u32>(i32(0u)) ^ 2147483648u);
    let _e505 = (max(_e500, _e502) - min(_e500, _e502));
    let _e510 = ((_e505 & 65535u) + (0u & 65535u));
    output[u32((base + 9u))] = ((((((_e505 >> 16u) + (0u >> 16u)) + (_e510 >> 16u)) & 65535u) << 16u) | (_e510 & 65535u));
}
