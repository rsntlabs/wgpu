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
    var local_15: u32;

    let lane = (u32(value) & 65535u);
    local_15 = 16u;
    let _e6 = local_15;
    return ((lane << _e6) | lane);
}

@compute @workgroup_size(4, 1, 1)
fn select_minmax(@builtin(local_invocation_id) threadIdx: vec3<u32>, @builtin(workgroup_id) blockIdx: vec3<u32>) {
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
    var cursor: u32;
    var local_10: u32;
    var local_11: u32;
    var local_12: u32;
    var local_13: u32;
    var local_14: bool;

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
    output[base] = (((max(max(((a_2 & 65535u) ^ 32768u), ((b_2 & 65535u) ^ 32768u)), ((c_2 & 65535u) ^ 32768u)) ^ 32768u) & 65535u) | (((max(max((((a_2 >> 16u) & 65535u) ^ 32768u), (((b_2 >> 16u) & 65535u) ^ 32768u)), (((c_2 >> 16u) & 65535u) ^ 32768u)) ^ 32768u) & 65535u) << 16u));
    local_3 = u32((base + 1u));
    let _e103 = local_3;
    output[_e103] = (((min(min(((a_2 & 65535u) ^ 32768u), ((b_2 & 65535u) ^ 32768u)), ((c_2 & 65535u) ^ 32768u)) ^ 32768u) & 65535u) | (((min(min((((a_2 >> 16u) & 65535u) ^ 32768u), (((b_2 >> 16u) & 65535u) ^ 32768u)), (((c_2 >> 16u) & 65535u) ^ 32768u)) ^ 32768u) & 65535u) << 16u));
    let _e105 = maximum(a_2, b_2, c_2);
    local_4 = u32((base + 2u));
    let _e110 = local_4;
    output[_e110] = _e105;
    let _e112 = minimum(a_2, b_2, c_2);
    local_5 = u32((base + 3u));
    let _e117 = local_5;
    output[_e117] = _e112;
    counter = 0u;
    let _e121 = counter;
    counter = (_e121 + u32(1i));
    let _e130 = repeat_lane(((i32(_e121) * 3i) - 11i));
    let _e133 = counter;
    counter = (_e133 + u32(1i));
    let _e141 = repeat_lane((-(2i) - (i32(_e133) * 2i)));
    let _e142 = counter;
    counter = (_e142 + u32(1i));
    let _e151 = repeat_lane(((i32(_e142) * 5i) - 12i));
    local_6 = u32((base + 4u));
    let _e184 = local_6;
    output[_e184] = (((max(max(((_e130 & 65535u) ^ 32768u), ((_e141 & 65535u) ^ 32768u)), ((_e151 & 65535u) ^ 32768u)) ^ 32768u) & 65535u) | (((max(max((((_e130 >> 16u) & 65535u) ^ 32768u), (((_e141 >> 16u) & 65535u) ^ 32768u)), (((_e151 >> 16u) & 65535u) ^ 32768u)) ^ 32768u) & 65535u) << 16u));
    let _e186 = counter;
    local_7 = u32((base + 6u));
    let _e191 = local_7;
    output[_e191] = _e186;
    counter = 0u;
    let _e194 = counter;
    counter = (_e194 + u32(1i));
    let _e203 = repeat_lane(((i32(_e194) * 3i) - 11i));
    let _e206 = counter;
    counter = (_e206 + u32(1i));
    let _e214 = repeat_lane((-(2i) - (i32(_e206) * 2i)));
    let _e215 = counter;
    counter = (_e215 + u32(1i));
    let _e224 = repeat_lane(((i32(_e215) * 5i) - 12i));
    local_8 = u32((base + 5u));
    let _e257 = local_8;
    output[_e257] = (((min(min(((_e203 & 65535u) ^ 32768u), ((_e214 & 65535u) ^ 32768u)), ((_e224 & 65535u) ^ 32768u)) ^ 32768u) & 65535u) | (((min(min((((_e203 >> 16u) & 65535u) ^ 32768u), (((_e214 >> 16u) & 65535u) ^ 32768u)), (((_e224 >> 16u) & 65535u) ^ 32768u)) ^ 32768u) & 65535u) << 16u));
    let _e259 = counter;
    local_9 = u32((base + 7u));
    let _e264 = local_9;
    output[_e264] = _e259;
    cursor = (index * 3u);
    let _e269 = cursor;
    cursor = (_e269 + u32(1i));
    let _e274 = input[_e269];
    let _e275 = cursor;
    cursor = (_e275 + u32(1i));
    let _e280 = input[_e275];
    let _e281 = cursor;
    cursor = (_e281 + u32(1i));
    let _e286 = input[_e281];
    local_10 = u32((base + 8u));
    let _e319 = local_10;
    output[_e319] = (((max(max(((_e274 & 65535u) ^ 32768u), ((_e280 & 65535u) ^ 32768u)), ((_e286 & 65535u) ^ 32768u)) ^ 32768u) & 65535u) | (((max(max((((_e274 >> 16u) & 65535u) ^ 32768u), (((_e280 >> 16u) & 65535u) ^ 32768u)), (((_e286 >> 16u) & 65535u) ^ 32768u)) ^ 32768u) & 65535u) << 16u));
    cursor = (index * 3u);
    let _e323 = cursor;
    cursor = (_e323 + u32(1i));
    let _e328 = input[_e323];
    let _e329 = cursor;
    cursor = (_e329 + u32(1i));
    let _e334 = input[_e329];
    let _e335 = cursor;
    cursor = (_e335 + u32(1i));
    let _e340 = input[_e335];
    local_11 = u32((base + 9u));
    let _e373 = local_11;
    output[_e373] = (((min(min(((_e328 & 65535u) ^ 32768u), ((_e334 & 65535u) ^ 32768u)), ((_e340 & 65535u) ^ 32768u)) ^ 32768u) & 65535u) | (((min(min((((_e328 >> 16u) & 65535u) ^ 32768u), (((_e334 >> 16u) & 65535u) ^ 32768u)), (((_e340 >> 16u) & 65535u) ^ 32768u)) ^ 32768u) & 65535u) << 16u));
    let _e375 = cursor;
    local_12 = u32((base + 10u));
    let _e380 = local_12;
    output[_e380] = _e375;
    let _e414 = ((((min(min(((4294967295u & 65535u) ^ 32768u), ((196611u & 65535u) ^ 32768u)), ((458759u & 65535u) ^ 32768u)) ^ 32768u) & 65535u) | (((min(min((((4294967295u >> 16u) & 65535u) ^ 32768u), (((196611u >> 16u) & 65535u) ^ 32768u)), (((458759u >> 16u) & 65535u) ^ 32768u)) ^ 32768u) & 65535u) << 16u)) == 4294967295u);
    local_14 = _e414;
    if _e414 {
        local_14 = ((((max(max(((4294967295u & 65535u) ^ 32768u), ((196611u & 65535u) ^ 32768u)), ((458759u & 65535u) ^ 32768u)) ^ 32768u) & 65535u) | (((max(max((((4294967295u >> 16u) & 65535u) ^ 32768u), (((196611u >> 16u) & 65535u) ^ 32768u)), (((458759u >> 16u) & 65535u) ^ 32768u)) ^ 32768u) & 65535u) << 16u)) == 458759u);
    }
    let _e449 = local_14;
    local_13 = u32((base + 11u));
    let _e455 = local_13;
    output[_e455] = u32(_e449);
}
