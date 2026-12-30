@group(0) @binding(0)
var<storage, read_write> output: array<u32>;
var<workgroup> scratch: array<u32, 4>;

@compute @workgroup_size(4, 1, 1)
fn exchange(@builtin(local_invocation_id) threadIdx: vec3<u32>, @builtin(workgroup_id) blockIdx: vec3<u32>) {
    let lane = threadIdx.x;
    let base = (blockIdx.x * 12u);
    scratch[lane] = (((blockIdx.x * 10u) + lane) + 1u);
    storageBarrier();
    workgroupBarrier();
    let _e19 = scratch[((lane + 1u) % 4u)];
    output[u32((base + lane))] = _e19;
    storageBarrier();
    workgroupBarrier();
    let _e31 = output[u32((base + ((lane + 3u) % 4u)))];
    output[u32(((base + 4u) + lane))] = _e31;
    storageBarrier();
    workgroupBarrier();
    let _e46 = output[u32(((base + 4u) + ((lane + 1u) % 4u)))];
    output[u32(((base + 8u) + lane))] = _e46;
}
