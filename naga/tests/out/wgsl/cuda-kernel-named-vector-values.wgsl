struct int3_ {
    x: i32,
    y: i32,
    z: i32,
}

struct int1_ {
    x: i32,
}

struct type_3 {
    value: int1_,
}

struct uint1_ {
    x: u32,
}

struct type_4 {
    value: uint1_,
}

struct float1_ {
    x: f32,
}

struct type_6 {
    value: float1_,
}

struct type_7 {
    value: int3_,
}

struct uint3_ {
    x: u32,
    y: u32,
    z: u32,
}

struct type_8 {
    value: uint3_,
}

struct float3_ {
    x: f32,
    y: f32,
    z: f32,
}

struct type_9 {
    value: float3_,
}

@group(0) @binding(0)
var<storage, read_write> output: array<u32>;
@group(0) @binding(1)
var<uniform> signed1_1: type_3;
@group(0) @binding(2)
var<uniform> unsigned1_1: type_4;
@group(0) @binding(3)
var<uniform> real1_1: type_6;
@group(0) @binding(4)
var<uniform> signed3_1: type_7;
@group(0) @binding(5)
var<uniform> unsigned3_1: type_8;
@group(0) @binding(6)
var<uniform> real3_1: type_9;
@group(0) @binding(7)
var<storage> input: array<float3_>;

fn sum_pair(value: int3_) -> i32 {
    var value_1: int3_;

    value_1 = value;
    let _e4 = value_1.x;
    let _e5 = value_1.y;
    return (_e4 + _e5);
}

@compute @workgroup_size(4, 1, 1)
fn named_vectors(@builtin(local_invocation_id) threadIdx: vec3<u32>, @builtin(workgroup_id) blockIdx: vec3<u32>) {
    var signed1_: int1_;
    var unsigned1_: uint1_;
    var real1_: float1_;
    var signed3_: int3_;
    var unsigned3_: uint3_;
    var real3_: float3_;
    var original_signed: int1_;
    var original_real: float1_;
    var original_unsigned: uint3_;
    var stored: float3_;

    let _e4 = signed1_1.value;
    signed1_ = _e4;
    let _e8 = unsigned1_1.value;
    unsigned1_ = _e8;
    let _e12 = real1_1.value;
    real1_ = _e12;
    let _e16 = signed3_1.value;
    signed3_ = _e16;
    let _e20 = unsigned3_1.value;
    unsigned3_ = _e20;
    let _e24 = real3_1.value;
    real3_ = _e24;
    let lane = (threadIdx.x + (blockIdx.x * 4u));
    if (lane >= 4u) {
        return;
    }
    let base = (4u + (lane * 12u));
    let _e37 = signed1_;
    original_signed = _e37;
    let _e39 = real1_;
    original_real = _e39;
    let _e41 = unsigned3_;
    original_unsigned = _e41;
    let _e45 = signed1_.x;
    signed1_.x = (_e45 + i32(lane));
    let _e48 = unsigned1_.x;
    unsigned1_.x = (_e48 + lane);
    let _e52 = real1_.x;
    real1_.x = (_e52 + f32(lane));
    let _e55 = signed3_.x;
    let _e57 = signed3_.y;
    let _e60 = signed3_.z;
    signed3_ = int3_(_e55, _e57, (_e60 + i32(lane)));
    let _e64 = unsigned3_.y;
    unsigned3_.x = (_e64 + 1u);
    let _e69 = unsigned3_.z;
    unsigned3_.z = (_e69 + lane);
    let _e73 = input[lane];
    stored = _e73;
    let _e76 = signed1_.x;
    output[base] = u32((_e76 + 10i));
    let _e83 = unsigned1_.x;
    output[u32((base + 1u))] = _e83;
    let _e89 = real1_.x;
    output[u32((base + 2u))] = bitcast<u32>(_e89);
    let _e96 = signed3_.z;
    output[u32((base + 3u))] = u32((_e96 + 10i));
    let _e104 = signed3_;
    let _e105 = sum_pair(_e104);
    output[u32((base + 4u))] = u32(_e105);
    let _e113 = unsigned3_.x;
    let _e114 = unsigned3_.z;
    output[u32((base + 5u))] = (_e113 + _e114);
    let _e122 = real3_.x;
    let _e123 = real3_.y;
    let _e126 = real3_.z;
    output[u32((base + 6u))] = bitcast<u32>(((_e122 + _e123) + _e126));
    let _e134 = original_signed.x;
    output[u32((base + 7u))] = u32((_e134 + 10i));
    let _e144 = original_unsigned.x;
    let _e145 = original_unsigned.z;
    output[u32((base + 8u))] = (_e144 + _e145);
    let _e152 = original_real.x;
    output[u32((base + 9u))] = bitcast<u32>(_e152);
    let _e159 = stored.z;
    output[u32((base + 10u))] = bitcast<u32>(_e159);
    let _e167 = stored.x;
    let _e168 = real3_.x;
    output[u32((base + 11u))] = bitcast<u32>((_e167 + _e168));
}
