struct type_5 {
    value: u32,
}

@group(0) @binding(0)
var<storage, read_write> output: array<array<i32, 2>>;
@group(0) @binding(1)
var<uniform> count: type_5;
@group(0) @binding(0)
var<storage, read_write> output_1: array<array<u32, 2>>;
@group(0) @binding(1)
var<uniform> count_1: type_5;

@compute @workgroup_size(4, 1, 1)
fn portable_assignments_int(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var signed_value: i32;
    var unsigned_value: u32;
    var stamp: u32;

    let count_2 = count.value;
    let lane = ((blockIdx.x * 4u) + threadIdx.x);
    if (lane >= count_2) {
        return;
    }
    let base = (1u + (lane * 4u));
    output[base][u32(0i)] = 3i;
    output[base][u32(1i)] = 7i;
    signed_value = 0i;
    unsigned_value = 0u;
    signed_value = -3i;
    unsigned_value = 11u;
    let _e32 = signed_value;
    output[u32((base + 1u))][u32(0i)] = (_e32 + 5i);
    let _e42 = unsigned_value;
    output[u32((base + 1u))][u32(1i)] = i32(_e42);
    stamp = (lane + 1u);
    let _e54 = stamp;
    stamp = (_e54 * 4u);
    let _e57 = stamp;
    let _e61 = stamp;
    stamp = (_e61 + u32(1i));
    output[u32((base + 2u))][u32((_e61 & 1u))] = i32(_e57);
    let _e71 = stamp;
    output[u32((base + 2u))][u32(1i)] = i32(_e71);
}

@compute @workgroup_size(4, 1, 1)
fn portable_assignments_unsigned(@builtin(workgroup_id) blockIdx_1: vec3<u32>, @builtin(local_invocation_id) threadIdx_1: vec3<u32>) {
    var signed_value_1: i32;
    var unsigned_value_1: u32;
    var stamp_1: u32;

    let count_3 = count_1.value;
    let lane_1 = ((blockIdx_1.x * 4u) + threadIdx_1.x);
    if (lane_1 >= count_3) {
        return;
    }
    let base_1 = (1u + (lane_1 * 4u));
    output_1[base_1][u32(0i)] = 3u;
    output_1[base_1][u32(1i)] = 7u;
    signed_value_1 = 0i;
    unsigned_value_1 = 0u;
    signed_value_1 = -3i;
    unsigned_value_1 = 11u;
    let _e32 = signed_value_1;
    output_1[u32((base_1 + 1u))][u32(0i)] = u32((_e32 + 5i));
    let _e43 = unsigned_value_1;
    output_1[u32((base_1 + 1u))][u32(1i)] = _e43;
    stamp_1 = (lane_1 + 1u);
    let _e54 = stamp_1;
    stamp_1 = (_e54 * 4u);
    let _e57 = stamp_1;
    let _e61 = stamp_1;
    stamp_1 = (_e61 + u32(1i));
    output_1[u32((base_1 + 2u))][u32((_e61 & 1u))] = _e57;
    let _e70 = stamp_1;
    output_1[u32((base_1 + 2u))][u32(1i)] = _e70;
}
