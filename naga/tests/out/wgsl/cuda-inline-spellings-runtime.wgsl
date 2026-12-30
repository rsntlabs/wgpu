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
    output[u32((base + 1u))] = u32(i32(_e29));
    let _e36 = counter;
    output[u32((base + 2u))] = _e36;
    let _e41 = inline_copy_unsigned(seed);
    output[u32((base + 3u))] = _e41;
}
