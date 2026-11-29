struct type_3 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input: array<i32>;
@group(0) @binding(1)
var<storage, read_write> output: array<i32>;
@group(0) @binding(2)
var<uniform> count: type_3;

fn signed_kind(value_1: i32) -> u32 {
    return 1u;
}

fn canonical_add(value_2: i32) -> i32 {
    return (value_2 + 3i);
}

fn alternate_add(value_3: i32) -> i32 {
    return (value_3 + 3i);
}

fn signed_copy_int(value_4: i32) -> i32 {
    return value_4;
}

@compute @workgroup_size(4, 1, 1)
fn gnu_signed_runtime(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var counter: u32;
    var local: u32;
    var local_1: u32;
    var local_2: u32;
    var local_3: u32;
    var local_4: i32;
    var local_5: u32;
    var value: i32;

    let count_1 = count.value;
    let lane = ((blockIdx.x * 4u) + threadIdx.x);
    if (lane >= count_1) {
        return;
    }
    let seed = input[lane];
    let copy = signed_copy_int(seed);
    counter = 0u;
    let base = (4u + (lane * 8u));
    let _e21 = alternate_add(seed);
    output[base] = _e21;
    let _e24 = canonical_add(seed);
    local = u32((base + 1u));
    let _e29 = local;
    output[_e29] = _e24;
    let _e31 = signed_kind(copy);
    local_1 = u32((base + 2u));
    let _e37 = local_1;
    output[_e37] = i32(_e31);
    local_2 = u32((base + 3u));
    let _e46 = local_2;
    output[_e46] = i32(-(3.75f));
    value = i32();
    value = seed;
    let _e51 = counter;
    counter = (_e51 + u32(1i));
    let _e55 = counter;
    let _e57 = value;
    local_4 = (_e57 + i32(_e55));
    let _e60 = local_4;
    local_3 = u32((base + 4u));
    let _e65 = local_3;
    output[_e65] = _e60;
    let _e67 = counter;
    local_5 = u32((base + 5u));
    let _e73 = local_5;
    output[_e73] = i32(_e67);
}
