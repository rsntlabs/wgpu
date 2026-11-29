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
    var local_2: u32;
    var cursor: u32;
    var local_3: u32;
    var local_4: short3_;
    var one: short1_;
    var local_5: short1_;
    var empty: short1_;
    var local_6: short1_;
    var two: vec2<i16>;
    var local_7: vec2<i16>;
    var four: vec4<i16>;
    var local_8: vec4<i16>;
    var local_9: u32;
    var local_10: short3_;
    var local_11: u32;
    var local_12: short3_;
    var local_13: u32;
    var local_14: short3_;
    var uone: ushort1_;
    var local_15: ushort1_;
    var copied: ushort1_;
    var local_16: ushort1_;
    var utwo: vec2<u16>;
    var local_17: vec2<u16>;
    var uthree: ushort3_;
    var local_18: ushort3_;
    var ufour: vec4<u16>;
    var local_19: vec4<u16>;
    var local_20: vec4<u16>;
    var local_21: u32;
    var local_22: u32;
    var local_23: u32;
    var local_24: u32;
    var local_25: u32;
    var local_26: u32;
    var local_27: u32;
    var local_28: u32;
    var local_29: u32;
    var local_30: short3_;
    var local_31: short3_;

    let count_1 = count.value;
    let lane = ((blockIdx.x * 4u) + threadIdx.x);
    if (lane >= count_1) {
        return;
    }
    let base = (1u + (lane * 8u));
    let _e17 = input[lane];
    local_31 = _e17;
    let _e19 = local_31;
    local_30 = _e19;
    let _e21 = local_30;
    value = _e21;
    let _e24 = value.z;
    local.x = _e24;
    let _e28 = value.x;
    local.y = _e28;
    let _e31 = value.y;
    local.z = _e31;
    let _e33 = local;
    value = _e33;
    let _e34 = value;
    output[base] = _e34;
    local_1.x = i16(-(7i));
    local_1.y = i16();
    local_1.z = i16();
    let _e46 = local_1;
    value = _e46;
    let _e47 = value;
    local_2 = u32((base + 1u));
    let _e52 = local_2;
    output[_e52] = _e47;
    cursor = 0u;
    let _e56 = cursor;
    cursor = (_e56 + u32(1i));
    let _e60 = cursor;
    local_4.x = i16(_e60);
    let _e64 = cursor;
    cursor = (_e64 + u32(1i));
    let _e68 = cursor;
    local_4.y = i16(_e68);
    let _e71 = cursor;
    cursor = (_e71 + u32(1i));
    let _e75 = cursor;
    local_4.z = i16(_e75);
    let _e78 = local_4;
    let _e79 = cursor;
    cursor = (_e79 + u32(1i));
    local_3 = u32((base + _e79));
    let _e86 = local_3;
    output[_e86] = _e78;
    one.x = i16(-(99i));
    local_5 = short1_();
    let _e95 = local_5;
    one = _e95;
    let _e96 = one;
    empty = _e96;
    local_6.x = i16(-(3i));
    let _e103 = local_6;
    one = _e103;
    two.x = i16(-(5i));
    two.y = i16(6i);
    let _e113 = two.y;
    local_7.x = _e113;
    let _e117 = two.x;
    local_7.y = _e117;
    let _e119 = local_7;
    two = _e119;
    four.x = i16(1i);
    four.y = i16(2i);
    four.z = i16(3i);
    four.w = i16(4i);
    local_8.x = i16(-(9i));
    local_8.y = i16();
    local_8.z = i16();
    local_8.w = i16();
    let _e144 = local_8;
    four = _e144;
    let _e145 = cursor;
    local_10.x = i16(_e145);
    let _e150 = one.x;
    local_10.y = _e150;
    let _e153 = two.x;
    local_10.z = _e153;
    let _e155 = local_10;
    local_9 = u32((base + 4u));
    let _e160 = local_9;
    output[_e160] = _e155;
    let _e163 = two.y;
    local_12.x = _e163;
    let _e167 = four.x;
    local_12.y = _e167;
    let _e170 = four.y;
    local_12.z = _e170;
    let _e172 = local_12;
    local_11 = u32((base + 5u));
    let _e177 = local_11;
    output[_e177] = _e172;
    let _e180 = four.z;
    local_14.x = _e180;
    let _e184 = four.w;
    local_14.y = _e184;
    let _e187 = empty.x;
    local_14.z = _e187;
    let _e189 = local_14;
    local_13 = u32((base + 6u));
    let _e194 = local_13;
    output[_e194] = _e189;
    uone.x = u16(7i);
    local_15.x = u16(65535i);
    let _e204 = local_15;
    uone = _e204;
    copied.x = u16(0i);
    let _e209 = uone;
    local_16 = _e209;
    let _e211 = local_16;
    copied = _e211;
    utwo.x = u16(1i);
    utwo.y = u16(2i);
    local_17.x = u16(65535i);
    local_17.y = u16(32768i);
    let _e226 = local_17;
    utwo = _e226;
    uthree.x = u16(1i);
    uthree.y = u16(2i);
    uthree.z = u16(3i);
    local_18.x = u16(12i);
    local_18.y = u16();
    local_18.z = u16();
    let _e245 = local_18;
    uthree = _e245;
    ufour.x = u16(1i);
    ufour.y = u16(2i);
    ufour.z = u16(3i);
    ufour.w = u16(4i);
    local_19 = vec4<u16>();
    let _e261 = local_19;
    ufour = _e261;
    local_20.x = u16(65535i);
    local_20.y = u16(32768i);
    local_20.z = u16();
    local_20.w = u16();
    let _e273 = local_20;
    ufour = _e273;
    let offset = (4u + (lane * 12u));
    let _e279 = copied.x;
    observations[offset] = u32(_e279);
    let _e284 = utwo.x;
    local_21 = u32((offset + 1u));
    let _e290 = local_21;
    observations[_e290] = u32(_e284);
    let _e293 = utwo.y;
    local_22 = u32((offset + 2u));
    let _e299 = local_22;
    observations[_e299] = u32(_e293);
    let _e302 = uthree.x;
    local_23 = u32((offset + 3u));
    let _e308 = local_23;
    observations[_e308] = u32(_e302);
    let _e311 = uthree.y;
    local_24 = u32((offset + 4u));
    let _e317 = local_24;
    observations[_e317] = u32(_e311);
    let _e320 = uthree.z;
    local_25 = u32((offset + 5u));
    let _e326 = local_25;
    observations[_e326] = u32(_e320);
    let _e329 = ufour.x;
    local_26 = u32((offset + 6u));
    let _e335 = local_26;
    observations[_e335] = u32(_e329);
    let _e338 = ufour.y;
    local_27 = u32((offset + 7u));
    let _e344 = local_27;
    observations[_e344] = u32(_e338);
    let _e347 = ufour.z;
    local_28 = u32((offset + 8u));
    let _e353 = local_28;
    observations[_e353] = u32(_e347);
    let _e356 = ufour.w;
    local_29 = u32((offset + 9u));
    let _e362 = local_29;
    observations[_e362] = u32(_e356);
}
