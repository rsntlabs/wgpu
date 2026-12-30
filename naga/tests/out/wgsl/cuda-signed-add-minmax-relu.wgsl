struct type_4 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input: array<i32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u32>;
@group(0) @binding(2)
var<uniform> count: type_4;

fn maximum(a: i32, b: i32, c: i32) -> i32 {
    let _e3 = bitcast<u32>(a);
    let _e4 = bitcast<u32>(b);
    let _e8 = ((_e3 & 65535u) + (_e4 & 65535u));
    return max(max(bitcast<i32>(((((((_e3 >> 16u) + (_e4 >> 16u)) + (_e8 >> 16u)) & 65535u) << 16u) | (_e8 & 65535u))), c), 0i);
}

fn minimum(a_1: i32, b_1: i32, c_1: i32) -> i32 {
    let _e3 = bitcast<u32>(a_1);
    let _e4 = bitcast<u32>(b_1);
    let _e8 = ((_e3 & 65535u) + (_e4 & 65535u));
    return max(min(bitcast<i32>(((((((_e3 >> 16u) + (_e4 >> 16u)) + (_e8 >> 16u)) & 65535u) << 16u) | (_e8 & 65535u))), c_1), 0i);
}

@compute @workgroup_size(4, 1, 1)
fn select_add_minmax_relu(@builtin(local_invocation_id) threadIdx: vec3<u32>, @builtin(workgroup_id) blockIdx: vec3<u32>) {
    var counter: u32;
    var cursor: u32;
    var local: bool;

    let count_1 = count.value;
    let index = (threadIdx.x + (blockIdx.x * 4u));
    if (index >= count_1) {
        return;
    }
    let base = (4u + (index * 20u));
    let a_2 = input[u32((index * 3u))];
    let b_2 = input[u32(((index * 3u) + 1u))];
    let c_2 = input[u32(((index * 3u) + 2u))];
    let _e35 = bitcast<u32>(a_2);
    let _e36 = bitcast<u32>(b_2);
    let _e40 = ((_e35 & 65535u) + (_e36 & 65535u));
    output[base] = u32(max(max(bitcast<i32>(((((((_e35 >> 16u) + (_e36 >> 16u)) + (_e40 >> 16u)) & 65535u) << 16u) | (_e40 & 65535u))), c_2), 0i));
    let _e58 = bitcast<u32>(a_2);
    let _e59 = bitcast<u32>(b_2);
    let _e63 = ((_e58 & 65535u) + (_e59 & 65535u));
    output[u32((base + 1u))] = u32(max(min(bitcast<i32>(((((((_e58 >> 16u) + (_e59 >> 16u)) + (_e63 >> 16u)) & 65535u) << 16u) | (_e63 & 65535u))), c_2), 0i));
    let _e83 = maximum(a_2, b_2, c_2);
    output[u32((base + 2u))] = u32(_e83);
    let _e89 = minimum(a_2, b_2, c_2);
    output[u32((base + 3u))] = u32(_e89);
    counter = 0u;
    let _e97 = counter;
    counter = (_e97 + u32(1i));
    let _e106 = counter;
    counter = (_e106 + u32(1i));
    let _e115 = counter;
    counter = (_e115 + u32(1i));
    let _e124 = bitcast<u32>(((i32(_e97) * 3i) + 1i));
    let _e125 = bitcast<u32>((10i - (i32(_e106) * 2i)));
    let _e129 = ((_e124 & 65535u) + (_e125 & 65535u));
    output[u32((base + 4u))] = u32(max(max(bitcast<i32>(((((((_e124 >> 16u) + (_e125 >> 16u)) + (_e129 >> 16u)) & 65535u) << 16u) | (_e129 & 65535u))), ((i32(_e115) * 5i) + 2i)), 0i));
    let _e149 = counter;
    output[u32((base + 6u))] = _e149;
    counter = 0u;
    let _e155 = counter;
    counter = (_e155 + u32(1i));
    let _e164 = counter;
    counter = (_e164 + u32(1i));
    let _e173 = counter;
    counter = (_e173 + u32(1i));
    let _e182 = bitcast<u32>(((i32(_e155) * 3i) + 1i));
    let _e183 = bitcast<u32>((10i - (i32(_e164) * 2i)));
    let _e187 = ((_e182 & 65535u) + (_e183 & 65535u));
    output[u32((base + 5u))] = u32(max(min(bitcast<i32>(((((((_e182 >> 16u) + (_e183 >> 16u)) + (_e187 >> 16u)) & 65535u) << 16u) | (_e187 & 65535u))), ((i32(_e173) * 5i) + 2i)), 0i));
    let _e207 = counter;
    output[u32((base + 7u))] = _e207;
    cursor = (index * 3u);
    let _e215 = cursor;
    cursor = (_e215 + u32(1i));
    let _e220 = input[_e215];
    let _e221 = cursor;
    cursor = (_e221 + u32(1i));
    let _e226 = input[_e221];
    let _e227 = cursor;
    cursor = (_e227 + u32(1i));
    let _e232 = input[_e227];
    let _e233 = bitcast<u32>(_e220);
    let _e234 = bitcast<u32>(_e226);
    let _e238 = ((_e233 & 65535u) + (_e234 & 65535u));
    output[u32((base + 8u))] = u32(max(max(bitcast<i32>(((((((_e233 >> 16u) + (_e234 >> 16u)) + (_e238 >> 16u)) & 65535u) << 16u) | (_e238 & 65535u))), _e232), 0i));
    cursor = (index * 3u);
    let _e260 = cursor;
    cursor = (_e260 + u32(1i));
    let _e265 = input[_e260];
    let _e266 = cursor;
    cursor = (_e266 + u32(1i));
    let _e271 = input[_e266];
    let _e272 = cursor;
    cursor = (_e272 + u32(1i));
    let _e277 = input[_e272];
    let _e278 = bitcast<u32>(_e265);
    let _e279 = bitcast<u32>(_e271);
    let _e283 = ((_e278 & 65535u) + (_e279 & 65535u));
    output[u32((base + 9u))] = u32(max(min(bitcast<i32>(((((((_e278 >> 16u) + (_e279 >> 16u)) + (_e283 >> 16u)) & 65535u) << 16u) | (_e283 & 65535u))), _e277), 0i));
    let _e303 = cursor;
    output[u32((base + 10u))] = _e303;
    let _e309 = bitcast<u32>(2147483647i);
    let _e311 = bitcast<u32>(1i);
    let _e315 = ((_e309 & 65535u) + (_e311 & 65535u));
    output[u32((base + 12u))] = u32(max(max(bitcast<i32>(((((((_e309 >> 16u) + (_e311 >> 16u)) + (_e315 >> 16u)) & 65535u) << 16u) | (_e315 & 65535u))), 0i), 0i));
    let _e337 = bitcast<u32>(2147483647i);
    let _e339 = bitcast<u32>(1i);
    let _e343 = ((_e337 & 65535u) + (_e339 & 65535u));
    output[u32((base + 13u))] = u32(max(min(bitcast<i32>(((((((_e337 >> 16u) + (_e339 >> 16u)) + (_e343 >> 16u)) & 65535u) << 16u) | (_e343 & 65535u))), 0i), 0i));
    let _e370 = bitcast<u32>((-(2147483647i) - 1i));
    let _e371 = bitcast<u32>(-(1i));
    let _e375 = ((_e370 & 65535u) + (_e371 & 65535u));
    output[u32((base + 14u))] = u32(max(max(bitcast<i32>(((((((_e370 >> 16u) + (_e371 >> 16u)) + (_e375 >> 16u)) & 65535u) << 16u) | (_e375 & 65535u))), 0i), 0i));
    let _e402 = bitcast<u32>((-(2147483647i) - 1i));
    let _e403 = bitcast<u32>(-(1i));
    let _e407 = ((_e402 & 65535u) + (_e403 & 65535u));
    output[u32((base + 15u))] = u32(max(min(bitcast<i32>(((((((_e402 >> 16u) + (_e403 >> 16u)) + (_e407 >> 16u)) & 65535u) << 16u) | (_e407 & 65535u))), 0i), 0i));
    let _e431 = bitcast<u32>(3i);
    let _e432 = bitcast<u32>(-(2i));
    let _e436 = ((_e431 & 65535u) + (_e432 & 65535u));
    output[u32((base + 16u))] = u32(max(min(bitcast<i32>(((((((_e431 >> 16u) + (_e432 >> 16u)) + (_e436 >> 16u)) & 65535u) << 16u) | (_e436 & 65535u))), 9i), 0i));
    let _e461 = bitcast<u32>(-(3i));
    let _e463 = bitcast<u32>(2i);
    let _e467 = ((_e461 & 65535u) + (_e463 & 65535u));
    output[u32((base + 17u))] = u32(max(max(bitcast<i32>(((((((_e461 >> 16u) + (_e463 >> 16u)) + (_e467 >> 16u)) & 65535u) << 16u) | (_e467 & 65535u))), -(9i)), 0i));
    let _e491 = bitcast<u32>(-(3i));
    let _e493 = bitcast<u32>(2i);
    let _e497 = ((_e491 & 65535u) + (_e493 & 65535u));
    output[u32((base + 18u))] = u32(max(min(bitcast<i32>(((((((_e491 >> 16u) + (_e493 >> 16u)) + (_e497 >> 16u)) & 65535u) << 16u) | (_e497 & 65535u))), -(9i)), 0i));
    let _e525 = bitcast<u32>((-(2147483647i) - 1i));
    let _e526 = bitcast<u32>((-(2147483647i) - 1i));
    let _e530 = ((_e525 & 65535u) + (_e526 & 65535u));
    output[u32((base + 19u))] = u32(max(max(bitcast<i32>(((((((_e525 >> 16u) + (_e526 >> 16u)) + (_e530 >> 16u)) & 65535u) << 16u) | (_e530 & 65535u))), 1i), 0i));
    let _e553 = bitcast<u32>(-(1i));
    let _e555 = bitcast<u32>(3i);
    let _e559 = ((_e553 & 65535u) + (_e555 & 65535u));
    let _e576 = (max(min(bitcast<i32>(((((((_e553 >> 16u) + (_e555 >> 16u)) + (_e559 >> 16u)) & 65535u) << 16u) | (_e559 & 65535u))), 7i), 0i) == 2i);
    local = _e576;
    if _e576 {
        let _e580 = bitcast<u32>(-(1i));
        let _e582 = bitcast<u32>(3i);
        let _e586 = ((_e580 & 65535u) + (_e582 & 65535u));
        local = (max(max(bitcast<i32>(((((((_e580 >> 16u) + (_e582 >> 16u)) + (_e586 >> 16u)) & 65535u) << 16u) | (_e586 & 65535u))), 7i), 0i) == 7i);
    }
    let _e604 = local;
    output[u32((base + 11u))] = u32(_e604);
}
