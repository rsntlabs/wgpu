struct type_2 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input: array<u32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u32>;
@group(0) @binding(2)
var<uniform> mode: type_2;
var<workgroup> values: array<u32, 4>;

@compute @workgroup_size(4, 1, 1)
fn exchange(@builtin(local_invocation_id) threadIdx: vec3<u32>, @builtin(workgroup_id) blockIdx: vec3<u32>) {
    var transformed: u32;

    let mode_1 = mode.value;
    let lane = threadIdx.x;
    let base = (blockIdx.x * 4u);
    let _e13 = input[u32((base + lane))];
    values[lane] = _e13;
    if (mode_1 != 0u) {
        storageBarrier();
        workgroupBarrier();
        let _e23 = values[((lane + 1u) % 4u)];
        transformed = (_e23 + 10u);
    } else {
        storageBarrier();
        workgroupBarrier();
        let _e32 = values[((lane + 2u) % 4u)];
        transformed = (_e32 + 20u);
    }
    storageBarrier();
    workgroupBarrier();
    let _e37 = transformed;
    values[lane] = _e37;
    switch ((blockIdx.x + mode_1) % 3u) {
        case 0u: {
            storageBarrier();
            workgroupBarrier();
            let _e44 = values[lane];
            values[lane] = (_e44 + 1u);
            break;
        }
        case 1u: {
            storageBarrier();
            workgroupBarrier();
            let _e48 = values[lane];
            values[lane] = (_e48 * 2u);
            storageBarrier();
            workgroupBarrier();
            let _e52 = values[lane];
            values[lane] = (_e52 + 3u);
        }
        default: {
            storageBarrier();
            workgroupBarrier();
            let _e56 = values[lane];
            values[lane] = (_e56 + 3u);
        }
    }
    storageBarrier();
    workgroupBarrier();
    let _e64 = values[((lane + 3u) % 4u)];
    output[u32((base + lane))] = _e64;
}
