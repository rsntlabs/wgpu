struct type_4 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input: array<i32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u32>;
@group(0) @binding(2)
var<uniform> count: type_4;

fn maximum(a: i32, b: i32) -> i32 {
    return max(max(a, b), 0i);
}

fn minimum(a_1: i32, b_1: i32) -> i32 {
    return max(min(a_1, b_1), 0i);
}

@compute @workgroup_size(4, 1, 1)
fn select_relu(@builtin(local_invocation_id) threadIdx: vec3<u32>, @builtin(workgroup_id) blockIdx: vec3<u32>) {
    var counter: u32;
    var cursor: u32;
    var local: bool;

    let count_1 = count.value;
    let index = (threadIdx.x + (blockIdx.x * 4u));
    if (index >= count_1) {
        return;
    }
    let base = (4u + (index * 12u));
    let a_2 = input[u32((index * 2u))];
    let b_2 = input[u32(((index * 2u) + 1u))];
    output[base] = u32(max(max(a_2, b_2), 0i));
    output[u32((base + 1u))] = u32(max(min(a_2, b_2), 0i));
    let _e42 = maximum(a_2, b_2);
    output[u32((base + 2u))] = u32(_e42);
    let _e48 = minimum(a_2, b_2);
    output[u32((base + 3u))] = u32(_e48);
    counter = 0u;
    let _e56 = counter;
    counter = (_e56 + u32(1i));
    let _e65 = counter;
    counter = (_e65 + u32(1i));
    output[u32((base + 4u))] = u32(max(max(((i32(_e56) * 3i) + 1i), (10i - (i32(_e65) * 2i))), 0i));
    let _e82 = counter;
    output[u32((base + 6u))] = _e82;
    counter = 0u;
    let _e88 = counter;
    counter = (_e88 + u32(1i));
    let _e97 = counter;
    counter = (_e97 + u32(1i));
    output[u32((base + 5u))] = u32(max(min(((i32(_e88) * 3i) + 1i), (10i - (i32(_e97) * 2i))), 0i));
    let _e114 = counter;
    output[u32((base + 7u))] = _e114;
    cursor = (index * 2u);
    let _e122 = cursor;
    cursor = (_e122 + u32(1i));
    let _e127 = input[_e122];
    let _e128 = cursor;
    cursor = (_e128 + u32(1i));
    let _e133 = input[_e128];
    output[u32((base + 8u))] = u32(max(max(_e127, _e133), 0i));
    cursor = (index * 2u);
    let _e144 = cursor;
    cursor = (_e144 + u32(1i));
    let _e149 = input[_e144];
    let _e150 = cursor;
    cursor = (_e150 + u32(1i));
    let _e155 = input[_e150];
    output[u32((base + 9u))] = u32(max(min(_e149, _e155), 0i));
    let _e164 = cursor;
    output[u32((base + 10u))] = _e164;
    let _e176 = (max(min(-(1i), 7i), 0i) == 0i);
    local = _e176;
    if _e176 {
        local = (max(max(-(1i), 7i), 0i) == 7i);
    }
    let _e186 = local;
    output[u32((base + 11u))] = u32(_e186);
}
