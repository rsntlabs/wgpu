struct Pair_cuda_record_0_ {
    first: u32,
    second: u32,
}

@group(0) @binding(0)
var<storage, read_write> out: array<u32>;

fn advance(value: u32) -> u32 {
    return (value + 3u);
}

@compute @workgroup_size(2, 1, 1)
fn function_macros(@builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var pair: Pair_cuda_record_0_;
    var values: array<u32, 3>;
    var vector: vec2<u32>;
    var counter: u32;
    var local: u32;
    var declared: u32;

    let lane = threadIdx.x;
    if (lane >= 2u) {
        return;
    }
    let start = (lane * 24u);
    pair.first = 11u;
    pair.second = 13u;
    values[0] = 2u;
    values[1] = 3u;
    values[2] = 5u;
    vector = vec2<u32>(17u, 19u);
    counter = 0u;
    out[start] = 7u;
    out[u32((start + 1u))] = 11u;
    out[u32((start + 2u))] = (2u + 3u);
    out[u32((start + 3u))] = ((1u + 2u) * 3u);
    out[u32((start + 4u))] = (5u + 6u);
    out[u32((start + 5u))] = (7u + 8u);
    let _e63 = pair.first;
    out[u32((start + 6u))] = _e63;
    let _e69 = pair.second;
    out[u32((start + 7u))] = _e69;
    out[u32((start + 8u))] = u32(3i);
    let _e81 = values[lane];
    out[u32((start + 9u))] = _e81;
    let _e87 = vector.x;
    out[u32((start + 10u))] = _e87;
    let _e93 = vector.y;
    out[u32((start + 11u))] = _e93;
    let _e98 = counter;
    counter = (_e98 + u32(1i));
    let _e102 = counter;
    counter = (_e102 + u32(1i));
    out[u32((start + 12u))] = _e102;
    let _e110 = counter;
    out[u32((start + 13u))] = _e110;
    out[u32((start + 14u))] = 19u;
    let _e120 = counter;
    out[u32((start + 15u))] = _e120;
    values[0i] = 23u;
    let _e128 = values[0i];
    out[u32((start + 16u))] = _e128;
    let _e135 = values[0i];
    out[u32((start + 17u))] = _e135;
    if (lane == 0u) {
        local = 29u;
    } else {
        local = 31u;
    }
    let _e147 = local;
    out[u32((start + 18u))] = _e147;
    let _e152 = advance(lane);
    out[u32((start + 19u))] = _e152;
    declared = 37u;
    let _e159 = declared;
    out[u32((start + 20u))] = _e159;
    out[u32((start + 21u))] = bitcast<u32>(-(0f));
    out[u32((start + 22u))] = 4294967295u;
    out[u32((start + 23u))] = (41u + lane);
}
