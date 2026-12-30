struct type_4 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input: array<i32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u32>;
@group(0) @binding(2)
var<uniform> count: type_4;

fn maximum(a: i32, b: i32, c: i32) -> i32 {
    return max(max(max(a, b), c), 0i);
}

fn minimum(a_1: i32, b_1: i32, c_1: i32) -> i32 {
    return max(min(min(a_1, b_1), c_1), 0i);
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
    let a_2 = input[u32((index * 3u))];
    let b_2 = input[u32(((index * 3u) + 1u))];
    let c_2 = input[u32(((index * 3u) + 2u))];
    output[base] = u32(max(max(max(a_2, b_2), c_2), 0i));
    output[u32((base + 1u))] = u32(max(min(min(a_2, b_2), c_2), 0i));
    let _e51 = maximum(a_2, b_2, c_2);
    output[u32((base + 2u))] = u32(_e51);
    let _e57 = minimum(a_2, b_2, c_2);
    output[u32((base + 3u))] = u32(_e57);
    counter = 0u;
    let _e65 = counter;
    counter = (_e65 + u32(1i));
    let _e74 = counter;
    counter = (_e74 + u32(1i));
    let _e83 = counter;
    counter = (_e83 + u32(1i));
    output[u32((base + 4u))] = u32(max(max(max(((i32(_e65) * 3i) + 1i), (10i - (i32(_e74) * 2i))), ((i32(_e83) * 5i) + 2i)), 0i));
    let _e101 = counter;
    output[u32((base + 6u))] = _e101;
    counter = 0u;
    let _e107 = counter;
    counter = (_e107 + u32(1i));
    let _e116 = counter;
    counter = (_e116 + u32(1i));
    let _e125 = counter;
    counter = (_e125 + u32(1i));
    output[u32((base + 5u))] = u32(max(min(min(((i32(_e107) * 3i) + 1i), (10i - (i32(_e116) * 2i))), ((i32(_e125) * 5i) + 2i)), 0i));
    let _e143 = counter;
    output[u32((base + 7u))] = _e143;
    cursor = (index * 3u);
    let _e151 = cursor;
    cursor = (_e151 + u32(1i));
    let _e156 = input[_e151];
    let _e157 = cursor;
    cursor = (_e157 + u32(1i));
    let _e162 = input[_e157];
    let _e163 = cursor;
    cursor = (_e163 + u32(1i));
    let _e168 = input[_e163];
    output[u32((base + 8u))] = u32(max(max(max(_e156, _e162), _e168), 0i));
    cursor = (index * 3u);
    let _e180 = cursor;
    cursor = (_e180 + u32(1i));
    let _e185 = input[_e180];
    let _e186 = cursor;
    cursor = (_e186 + u32(1i));
    let _e191 = input[_e186];
    let _e192 = cursor;
    cursor = (_e192 + u32(1i));
    let _e197 = input[_e192];
    output[u32((base + 9u))] = u32(max(min(min(_e185, _e191), _e197), 0i));
    let _e207 = cursor;
    output[u32((base + 10u))] = _e207;
    let _e221 = (max(min(min(-(1i), 3i), 7i), 0i) == 0i);
    local = _e221;
    if _e221 {
        local = (max(max(max(-(1i), 3i), 7i), 0i) == 7i);
    }
    let _e233 = local;
    output[u32((base + 11u))] = u32(_e233);
}
