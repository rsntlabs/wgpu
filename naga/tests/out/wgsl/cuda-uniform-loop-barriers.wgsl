struct type_2 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input: array<u32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u32>;
@group(0) @binding(2)
var<uniform> count: type_2;
var<workgroup> values: array<u32, 8>;

@compute @workgroup_size(8, 1, 1)
fn reduce(@builtin(local_invocation_id) threadIdx: vec3<u32>, @builtin(workgroup_id) blockIdx: vec3<u32>) {
    var sum: u32;
    var index: u32;
    var stride: u32;

    let count_1 = count.value;
    let lane = threadIdx.x;
    sum = 0u;
    {
        index = lane;
        loop {
            let _e9 = index;
            if (_e9 < count_1) {
            } else {
                break;
            }
            let _e13 = index;
            let _e18 = input[u32(((blockIdx.x * count_1) + _e13))];
            let _e19 = sum;
            sum = (_e19 + _e18);
            continuing {
                let _e21 = index;
                index = (_e21 + 8u);
            }
        }
    }
    let _e24 = sum;
    values[lane] = _e24;
    {
        stride = 4u;
        loop {
            let _e29 = stride;
            if (_e29 > 0u) {
            } else {
                break;
            }
            storageBarrier();
            workgroupBarrier();
            let _e32 = stride;
            if (lane < _e32) {
                let _e34 = stride;
                let _e37 = values[(lane + _e34)];
                let _e39 = values[lane];
                values[lane] = (_e39 + _e37);
            }
            continuing {
                let _e41 = stride;
                stride = (_e41 >> 1u);
            }
        }
    }
    if (lane == 0u) {
        let _e48 = values[0i];
        output[u32(blockIdx.x)] = _e48;
    }
}
