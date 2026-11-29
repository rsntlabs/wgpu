struct type_3 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input: array<u32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u32>;
@group(0) @binding(2)
var<uniform> count: type_3;

fn limit_kind(value: i32) -> u32 {
    return 1u;
}

fn limit_kind_1(value_1: u32) -> u32 {
    return 2u;
}

@compute @workgroup_size(4, 1, 1)
fn limits_header_runtime(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var local: u32;
    var local_1: u32;
    var local_2: u32;
    var local_3: u32;
    var local_4: u32;
    var local_5: u32;
    var local_6: u32;

    let count_1 = count.value;
    let lane = ((blockIdx.x * 4u) + threadIdx.x);
    if (lane >= count_1) {
        return;
    }
    let bits = input[lane];
    let base = (4u + (lane * 12u));
    output[base] = ((bits & u32(2147483647i)) | (bits & u32((-(2147483647i) - 1i))));
    local = u32((base + 1u));
    let _e36 = local;
    output[_e36] = (bits ^ 4294967295u);
    let _e42 = limit_kind((-(32767i) - 1i));
    local_1 = u32((base + 2u));
    let _e47 = local_1;
    output[_e47] = _e42;
    let _e50 = limit_kind(32767i);
    local_2 = u32((base + 3u));
    let _e55 = local_2;
    output[_e55] = _e50;
    let _e58 = limit_kind(65535i);
    local_3 = u32((base + 4u));
    let _e63 = local_3;
    output[_e63] = _e58;
    let _e66 = limit_kind_1(4294967295u);
    local_4 = u32((base + 5u));
    let _e71 = local_4;
    output[_e71] = _e66;
    local_5 = u32((base + 6u));
    let _e79 = local_5;
    output[_e79] = u32(65535i);
    local_6 = u32((base + 7u));
    let _e90 = local_6;
    output[_e90] = u32((-(32767i) - 1i));
}
