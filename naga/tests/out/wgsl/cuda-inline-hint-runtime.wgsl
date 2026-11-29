struct type_3 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input: array<u32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u32>;
@group(0) @binding(2)
var<uniform> count: type_3;

fn hinted_add(value: i32) -> i32 {
    return (value + 7i);
}

fn plain_add(value_1: i32) -> i32 {
    return (value_1 + 7i);
}

fn hinted_copy_unsigned(value_2: u32) -> u32 {
    return value_2;
}

@compute @workgroup_size(4, 1, 1)
fn inline_hint_runtime(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var counter: u32;
    var local: u32;
    var local_1: u32;
    var local_2: i32;
    var local_3: u32;
    var local_4: u32;
    var local_5: u32;

    let count_1 = count.value;
    let lane = ((blockIdx.x * 4u) + threadIdx.x);
    if (lane >= count_1) {
        return;
    }
    let seed = input[lane];
    counter = 0u;
    let base = (4u + (lane * 8u));
    let _e21 = hinted_add(i32(seed));
    output[base] = u32(_e21);
    let _e26 = plain_add(i32(seed));
    local = u32((base + 1u));
    let _e32 = local;
    output[_e32] = u32(_e26);
    let _e34 = counter;
    counter = (_e34 + u32(1i));
    let _e38 = counter;
    local_2 = i32(_e38);
    let _e41 = local_2;
    local_1 = u32((base + 2u));
    let _e47 = local_1;
    output[_e47] = u32(_e41);
    let _e49 = counter;
    local_3 = u32((base + 3u));
    let _e54 = local_3;
    output[_e54] = _e49;
    let _e56 = hinted_copy_unsigned(seed);
    local_4 = u32((base + 4u));
    let _e61 = local_4;
    output[_e61] = _e56;
    local_5 = u32((base + 5u));
    let _e67 = local_5;
    output[_e67] = seed;
}
