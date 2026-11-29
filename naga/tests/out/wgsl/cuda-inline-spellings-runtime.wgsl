struct type_3 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input: array<u32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u32>;
@group(0) @binding(2)
var<uniform> count: type_3;

fn inline_add(value: i32) -> i32 {
    return (value + 7i);
}

fn inline_copy_unsigned(value_1: u32) -> u32 {
    return value_1;
}

@compute @workgroup_size(4, 1, 1)
fn inline_spellings(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var counter: u32;
    var local: u32;
    var local_1: i32;
    var local_2: u32;
    var local_3: u32;

    let count_1 = count.value;
    let lane = ((blockIdx.x * 4u) + threadIdx.x);
    if (lane >= count_1) {
        return;
    }
    let seed = input[lane];
    counter = 0u;
    let base = (4u + (lane * 8u));
    let _e21 = inline_add(i32(seed));
    output[base] = u32(_e21);
    let _e25 = counter;
    counter = (_e25 + u32(1i));
    let _e29 = counter;
    local_1 = i32(_e29);
    let _e32 = local_1;
    local = u32((base + 1u));
    let _e38 = local;
    output[_e38] = u32(_e32);
    let _e40 = counter;
    local_2 = u32((base + 2u));
    let _e45 = local_2;
    output[_e45] = _e40;
    let _e47 = inline_copy_unsigned(seed);
    local_3 = u32((base + 3u));
    let _e52 = local_3;
    output[_e52] = _e47;
}
