@group(0) @binding(0)
var<storage, read_write> output: array<u32>;
@group(0) @binding(1)
var<storage> input: array<u32>;
var<workgroup> values: array<u32, 4>;
@group(0) @binding(0)
var<storage, read_write> output_1: array<u32>;
@group(0) @binding(1)
var<storage> input_1: array<u32>;
var<workgroup> values_1: array<u32, 8>;

fn adjusted_4_(value: u32) -> u32 {
    return (value + u32(4i));
}

fn adjusted_8_(value_1: u32) -> u32 {
    return (value_1 + u32(8i));
}

@compute @workgroup_size(4, 1, 1)
fn reduce_4_(@builtin(local_invocation_id) threadIdx: vec3<u32>, @builtin(workgroup_id) blockIdx: vec3<u32>) {
    var stride: u32;

    let lane = threadIdx.x;
    let base = (blockIdx.x * 4u);
    let _e10 = input[u32((base + lane))];
    values[lane] = _e10;
    storageBarrier();
    workgroupBarrier();
    {
        stride = 2u;
        loop {
            let _e15 = stride;
            if (_e15 > 0u) {
            } else {
                break;
            }
            let _e18 = stride;
            if (lane < _e18) {
                let _e20 = stride;
                let _e23 = values[(lane + _e20)];
                let _e25 = values[lane];
                values[lane] = (_e25 + _e23);
            }
            storageBarrier();
            workgroupBarrier();
            continuing {
                let _e27 = stride;
                stride = (_e27 >> 1u);
            }
        }
    }
    let _e32 = values[0i];
    let _e33 = adjusted_4_(_e32);
    output[u32((base + lane))] = _e33;
}

@compute @workgroup_size(4, 1, 1)
fn reduce_8_(@builtin(local_invocation_id) threadIdx_1: vec3<u32>, @builtin(workgroup_id) blockIdx_1: vec3<u32>) {
    var stride_1: u32;

    let lane_1 = threadIdx_1.x;
    let base_1 = (blockIdx_1.x * 4u);
    let _e10 = input_1[u32((base_1 + lane_1))];
    values_1[lane_1] = _e10;
    storageBarrier();
    workgroupBarrier();
    {
        stride_1 = 2u;
        loop {
            let _e15 = stride_1;
            if (_e15 > 0u) {
            } else {
                break;
            }
            let _e18 = stride_1;
            if (lane_1 < _e18) {
                let _e20 = stride_1;
                let _e23 = values_1[(lane_1 + _e20)];
                let _e25 = values_1[lane_1];
                values_1[lane_1] = (_e25 + _e23);
            }
            storageBarrier();
            workgroupBarrier();
            continuing {
                let _e27 = stride_1;
                stride_1 = (_e27 >> 1u);
            }
        }
    }
    let _e32 = values_1[0i];
    let _e33 = adjusted_8_(_e32);
    output_1[u32((base_1 + lane_1))] = _e33;
}
