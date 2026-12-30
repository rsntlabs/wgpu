@group(0) @binding(0)
var<storage, read_write> output: array<u32>;

@compute @workgroup_size(4, 1, 1)
fn nested_offsets(@builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var pair: i32;
    var MiddleStart: u32;
    var LeafStart: u32;
    var First: u32;
    var Pair: u32;
    var Tail: u32;
    var Last: u32;
    var End: u32;
    var LocalPair: u32;
    var LeafPair: u32;
    var Sum: u32;

    let lane = threadIdx.x;
    let base = (4u + (lane * 12u));
    pair = 7i;
    MiddleStart = 16u;
    LeafStart = 32u;
    First = 32u;
    Pair = 40u;
    Tail = 48u;
    Last = 64u;
    End = 80u;
    LocalPair = 56u;
    LeafPair = 8u;
    Sum = 40u;
    let _e28 = MiddleStart;
    output[base] = _e28;
    let _e31 = LeafStart;
    output[u32((base + 1u))] = _e31;
    let _e36 = First;
    output[u32((base + 2u))] = _e36;
    let _e41 = Pair;
    output[u32((base + 3u))] = _e41;
    let _e46 = Tail;
    output[u32((base + 4u))] = _e46;
    let _e51 = Last;
    output[u32((base + 5u))] = _e51;
    let _e56 = End;
    output[u32((base + 6u))] = _e56;
    let _e61 = LocalPair;
    output[u32((base + 7u))] = _e61;
    let _e66 = LeafPair;
    output[u32((base + 8u))] = _e66;
    let _e71 = Sum;
    output[u32((base + 9u))] = _e71;
    let _e76 = pair;
    output[u32((base + 10u))] = u32(_e76);
    output[u32((base + 11u))] = lane;
}
