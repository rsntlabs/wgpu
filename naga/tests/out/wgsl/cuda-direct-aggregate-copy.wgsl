struct Packet_cuda_record_0_ {
    tag: u32,
    samples: array<i32, 2>,
    pair: vec2<i32>,
}

struct uint3_ {
    x: u32,
    y: u32,
    z: u32,
}

@group(0) @binding(0)
var<storage, read_write> output: array<u32>;

@compute @workgroup_size(1, 1, 1)
fn direct_aggregate_copy() {
    var counter: u32;
    var original: Packet_cuda_record_0_;
    var copied: Packet_cuda_record_0_;
    var following: Packet_cuda_record_0_;
    var frozen: Packet_cuda_record_0_;
    var called: Packet_cuda_record_0_;
    var called_copy: Packet_cuda_record_0_;
    var point: vec2<i32>;
    var point_copy: vec2<i32>;
    var changed: vec2<i32>;
    var frozen_point: vec2<i32>;
    var from_call: vec2<i32>;
    var triple: uint3_;
    var triple_copy: uint3_;
    var seed: i32;
    var result: Packet_cuda_record_0_;
    var seed_1: i32;

    counter = 0u;
    original.tag = 3u;
    original.samples[0] = 5i;
    original.samples[1] = 7i;
    original.pair.x = 11i;
    original.pair.y = 13i;
    let _e15 = original;
    copied = _e15;
    original.samples[0i] = 17i;
    let _e21 = original;
    following = _e21;
    let _e23 = copied;
    frozen = _e23;
    original.pair.x = 19i;
    original.samples[1i] = 23i;
    original.tag = 29u;
    let _e37 = copied.samples[1i];
    copied.samples[1i] = (_e37 + 1i);
    seed = i32();
    result = Packet_cuda_record_0_();
    seed = 31i;
    let _e46 = counter;
    counter = (_e46 + u32(1i));
    let _e50 = counter;
    result.tag = _e50;
    let _e54 = seed;
    result.samples[0] = _e54;
    let _e57 = seed;
    result.samples[1] = (_e57 + 1i);
    let _e61 = seed;
    result.pair.x = (_e61 + 2i);
    let _e66 = seed;
    result.pair.y = (_e66 + 3i);
    let _e69 = result;
    called = _e69;
    let _e71 = called;
    called_copy = _e71;
    called.samples[0i] = 41i;
    point.x = 43i;
    point.y = 47i;
    let _e82 = point;
    point_copy = _e82;
    point.x = 53i;
    let _e86 = point;
    changed = _e86;
    let _e88 = point_copy;
    frozen_point = _e88;
    point_copy.y = 59i;
    seed_1 = i32();
    seed_1 = 61i;
    let _e96 = counter;
    counter = (_e96 + u32(1i));
    let _e100 = seed_1;
    let _e101 = seed_1;
    from_call = vec2<i32>(_e100, (_e101 + 1i));
    triple.x = 67u;
    triple.y = 71u;
    triple.z = 73u;
    let _e113 = triple;
    triple_copy = _e113;
    triple.y = 79u;
    let _e118 = copied.tag;
    output[u32(0i)] = _e118;
    let _e126 = copied.samples[0i];
    output[u32(1i)] = u32(_e126);
    let _e134 = copied.samples[1i];
    output[u32(2i)] = u32(_e134);
    let _e142 = frozen.samples[1i];
    output[u32(3i)] = u32(_e142);
    let _e149 = copied.pair.x;
    output[u32(4i)] = u32(_e149);
    let _e156 = frozen.pair.y;
    output[u32(5i)] = u32(_e156);
    let _e164 = following.samples[0i];
    output[u32(6i)] = u32(_e164);
    let _e171 = following.pair.x;
    output[u32(7i)] = u32(_e171);
    let _e179 = original.samples[1i];
    output[u32(8i)] = u32(_e179);
    let _e186 = original.pair.x;
    output[u32(9i)] = u32(_e186);
    let _e192 = called.tag;
    output[u32(10i)] = _e192;
    let _e199 = called_copy.samples[0i];
    output[u32(11i)] = u32(_e199);
    let _e207 = called.samples[0i];
    output[u32(12i)] = u32(_e207);
    let _e214 = called_copy.pair.y;
    output[u32(13i)] = u32(_e214);
    let _e220 = point_copy.x;
    output[u32(14i)] = u32(_e220);
    let _e226 = point_copy.y;
    output[u32(15i)] = u32(_e226);
    let _e232 = changed.x;
    output[u32(16i)] = u32(_e232);
    let _e238 = frozen_point.y;
    output[u32(17i)] = u32(_e238);
    let _e244 = from_call.x;
    output[u32(18i)] = u32(_e244);
    let _e250 = from_call.y;
    output[u32(19i)] = u32(_e250);
    let _e255 = counter;
    output[u32(20i)] = _e255;
    let _e260 = triple_copy.x;
    output[u32(21i)] = _e260;
    let _e265 = triple_copy.y;
    output[u32(22i)] = _e265;
    let _e270 = triple.y;
    output[u32(23i)] = _e270;
}
