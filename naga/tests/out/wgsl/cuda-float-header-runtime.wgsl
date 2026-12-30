struct type_4 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input: array<u32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u32>;
@group(0) @binding(2)
var<uniform> count: type_4;

fn float_limit_kind(value: i32) -> u32 {
    return 1u;
}

fn float_limit_kind_1(value_1: f32) -> u32 {
    return 2u;
}

@compute @workgroup_size(4, 1, 1)
fn float_header_runtime(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    let count_1 = count.value;
    let lane = ((blockIdx.x * 4u) + threadIdx.x);
    if (lane >= count_1) {
        return;
    }
    let base = (4u + (lane * 16u));
    output[base] = bitcast<u32>(340282350000000000000000000000000000000f);
    output[u32((base + 1u))] = bitcast<u32>(0.000000000000000000000000000000000000011754944f);
    output[u32((base + 2u))] = bitcast<u32>(0.00000011920929f);
    output[u32((base + 3u))] = u32(2i);
    output[u32((base + 4u))] = u32(24i);
    output[u32((base + 5u))] = u32(6i);
    output[u32((base + 6u))] = u32(9i);
    output[u32((base + 7u))] = u32(-(125i));
    output[u32((base + 8u))] = u32(128i);
    let _e70 = float_limit_kind(-(125i));
    output[u32((base + 9u))] = _e70;
    let _e76 = float_limit_kind_1(0.000000000000000000000000000000000000000000001f);
    output[u32((base + 10u))] = _e76;
    let _e83 = input[lane];
    output[u32((base + 11u))] = u32((bitcast<f32>(_e83) >= 0.000000000000000000000000000000000000011754944f));
}
