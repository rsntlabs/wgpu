enable wgpu_int16;

struct short3_ {
    x: i16,
    y: i16,
    z: i16,
}

struct type_4 {
    value: u32,
}

struct short1_ {
    x: i16,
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
var<storage> input: array<short3_>;
@group(0) @binding(1)
var<storage, read_write> output: array<short3_>;
@group(0) @binding(2)
var<storage, read_write> observations: array<u32>;
@group(0) @binding(3)
var<uniform> count: type_4;

@compute @workgroup_size(4, 1, 1)
fn braced_vector16_assignment(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var value: short3_;
    var local: short3_;
    var local_1: short3_;
    var cursor: u32;
    var local_2: short3_;
    var one: short1_;
    var local_3: short1_;
    var empty: short1_;
    var local_4: short1_;
    var two: vec2<i16>;
    var local_5: vec2<i16>;
    var four: vec4<i16>;
    var local_6: vec4<i16>;
    var local_7: short3_;
    var local_8: short3_;
    var local_9: short3_;
    var uone: ushort1_;
    var local_10: ushort1_;
    var copied: ushort1_;
    var utwo: vec2<u16>;
    var local_11: vec2<u16>;
    var uthree: ushort3_;
    var local_12: ushort3_;
    var ufour: vec4<u16>;
    var local_13: vec4<u16>;
    var local_14: vec4<u16>;

    let count_1 = count.value;
    let lane = ((blockIdx.x * 4u) + threadIdx.x);
    if (lane >= count_1) {
        return;
    }
    let base = (1u + (lane * 8u));
    let _e17 = input[lane];
    value = _e17;
    let _e20 = value.z;
    local.x = _e20;
    let _e24 = value.x;
    local.y = _e24;
    let _e27 = value.y;
    local.z = _e27;
    let _e29 = local;
    value = _e29;
    let _e30 = value;
    output[base] = _e30;
    local_1.x = i16(-(7i));
    local_1.y = i16();
    local_1.z = i16();
    let _e42 = local_1;
    value = _e42;
    let _e43 = value;
    output[u32((base + 1u))] = _e43;
    cursor = 0u;
    let _e50 = cursor;
    cursor = (_e50 + u32(1i));
    let _e54 = cursor;
    local_2.x = i16(_e54);
    let _e58 = cursor;
    cursor = (_e58 + u32(1i));
    let _e62 = cursor;
    local_2.y = i16(_e62);
    let _e65 = cursor;
    cursor = (_e65 + u32(1i));
    let _e69 = cursor;
    local_2.z = i16(_e69);
    let _e72 = local_2;
    let _e73 = cursor;
    cursor = (_e73 + u32(1i));
    output[u32((base + _e73))] = _e72;
    one.x = i16(-(99i));
    local_3 = short1_();
    let _e87 = local_3;
    one = _e87;
    let _e88 = one;
    empty = _e88;
    local_4.x = i16(-(3i));
    let _e95 = local_4;
    one = _e95;
    two.x = i16(-(5i));
    two.y = i16(6i);
    let _e105 = two.y;
    local_5.x = _e105;
    let _e109 = two.x;
    local_5.y = _e109;
    let _e111 = local_5;
    two = _e111;
    four.x = i16(1i);
    four.y = i16(2i);
    four.z = i16(3i);
    four.w = i16(4i);
    local_6.x = i16(-(9i));
    local_6.y = i16();
    local_6.z = i16();
    local_6.w = i16();
    let _e136 = local_6;
    four = _e136;
    let _e137 = cursor;
    local_7.x = i16(_e137);
    let _e142 = one.x;
    local_7.y = _e142;
    let _e145 = two.x;
    local_7.z = _e145;
    let _e147 = local_7;
    output[u32((base + 4u))] = _e147;
    let _e153 = two.y;
    local_8.x = _e153;
    let _e157 = four.x;
    local_8.y = _e157;
    let _e160 = four.y;
    local_8.z = _e160;
    let _e162 = local_8;
    output[u32((base + 5u))] = _e162;
    let _e168 = four.z;
    local_9.x = _e168;
    let _e172 = four.w;
    local_9.y = _e172;
    let _e175 = empty.x;
    local_9.z = _e175;
    let _e177 = local_9;
    output[u32((base + 6u))] = _e177;
    uone.x = u16(7i);
    local_10.x = u16(65535i);
    let _e190 = local_10;
    uone = _e190;
    copied.x = u16(0i);
    let _e195 = uone;
    copied = _e195;
    utwo.x = u16(1i);
    utwo.y = u16(2i);
    local_11.x = u16(65535i);
    local_11.y = u16(32768i);
    let _e210 = local_11;
    utwo = _e210;
    uthree.x = u16(1i);
    uthree.y = u16(2i);
    uthree.z = u16(3i);
    local_12.x = u16(12i);
    local_12.y = u16();
    local_12.z = u16();
    let _e229 = local_12;
    uthree = _e229;
    ufour.x = u16(1i);
    ufour.y = u16(2i);
    ufour.z = u16(3i);
    ufour.w = u16(4i);
    local_13 = vec4<u16>();
    let _e245 = local_13;
    ufour = _e245;
    local_14.x = u16(65535i);
    local_14.y = u16(32768i);
    local_14.z = u16();
    local_14.w = u16();
    let _e257 = local_14;
    ufour = _e257;
    let offset = (4u + (lane * 12u));
    let _e263 = copied.x;
    observations[offset] = u32(_e263);
    let _e268 = utwo.x;
    observations[u32((offset + 1u))] = u32(_e268);
    let _e275 = utwo.y;
    observations[u32((offset + 2u))] = u32(_e275);
    let _e282 = uthree.x;
    observations[u32((offset + 3u))] = u32(_e282);
    let _e289 = uthree.y;
    observations[u32((offset + 4u))] = u32(_e289);
    let _e296 = uthree.z;
    observations[u32((offset + 5u))] = u32(_e296);
    let _e303 = ufour.x;
    observations[u32((offset + 6u))] = u32(_e303);
    let _e310 = ufour.y;
    observations[u32((offset + 7u))] = u32(_e310);
    let _e317 = ufour.z;
    observations[u32((offset + 8u))] = u32(_e317);
    let _e324 = ufour.w;
    observations[u32((offset + 9u))] = u32(_e324);
}
