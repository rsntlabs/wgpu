struct type_6 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input: array<array<i32, 3>>;
@group(0) @binding(1)
var<storage, read_write> output: array<array<i32, 2>>;
@group(0) @binding(2)
var<uniform> count: type_6;
@group(0) @binding(0)
var<storage> input_1: array<array<i32, 3>>;
@group(0) @binding(1)
var<storage, read_write> output_1: array<array<i32, 2>>;
@group(0) @binding(2)
var<uniform> count_1: type_6;

@compute @workgroup_size(4, 1, 1)
fn tile_rows_7_(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    let count_2 = count.value;
    let lane = ((blockIdx.x * 4u) + threadIdx.x);
    if (lane >= count_2) {
        return;
    }
    let row = (1u + (lane * 2u));
    let _e20 = input[lane][u32(2i)];
    output[row][u32(0i)] = (_e20 + 7i);
    let _e32 = input[lane][u32(0i)];
    output[row][u32(1i)] = _e32;
}

@compute @workgroup_size(4, 1, 1)
fn tile_rows_11_(@builtin(workgroup_id) blockIdx_1: vec3<u32>, @builtin(local_invocation_id) threadIdx_1: vec3<u32>) {
    let count_3 = count_1.value;
    let lane_1 = ((blockIdx_1.x * 4u) + threadIdx_1.x);
    if (lane_1 >= count_3) {
        return;
    }
    let row_1 = (1u + (lane_1 * 2u));
    let _e20 = input_1[lane_1][u32(2i)];
    output_1[row_1][u32(0i)] = (_e20 + 11i);
    let _e32 = input_1[lane_1][u32(0i)];
    output_1[row_1][u32(1i)] = _e32;
}
