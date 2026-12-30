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
    let count_1 = count.value;
    let lane = ((blockIdx.x * 4u) + threadIdx.x);
    if (lane >= count_1) {
        return;
    }
    let bits = input[lane];
    let base = (4u + (lane * 12u));
    output[base] = ((bits & u32(2147483647i)) | (bits & u32((-(2147483647i) - 1i))));
    output[u32((base + 1u))] = (bits ^ 4294967295u);
    let _e40 = limit_kind((-(32767i) - 1i));
    output[u32((base + 2u))] = _e40;
    let _e46 = limit_kind(32767i);
    output[u32((base + 3u))] = _e46;
    let _e52 = limit_kind(65535i);
    output[u32((base + 4u))] = _e52;
    let _e58 = limit_kind_1(4294967295u);
    output[u32((base + 5u))] = _e58;
    output[u32((base + 6u))] = u32(65535i);
    output[u32((base + 7u))] = u32((-(32767i) - 1i));
}
