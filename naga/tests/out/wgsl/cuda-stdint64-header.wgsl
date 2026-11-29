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
    var local: u32;
    var local_1: u32;
    var local_2: u32;
    var local_3: u32;
    var local_4: u32;
    var local_5: u32;
    var local_6: u32;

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
    local = u32((base + 1u));
    let _e33 = local;
    output[_e33] = u;
    let _e35 = kind(s);
    local_1 = u32((base + 2u));
    let _e41 = local_1;
    output[_e41] = u64(_e35);
    let _e43 = kind_1(u);
    local_2 = u32((base + 3u));
    let _e49 = local_2;
    output[_e49] = u64(_e43);
    let _e51 = kind_2(s);
    local_3 = u32((base + 4u));
    let _e57 = local_3;
    output[_e57] = u64(_e51);
    let _e59 = kind_3(u);
    local_4 = u32((base + 5u));
    let _e65 = local_4;
    output[_e65] = u64(_e59);
    local_5 = u32((base + 6u));
    let _e81 = local_5;
    output[_e81] = u64((s < (((-(9223372036854775807li) - 1li) + 9223372036854775807li) + 1li)));
    let _e83 = cursor;
    local_6 = u32((base + 7u));
    let _e89 = local_6;
    output[_e89] = u64(_e83);
}
