struct type_2 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input: array<u32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u32>;
@group(0) @binding(2)
var<uniform> count: type_2;

fn maximum(a: u32, b: u32) -> u32 {
    return (((max(max(((a & 65535u) ^ 32768u), ((b & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(max((((a >> 16u) & 65535u) ^ 32768u), (((b >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
}

fn minimum(a_1: u32, b_1: u32) -> u32 {
    return (((max(min(((a_1 & 65535u) ^ 32768u), ((b_1 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(min((((a_1 >> 16u) & 65535u) ^ 32768u), (((b_1 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
}

@compute @workgroup_size(4, 1, 1)
fn select_relu(@builtin(local_invocation_id) threadIdx: vec3<u32>, @builtin(workgroup_id) blockIdx: vec3<u32>) {
    var local: u32;
    var local_1: u32;
    var local_2: u32;
    var local_3: u32;
    var local_4: u32;
    var counter: u32;
    var local_5: u32;
    var local_6: u32;
    var local_7: u32;
    var local_8: u32;
    var local_9: u32;
    var local_10: u32;
    var local_11: u32;
    var local_12: u32;
    var cursor: u32;
    var local_13: u32;
    var local_14: u32;
    var local_15: u32;
    var local_16: u32;
    var local_17: bool;

    let count_1 = count.value;
    let index = (threadIdx.x + (blockIdx.x * 4u));
    if (index >= count_1) {
        return;
    }
    let base = (4u + (index * 12u));
    local = u32((index * 2u));
    let _e19 = local;
    let a_2 = input[_e19];
    local_1 = u32(((index * 2u) + 1u));
    let _e29 = local_1;
    let b_2 = input[_e29];
    output[base] = (((max(max(((a_2 & 65535u) ^ 32768u), ((b_2 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(max((((a_2 >> 16u) & 65535u) ^ 32768u), (((b_2 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
    local_2 = u32((base + 1u));
    let _e84 = local_2;
    output[_e84] = (((max(min(((a_2 & 65535u) ^ 32768u), ((b_2 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(min((((a_2 >> 16u) & 65535u) ^ 32768u), (((b_2 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
    let _e86 = maximum(a_2, b_2);
    local_3 = u32((base + 2u));
    let _e91 = local_3;
    output[_e91] = _e86;
    let _e93 = minimum(a_2, b_2);
    local_4 = u32((base + 3u));
    let _e98 = local_4;
    output[_e98] = _e93;
    counter = 0u;
    let _e102 = counter;
    counter = (_e102 + u32(1i));
    local_6 = (((_e102 * 3u) + 1u) * 65537u);
    let _e113 = local_6;
    let _e114 = counter;
    counter = (_e114 + u32(1i));
    local_7 = ((10u - (_e114 * 2u)) * 65537u);
    let _e125 = local_7;
    local_5 = u32((base + 4u));
    let _e153 = local_5;
    output[_e153] = (((max(max(((_e113 & 65535u) ^ 32768u), ((_e125 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(max((((_e113 >> 16u) & 65535u) ^ 32768u), (((_e125 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
    let _e155 = counter;
    local_8 = u32((base + 6u));
    let _e160 = local_8;
    output[_e160] = _e155;
    counter = 0u;
    let _e163 = counter;
    counter = (_e163 + u32(1i));
    local_10 = (((_e163 * 3u) + 1u) * 65537u);
    let _e174 = local_10;
    let _e175 = counter;
    counter = (_e175 + u32(1i));
    local_11 = ((10u - (_e175 * 2u)) * 65537u);
    let _e186 = local_11;
    local_9 = u32((base + 5u));
    let _e214 = local_9;
    output[_e214] = (((max(min(((_e174 & 65535u) ^ 32768u), ((_e186 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(min((((_e174 >> 16u) & 65535u) ^ 32768u), (((_e186 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
    let _e216 = counter;
    local_12 = u32((base + 7u));
    let _e221 = local_12;
    output[_e221] = _e216;
    cursor = (index * 2u);
    let _e226 = cursor;
    cursor = (_e226 + u32(1i));
    let _e231 = input[_e226];
    let _e232 = cursor;
    cursor = (_e232 + u32(1i));
    let _e237 = input[_e232];
    local_13 = u32((base + 8u));
    let _e265 = local_13;
    output[_e265] = (((max(max(((_e231 & 65535u) ^ 32768u), ((_e237 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(max((((_e231 >> 16u) & 65535u) ^ 32768u), (((_e237 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
    cursor = (index * 2u);
    let _e269 = cursor;
    cursor = (_e269 + u32(1i));
    let _e274 = input[_e269];
    let _e275 = cursor;
    cursor = (_e275 + u32(1i));
    let _e280 = input[_e275];
    local_14 = u32((base + 9u));
    let _e308 = local_14;
    output[_e308] = (((max(min(((_e274 & 65535u) ^ 32768u), ((_e280 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(min((((_e274 >> 16u) & 65535u) ^ 32768u), (((_e280 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
    let _e310 = cursor;
    local_15 = u32((base + 10u));
    let _e315 = local_15;
    output[_e315] = _e310;
    let _e343 = ((((max(min(((4294967295u & 65535u) ^ 32768u), ((458759u & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(min((((4294967295u >> 16u) & 65535u) ^ 32768u), (((458759u >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u)) == 0u);
    local_17 = _e343;
    if _e343 {
        local_17 = ((((max(max(((4294967295u & 65535u) ^ 32768u), ((458759u & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(max((((4294967295u >> 16u) & 65535u) ^ 32768u), (((458759u >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u)) == 458759u);
    }
    let _e372 = local_17;
    local_16 = u32((base + 11u));
    let _e378 = local_16;
    output[_e378] = u32(_e372);
}
