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
    var counter: u32;
    var cursor: u32;
    var local: bool;

    let count_1 = count.value;
    let index = (threadIdx.x + (blockIdx.x * 4u));
    if (index >= count_1) {
        return;
    }
    let base = (4u + (index * 12u));
    let a_2 = input[u32((index * 2u))];
    let b_2 = input[u32(((index * 2u) + 1u))];
    output[base] = (((max(max(((a_2 & 65535u) ^ 32768u), ((b_2 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(max((((a_2 >> 16u) & 65535u) ^ 32768u), (((b_2 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
    output[u32((base + 1u))] = (((max(min(((a_2 & 65535u) ^ 32768u), ((b_2 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(min((((a_2 >> 16u) & 65535u) ^ 32768u), (((b_2 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
    let _e80 = maximum(a_2, b_2);
    output[u32((base + 2u))] = _e80;
    let _e85 = minimum(a_2, b_2);
    output[u32((base + 3u))] = _e85;
    counter = 0u;
    let _e92 = counter;
    counter = (_e92 + u32(1i));
    let _e101 = (((_e92 * 3u) + 1u) * 65537u);
    let _e102 = counter;
    counter = (_e102 + u32(1i));
    let _e111 = ((10u - (_e102 * 2u)) * 65537u);
    output[u32((base + 4u))] = (((max(max(((_e101 & 65535u) ^ 32768u), ((_e111 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(max((((_e101 >> 16u) & 65535u) ^ 32768u), (((_e111 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
    let _e139 = counter;
    output[u32((base + 6u))] = _e139;
    counter = 0u;
    let _e145 = counter;
    counter = (_e145 + u32(1i));
    let _e154 = (((_e145 * 3u) + 1u) * 65537u);
    let _e155 = counter;
    counter = (_e155 + u32(1i));
    let _e164 = ((10u - (_e155 * 2u)) * 65537u);
    output[u32((base + 5u))] = (((max(min(((_e154 & 65535u) ^ 32768u), ((_e164 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(min((((_e154 >> 16u) & 65535u) ^ 32768u), (((_e164 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
    let _e192 = counter;
    output[u32((base + 7u))] = _e192;
    cursor = (index * 2u);
    let _e200 = cursor;
    cursor = (_e200 + u32(1i));
    let _e205 = input[_e200];
    let _e206 = cursor;
    cursor = (_e206 + u32(1i));
    let _e211 = input[_e206];
    output[u32((base + 8u))] = (((max(max(((_e205 & 65535u) ^ 32768u), ((_e211 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(max((((_e205 >> 16u) & 65535u) ^ 32768u), (((_e211 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
    cursor = (index * 2u);
    let _e241 = cursor;
    cursor = (_e241 + u32(1i));
    let _e246 = input[_e241];
    let _e247 = cursor;
    cursor = (_e247 + u32(1i));
    let _e252 = input[_e247];
    output[u32((base + 9u))] = (((max(min(((_e246 & 65535u) ^ 32768u), ((_e252 & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(min((((_e246 >> 16u) & 65535u) ^ 32768u), (((_e252 >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u));
    let _e280 = cursor;
    output[u32((base + 10u))] = _e280;
    let _e311 = ((((max(min(((4294967295u & 65535u) ^ 32768u), ((458759u & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(min((((4294967295u >> 16u) & 65535u) ^ 32768u), (((458759u >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u)) == 0u);
    local = _e311;
    if _e311 {
        local = ((((max(max(((4294967295u & 65535u) ^ 32768u), ((458759u & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) | (((max(max((((4294967295u >> 16u) & 65535u) ^ 32768u), (((458759u >> 16u) & 65535u) ^ 32768u)), 32768u) ^ 32768u) & 65535u) << 16u)) == 458759u);
    }
    let _e340 = local;
    output[u32((base + 11u))] = u32(_e340);
}
