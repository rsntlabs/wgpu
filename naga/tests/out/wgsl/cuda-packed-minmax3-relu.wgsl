struct type_2 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input: array<u32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u32>;
@group(0) @binding(2)
var<uniform> count: type_2;

fn maximum(a: u32, b: u32, c: u32) -> u32 {
    return (((max(max(max(((a & 65535u) ^ 32768u), ((b & 65535u) ^ 32768u)), ((c & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(max(max((((a >> 16u) & 65535u) ^ 32768u), (((b >> 16u) & 65535u) ^ 32768u)), (((c >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
}

fn minimum(a_1: u32, b_1: u32, c_1: u32) -> u32 {
    return (((max(min(min(((a_1 & 65535u) ^ 32768u), ((b_1 & 65535u) ^ 32768u)), ((c_1 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(min(min((((a_1 >> 16u) & 65535u) ^ 32768u), (((b_1 >> 16u) & 65535u) ^ 32768u)), (((c_1 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
}

@compute @workgroup_size(4, 1, 1)
fn select_relu(@builtin(local_invocation_id) threadIdx: vec3<u32>, @builtin(workgroup_id) blockIdx: vec3<u32>) {
    var local: u32;
    var local_1: u32;
    var local_2: u32;
    var local_3: u32;
    var local_4: u32;
    var local_5: u32;
    var counter: u32;
    var local_6: u32;
    var local_7: u32;
    var local_8: u32;
    var local_9: u32;
    var local_10: u32;
    var local_11: u32;
    var local_12: u32;
    var local_13: u32;
    var local_14: u32;
    var local_15: u32;
    var cursor: u32;
    var local_16: u32;
    var local_17: u32;
    var local_18: u32;
    var local_19: u32;
    var local_20: bool;

    let count_1 = count.value;
    let index = (threadIdx.x + (blockIdx.x * 4u));
    if (index >= count_1) {
        return;
    }
    let base = (4u + (index * 12u));
    local = u32((index * 3u));
    let _e19 = local;
    let a_2 = input[_e19];
    local_1 = u32(((index * 3u) + 1u));
    let _e29 = local_1;
    let b_2 = input[_e29];
    local_2 = u32(((index * 3u) + 2u));
    let _e38 = local_2;
    let c_2 = input[_e38];
    output[base] = (((max(max(max(((a_2 & 65535u) ^ 32768u), ((b_2 & 65535u) ^ 32768u)), ((c_2 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(max(max((((a_2 >> 16u) & 65535u) ^ 32768u), (((b_2 >> 16u) & 65535u) ^ 32768u)), (((c_2 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
    local_3 = u32((base + 1u));
    let _e107 = local_3;
    output[_e107] = (((max(min(min(((a_2 & 65535u) ^ 32768u), ((b_2 & 65535u) ^ 32768u)), ((c_2 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(min(min((((a_2 >> 16u) & 65535u) ^ 32768u), (((b_2 >> 16u) & 65535u) ^ 32768u)), (((c_2 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
    let _e109 = maximum(a_2, b_2, c_2);
    local_4 = u32((base + 2u));
    let _e114 = local_4;
    output[_e114] = _e109;
    let _e116 = minimum(a_2, b_2, c_2);
    local_5 = u32((base + 3u));
    let _e121 = local_5;
    output[_e121] = _e116;
    counter = 0u;
    let _e125 = counter;
    counter = (_e125 + u32(1i));
    local_7 = (((_e125 * 3u) + 1u) * 65537u);
    let _e136 = local_7;
    let _e137 = counter;
    counter = (_e137 + u32(1i));
    local_8 = ((10u - (_e137 * 2u)) * 65537u);
    let _e148 = local_8;
    let _e149 = counter;
    counter = (_e149 + u32(1i));
    local_9 = (((_e149 * 5u) + 2u) * 65537u);
    let _e160 = local_9;
    local_6 = u32((base + 4u));
    let _e195 = local_6;
    output[_e195] = (((max(max(max(((_e136 & 65535u) ^ 32768u), ((_e148 & 65535u) ^ 32768u)), ((_e160 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(max(max((((_e136 >> 16u) & 65535u) ^ 32768u), (((_e148 >> 16u) & 65535u) ^ 32768u)), (((_e160 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
    let _e197 = counter;
    local_10 = u32((base + 6u));
    let _e202 = local_10;
    output[_e202] = _e197;
    counter = 0u;
    let _e205 = counter;
    counter = (_e205 + u32(1i));
    local_12 = (((_e205 * 3u) + 1u) * 65537u);
    let _e216 = local_12;
    let _e217 = counter;
    counter = (_e217 + u32(1i));
    local_13 = ((10u - (_e217 * 2u)) * 65537u);
    let _e228 = local_13;
    let _e229 = counter;
    counter = (_e229 + u32(1i));
    local_14 = (((_e229 * 5u) + 2u) * 65537u);
    let _e240 = local_14;
    local_11 = u32((base + 5u));
    let _e275 = local_11;
    output[_e275] = (((max(min(min(((_e216 & 65535u) ^ 32768u), ((_e228 & 65535u) ^ 32768u)), ((_e240 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(min(min((((_e216 >> 16u) & 65535u) ^ 32768u), (((_e228 >> 16u) & 65535u) ^ 32768u)), (((_e240 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
    let _e277 = counter;
    local_15 = u32((base + 7u));
    let _e282 = local_15;
    output[_e282] = _e277;
    cursor = (index * 3u);
    let _e287 = cursor;
    cursor = (_e287 + u32(1i));
    let _e292 = input[_e287];
    let _e293 = cursor;
    cursor = (_e293 + u32(1i));
    let _e298 = input[_e293];
    let _e299 = cursor;
    cursor = (_e299 + u32(1i));
    let _e304 = input[_e299];
    local_16 = u32((base + 8u));
    let _e339 = local_16;
    output[_e339] = (((max(max(max(((_e292 & 65535u) ^ 32768u), ((_e298 & 65535u) ^ 32768u)), ((_e304 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(max(max((((_e292 >> 16u) & 65535u) ^ 32768u), (((_e298 >> 16u) & 65535u) ^ 32768u)), (((_e304 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
    cursor = (index * 3u);
    let _e343 = cursor;
    cursor = (_e343 + u32(1i));
    let _e348 = input[_e343];
    let _e349 = cursor;
    cursor = (_e349 + u32(1i));
    let _e354 = input[_e349];
    let _e355 = cursor;
    cursor = (_e355 + u32(1i));
    let _e360 = input[_e355];
    local_17 = u32((base + 9u));
    let _e395 = local_17;
    output[_e395] = (((max(min(min(((_e348 & 65535u) ^ 32768u), ((_e354 & 65535u) ^ 32768u)), ((_e360 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(min(min((((_e348 >> 16u) & 65535u) ^ 32768u), (((_e354 >> 16u) & 65535u) ^ 32768u)), (((_e360 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
    let _e397 = cursor;
    local_18 = u32((base + 10u));
    let _e402 = local_18;
    output[_e402] = _e397;
    let _e438 = ((((max(min(min(((4294967295u & 65535u) ^ 32768u), ((196611u & 65535u) ^ 32768u)), ((458759u & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(min(min((((4294967295u >> 16u) & 65535u) ^ 32768u), (((196611u >> 16u) & 65535u) ^ 32768u)), (((458759u >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u)) == 0u);
    local_20 = _e438;
    if _e438 {
        local_20 = ((((max(max(max(((4294967295u & 65535u) ^ 32768u), ((196611u & 65535u) ^ 32768u)), ((458759u & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(max(max((((4294967295u >> 16u) & 65535u) ^ 32768u), (((196611u >> 16u) & 65535u) ^ 32768u)), (((458759u >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u)) == 458759u);
    }
    let _e475 = local_20;
    local_19 = u32((base + 11u));
    let _e481 = local_19;
    output[_e481] = u32(_e475);
}
