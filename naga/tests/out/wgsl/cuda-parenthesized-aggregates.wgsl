enable wgpu_int16;

struct Pair_cuda_record_0_ {
    first: i32,
    second: i32,
}

struct Snapshot_cuda_record_1_ {
    pair: Pair_cuda_record_0_,
    marker: i32,
}

struct Packet_cuda_record_2_ {
    head: i32,
    values: array<i32, 2>,
    pair: Pair_cuda_record_0_,
}

struct int1_ {
    x: i32,
}

struct SingleBox_cuda_record_3_ {
    value: int1_,
    tail: i32,
}

struct VectorBox_cuda_record_4_ {
    value: vec2<i32>,
    tail: u32,
}

struct ArrayBox_cuda_record_5_ {
    values: array<i32, 2>,
    tail: i32,
}

struct dim3_ {
    x: u32,
    y: u32,
    z: u32,
}

struct DimBox_cuda_record_6_ {
    shape: dim3_,
    tail: i32,
}

struct type_6 {
    value: u32,
}

struct float1_ {
    x: f32,
}

struct float3_ {
    x: f32,
    y: f32,
    z: f32,
}

struct int3_ {
    x: i32,
    y: i32,
    z: i32,
}

struct uint1_ {
    x: u32,
}

struct uint3_ {
    x: u32,
    y: u32,
    z: u32,
}

struct short1_ {
    x: i16,
}

struct short3_ {
    x: i16,
    y: i16,
    z: i16,
}

struct ushort1_ {
    x: u16,
}

struct ushort3_ {
    x: u16,
    y: u16,
    z: u16,
}

@group(0) @binding(0)
var<storage> input: array<i32>;
@group(0) @binding(1)
var<storage, read_write> observations: array<u32>;
@group(0) @binding(2)
var<uniform> count: type_6;

