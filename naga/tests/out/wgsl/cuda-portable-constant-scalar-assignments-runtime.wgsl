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
    var local: u32;
    var local_1: u32;
    var stamp: u32;
    var local_2: u32;
    var local_3: u32;
    var local_4: u32;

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
    local = u32((base + 1u));
    let _e41 = local;
    output[_e41][u32(0i)] = (_e32 + 5i);
    let _e44 = unsigned_value;
    local_1 = u32((base + 1u));
    let _e52 = local_1;
    output[_e52][u32(1i)] = i32(_e44);
    stamp = (lane + 1u);
    let _e58 = stamp;
    stamp = (_e58 * 4u);
    let _e61 = stamp;
    local_2 = u32((base + 2u));
    let _e66 = stamp;
    stamp = (_e66 + u32(1i));
    local_3 = u32((_e66 & 1u));
    let _e75 = local_2;
    let _e77 = local_3;
    output[_e75][_e77] = i32(_e61);
    let _e79 = stamp;
    local_4 = u32((base + 2u));
    let _e87 = local_4;
    output[_e87][u32(1i)] = i32(_e79);
}

@compute @workgroup_size(4, 1, 1)
fn portable_assignments_unsigned(@builtin(workgroup_id) blockIdx_1: vec3<u32>, @builtin(local_invocation_id) threadIdx_1: vec3<u32>) {
    var signed_value_1: i32;
    var unsigned_value_1: u32;
    var local_5: u32;
    var local_6: u32;
    var stamp_1: u32;
    var local_7: u32;
    var local_8: u32;
    var local_9: u32;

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
    local_5 = u32((base_1 + 1u));
    let _e42 = local_5;
    output_1[_e42][u32(0i)] = u32((_e32 + 5i));
    let _e45 = unsigned_value_1;
    local_6 = u32((base_1 + 1u));
    let _e52 = local_6;
    output_1[_e52][u32(1i)] = _e45;
    stamp_1 = (lane_1 + 1u);
    let _e58 = stamp_1;
    stamp_1 = (_e58 * 4u);
    let _e61 = stamp_1;
    local_7 = u32((base_1 + 2u));
    let _e66 = stamp_1;
    stamp_1 = (_e66 + u32(1i));
    local_8 = u32((_e66 & 1u));
    let _e74 = local_7;
    let _e76 = local_8;
    output_1[_e74][_e76] = _e61;
    let _e78 = stamp_1;
    local_9 = u32((base_1 + 2u));
    let _e85 = local_9;
    output_1[_e85][u32(1i)] = _e78;
}
