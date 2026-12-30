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
    var counter: u32;
    var cursor: u32;
    var local: bool;

    let count_1 = count.value;
    let index = (threadIdx.x + (blockIdx.x * 4u));
    if (index >= count_1) {
        return;
    }
    let base = (4u + (index * 16u));
    let a_2 = input[u32((index * 3u))];
    let b_2 = input[u32(((index * 3u) + 1u))];
    let c_2 = input[u32(((index * 3u) + 2u))];
    let _e35 = bitcast<u32>(a_2);
    let _e36 = bitcast<u32>(b_2);
    let _e40 = ((_e35 & 65535u) + (_e36 & 65535u));
    output[base] = u32(max(bitcast<i32>(((((((_e35 >> 16u) + (_e36 >> 16u)) + (_e40 >> 16u)) & 65535u) << 16u) | (_e40 & 65535u))), c_2));
    let _e56 = bitcast<u32>(a_2);
    let _e57 = bitcast<u32>(b_2);
    let _e61 = ((_e56 & 65535u) + (_e57 & 65535u));
    output[u32((base + 1u))] = u32(min(bitcast<i32>(((((((_e56 >> 16u) + (_e57 >> 16u)) + (_e61 >> 16u)) & 65535u) << 16u) | (_e61 & 65535u))), c_2));
    let _e79 = maximum(a_2, b_2, c_2);
    output[u32((base + 2u))] = u32(_e79);
    let _e85 = minimum(a_2, b_2, c_2);
    output[u32((base + 3u))] = u32(_e85);
    counter = 0u;
    let _e93 = counter;
    counter = (_e93 + u32(1i));
    let _e104 = counter;
    counter = (_e104 + u32(1i));
    let _e112 = counter;
    counter = (_e112 + u32(1i));
    let _e121 = bitcast<u32>(((i32(_e93) * 3i) - 11i));
    let _e122 = bitcast<u32>((-(2i) - (i32(_e104) * 2i)));
    let _e126 = ((_e121 & 65535u) + (_e122 & 65535u));
    output[u32((base + 4u))] = u32(max(bitcast<i32>(((((((_e121 >> 16u) + (_e122 >> 16u)) + (_e126 >> 16u)) & 65535u) << 16u) | (_e126 & 65535u))), ((i32(_e112) * 5i) - 12i)));
    let _e144 = counter;
    output[u32((base + 6u))] = _e144;
    counter = 0u;
    let _e150 = counter;
    counter = (_e150 + u32(1i));
    let _e161 = counter;
    counter = (_e161 + u32(1i));
    let _e169 = counter;
    counter = (_e169 + u32(1i));
    let _e178 = bitcast<u32>(((i32(_e150) * 3i) - 11i));
    let _e179 = bitcast<u32>((-(2i) - (i32(_e161) * 2i)));
    let _e183 = ((_e178 & 65535u) + (_e179 & 65535u));
    output[u32((base + 5u))] = u32(min(bitcast<i32>(((((((_e178 >> 16u) + (_e179 >> 16u)) + (_e183 >> 16u)) & 65535u) << 16u) | (_e183 & 65535u))), ((i32(_e169) * 5i) - 12i)));
    let _e201 = counter;
    output[u32((base + 7u))] = _e201;
    cursor = (index * 3u);
    let _e209 = cursor;
    cursor = (_e209 + u32(1i));
    let _e214 = input[_e209];
    let _e215 = cursor;
    cursor = (_e215 + u32(1i));
    let _e220 = input[_e215];
    let _e221 = cursor;
    cursor = (_e221 + u32(1i));
    let _e226 = input[_e221];
    let _e227 = bitcast<u32>(_e214);
    let _e228 = bitcast<u32>(_e220);
    let _e232 = ((_e227 & 65535u) + (_e228 & 65535u));
    output[u32((base + 8u))] = u32(max(bitcast<i32>(((((((_e227 >> 16u) + (_e228 >> 16u)) + (_e232 >> 16u)) & 65535u) << 16u) | (_e232 & 65535u))), _e226));
    cursor = (index * 3u);
    let _e252 = cursor;
    cursor = (_e252 + u32(1i));
    let _e257 = input[_e252];
    let _e258 = cursor;
    cursor = (_e258 + u32(1i));
    let _e263 = input[_e258];
    let _e264 = cursor;
    cursor = (_e264 + u32(1i));
    let _e269 = input[_e264];
    let _e270 = bitcast<u32>(_e257);
    let _e271 = bitcast<u32>(_e263);
    let _e275 = ((_e270 & 65535u) + (_e271 & 65535u));
    output[u32((base + 9u))] = u32(min(bitcast<i32>(((((((_e270 >> 16u) + (_e271 >> 16u)) + (_e275 >> 16u)) & 65535u) << 16u) | (_e275 & 65535u))), _e269));
    let _e293 = cursor;
    output[u32((base + 10u))] = _e293;
    let _e299 = bitcast<u32>(2147483647i);
    let _e301 = bitcast<u32>(1i);
    let _e305 = ((_e299 & 65535u) + (_e301 & 65535u));
    output[u32((base + 12u))] = u32(max(bitcast<i32>(((((((_e299 >> 16u) + (_e301 >> 16u)) + (_e305 >> 16u)) & 65535u) << 16u) | (_e305 & 65535u))), 0i));
    let _e325 = bitcast<u32>(2147483647i);
    let _e327 = bitcast<u32>(1i);
    let _e331 = ((_e325 & 65535u) + (_e327 & 65535u));
    output[u32((base + 13u))] = u32(min(bitcast<i32>(((((((_e325 >> 16u) + (_e327 >> 16u)) + (_e331 >> 16u)) & 65535u) << 16u) | (_e331 & 65535u))), 0i));
    let _e356 = bitcast<u32>((-(2147483647i) - 1i));
    let _e357 = bitcast<u32>(-(1i));
    let _e361 = ((_e356 & 65535u) + (_e357 & 65535u));
    output[u32((base + 14u))] = u32(max(bitcast<i32>(((((((_e356 >> 16u) + (_e357 >> 16u)) + (_e361 >> 16u)) & 65535u) << 16u) | (_e361 & 65535u))), 0i));
    let _e386 = bitcast<u32>((-(2147483647i) - 1i));
    let _e387 = bitcast<u32>(-(1i));
    let _e391 = ((_e386 & 65535u) + (_e387 & 65535u));
    output[u32((base + 15u))] = u32(min(bitcast<i32>(((((((_e386 >> 16u) + (_e387 >> 16u)) + (_e391 >> 16u)) & 65535u) << 16u) | (_e391 & 65535u))), 0i));
    let _e412 = bitcast<u32>(-(1i));
    let _e414 = bitcast<u32>(3i);
    let _e418 = ((_e412 & 65535u) + (_e414 & 65535u));
    let _e433 = (min(bitcast<i32>(((((((_e412 >> 16u) + (_e414 >> 16u)) + (_e418 >> 16u)) & 65535u) << 16u) | (_e418 & 65535u))), 7i) == 2i);
    local = _e433;
    if _e433 {
        let _e437 = bitcast<u32>(-(1i));
        let _e439 = bitcast<u32>(3i);
        let _e443 = ((_e437 & 65535u) + (_e439 & 65535u));
        local = (max(bitcast<i32>(((((((_e437 >> 16u) + (_e439 >> 16u)) + (_e443 >> 16u)) & 65535u) << 16u) | (_e443 & 65535u))), 7i) == 7i);
    }
    let _e459 = local;
    output[u32((base + 11u))] = u32(_e459);
}
