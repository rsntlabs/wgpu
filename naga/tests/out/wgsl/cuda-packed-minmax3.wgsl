struct type_3 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input: array<u32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u32>;
@group(0) @binding(2)
var<uniform> count: type_3;

fn maximum(a: u32, b: u32, c: u32) -> u32 {
    return (((max(max(((a & 65535u) ^ 32768u), ((b & 65535u) ^ 32768u)), ((c & 65535u) ^ 32768u)) ^ 32768u) & 65535u) | (((max(max((((a >> 16u) & 65535u) ^ 32768u), (((b >> 16u) & 65535u) ^ 32768u)), (((c >> 16u) & 65535u) ^ 32768u)) ^ 32768u) & 65535u) << 16u));
}

fn minimum(a_1: u32, b_1: u32, c_1: u32) -> u32 {
    return (((min(min(((a_1 & 65535u) ^ 32768u), ((b_1 & 65535u) ^ 32768u)), ((c_1 & 65535u) ^ 32768u)) ^ 32768u) & 65535u) | (((min(min((((a_1 >> 16u) & 65535u) ^ 32768u), (((b_1 >> 16u) & 65535u) ^ 32768u)), (((c_1 >> 16u) & 65535u) ^ 32768u)) ^ 32768u) & 65535u) << 16u));
}

fn repeat_lane(value: i32) -> u32 {
    var local_1: u32;

    let lane = (u32(value) & 65535u);
    local_1 = 16u;
    let _e6 = local_1;
    return ((lane << _e6) | lane);
}

