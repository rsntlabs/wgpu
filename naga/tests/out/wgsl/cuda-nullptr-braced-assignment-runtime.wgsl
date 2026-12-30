struct type_2 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input: array<u32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u32>;
@group(0) @binding(2)
var<uniform> count: type_2;

fn null_assign_copy_decltype_u0028_nullptr_u0029_() {
    return;
}

@compute @workgroup_size(4, 1, 1)
fn nullptr_braced_assignment(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var order: u32;
    var counter: u32;
    var left_hits: u32;
    var right_hits: u32;
    var flag: bool;
    var local: u32;

    let count_1 = count.value;
    let lane = ((blockIdx.x * 4u) + threadIdx.x);
    if (lane >= count_1) {
        return;
    }
    let base = (4u + (lane * 20u));
    output[base] = u32(true);
    output[u32((base + 1u))] = u32(true);
    output[u32((base + 2u))] = u32(true);
    output[u32((base + 3u))] = u32(true);
    order = 0u;
    counter = 0u;
    left_hits = 0u;
    right_hits = 0u;
    let _e47 = input[lane];
    flag = ((_e47 & 1u) != 0u);
    let _e53 = order;
    order = ((_e53 * 10u) + 2u);
    let _e58 = flag;
    flag = !(_e58);
    let _e60 = counter;
    counter = (_e60 + u32(1i));
    let _e64 = order;
    order = ((_e64 * 10u) + 1u);
    let _e69 = flag;
    if _e69 {
        let _e70 = left_hits;
        left_hits = (_e70 + u32(1i));
    } else {
        let _e74 = right_hits;
        right_hits = (_e74 + u32(1i));
    }
    let _e78 = order;
    output[u32((base + 4u))] = _e78;
    let _e83 = counter;
    output[u32((base + 5u))] = _e83;
    let _e88 = left_hits;
    output[u32((base + 6u))] = _e88;
    let _e93 = right_hits;
    output[u32((base + 7u))] = _e93;
    let _e98 = flag;
    output[u32((base + 8u))] = u32(_e98);
    let _e104 = flag;
    if _e104 {
    }
    output[u32((base + 9u))] = u32(true);
    local = u32();
    let _e113 = counter;
    local = _e113;
    let _e115 = local;
    counter = (_e115 + u32(1i));
    let _e119 = counter;
    output[u32((base + 10u))] = _e119;
    output[u32((base + 11u))] = u32(true);
    null_assign_copy_decltype_u0028_nullptr_u0029_();
    output[u32((base + 12u))] = u32(true);
    let _e136 = counter;
    counter = (_e136 + u32(1i));
    let _e140 = counter;
    output[u32((base + 13u))] = _e140;
    output[u32((base + 14u))] = u32(true);
}
