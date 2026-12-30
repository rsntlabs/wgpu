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
    output[u32((base + 1u))] = _e24;
    let _e29 = signed_kind(copy);
    output[u32((base + 2u))] = i32(_e29);
    output[u32((base + 3u))] = i32(-(3.75f));
    value = i32();
    value = seed;
    let _e45 = counter;
    counter = (_e45 + u32(1i));
    let _e49 = counter;
    let _e51 = value;
    output[u32((base + 4u))] = (_e51 + i32(_e49));
    let _e57 = counter;
    output[u32((base + 5u))] = i32(_e57);
}
