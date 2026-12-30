@group(0) @binding(0)
var<storage, read_write> output: array<u32>;
@group(0) @binding(1)
var<storage> input: array<u32>;

@compute @workgroup_size(4, 1, 1)
fn multiply_high(@builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var row: u32;
    var a: u32;
    var b: u32;
    var value: u32;
    var local: u32;
    var local_1: bool;
    var local_2: bool;
    var index: u32;
    var scale: u32;
    var scale_1: u32;
    var scale_2: u32;
    var scale_3: u32;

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
            let _e31 = (_e28 & 65535u);
            let _e32 = (_e29 & 65535u);
            let _e34 = (_e28 >> 16u);
            let _e35 = (_e29 >> 16u);
            let _e39 = ((_e34 * _e32) + ((_e31 * _e32) >> 16u));
            let _e48 = row;
            output[u32((4u + (_e48 * 2u)))] = (((_e34 * _e35) + (_e39 >> 16u)) + (((_e31 * _e35) + (_e39 & 65535u)) >> 16u));
            let _e56 = a;
            let _e57 = i32(_e56);
            let _e58 = b;
            let _e59 = i32(_e58);
            let _e61 = (_e57 & 65535i);
            let _e62 = (_e59 & 65535i);
            let _e64 = (_e57 >> 16u);
            let _e65 = (_e59 >> 16u);
            let _e72 = ((_e64 * _e62) + i32(((u32(_e61) * u32(_e62)) >> 16u)));
            let _e82 = row;
            output[u32((5u + (_e82 * 2u)))] = u32((((_e64 * _e65) + (_e72 >> 16u)) + (((_e61 * _e65) + (_e72 & 65535i)) >> 16u)));
            continuing {
                let _e89 = row;
                row = (_e89 + 4u);
            }
        }
    }
    let base = ((4u + (count * 2u)) + (lane * 10u));
    value = 1u;
    scale = u32();
    scale = 1073741825u;
    let _e105 = value;
    value = (_e105 + u32(1i));
    let _e109 = scale;
    let _e110 = (_e105 * _e109);
    scale_1 = u32();
    scale_1 = 536870915u;
    let _e115 = value;
    value = (_e115 + u32(1i));
    let _e119 = scale_1;
    let _e120 = (_e115 * _e119);
    let _e122 = (_e110 & 65535u);
    let _e123 = (_e120 & 65535u);
    let _e125 = (_e110 >> 16u);
    let _e126 = (_e120 >> 16u);
    let _e130 = ((_e125 * _e123) + ((_e122 * _e123) >> 16u));
    output[base] = (((_e125 * _e126) + (_e130 >> 16u)) + (((_e122 * _e126) + (_e130 & 65535u)) >> 16u));
    scale_2 = u32();
    scale_2 = 1073741825u;
    let _e145 = value;
    value = (_e145 + u32(1i));
    let _e149 = scale_2;
    let _e151 = i32((_e145 * _e149));
    scale_3 = u32();
    scale_3 = 536870915u;
    let _e156 = value;
    value = (_e156 + u32(1i));
    let _e160 = scale_3;
    let _e162 = i32((_e156 * _e160));
    let _e164 = (_e151 & 65535i);
    let _e165 = (_e162 & 65535i);
    let _e167 = (_e151 >> 16u);
    let _e168 = (_e162 >> 16u);
    let _e175 = ((_e167 * _e165) + i32(((u32(_e164) * u32(_e165)) >> 16u)));
    output[u32((base + 1u))] = u32((((_e167 * _e168) + (_e175 >> 16u)) + (((_e164 * _e168) + (_e175 & 65535i)) >> 16u)));
    if ((lane & 1u) == 0u) {
        let _e193 = value;
        value = (_e193 + u32(1i));
        let _e197 = value;
        value = (_e197 + u32(1i));
        let _e202 = (_e193 & 65535u);
        let _e203 = (_e197 & 65535u);
        let _e205 = (_e193 >> 16u);
        let _e206 = (_e197 >> 16u);
        let _e210 = ((_e205 * _e203) + ((_e202 * _e203) >> 16u));
        local = (((_e205 * _e206) + (_e210 >> 16u)) + (((_e202 * _e206) + (_e210 & 65535u)) >> 16u));
    } else {
        local = 0u;
    }
    let _e222 = value;
    output[u32((base + 2u))] = _e222;
    local_1 = false;
    if false {
        let _e229 = value;
        value = (_e229 + u32(1i));
        let _e233 = i32(_e229);
        let _e234 = value;
        value = (_e234 + u32(1i));
        let _e238 = i32(_e234);
        let _e240 = (_e233 & 65535i);
        let _e241 = (_e238 & 65535i);
        let _e243 = (_e233 >> 16u);
        let _e244 = (_e238 >> 16u);
        let _e251 = ((_e243 * _e241) + i32(((u32(_e240) * u32(_e241)) >> 16u)));
        local_1 = ((((_e243 * _e244) + (_e251 >> 16u)) + (((_e240 * _e244) + (_e251 & 65535i)) >> 16u)) != 0i);
    }
    local_2 = true;
    if true {
    } else {
        let _e264 = value;
        value = (_e264 + u32(1i));
        let _e268 = value;
        value = (_e268 + u32(1i));
        let _e273 = (_e264 & 65535u);
        let _e274 = (_e268 & 65535u);
        let _e276 = (_e264 >> 16u);
        let _e277 = (_e268 >> 16u);
        let _e281 = ((_e276 * _e274) + ((_e273 * _e274) >> 16u));
        local_2 = ((((_e276 * _e277) + (_e281 >> 16u)) + (((_e273 * _e277) + (_e281 & 65535u)) >> 16u)) != 0u);
    }
    let _e292 = value;
    value = (_e292 + u32(1i));
    let _e296 = value;
    value = (_e296 + u32(1i));
    let _e300 = value;
    output[u32((base + 3u))] = _e300;
    index = 1u;
    let _e307 = index;
    index = (_e307 + u32(1i));
    let _e312 = input[_e307];
    let _e313 = index;
    index = (_e313 + u32(1i));
    let _e318 = input[_e313];
    let _e320 = (_e312 & 65535u);
    let _e321 = (_e318 & 65535u);
    let _e323 = (_e312 >> 16u);
    let _e324 = (_e318 >> 16u);
    let _e328 = ((_e323 * _e321) + ((_e320 * _e321) >> 16u));
    output[u32((base + 4u))] = (((_e323 * _e324) + (_e328 >> 16u)) + (((_e320 * _e324) + (_e328 & 65535u)) >> 16u));
    let _e341 = index;
    output[u32((base + 5u))] = _e341;
    let _e347 = -(1i);
    let _e349 = (_e347 & 65535i);
    let _e351 = (1i & 65535i);
    let _e353 = (_e347 >> 16u);
    let _e354 = (1i >> 16u);
    let _e361 = ((_e353 * _e351) + i32(((u32(_e349) * u32(_e351)) >> 16u)));
    output[u32((base + 6u))] = u32((((_e353 * _e354) + (_e361 >> 16u)) + (((_e349 * _e354) + (_e361 & 65535i)) >> 16u)));
    let _e378 = (-(2147483647i) - 1i);
    let _e382 = (-(2147483647i) - 1i);
    let _e384 = (_e378 & 65535i);
    let _e385 = (_e382 & 65535i);
    let _e387 = (_e378 >> 16u);
    let _e388 = (_e382 >> 16u);
    let _e395 = ((_e387 * _e385) + i32(((u32(_e384) * u32(_e385)) >> 16u)));
    output[u32((base + 7u))] = u32((((_e387 * _e388) + (_e395 >> 16u)) + (((_e384 * _e388) + (_e395 & 65535i)) >> 16u)));
    let _e411 = (4294967295u & 65535u);
    let _e413 = (4294967295u & 65535u);
    let _e415 = (4294967295u >> 16u);
    let _e416 = (4294967295u >> 16u);
    let _e420 = ((_e415 * _e413) + ((_e411 * _e413) >> 16u));
    output[u32((base + 8u))] = (((_e415 * _e416) + (_e420 >> 16u)) + (((_e411 * _e416) + (_e420 & 65535u)) >> 16u));
    let _e435 = u32(-(1i));
    let _e437 = (_e435 & 65535u);
    let _e439 = (2u & 65535u);
    let _e441 = (_e435 >> 16u);
    let _e442 = (2u >> 16u);
    let _e446 = ((_e441 * _e439) + ((_e437 * _e439) >> 16u));
    output[u32((base + 9u))] = (((_e441 * _e442) + (_e446 >> 16u)) + (((_e437 * _e442) + (_e446 & 65535u)) >> 16u));
}
