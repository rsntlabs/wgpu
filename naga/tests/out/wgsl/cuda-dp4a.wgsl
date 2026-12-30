@group(0) @binding(0)
var<storage, read_write> output: array<u32>;
@group(0) @binding(1)
var<storage> input: array<u32>;

@compute @workgroup_size(4, 1, 1)
fn dp4a(@builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var row: u32;
    var at: u32;
    var a: u32;
    var b: u32;
    var accumulator: u32;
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
            at = (1u + (_e10 * 3u));
            let _e16 = at;
            let _e18 = input[_e16];
            a = _e18;
            let _e20 = at;
            let _e25 = input[u32((_e20 + 1u))];
            b = _e25;
            let _e27 = at;
            let _e32 = input[u32((_e27 + 2u))];
            accumulator = _e32;
            let _e34 = a;
            let _e36 = b;
            let _e38 = accumulator;
            let _e43 = bitcast<u32>(dot4I8Packed(bitcast<u32>(i32(_e34)), bitcast<u32>(i32(_e36))));
            let _e44 = bitcast<u32>(i32(_e38));
            let _e48 = ((_e43 & 65535u) + (_e44 & 65535u));
            let _e61 = row;
            output[u32((4u + (_e61 * 2u)))] = u32(bitcast<i32>(((((((_e43 >> 16u) + (_e44 >> 16u)) + (_e48 >> 16u)) & 65535u) << 16u) | (_e48 & 65535u))));
            let _e69 = a;
            let _e70 = b;
            let _e71 = accumulator;
            let _e72 = dot4U8Packed(_e69, _e70);
            let _e76 = ((_e72 & 65535u) + (_e71 & 65535u));
            let _e87 = row;
            output[u32((5u + (_e87 * 2u)))] = ((((((_e72 >> 16u) + (_e71 >> 16u)) + (_e76 >> 16u)) & 65535u) << 16u) | (_e76 & 65535u));
            continuing {
                let _e94 = row;
                row = (_e94 + 4u);
            }
        }
    }
    let base = ((4u + (count * 2u)) + (lane * 10u));
    value = 1u;
    scale = u32();
    bias = u32();
    scale = 16909060u;
    bias = 2164195711u;
    let _e114 = value;
    value = (_e114 + u32(1i));
    let _e118 = scale;
    let _e120 = bias;
    scale_1 = u32();
    bias_1 = u32();
    scale_1 = 50661129u;
    bias_1 = 4261576960u;
    let _e130 = value;
    value = (_e130 + u32(1i));
    let _e134 = scale_1;
    let _e136 = bias_1;
    scale_2 = u32();
    bias_2 = u32();
    scale_2 = 17u;
    bias_2 = 0u;
    let _e146 = value;
    value = (_e146 + u32(1i));
    let _e150 = scale_2;
    let _e152 = bias_2;
    let _e156 = u32(-(i32(((_e146 * _e150) ^ _e152))));
    let _e157 = dot4U8Packed(((_e114 * _e118) ^ _e120), ((_e130 * _e134) ^ _e136));
    let _e161 = ((_e157 & 65535u) + (_e156 & 65535u));
    output[base] = ((((((_e157 >> 16u) + (_e156 >> 16u)) + (_e161 >> 16u)) & 65535u) << 16u) | (_e161 & 65535u));
    scale_3 = u32();
    bias_3 = u32();
    scale_3 = 16909060u;
    bias_3 = 2164195711u;
    let _e182 = value;
    value = (_e182 + u32(1i));
    let _e186 = scale_3;
    let _e188 = bias_3;
    scale_4 = u32();
    bias_4 = u32();
    scale_4 = 50661129u;
    bias_4 = 4261576960u;
    let _e199 = value;
    value = (_e199 + u32(1i));
    let _e203 = scale_4;
    let _e205 = bias_4;
    scale_5 = u32();
    bias_5 = u32();
    scale_5 = 17u;
    bias_5 = 0u;
    let _e216 = value;
    value = (_e216 + u32(1i));
    let _e220 = scale_5;
    let _e222 = bias_5;
    let _e229 = bitcast<u32>(dot4I8Packed(bitcast<u32>(i32(((_e182 * _e186) ^ _e188))), bitcast<u32>(i32(((_e199 * _e203) ^ _e205)))));
    let _e230 = bitcast<u32>(-(i32(((_e216 * _e220) ^ _e222))));
    let _e234 = ((_e229 & 65535u) + (_e230 & 65535u));
    output[u32((base + 1u))] = u32(bitcast<i32>(((((((_e229 >> 16u) + (_e230 >> 16u)) + (_e234 >> 16u)) & 65535u) << 16u) | (_e234 & 65535u))));
    if ((lane & 1u) == 0u) {
        let _e255 = value;
        value = (_e255 + u32(1i));
        let _e259 = value;
        value = (_e259 + u32(1i));
        let _e263 = value;
        value = (_e263 + u32(1i));
        let _e267 = dot4U8Packed(_e255, _e259);
        let _e271 = ((_e267 & 65535u) + (_e263 & 65535u));
        local = ((((((_e267 >> 16u) + (_e263 >> 16u)) + (_e271 >> 16u)) & 65535u) << 16u) | (_e271 & 65535u));
    } else {
        local = 0u;
    }
    let _e285 = value;
    output[u32((base + 2u))] = _e285;
    local_1 = false;
    if false {
        let _e292 = value;
        value = (_e292 + u32(1i));
        let _e296 = value;
        value = (_e296 + u32(1i));
        let _e300 = value;
        value = (_e300 + u32(1i));
        let _e304 = dot4U8Packed(_e292, _e296);
        let _e308 = ((_e304 & 65535u) + (_e300 & 65535u));
        local_1 = (((((((_e304 >> 16u) + (_e300 >> 16u)) + (_e308 >> 16u)) & 65535u) << 16u) | (_e308 & 65535u)) != 0u);
    }
    local_2 = true;
    if true {
    } else {
        let _e323 = value;
        value = (_e323 + u32(1i));
        let _e327 = value;
        value = (_e327 + u32(1i));
        let _e331 = value;
        value = (_e331 + u32(1i));
        let _e335 = dot4U8Packed(_e323, _e327);
        let _e339 = ((_e335 & 65535u) + (_e331 & 65535u));
        local_2 = (((((((_e335 >> 16u) + (_e331 >> 16u)) + (_e339 >> 16u)) & 65535u) << 16u) | (_e339 & 65535u)) != 0u);
    }
    let _e352 = value;
    value = (_e352 + u32(1i));
    let _e356 = value;
    value = (_e356 + u32(1i));
    let _e360 = value;
    value = (_e360 + u32(1i));
    let _e364 = value;
    output[u32((base + 3u))] = _e364;
    index = 1u;
    let _e371 = index;
    index = (_e371 + u32(1i));
    let _e376 = input[_e371];
    let _e377 = index;
    index = (_e377 + u32(1i));
    let _e382 = input[_e377];
    let _e383 = index;
    index = (_e383 + u32(1i));
    let _e388 = input[_e383];
    let _e389 = dot4U8Packed(_e376, _e382);
    let _e393 = ((_e389 & 65535u) + (_e388 & 65535u));
    output[u32((base + 4u))] = ((((((_e389 >> 16u) + (_e388 >> 16u)) + (_e393 >> 16u)) & 65535u) << 16u) | (_e393 & 65535u));
    let _e408 = index;
    output[u32((base + 5u))] = _e408;
    let _e415 = dot4U8Packed(4294967295u, 4294967295u);
    let _e420 = ((_e415 & 65535u) + (4294967295u & 65535u));
    output[u32((base + 6u))] = ((((((_e415 >> 16u) + (4294967295u >> 16u)) + (_e420 >> 16u)) & 65535u) << 16u) | (_e420 & 65535u));
    let _e442 = bitcast<u32>(dot4I8Packed(bitcast<u32>(i32(2155905152u)), bitcast<u32>(i32(2155905152u))));
    let _e444 = bitcast<u32>(2147483647i);
    let _e448 = ((_e442 & 65535u) + (_e444 & 65535u));
    output[u32((base + 7u))] = u32(bitcast<i32>(((((((_e442 >> 16u) + (_e444 >> 16u)) + (_e448 >> 16u)) & 65535u) << 16u) | (_e448 & 65535u))));
    let _e476 = bitcast<u32>(dot4I8Packed(bitcast<u32>(i32(2155905152u)), bitcast<u32>(i32(2139062143u))));
    let _e477 = bitcast<u32>((-(2147483647i) - 1i));
    let _e481 = ((_e476 & 65535u) + (_e477 & 65535u));
    output[u32((base + 8u))] = u32(bitcast<i32>(((((((_e476 >> 16u) + (_e477 >> 16u)) + (_e481 >> 16u)) & 65535u) << 16u) | (_e481 & 65535u))));
    let _e500 = dot4U8Packed(16843009u, 16843009u);
    let _e505 = ((_e500 & 65535u) + (65535u & 65535u));
    output[u32((base + 9u))] = ((((((_e500 >> 16u) + (65535u >> 16u)) + (_e505 >> 16u)) & 65535u) << 16u) | (_e505 & 65535u));
}
