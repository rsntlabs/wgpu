struct type_3 {
    value: i32,
}

@group(0) @binding(0)
var<storage, read_write> output_1: array<i32>;
@group(0) @binding(1)
var<storage> input_1: array<i32>;
@group(0) @binding(2)
var<uniform> offset: type_3;
var<workgroup> shared_values: array<i32, 4>;
@group(0) @binding(0)
var<storage, read_write> output_2: array<i32>;
@group(0) @binding(1)
var<storage> input_2: array<i32>;
@group(0) @binding(2)
var<uniform> offset_1: type_3;
var<workgroup> shared_values_1: array<i32, 4>;
var<private> threadIdx_2: vec3<u32>;
var<private> blockIdx_2: vec3<u32>;
var<private> gridDim_2: vec3<u32>;

fn coordinate() -> u32 {
    let _e1 = threadIdx_2;
    let _e4 = blockIdx_2;
    let _e10 = gridDim_2;
    return (((_e1.x + (_e4.x * 10u)) + _e10.x) + 4u);
}

@compute @workgroup_size(4, 1, 1)
fn next_neighbor(@builtin(local_invocation_id) threadIdx: vec3<u32>, @builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(num_workgroups) gridDim: vec3<u32>) {
    var value: i32;
    var amount: i32;

    threadIdx_2 = threadIdx;
    blockIdx_2 = blockIdx;
    gridDim_2 = gridDim;
    let offset_2 = offset.value;
    let lane = threadIdx.x;
    let base = (blockIdx.x * 4u);
    let _e17 = input_1[u32((base + lane))];
    shared_values[lane] = (_e17 + offset_2);
    storageBarrier();
    workgroupBarrier();
    let _e27 = shared_values[u32(((lane + 1u) % 4u))];
    value = _e27;
    let _e29 = coordinate();
    amount = i32();
    amount = i32(_e29);
    let _e34 = amount;
    let _e35 = value;
    value = (_e35 + _e34);
    let _e37 = value;
    output_1[u32((base + lane))] = _e37;
}

@compute @workgroup_size(4, 1, 1)
fn previous_neighbor(@builtin(local_invocation_id) threadIdx_1: vec3<u32>, @builtin(workgroup_id) blockIdx_1: vec3<u32>, @builtin(num_workgroups) gridDim_1: vec3<u32>) {
    var output: array<u32, 2>;
    var input: array<u32, 2>;
    var selected: array<u32, 2>;
    var value_1: i32;
    var amount_1: i32;
    var local: array<u32, 2>;
    var local_1: u32;
    var local_2: array<u32, 2>;
    var local_3: u32;
    var local_4: array<u32, 2>;
    var local_5: u32;

    threadIdx_2 = threadIdx_1;
    blockIdx_2 = blockIdx_1;
    gridDim_2 = gridDim_1;
    output = array<u32, 2>();
    output[0] = 2u;
    output[1] = 0u;
    input = array<u32, 2>();
    input[0] = 3u;
    input[1] = 0u;
    let offset_3 = offset_1.value;
    let lane_1 = threadIdx_1.x;
    let base_1 = (blockIdx_1.x * 4u);
    let _e26 = input;
    local = _e26;
    let _e31 = local[1];
    local[1] = (_e31 + u32((base_1 + lane_1)));
    let _e35 = local[0];
    local_1 = u32(_e35);
    let _e39 = local[1];
    let _e43 = input_2[u32(_e39)];
    shared_values_1[lane_1] = (_e43 - offset_3);
    storageBarrier();
    workgroupBarrier();
    selected = array<u32, 2>();
    selected[0] = 4u;
    selected[1] = 0u;
    let _e59 = selected[1];
    selected[1] = (_e59 + u32(((lane_1 + 3u) % 4u)));
    let _e63 = selected;
    local_2 = _e63;
    let _e66 = local_2[0];
    local_3 = u32(_e66);
    let _e70 = local_2[1];
    let _e73 = shared_values_1[u32(_e70)];
    value_1 = _e73;
    let _e75 = coordinate();
    amount_1 = i32();
    amount_1 = i32(_e75);
    let _e80 = amount_1;
    let _e81 = value_1;
    value_1 = (_e81 + _e80);
    let _e83 = value_1;
    let _e85 = output;
    local_4 = _e85;
    let _e90 = local_4[1];
    local_4[1] = (_e90 + u32((base_1 + lane_1)));
    let _e94 = local_4[0];
    local_5 = u32(_e94);
    let _e98 = local_4[1];
    output_2[u32(_e98)] = _e83;
}
