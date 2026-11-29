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
    return max(bitcast<i32>(((((((_e3 >> 16u) + (_e4 >> 16u)) + (_e8 >> 16u)) & 65535u) << 16u) | (_e8 & 65535u))), c);
}

fn minimum(a_1: i32, b_1: i32, c_1: i32) -> i32 {
    let _e3 = bitcast<u32>(a_1);
    let _e4 = bitcast<u32>(b_1);
    let _e8 = ((_e3 & 65535u) + (_e4 & 65535u));
    return min(bitcast<i32>(((((((_e3 >> 16u) + (_e4 >> 16u)) + (_e8 >> 16u)) & 65535u) << 16u) | (_e8 & 65535u))), c_1);
}

@compute @workgroup_size(4, 1, 1)
fn select_add_minmax(@builtin(local_invocation_id) threadIdx: vec3<u32>, @builtin(workgroup_id) blockIdx: vec3<u32>) {
    var local: u32;
    var local_1: u32;
    var local_2: u32;
    var local_3: u32;
    var local_4: u32;
    var local_5: u32;
    var counter: u32;
    var local_6: u32;
    var local_7: i32;
    var local_8: i32;
    var local_9: i32;
    var local_10: u32;
    var local_11: u32;
    var local_12: i32;
    var local_13: i32;
    var local_14: i32;
    var local_15: u32;
    var cursor: u32;
    var local_16: u32;
    var local_17: u32;
    var local_18: u32;
    var local_19: u32;
    var local_20: u32;
    var local_21: u32;
    var local_22: u32;
    var local_23: u32;
    var local_24: bool;

    let count_1 = count.value;
    let index = (threadIdx.x + (blockIdx.x * 4u));
    if (index >= count_1) {
        return;
    }
    let base = (4u + (index * 16u));
    local = u32((index * 3u));
    let _e19 = local;
    let a_2 = input[_e19];
    local_1 = u32(((index * 3u) + 1u));
    let _e29 = local_1;
    let b_2 = input[_e29];
    local_2 = u32(((index * 3u) + 2u));
    let _e38 = local_2;
    let c_2 = input[_e38];
    let _e41 = bitcast<u32>(a_2);
    let _e42 = bitcast<u32>(b_2);
    let _e46 = ((_e41 & 65535u) + (_e42 & 65535u));
    output[base] = u32(max(bitcast<i32>(((((((_e41 >> 16u) + (_e42 >> 16u)) + (_e46 >> 16u)) & 65535u) << 16u) | (_e46 & 65535u))), c_2));
    let _e62 = bitcast<u32>(a_2);
    let _e63 = bitcast<u32>(b_2);
    let _e67 = ((_e62 & 65535u) + (_e63 & 65535u));
    local_3 = u32((base + 1u));
    let _e85 = local_3;
    output[_e85] = u32(min(bitcast<i32>(((((((_e62 >> 16u) + (_e63 >> 16u)) + (_e67 >> 16u)) & 65535u) << 16u) | (_e67 & 65535u))), c_2));
    let _e87 = maximum(a_2, b_2, c_2);
    local_4 = u32((base + 2u));
    let _e93 = local_4;
    output[_e93] = u32(_e87);
    let _e95 = minimum(a_2, b_2, c_2);
    local_5 = u32((base + 3u));
    let _e101 = local_5;
    output[_e101] = u32(_e95);
    counter = 0u;
    let _e105 = counter;
    counter = (_e105 + u32(1i));
    local_7 = ((i32(_e105) * 3i) - 11i);
    let _e115 = local_7;
    let _e118 = counter;
    counter = (_e118 + u32(1i));
    local_8 = (-(2i) - (i32(_e118) * 2i));
    let _e127 = local_8;
    let _e128 = counter;
    counter = (_e128 + u32(1i));
    local_9 = ((i32(_e128) * 5i) - 12i);
    let _e138 = local_9;
    let _e139 = bitcast<u32>(_e115);
    let _e140 = bitcast<u32>(_e127);
    let _e144 = ((_e139 & 65535u) + (_e140 & 65535u));
    local_6 = u32((base + 4u));
    let _e162 = local_6;
    output[_e162] = u32(max(bitcast<i32>(((((((_e139 >> 16u) + (_e140 >> 16u)) + (_e144 >> 16u)) & 65535u) << 16u) | (_e144 & 65535u))), _e138));
    let _e164 = counter;
    local_10 = u32((base + 6u));
    let _e169 = local_10;
    output[_e169] = _e164;
    counter = 0u;
    let _e172 = counter;
    counter = (_e172 + u32(1i));
    local_12 = ((i32(_e172) * 3i) - 11i);
    let _e182 = local_12;
    let _e185 = counter;
    counter = (_e185 + u32(1i));
    local_13 = (-(2i) - (i32(_e185) * 2i));
    let _e194 = local_13;
    let _e195 = counter;
    counter = (_e195 + u32(1i));
    local_14 = ((i32(_e195) * 5i) - 12i);
    let _e205 = local_14;
    let _e206 = bitcast<u32>(_e182);
    let _e207 = bitcast<u32>(_e194);
    let _e211 = ((_e206 & 65535u) + (_e207 & 65535u));
    local_11 = u32((base + 5u));
    let _e229 = local_11;
    output[_e229] = u32(min(bitcast<i32>(((((((_e206 >> 16u) + (_e207 >> 16u)) + (_e211 >> 16u)) & 65535u) << 16u) | (_e211 & 65535u))), _e205));
    let _e231 = counter;
    local_15 = u32((base + 7u));
    let _e236 = local_15;
    output[_e236] = _e231;
    cursor = (index * 3u);
    let _e241 = cursor;
    cursor = (_e241 + u32(1i));
    let _e246 = input[_e241];
    let _e247 = cursor;
    cursor = (_e247 + u32(1i));
    let _e252 = input[_e247];
    let _e253 = cursor;
    cursor = (_e253 + u32(1i));
    let _e258 = input[_e253];
    let _e259 = bitcast<u32>(_e246);
    let _e260 = bitcast<u32>(_e252);
    let _e264 = ((_e259 & 65535u) + (_e260 & 65535u));
    local_16 = u32((base + 8u));
    let _e282 = local_16;
    output[_e282] = u32(max(bitcast<i32>(((((((_e259 >> 16u) + (_e260 >> 16u)) + (_e264 >> 16u)) & 65535u) << 16u) | (_e264 & 65535u))), _e258));
    cursor = (index * 3u);
    let _e286 = cursor;
    cursor = (_e286 + u32(1i));
    let _e291 = input[_e286];
    let _e292 = cursor;
    cursor = (_e292 + u32(1i));
    let _e297 = input[_e292];
    let _e298 = cursor;
    cursor = (_e298 + u32(1i));
    let _e303 = input[_e298];
    let _e304 = bitcast<u32>(_e291);
    let _e305 = bitcast<u32>(_e297);
    let _e309 = ((_e304 & 65535u) + (_e305 & 65535u));
    local_17 = u32((base + 9u));
    let _e327 = local_17;
    output[_e327] = u32(min(bitcast<i32>(((((((_e304 >> 16u) + (_e305 >> 16u)) + (_e309 >> 16u)) & 65535u) << 16u) | (_e309 & 65535u))), _e303));
    let _e329 = cursor;
    local_18 = u32((base + 10u));
    let _e334 = local_18;
    output[_e334] = _e329;
    let _e337 = bitcast<u32>(2147483647i);
    let _e339 = bitcast<u32>(1i);
    let _e343 = ((_e337 & 65535u) + (_e339 & 65535u));
    local_19 = u32((base + 12u));
    let _e362 = local_19;
    output[_e362] = u32(max(bitcast<i32>(((((((_e337 >> 16u) + (_e339 >> 16u)) + (_e343 >> 16u)) & 65535u) << 16u) | (_e343 & 65535u))), 0i));
    let _e365 = bitcast<u32>(2147483647i);
    let _e367 = bitcast<u32>(1i);
    let _e371 = ((_e365 & 65535u) + (_e367 & 65535u));
    local_20 = u32((base + 13u));
    let _e390 = local_20;
    output[_e390] = u32(min(bitcast<i32>(((((((_e365 >> 16u) + (_e367 >> 16u)) + (_e371 >> 16u)) & 65535u) << 16u) | (_e371 & 65535u))), 0i));
    let _e398 = bitcast<u32>((-(2147483647i) - 1i));
    let _e399 = bitcast<u32>(-(1i));
    let _e403 = ((_e398 & 65535u) + (_e399 & 65535u));
    local_21 = u32((base + 14u));
    let _e422 = local_21;
    output[_e422] = u32(max(bitcast<i32>(((((((_e398 >> 16u) + (_e399 >> 16u)) + (_e403 >> 16u)) & 65535u) << 16u) | (_e403 & 65535u))), 0i));
    let _e430 = bitcast<u32>((-(2147483647i) - 1i));
    let _e431 = bitcast<u32>(-(1i));
    let _e435 = ((_e430 & 65535u) + (_e431 & 65535u));
    local_22 = u32((base + 15u));
    let _e454 = local_22;
    output[_e454] = u32(min(bitcast<i32>(((((((_e430 >> 16u) + (_e431 >> 16u)) + (_e435 >> 16u)) & 65535u) << 16u) | (_e435 & 65535u))), 0i));
    let _e458 = bitcast<u32>(-(1i));
    let _e460 = bitcast<u32>(3i);
    let _e464 = ((_e458 & 65535u) + (_e460 & 65535u));
    let _e479 = (min(bitcast<i32>(((((((_e458 >> 16u) + (_e460 >> 16u)) + (_e464 >> 16u)) & 65535u) << 16u) | (_e464 & 65535u))), 7i) == 2i);
    local_24 = _e479;
    if _e479 {
        let _e483 = bitcast<u32>(-(1i));
        let _e485 = bitcast<u32>(3i);
        let _e489 = ((_e483 & 65535u) + (_e485 & 65535u));
        local_24 = (max(bitcast<i32>(((((((_e483 >> 16u) + (_e485 >> 16u)) + (_e489 >> 16u)) & 65535u) << 16u) | (_e489 & 65535u))), 7i) == 7i);
    }
    let _e505 = local_24;
    local_23 = u32((base + 11u));
    let _e511 = local_23;
    output[_e511] = u32(_e505);
}