@compute @workgroup_size(4, 1, 1)
fn parenthesized_aggregates(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var floating_one: float1_;
    var floating_two: vec2<f32>;
    var floating_three: float3_;
    var floating_four: vec4<f32>;
    var signed_one: int1_;
    var signed_two: vec2<i32>;
    var signed_three: int3_;
    var signed_four: vec4<i32>;
    var unsigned_one: uint1_;
    var unsigned_two: vec2<u32>;
    var unsigned_three: uint3_;
    var unsigned_four: vec4<u32>;
    var half_one: short1_;
    var half_two: vec2<i16>;
    var half_three: short3_;
    var half_four: vec4<i16>;
    var unsigned_half_one: ushort1_;
    var unsigned_half_two: vec2<u16>;
    var unsigned_half_three: ushort3_;
    var unsigned_half_four: vec4<u16>;
    var self_: Pair_cuda_record_0_;
    var self_vector: vec2<i32>;
    var self_half: vec4<i16>;
    var source: Pair_cuda_record_0_;
    var captured: Snapshot_cuda_record_1_;
    var packet: Packet_cuda_record_2_;
    var shape: dim3_;
    var empty: dim3_;
    var checksum: i32;
    var iteration: i32;
    var reset: int3_;
    var tagged: Pair_cuda_record_0_;
    var truncated: Pair_cuda_record_0_;
    var modified: Pair_cuda_record_0_;
    var flattened_pair: Snapshot_cuda_record_1_;
    var flattened_single: SingleBox_cuda_record_3_;
    var flattened_vector: VectorBox_cuda_record_4_;
    var flattened_array: ArrayBox_cuda_record_5_;
    var flattened_comma: ArrayBox_cuda_record_5_;
    var named_nested: Snapshot_cuda_record_1_;
    var c_style_nested: Snapshot_cuda_record_1_;
    var shaped: DimBox_cuda_record_6_;

    let count_1 = count.value;
    let index = ((blockIdx.x * 4u) + threadIdx.x);
    if (index >= count_1) {
        return;
    }
    let _e13 = input[index];
    let value = (_e13 & 255i);
    let real = (f32(value) + 0.5f);
    floating_one.x = real;
    floating_two.x = real;
    floating_two.y = f32();
    floating_three.x = real;
    floating_three.y = f32();
    floating_three.z = f32();
    floating_four.x = real;
    floating_four.y = f32();
    floating_four.z = f32();
    floating_four.w = f32();
    signed_one.x = (value - 128i);
    signed_two.x = (value - 128i);
    signed_two.y = i32();
    signed_three.x = (value - 128i);
    signed_three.y = i32();
    signed_three.z = i32();
    signed_four.x = (value - 128i);
    signed_four.y = i32();
    signed_four.z = i32();
    signed_four.w = i32();
    unsigned_one.x = (u32(value) + 65535u);
    unsigned_two.x = (u32(value) + 65535u);
    unsigned_two.y = u32();
    unsigned_three.x = (u32(value) + 65535u);
    unsigned_three.y = u32();
    unsigned_three.z = u32();
    unsigned_four.x = (u32(value) + 65535u);
    unsigned_four.y = u32();
    unsigned_four.z = u32();
    unsigned_four.w = u32();
    half_one.x = i16((value + 32768i));
    half_two.x = i16((value + 32768i));
    half_two.y = i16();
    half_three.x = i16((value + 32768i));
    half_three.y = i16();
    half_three.z = i16();
    half_four.x = i16((value + 32768i));
    half_four.y = i16();
    half_four.z = i16();
    half_four.w = i16();
    unsigned_half_one.x = u16((value + 65536i));
    unsigned_half_two.x = u16((value + 65536i));
    unsigned_half_two.y = u16();
    unsigned_half_three.x = u16((value + 65536i));
    unsigned_half_three.y = u16();
    unsigned_half_three.z = u16();
    unsigned_half_four.x = u16((value + 65536i));
    unsigned_half_four.y = u16();
    unsigned_half_four.z = u16();
    unsigned_half_four.w = u16();
    self_.first = value;
    let _e167 = self_.first;
    self_.second = (_e167 + 1i);
    self_vector.x = value;
    let _e174 = self_vector.x;
    self_vector.y = (_e174 + 2i);
    self_half.x = i16((value + 32768i));
    let _e184 = self_half.x;
    self_half.y = i16((i32(_e184) + 1i));
    let _e191 = self_half.y;
    self_half.z = i16((i32(_e191) + 1i));
    let _e198 = self_half.z;
    self_half.w = i16((i32(_e198) + 1i));
    source.first = value;
    source.second = (value + 1i);
    let _e208 = source;
    captured.pair = _e208;
    let _e213 = source.first;
    source.first = (_e213 + 100i);
    let _e218 = source.first;
    captured.marker = _e218;
    packet.head = value;
    packet.values = array<i32, 2>();
    packet.pair = Pair_cuda_record_0_();
    shape = dim3_(u32(value), 1u, 1u);
    empty = dim3_(1u, 1u, 1u);
    checksum = 0i;
    {
        iteration = 0i;
        loop {
            let _e239 = iteration;
            if (_e239 < 2i) {
            } else {
                break;
            }
            reset.x = value;
            reset.y = i32();
            reset.z = i32();
            let _e250 = reset.y;
            let _e251 = reset.z;
            let _e253 = checksum;
            checksum = (_e253 + (_e250 + _e251));
            reset.y = 7i;
            reset.z = 11i;
            continuing {
                let _e259 = iteration;
                iteration = (_e259 + 1i);
            }
        }
    }
    tagged.first = value;
    tagged.second = 7i;
    truncated.first = i32(real);
    truncated.second = i32(3.75f);
    modified.first = value;
    let _e276 = modified.first;
    modified.first = (_e276 + 1i);
    let _e279 = modified.first;
    modified.second = _e279;
    flattened_pair.pair.first = value;
    flattened_pair.pair.second = (value + 1i);
    flattened_pair.marker = (value + 2i);
    flattened_single.value.x = value;
    flattened_single.tail = (value + 3i);
    flattened_vector.value.x = (value + 4i);
    flattened_vector.value.y = i32();
    flattened_vector.tail = u32();
    flattened_array.values[0] = (value + 5i);
    flattened_array.values[1] = (value + 6i);
    flattened_array.tail = i32();
    flattened_comma.values[0] = (value + 8i);
    flattened_comma.values[1] = (value + 9i);
    flattened_comma.tail = i32();
    named_nested.pair.first = (value + 10i);
    named_nested.pair.second = i32();
    named_nested.marker = i32();
    c_style_nested.pair.first = (value + 11i);
    c_style_nested.pair.second = i32();
    c_style_nested.marker = i32();
    shaped.shape = dim3_(2u, 1u, 1u);
    shaped.tail = 3i;
    let base = (index * 64u);
    let _e353 = floating_one.x;
    observations[base] = bitcast<u32>(_e353);
    let _e358 = floating_two.x;
    observations[u32((base + 1u))] = bitcast<u32>(_e358);
    let _e365 = floating_three.x;
    observations[u32((base + 2u))] = bitcast<u32>(_e365);
    let _e372 = floating_four.x;
    observations[u32((base + 3u))] = bitcast<u32>(_e372);
    let _e379 = signed_one.x;
    observations[u32((base + 4u))] = u32(_e379);
    let _e386 = signed_two.x;
    observations[u32((base + 5u))] = u32(_e386);
    let _e393 = signed_three.x;
    observations[u32((base + 6u))] = u32(_e393);
    let _e400 = signed_four.x;
    observations[u32((base + 7u))] = u32(_e400);
    let _e407 = unsigned_one.x;
    observations[u32((base + 8u))] = _e407;
    let _e413 = unsigned_two.x;
    observations[u32((base + 9u))] = _e413;
    let _e419 = unsigned_three.x;
    observations[u32((base + 10u))] = _e419;
    let _e425 = unsigned_four.x;
    observations[u32((base + 11u))] = _e425;
    let _e431 = half_one.x;
    observations[u32((base + 12u))] = u32(_e431);
    let _e438 = half_two.x;
    observations[u32((base + 13u))] = u32(_e438);
    let _e445 = half_three.x;
    observations[u32((base + 14u))] = u32(_e445);
    let _e452 = half_four.x;
    observations[u32((base + 15u))] = u32(_e452);
    let _e459 = unsigned_half_one.x;
    observations[u32((base + 16u))] = u32(_e459);
    let _e466 = unsigned_half_two.x;
    observations[u32((base + 17u))] = u32(_e466);
    let _e473 = unsigned_half_three.x;
    observations[u32((base + 18u))] = u32(_e473);
    let _e480 = unsigned_half_four.x;
    observations[u32((base + 19u))] = u32(_e480);
    let _e488 = floating_four.y;
    let _e489 = floating_four.z;
    let _e492 = floating_four.w;
    let _e497 = signed_four.y;
    let _e498 = signed_four.z;
    let _e501 = signed_four.w;
    let _e506 = unsigned_four.y;
    let _e509 = unsigned_four.z;
    let _e512 = unsigned_four.w;
    let _e516 = half_four.y;
    let _e518 = half_four.z;
    let _e522 = half_four.w;
    let _e529 = unsigned_half_four.y;
    let _e531 = unsigned_half_four.z;
    let _e535 = unsigned_half_four.w;
    observations[u32((base + 20u))] = ((((((u32(((_e488 + _e489) + _e492)) | u32(((_e497 + _e498) + _e501))) | _e506) | _e509) | _e512) | u32(((i32(_e516) + i32(_e518)) + i32(_e522)))) | u32(((i32(_e529) + i32(_e531)) + i32(_e535))));
    let _e545 = self_.first;
    observations[u32((base + 21u))] = u32(_e545);
    let _e552 = self_.second;
    observations[u32((base + 22u))] = u32(_e552);
    let _e559 = self_vector.x;
    observations[u32((base + 23u))] = u32(_e559);
    let _e566 = self_vector.y;
    observations[u32((base + 24u))] = u32(_e566);
    let _e573 = self_half.w;
    observations[u32((base + 25u))] = u32(_e573);
    let _e581 = captured.pair.first;
    observations[u32((base + 26u))] = u32(_e581);
    let _e589 = captured.pair.second;
    observations[u32((base + 27u))] = u32(_e589);
    let _e596 = captured.marker;
    observations[u32((base + 28u))] = u32(_e596);
    let _e603 = source.first;
    observations[u32((base + 29u))] = u32(_e603);
    let _e612 = packet.values[0i];
    observations[u32((base + 30u))] = u32(_e612);
    let _e620 = packet.pair.second;
    observations[u32((base + 31u))] = u32(_e620);
    let _e627 = shape.y;
    observations[u32((base + 32u))] = _e627;
    let _e633 = shape.z;
    observations[u32((base + 33u))] = _e633;
    let _e640 = empty.x;
    let _e641 = empty.y;
    let _e644 = empty.z;
    observations[u32((base + 34u))] = ((_e640 + _e641) + _e644);
    let _e650 = checksum;
    observations[u32((base + 35u))] = u32(_e650);
    let _e657 = tagged.second;
    observations[u32((base + 36u))] = u32(_e657);
    let _e664 = truncated.second;
    observations[u32((base + 37u))] = u32(_e664);
    let _e671 = modified.first;
    observations[u32((base + 38u))] = u32(_e671);
    let _e678 = modified.second;
    observations[u32((base + 39u))] = u32(_e678);
    let _e686 = flattened_pair.pair.first;
    observations[u32((base + 40u))] = u32(_e686);
    let _e694 = flattened_pair.pair.second;
    observations[u32((base + 41u))] = u32(_e694);
    let _e701 = flattened_pair.marker;
    observations[u32((base + 42u))] = u32(_e701);
    let _e709 = flattened_single.value.x;
    observations[u32((base + 43u))] = u32(_e709);
    let _e716 = flattened_single.tail;
    observations[u32((base + 44u))] = u32(_e716);
    let _e724 = flattened_vector.value.x;
    observations[u32((base + 45u))] = u32(_e724);
    let _e732 = flattened_vector.value.y;
    observations[u32((base + 46u))] = u32(_e732);
    let _e739 = flattened_vector.tail;
    observations[u32((base + 47u))] = _e739;
    let _e747 = flattened_array.values[0i];
    observations[u32((base + 48u))] = u32(_e747);
    let _e756 = flattened_array.values[1i];
    observations[u32((base + 49u))] = u32(_e756);
    let _e763 = flattened_array.tail;
    observations[u32((base + 50u))] = u32(_e763);
    let _e772 = flattened_comma.values[0i];
    observations[u32((base + 51u))] = u32(_e772);
    let _e781 = flattened_comma.values[1i];
    observations[u32((base + 52u))] = u32(_e781);
    let _e788 = flattened_comma.tail;
    observations[u32((base + 53u))] = u32(_e788);
    let _e796 = named_nested.pair.first;
    observations[u32((base + 54u))] = u32(_e796);
    let _e804 = named_nested.pair.second;
    observations[u32((base + 55u))] = u32(_e804);
    let _e811 = named_nested.marker;
    observations[u32((base + 56u))] = u32(_e811);
    let _e819 = c_style_nested.pair.first;
    observations[u32((base + 57u))] = u32(_e819);
    let _e827 = c_style_nested.pair.second;
    observations[u32((base + 58u))] = u32(_e827);
    let _e834 = c_style_nested.marker;
    observations[u32((base + 59u))] = u32(_e834);
    let _e842 = shaped.shape.x;
    observations[u32((base + 60u))] = _e842;
    let _e849 = shaped.shape.y;
    observations[u32((base + 61u))] = _e849;
    let _e856 = shaped.shape.z;
    observations[u32((base + 62u))] = _e856;
    let _e862 = shaped.tail;
    observations[u32((base + 63u))] = u32(_e862);
}
