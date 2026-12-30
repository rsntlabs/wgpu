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
    return max(max(a, b), c);
}

fn minimum(a_1: i32, b_1: i32, c_1: i32) -> i32 {
    return min(min(a_1, b_1), c_1);
}

@compute @workgroup_size(4, 1, 1)
fn select_minmax(@builtin(local_invocation_id) threadIdx: vec3<u32>, @builtin(workgroup_id) blockIdx: vec3<u32>) {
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
    output[base] = u32(max(max(a_2, b_2), c_2));
    output[u32((base + 1u))] = u32(min(min(a_2, b_2), c_2));
    let _e47 = maximum(a_2, b_2, c_2);
    output[u32((base + 2u))] = u32(_e47);
    let _e53 = minimum(a_2, b_2, c_2);
    output[u32((base + 3u))] = u32(_e53);
    counter = 0u;
    let _e61 = counter;
    counter = (_e61 + u32(1i));
    let _e72 = counter;
    counter = (_e72 + u32(1i));
    let _e80 = counter;
    counter = (_e80 + u32(1i));
    output[u32((base + 4u))] = u32(max(max(((i32(_e61) * 3i) - 11i), (-(2i) - (i32(_e72) * 2i))), ((i32(_e80) * 5i) - 12i)));
    let _e96 = counter;
    output[u32((base + 6u))] = _e96;
    counter = 0u;
    let _e102 = counter;
    counter = (_e102 + u32(1i));
    let _e113 = counter;
    counter = (_e113 + u32(1i));
    let _e121 = counter;
    counter = (_e121 + u32(1i));
    output[u32((base + 5u))] = u32(min(min(((i32(_e102) * 3i) - 11i), (-(2i) - (i32(_e113) * 2i))), ((i32(_e121) * 5i) - 12i)));
    let _e137 = counter;
    output[u32((base + 7u))] = _e137;
    cursor = (index * 3u);
    let _e145 = cursor;
    cursor = (_e145 + u32(1i));
    let _e150 = input[_e145];
    let _e151 = cursor;
    cursor = (_e151 + u32(1i));
    let _e156 = input[_e151];
    let _e157 = cursor;
    cursor = (_e157 + u32(1i));
    let _e162 = input[_e157];
    output[u32((base + 8u))] = u32(max(max(_e150, _e156), _e162));
    cursor = (index * 3u);
    let _e172 = cursor;
    cursor = (_e172 + u32(1i));
    let _e177 = input[_e172];
    let _e178 = cursor;
    cursor = (_e178 + u32(1i));
    let _e183 = input[_e178];
    let _e184 = cursor;
    cursor = (_e184 + u32(1i));
    let _e189 = input[_e184];
    output[u32((base + 9u))] = u32(min(min(_e177, _e183), _e189));
    let _e197 = cursor;
    output[u32((base + 10u))] = _e197;
    let _e210 = (min(min(-(1i), 3i), 7i) == -(1i));
    local = _e210;
    if _e210 {
        local = (max(max(-(1i), 3i), 7i) == 7i);
    }
    let _e220 = local;
    output[u32((base + 11u))] = u32(_e220);
}
