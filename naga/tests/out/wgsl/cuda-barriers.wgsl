@group(0) @binding(0)
var<storage, read_write> out: array<u32>;
var<workgroup> values: array<u32, 64>;
var<workgroup> broadcast: u32;

@compute @workgroup_size(64, 1, 1)
fn barriers(@builtin(local_invocation_id) threadIdx: vec3<u32>, @builtin(workgroup_id) blockIdx: vec3<u32>) {
    let lane = threadIdx.x;
    let base = (blockIdx.x * 256u);
    values[lane] = (((blockIdx.x * 2000u) + lane) + 7u);
    out[u32((base + lane))] = ((blockIdx.x * 1000u) + lane);
    if (lane == 0u) {
        broadcast = ((blockIdx.x * 100u) + 11u);
    }
    storageBarrier();
    workgroupBarrier();
    let _e33 = values[(63u - lane)];
    out[u32(((base + 64u) + lane))] = _e33;
    let _e46 = out[u32((base + ((lane + 1u) % 64u)))];
    out[u32(((base + 128u) + lane))] = _e46;
    let _e53 = broadcast;
    out[u32(((base + 192u) + lane))] = _e53;
}
