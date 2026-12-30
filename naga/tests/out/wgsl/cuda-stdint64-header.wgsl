struct type_5 {
    value: u32,
}

@group(0) @binding(0)
var<storage> signed_input: array<i64>;
@group(0) @binding(1)
var<storage> unsigned_input: array<u64>;
@group(0) @binding(2)
var<storage, read_write> output: array<u64>;
@group(0) @binding(3)
var<uniform> count: type_5;

fn kind(value: i64) -> u32 {
    return 1u;
}

fn kind_1(value_1: u64) -> u32 {
    return 2u;
}

fn kind_2(value_2: i64) -> u32 {
    return 3u;
}

fn kind_3(value_3: u64) -> u32 {
    return 4u;
}

@compute @workgroup_size(4, 1, 1)
fn stdint64_words(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var cursor: u32;

    let count_1 = count.value;
    let lane = ((blockIdx.x * 4u) + threadIdx.x);
    if (lane >= count_1) {
        return;
    }
    cursor = lane;
    let _e12 = cursor;
    cursor = (_e12 + u32(1i));
    let s = signed_input[_e12];
    let u = unsigned_input[lane];
    let base = (2u + (lane * 8u));
    output[base] = u64(s);
    output[u32((base + 1u))] = u;
    let _e33 = kind(s);
    output[u32((base + 2u))] = u64(_e33);
    let _e39 = kind_1(u);
    output[u32((base + 3u))] = u64(_e39);
    let _e45 = kind_2(s);
    output[u32((base + 4u))] = u64(_e45);
    let _e51 = kind_3(u);
    output[u32((base + 5u))] = u64(_e51);
    output[u32((base + 6u))] = u64((s < (((-(9223372036854775807li) - 1li) + 9223372036854775807li) + 1li)));
    let _e71 = cursor;
    output[u32((base + 7u))] = u64(_e71);
}
