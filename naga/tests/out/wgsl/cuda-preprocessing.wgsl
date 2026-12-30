struct Packet_cuda_record_0_ {
    first: u32,
    second: u32,
}

@group(0) @binding(0)
var<storage, read_write> out: array<u32>;

fn later(value: u32) -> u32 {
    return (value + 5u);
}

@compute @workgroup_size(2, 1, 1)
fn preprocessing(@builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var local: u32;
    var original: Packet_cuda_record_0_;
    var copied: Packet_cuda_record_0_;
    var SELF: u32;
    var LEFT: u32;
    var RIGHT: u32;
    var counter: u32;
    var ordered: Packet_cuda_record_0_;
    var values: array<u32, 3>;
    var index: u32;

    let lane = threadIdx.x;
    if (lane >= 2u) {
        return;
    }
    let start = (lane * 24u);
    out[u32((start + 0u))] = 7u;
    out[u32((start + 1u))] = 11u;
    out[u32((start + 2u))] = 22u;
    out[u32((start + 3u))] = (2u + (3u * 4u));
    out[u32((start + 4u))] = (2u + 3u);
    local = 2u;
    let _e40 = local;
    out[u32((start + 5u))] = (3u << _e40);
    let _e47 = later(lane);
    out[u32((start + 6u))] = _e47;
    original.first = (lane + 1u);
    original.second = (lane + 2u);
    let _e59 = original;
    copied = _e59;
    let _e62 = copied.first;
    out[u32((start + 7u))] = _e62;
    let _e68 = copied.second;
    out[u32((start + 8u))] = _e68;
    SELF = 17u;
    LEFT = 19u;
    RIGHT = 23u;
    let _e79 = SELF;
    out[u32((start + 9u))] = _e79;
    let _e84 = LEFT;
    out[u32((start + 10u))] = _e84;
    let _e89 = RIGHT;
    out[u32((start + 11u))] = _e89;
    counter = 0u;
    let _e96 = counter;
    counter = (_e96 + u32(1i));
    let _e100 = counter;
    ordered.first = _e100;
    let _e104 = counter;
    counter = (_e104 + u32(1i));
    let _e108 = counter;
    ordered.second = _e108;
    let _e110 = ordered.first;
    out[u32((start + 12u))] = _e110;
    let _e116 = ordered.second;
    out[u32((start + 13u))] = _e116;
    let _e121 = counter;
    out[u32((start + 14u))] = _e121;
    out[u32((start + 15u))] = 31u;
    values[0] = 2u;
    values[1] = 4u;
    values[2] = 6u;
    let _e139 = values[lane];
    out[u32((start + 16u))] = _e139;
    index = 0u;
    let _e146 = index;
    index = (_e146 + u32(1i));
    let _e151 = values[_e146];
    out[u32((start + 17u))] = _e151;
    let _e156 = index;
    out[u32((start + 18u))] = _e156;
    out[u32((start + 19u))] = u32(true);
    out[u32((start + 20u))] = 61u;
    out[u32((start + 21u))] = lane;
    out[u32((start + 22u))] = bitcast<u32>(-(0f));
    out[u32((start + 23u))] = 4294967295u;
}
