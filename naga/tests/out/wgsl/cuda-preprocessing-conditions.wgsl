@group(0) @binding(0)
var<storage, read_write> out: array<u32>;

fn later(value: u32) -> u32 {
    return (value + 73u);
}

@compute @workgroup_size(2, 1, 1)
fn preprocessing_conditions(@builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var counter: u32;

    let lane = threadIdx.x;
    if (lane >= 2u) {
        return;
    }
    let start = (lane * 24u);
    out[start] = 7u;
    out[u32((start + 1u))] = 11u;
    out[u32((start + 2u))] = 13u;
    out[u32((start + 3u))] = 17u;
    out[u32((start + 4u))] = 19u;
    out[u32((start + 5u))] = 23u;
    out[u32((start + 6u))] = 29u;
    out[u32((start + 7u))] = 31u;
    out[u32((start + 8u))] = 37u;
    out[u32((start + 9u))] = 41u;
    out[u32((start + 10u))] = 43u;
    out[u32((start + 11u))] = 47u;
    out[u32((start + 12u))] = 53u;
    out[u32((start + 13u))] = 59u;
    out[u32((start + 14u))] = 61u;
    out[u32((start + 15u))] = 67u;
    out[u32((start + 16u))] = 71u;
    let _e89 = later(lane);
    out[u32((start + 17u))] = _e89;
    counter = 0u;
    let _e96 = counter;
    counter = (_e96 + u32(1i));
    out[u32((start + 18u))] = _e96;
    let _e104 = counter;
    out[u32((start + 19u))] = _e104;
    out[u32((start + 20u))] = u32(true);
    out[u32((start + 21u))] = lane;
    out[u32((start + 22u))] = bitcast<u32>(-(0f));
    out[u32((start + 23u))] = 4294967295u;
}
