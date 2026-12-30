var<workgroup> helper_values: array<u32, 4>;
@group(0) @binding(0)
var<storage, read_write> output_1: array<u32>;
var<workgroup> fixed_values: array<u32, 4>;

fn initialize(index: u32, value: u32) {
    helper_values[index] = value;
    return;
}

@compute @workgroup_size(4, 1, 1)
fn exchange(@builtin(local_invocation_id) threadIdx: vec3<u32>, @builtin(workgroup_id) blockIdx: vec3<u32>) {
    var output: array<u32, 2>;
    var neighbor: u32;
    var pointer: array<u32, 2>;
    var local: array<u32, 2>;
    var local_1: u32;
    var local_2: array<u32, 2>;
    var local_3: u32;
    var local_4: array<u32, 2>;
    var local_5: u32;

    output = array<u32, 2>();
    output[0] = 2u;
    output[1] = 0u;
    let lane = threadIdx.x;
    let base = (blockIdx.x * 8u);
    initialize(lane, (((blockIdx.x * 10u) + lane) + 1u));
    fixed_values[lane] = (100u + lane);
    storageBarrier();
    workgroupBarrier();
    {
        neighbor = ((lane + 1u) % 4u);
        let _e27 = neighbor;
        let _e31 = helper_values[_e27];
        let _e32 = fixed_values[lane];
        let _e35 = output;
        local = _e35;
        let _e40 = local[1];
        local[1] = (_e40 + u32((base + lane)));
        let _e44 = local[0];
        local_1 = u32(_e44);
        let _e48 = local[1];
        output_1[u32(_e48)] = (_e31 + _e32);
    }
    storageBarrier();
    workgroupBarrier();
    pointer = array<u32, 2>();
    pointer[0] = 3u;
    pointer[1] = 0u;
    let _e59 = pointer;
    local_2 = _e59;
    let _e62 = local_2[1];
    local_2[1] = (_e62 + lane);
    let _e66 = local_2[0];
    local_3 = u32(_e66);
    let _e70 = local_2[1];
    let _e71 = u32(_e70);
    let _e74 = helper_values[_e71];
    helper_values[_e71] = (_e74 + u32(1i));
    let _e81 = helper_values[lane];
    let _e82 = output;
    local_4 = _e82;
    let _e89 = local_4[1];
    local_4[1] = (_e89 + u32(((base + 4u) + lane)));
    let _e93 = local_4[0];
    local_5 = u32(_e93);
    let _e97 = local_4[1];
    output_1[u32(_e97)] = _e81;
}
