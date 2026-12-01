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
    var local: u32;
    var flag: i32;
    var local_1: u32;
    var local_2: u32;
    var stamp: u32;
    var sequence: u32;
    var local_3: u32;
    var local_4: u32;
    var local_5: u32;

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
    local = u32((base + 1u));
    let _e44 = local;
    output[_e44][u32(0i)] = (_e35 + 5i);
    flag = 1i;
    let _e49 = flag;
    if (_e49 != 0i) {
        let _e52 = unsigned_value;
        let _e53 = flag;
        local_1 = u32((base + 1u));
        local_2 = u32(1i);
        let _e64 = local_1;
        local_5 = _e64;
        let _e66 = local_5;
        let _e68 = local_2;
        output[_e66][_e68] = i32((_e52 + u32(_e53)));
    }
    stamp = (lane + 1u);
    let _e73 = stamp;
    stamp = (_e73 * 4u);
    sequence = 20u;
    let _e78 = sequence;
    let _e79 = stamp;
    local_3 = u32((base + 2u));
    let _e88 = local_3;
    output[_e88][u32(0i)] = i32((_e78 + _e79));
    let _e91 = stamp;
    local_4 = u32((base + 2u));
    let _e99 = local_4;
    output[_e99][u32(1i)] = i32(_e91);
}

@compute @workgroup_size(4, 1, 1)
fn portable_initializers_unsigned(@builtin(workgroup_id) blockIdx_1: vec3<u32>, @builtin(local_invocation_id) threadIdx_1: vec3<u32>) {
    var size_1: i32;
    var direct_1: u32;
    var signed_value_1: i32;
    var unsigned_value_1: u32;
    var local_6: u32;
    var flag_1: i32;
    var local_7: u32;
    var local_8: u32;
    var stamp_1: u32;
    var sequence_1: u32;
    var local_9: u32;
    var local_10: u32;
    var local_11: u32;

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
    local_6 = u32((base_1 + 1u));
    let _e45 = local_6;
    output_1[_e45][u32(0i)] = u32((_e35 + 5i));
    flag_1 = 1i;
    let _e50 = flag_1;
    if (_e50 != 0i) {
        let _e53 = unsigned_value_1;
        let _e54 = flag_1;
        local_7 = u32((base_1 + 1u));
        local_8 = u32(1i);
        let _e64 = local_7;
        local_11 = _e64;
        let _e66 = local_11;
        let _e68 = local_8;
        output_1[_e66][_e68] = (_e53 + u32(_e54));
    }
    stamp_1 = (lane_1 + 1u);
    let _e73 = stamp_1;
    stamp_1 = (_e73 * 4u);
    sequence_1 = 20u;
    let _e78 = sequence_1;
    let _e79 = stamp_1;
    local_9 = u32((base_1 + 2u));
    let _e87 = local_9;
    output_1[_e87][u32(0i)] = (_e78 + _e79);
    let _e90 = stamp_1;
    local_10 = u32((base_1 + 2u));
    let _e97 = local_10;
    output_1[_e97][u32(1i)] = _e90;
}