@compute @workgroup_size(4, 1, 1)
fn select_minmax(@builtin(local_invocation_id) threadIdx: vec3<u32>, @builtin(workgroup_id) blockIdx: vec3<u32>) {
    var counter: u32;
    var cursor: u32;
    var local: bool;

    let count_1 = count.value;
    let index = (threadIdx.x + (blockIdx.x * 4u));
    if (index >= count_1) {
        return;
    }
    let base = (4u + (index * 12u));
    let a_2 = input[u32((index * 3u))];
    let b_2 = input[u32(((index * 3u) + 1u))];
    let c_2 = input[u32(((index * 3u) + 2u))];
    output[base] = (((max(max(((a_2 & 65535u) ^ 32768u), ((b_2 & 65535u) ^ 32768u)), ((c_2 & 65535u) ^ 32768u)) ^ 32768u) & 65535u) | (((max(max((((a_2 >> 16u) & 65535u) ^ 32768u), (((b_2 >> 16u) & 65535u) ^ 32768u)), (((c_2 >> 16u) & 65535u) ^ 32768u)) ^ 32768u) & 65535u) << 16u));
    output[u32((base + 1u))] = (((min(min(((a_2 & 65535u) ^ 32768u), ((b_2 & 65535u) ^ 32768u)), ((c_2 & 65535u) ^ 32768u)) ^ 32768u) & 65535u) | (((min(min((((a_2 >> 16u) & 65535u) ^ 32768u), (((b_2 >> 16u) & 65535u) ^ 32768u)), (((c_2 >> 16u) & 65535u) ^ 32768u)) ^ 32768u) & 65535u) << 16u));
    let _e97 = maximum(a_2, b_2, c_2);
    output[u32((base + 2u))] = _e97;
    let _e102 = minimum(a_2, b_2, c_2);
    output[u32((base + 3u))] = _e102;
    counter = 0u;
    let _e109 = counter;
    counter = (_e109 + u32(1i));
    let _e118 = repeat_lane(((i32(_e109) * 3i) - 11i));
    let _e121 = counter;
    counter = (_e121 + u32(1i));
    let _e129 = repeat_lane((-(2i) - (i32(_e121) * 2i)));
    let _e130 = counter;
    counter = (_e130 + u32(1i));
    let _e139 = repeat_lane(((i32(_e130) * 5i) - 12i));
    output[u32((base + 4u))] = (((max(max(((_e118 & 65535u) ^ 32768u), ((_e129 & 65535u) ^ 32768u)), ((_e139 & 65535u) ^ 32768u)) ^ 32768u) & 65535u) | (((max(max((((_e118 >> 16u) & 65535u) ^ 32768u), (((_e129 >> 16u) & 65535u) ^ 32768u)), (((_e139 >> 16u) & 65535u) ^ 32768u)) ^ 32768u) & 65535u) << 16u));
    let _e172 = counter;
    output[u32((base + 6u))] = _e172;
    counter = 0u;
    let _e178 = counter;
    counter = (_e178 + u32(1i));
    let _e187 = repeat_lane(((i32(_e178) * 3i) - 11i));
    let _e190 = counter;
    counter = (_e190 + u32(1i));
    let _e198 = repeat_lane((-(2i) - (i32(_e190) * 2i)));
    let _e199 = counter;
    counter = (_e199 + u32(1i));
    let _e208 = repeat_lane(((i32(_e199) * 5i) - 12i));
    output[u32((base + 5u))] = (((min(min(((_e187 & 65535u) ^ 32768u), ((_e198 & 65535u) ^ 32768u)), ((_e208 & 65535u) ^ 32768u)) ^ 32768u) & 65535u) | (((min(min((((_e187 >> 16u) & 65535u) ^ 32768u), (((_e198 >> 16u) & 65535u) ^ 32768u)), (((_e208 >> 16u) & 65535u) ^ 32768u)) ^ 32768u) & 65535u) << 16u));
    let _e241 = counter;
    output[u32((base + 7u))] = _e241;
    cursor = (index * 3u);
    let _e249 = cursor;
    cursor = (_e249 + u32(1i));
    let _e254 = input[_e249];
    let _e255 = cursor;
    cursor = (_e255 + u32(1i));
    let _e260 = input[_e255];
    let _e261 = cursor;
    cursor = (_e261 + u32(1i));
    let _e266 = input[_e261];
    output[u32((base + 8u))] = (((max(max(((_e254 & 65535u) ^ 32768u), ((_e260 & 65535u) ^ 32768u)), ((_e266 & 65535u) ^ 32768u)) ^ 32768u) & 65535u) | (((max(max((((_e254 >> 16u) & 65535u) ^ 32768u), (((_e260 >> 16u) & 65535u) ^ 32768u)), (((_e266 >> 16u) & 65535u) ^ 32768u)) ^ 32768u) & 65535u) << 16u));
    cursor = (index * 3u);
    let _e301 = cursor;
    cursor = (_e301 + u32(1i));
    let _e306 = input[_e301];
    let _e307 = cursor;
    cursor = (_e307 + u32(1i));
    let _e312 = input[_e307];
    let _e313 = cursor;
    cursor = (_e313 + u32(1i));
    let _e318 = input[_e313];
    output[u32((base + 9u))] = (((min(min(((_e306 & 65535u) ^ 32768u), ((_e312 & 65535u) ^ 32768u)), ((_e318 & 65535u) ^ 32768u)) ^ 32768u) & 65535u) | (((min(min((((_e306 >> 16u) & 65535u) ^ 32768u), (((_e312 >> 16u) & 65535u) ^ 32768u)), (((_e318 >> 16u) & 65535u) ^ 32768u)) ^ 32768u) & 65535u) << 16u));
    let _e351 = cursor;
    output[u32((base + 10u))] = _e351;
    let _e388 = ((((min(min(((4294967295u & 65535u) ^ 32768u), ((196611u & 65535u) ^ 32768u)), ((458759u & 65535u) ^ 32768u)) ^ 32768u) & 65535u) | (((min(min((((4294967295u >> 16u) & 65535u) ^ 32768u), (((196611u >> 16u) & 65535u) ^ 32768u)), (((458759u >> 16u) & 65535u) ^ 32768u)) ^ 32768u) & 65535u) << 16u)) == 4294967295u);
    local = _e388;
    if _e388 {
        local = ((((max(max(((4294967295u & 65535u) ^ 32768u), ((196611u & 65535u) ^ 32768u)), ((458759u & 65535u) ^ 32768u)) ^ 32768u) & 65535u) | (((max(max((((4294967295u >> 16u) & 65535u) ^ 32768u), (((196611u >> 16u) & 65535u) ^ 32768u)), (((458759u >> 16u) & 65535u) ^ 32768u)) ^ 32768u) & 65535u) << 16u)) == 458759u);
    }
    let _e423 = local;
    output[u32((base + 11u))] = u32(_e423);
}
