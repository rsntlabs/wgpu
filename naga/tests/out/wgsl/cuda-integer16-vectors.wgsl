enable wgpu_int16;

struct short3_ {
    x: i16,
    y: i16,
    z: i16,
}

struct type_6 {
    value: u16,
}

struct ushort3_ {
    x: u16,
    y: u16,
    z: u16,
}

@group(0) @binding(0)
var<storage> input: array<short3_>;
@group(0) @binding(1)
var<storage, read_write> output: array<short3_>;
@group(0) @binding(2)
var<storage, read_write> observations: array<u32>;
@group(0) @binding(3)
var<uniform> count: type_6;

fn promoted(value: i32) -> u32 {
    return 31u;
}

fn field_kind(value_1: u16) -> u32 {
    return 43u;
}

fn identity_short3_(value_2: short3_) -> short3_ {
    var value_3: short3_;

    value_3 = value_2;
    let _e2 = value_3;
    return _e2;
}

fn identity_ushort4_(value_4: vec4<u16>) -> vec4<u16> {
    var value_5: vec4<u16>;

    value_5 = value_4;
    let _e2 = value_5;
    return _e2;
}

@compute @workgroup_size(4, 1, 1)
fn integer16_vectors(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var signed_triple: short3_;
    var signed_pair: vec2<i16>;
    var signed_quad: vec4<i16>;
    var copied_quad: vec4<i16>;
    var unsigned_pair: vec2<u16>;
    var unsigned_triple: ushort3_;
    var unsigned_quad: vec4<u16>;
    var result: short3_;

    let count_1 = count.value;
    let index = ((blockIdx.x * 4u) + threadIdx.x);
    if (index >= u32(count_1)) {
        return;
    }
    let _e14 = input[index];
    let _e15 = identity_short3_(_e14);
    signed_triple = _e15;
    let _e18 = signed_triple.x;
    let _e20 = signed_triple.y;
    signed_pair = vec2<i16>(_e18, _e20);
    let _e24 = signed_triple.x;
    let _e26 = signed_triple.y;
    let _e28 = signed_triple.z;
    signed_quad = vec4<i16>(_e24, _e26, _e28, i16(7i));
    let _e33 = signed_quad;
    copied_quad = _e33;
    let _e36 = signed_triple.x;
    let _e38 = copied_quad.w;
    copied_quad.w = i16((i32(_e38) + i32(_e36)));
    let _e44 = signed_triple.x;
    let _e46 = signed_triple.y;
    unsigned_pair = vec2<u16>(u16(_e44), u16(_e46));
    let _e52 = unsigned_pair.x;
    unsigned_pair.x = u16((i32(_e52) + 1i));
    let _e58 = unsigned_pair.y;
    unsigned_pair.y = u16((i32(_e58) + 1i));
    let _e64 = signed_triple.x;
    let _e66 = signed_triple.y;
    let _e68 = signed_triple.z;
    unsigned_triple = ushort3_(u16(_e64), u16(_e66), u16(_e68));
    let _e75 = signed_triple.z;
    let _e77 = signed_triple.y;
    let _e79 = signed_triple.x;
    let _e86 = identity_ushort4_(vec4<u16>(u16(_e75), u16(_e77), u16(_e79), u16(65535u)));
    unsigned_quad = _e86;
    let _e89 = unsigned_quad.w;
    unsigned_quad.w = u16((i32(_e89) + 2i));
    result = short3_();
    let _e96 = signed_triple;
    result = _e96;
    let _e99 = result.x;
    result.x = i16((i32(_e99) + 3i));
    let _e105 = result.y;
    result.y = i16(-(i32(_e105)));
    let _e111 = result.z;
    result.z = i16((i32(_e111) ^ 4951i));
    let _e116 = result;
    output[index] = _e116;
    let base = (index * 16u);
    let _e122 = signed_pair.x;
    observations[base] = u32(_e122);
    let _e127 = signed_pair.y;
    observations[u32((base + 1u))] = u32(_e127);
    let _e134 = copied_quad.x;
    observations[u32((base + 2u))] = u32(_e134);
    let _e141 = copied_quad.y;
    observations[u32((base + 3u))] = u32(_e141);
    let _e148 = copied_quad.z;
    observations[u32((base + 4u))] = u32(_e148);
    let _e155 = copied_quad.w;
    observations[u32((base + 5u))] = u32(_e155);
    let _e162 = unsigned_pair.x;
    observations[u32((base + 6u))] = u32(_e162);
    let _e169 = unsigned_pair.y;
    observations[u32((base + 7u))] = u32(_e169);
    let _e177 = unsigned_triple.y;
    let _e181 = unsigned_triple.x;
    observations[u32((base + 8u))] = u32((i32(_e181) + (3i * i32(_e177))));
    let _e190 = unsigned_triple.z;
    observations[u32((base + 9u))] = u32(_e190);
    let _e197 = unsigned_quad.x;
    observations[u32((base + 10u))] = u32(_e197);
    let _e204 = unsigned_quad.y;
    observations[u32((base + 11u))] = u32(_e204);
    let _e211 = unsigned_quad.z;
    observations[u32((base + 12u))] = u32(_e211);
    let _e218 = unsigned_quad.w;
    observations[u32((base + 13u))] = u32(_e218);
    let _e225 = unsigned_triple.x;
    let _e227 = promoted(i32(_e225));
    observations[u32((base + 14u))] = _e227;
    let _e233 = unsigned_triple.z;
    let _e234 = field_kind(_e233);
    observations[u32((base + 15u))] = _e234;
}
