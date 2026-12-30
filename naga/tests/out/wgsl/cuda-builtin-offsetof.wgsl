@group(0) @binding(0)
var<storage, read_write> output: array<u32>;

@compute @workgroup_size(4, 1, 1)
fn record_offsets(@builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var counter: i32;
    var First: u32;
    var Second: u32;
    var Third: u32;
    var Pair: u32;
    var Triple: u32;
    var Quad: u32;
    var Tail: u32;
    var Items: u32;
    var ArrayTail: u32;
    var LocalSecond: u32;

    let lane = threadIdx.x;
    let base = (4u + (lane * 12u));
    counter = 7i;
    First = 0u;
    Second = 4u;
    Third = 8u;
    Pair = 8u;
    Triple = 16u;
    Quad = 32u;
    Tail = 48u;
    Items = 4u;
    ArrayTail = 16u;
    LocalSecond = 4u;
    let _e28 = First;
    output[base] = _e28;
    let _e31 = Second;
    output[u32((base + 1u))] = _e31;
    let _e36 = Third;
    output[u32((base + 2u))] = _e36;
    let _e41 = Pair;
    output[u32((base + 3u))] = _e41;
    let _e46 = Triple;
    output[u32((base + 4u))] = _e46;
    let _e51 = Quad;
    output[u32((base + 5u))] = _e51;
    let _e56 = Tail;
    output[u32((base + 6u))] = _e56;
    let _e61 = Items;
    output[u32((base + 7u))] = _e61;
    let _e66 = ArrayTail;
    output[u32((base + 8u))] = _e66;
    let _e71 = LocalSecond;
    output[u32((base + 9u))] = _e71;
    let _e76 = counter;
    output[u32((base + 10u))] = u32(_e76);
    output[u32((base + 11u))] = lane;
}
