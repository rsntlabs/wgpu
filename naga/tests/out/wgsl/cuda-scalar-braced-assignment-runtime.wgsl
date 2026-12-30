struct type_3 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input: array<u32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u32>;
@group(0) @binding(2)
var<uniform> count: type_3;

@compute @workgroup_size(4, 1, 1)
fn scalar_braced_assignment(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var flag: bool;
    var value: i32;
    var word: u32;
    var real: f32;
    var values: array<i32, 4>;
    var cursor: u32;
    var left: i32;
    var right: i32;
    var counter: u32;

    let count_1 = count.value;
    let lane = ((blockIdx.x * 4u) + threadIdx.x);
    if (lane >= count_1) {
        return;
    }
    let seed = input[lane];
    let base = (4u + (lane * 24u));
    flag = true;
    flag = false;
    let _e21 = flag;
    output[base] = u32(_e21);
    flag = (1i != 0i);
    let _e28 = flag;
    output[u32((base + 1u))] = u32(_e28);
    value = 9i;
    value = 0i;
    let _e37 = value;
    output[u32((base + 2u))] = u32(_e37);
    let _e43 = value;
    value = (_e43 + 7i);
    let _e46 = value;
    output[u32((base + 3u))] = u32(_e46);
    word = 99u;
    word = 0u;
    let _e55 = word;
    output[u32((base + 4u))] = _e55;
    word = (seed + 3u);
    let _e62 = word;
    output[u32((base + 5u))] = _e62;
    real = 9f;
    real = 0f;
    let _e70 = real;
    output[u32((base + 6u))] = u32(_e70);
    real = f32(3i);
    let _e78 = real;
    output[u32((base + 7u))] = u32(_e78);
    values[0] = 91i;
    values[1] = 92i;
    values[2] = 93i;
    values[3] = 94i;
    cursor = 0u;
    let _e95 = cursor;
    cursor = (_e95 + u32(1i));
    let _e99 = cursor;
    let _e101 = cursor;
    cursor = (_e101 + u32(1i));
    values[_e101] = i32(_e99);
    let _e106 = cursor;
    output[u32((base + 8u))] = _e106;
    let _e113 = values[0i];
    output[u32((base + 9u))] = u32(_e113);
    let _e121 = values[1i];
    output[u32((base + 10u))] = u32(_e121);
    let _e129 = values[2i];
    output[u32((base + 11u))] = u32(_e129);
    let _e137 = values[3i];
    output[u32((base + 12u))] = u32(_e137);
    left = 2i;
    right = 3i;
    right = 7i;
    let _e148 = right;
    left = _e148;
    left = 11i;
    let _e150 = left;
    output[u32((base + 13u))] = u32(_e150);
    let _e156 = right;
    output[u32((base + 14u))] = u32(_e156);
    flag = ((seed & 1u) != 0u);
    let _e166 = flag;
    if _e166 {
        left = 19i;
    } else {
        right = 19i;
    }
    let _e169 = left;
    output[u32((base + 15u))] = u32(_e169);
    let _e175 = right;
    output[u32((base + 16u))] = u32(_e175);
    let _e181 = flag;
    output[u32((base + 17u))] = u32(_e181);
    counter = 0u;
    let _e189 = counter;
    counter = (_e189 + u32(1i));
    let _e193 = counter;
    value = i32(_e193);
    let _e195 = value;
    output[u32((base + 18u))] = u32(_e195);
    let _e201 = counter;
    output[u32((base + 19u))] = _e201;
}
