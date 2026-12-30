@group(0) @binding(0)
var<storage, read_write> out: array<u32>;
var<workgroup> values: array<u32, 64>;
var<workgroup> signed_value: i32;
var<workgroup> float_value: f32;

@compute @workgroup_size(64, 1, 1)
fn shared_storage(@builtin(local_invocation_id) threadIdx: vec3<u32>, @builtin(workgroup_id) blockIdx: vec3<u32>) {
    let lane = threadIdx.x;
    let base = (blockIdx.x * 128u);
    values[lane] = (((blockIdx.x * 1000u) + lane) + 10u);
    let _e15 = values[lane];
    out[u32((base + lane))] = _e15;
    if (lane == 0u) {
        signed_value = -(7i);
        float_value = 3.5f;
        let _e27 = signed_value;
        out[u32((base + 64u))] = u32((_e27 + 10i));
        let _e35 = float_value;
        out[u32((base + 65u))] = u32((_e35 * 2f));
    }
}
