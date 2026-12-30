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
fn portable_initializers_int(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var size: i32;
    var direct: u32;
    var signed_value: i32;
    var unsigned_value: u32;
    var flag: i32;
    var local: u32;
    var stamp: u32;
    var sequence: u32;

    let count_2 = count.value;
    let lane = ((blockIdx.x * 4u) + threadIdx.x);
    if (lane >= count_2) {
        return;
    }
    let base = (1u + (lane * 4u));
    size = 3i;
    direct = 7u;
    let _e19 = size;
    output[base][u32(0i)] = _e19;
    let _e25 = direct;
    output[base][u32(1i)] = i32(_e25);
    signed_value = -3i;
    unsigned_value = 11u;
    let _e35 = signed_value;
    output[u32((base + 1u))][u32(0i)] = (_e35 + 5i);
    flag = 1i;
    let _e47 = flag;
    if (_e47 != 0i) {
        let _e50 = unsigned_value;
        let _e51 = flag;
        local = u32(1i);
        let _e62 = local;
        output[u32((base + 1u))][_e62] = i32((_e50 + u32(_e51)));
    }
    stamp = (lane + 1u);
    let _e67 = stamp;
    stamp = (_e67 * 4u);
    sequence = 20u;
    let _e72 = sequence;
    let _e73 = stamp;
    output[u32((base + 2u))][u32(0i)] = i32((_e72 + _e73));
    let _e83 = stamp;
    output[u32((base + 2u))][u32(1i)] = i32(_e83);
}

@compute @workgroup_size(4, 1, 1)
fn portable_initializers_unsigned(@builtin(workgroup_id) blockIdx_1: vec3<u32>, @builtin(local_invocation_id) threadIdx_1: vec3<u32>) {
    var size_1: i32;
    var direct_1: u32;
    var signed_value_1: i32;
    var unsigned_value_1: u32;
    var flag_1: i32;
    var local_1: u32;
    var stamp_1: u32;
    var sequence_1: u32;

    let count_3 = count_1.value;
    let lane_1 = ((blockIdx_1.x * 4u) + threadIdx_1.x);
    if (lane_1 >= count_3) {
        return;
    }
    let base_1 = (1u + (lane_1 * 4u));
    size_1 = 3i;
    direct_1 = 7u;
    let _e19 = size_1;
    output_1[base_1][u32(0i)] = u32(_e19);
    let _e26 = direct_1;
    output_1[base_1][u32(1i)] = _e26;
    signed_value_1 = -3i;
    unsigned_value_1 = 11u;
    let _e35 = signed_value_1;
    output_1[u32((base_1 + 1u))][u32(0i)] = u32((_e35 + 5i));
    flag_1 = 1i;
    let _e48 = flag_1;
    if (_e48 != 0i) {
        let _e51 = unsigned_value_1;
        let _e52 = flag_1;
        local_1 = u32(1i);
        let _e62 = local_1;
        output_1[u32((base_1 + 1u))][_e62] = (_e51 + u32(_e52));
    }
    stamp_1 = (lane_1 + 1u);
    let _e67 = stamp_1;
    stamp_1 = (_e67 * 4u);
    sequence_1 = 20u;
    let _e72 = sequence_1;
    let _e73 = stamp_1;
    output_1[u32((base_1 + 2u))][u32(0i)] = (_e72 + _e73);
    let _e82 = stamp_1;
    output_1[u32((base_1 + 2u))][u32(1i)] = _e82;
}
