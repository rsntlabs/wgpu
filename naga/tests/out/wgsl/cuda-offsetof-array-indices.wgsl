@group(0) @binding(0)
var<storage, read_write> output: array<u32>;

@compute @workgroup_size(4, 1, 1)
fn indexed_offsets(@builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var cursor: i32;
    var LeafValue: u32;
    var GridFirst: u32;
    var GridLast: u32;
    var Row: u32;
    var LeafObject: u32;
    var Hex: u32;
    var Octal: u32;
    var WideZero: u32;
    var Pair: u32;
    var Quad: u32;
    var Triple: u32;

    let lane = threadIdx.x;
    let base = (4u + (lane * 12u));
    cursor = 7i;
    LeafValue = 32u;
    GridFirst = 40u;
    GridLast = 56u;
    Row = 48u;
    LeafObject = 20u;
    Hex = 32u;
    Octal = 56u;
    WideZero = 8u;
    Pair = 16u;
    Quad = 48u;
    Triple = 76u;
    let _e30 = LeafValue;
    output[base] = _e30;
    let _e33 = GridFirst;
    output[u32((base + 1u))] = _e33;
    let _e38 = GridLast;
    output[u32((base + 2u))] = _e38;
    let _e43 = Row;
    output[u32((base + 3u))] = _e43;
    let _e48 = LeafObject;
    output[u32((base + 4u))] = _e48;
    let _e53 = Hex;
    output[u32((base + 5u))] = _e53;
    let _e58 = Octal;
    output[u32((base + 6u))] = _e58;
    let _e63 = WideZero;
    output[u32((base + 7u))] = _e63;
    let _e68 = Pair;
    output[u32((base + 8u))] = _e68;
    let _e73 = Quad;
    output[u32((base + 9u))] = _e73;
    let _e78 = Triple;
    output[u32((base + 10u))] = _e78;
    let _e83 = cursor;
    output[u32((base + 11u))] = (u32(_e83) + lane);
}
