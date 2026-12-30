struct dim3_ {
    x: u32,
    y: u32,
    z: u32,
}

struct uint3_ {
    x: u32,
    y: u32,
    z: u32,
}

struct type_2 {
    value: dim3_,
}

@group(0) @binding(0)
var<storage, read_write> output: array<u32>;
@group(0) @binding(1)
var<uniform> shape_1: type_2;
@group(0) @binding(2)
var<uniform> fixed_1: type_2;

fn kind(param: dim3_) -> u32 {
    return 11u;
}

fn kind_1(param_1: uint3_) -> u32 {
    return 22u;
}

@compute @workgroup_size(4, 1, 1)
fn dim3_values(@builtin(local_invocation_id) threadIdx: vec3<u32>, @builtin(workgroup_id) blockIdx: vec3<u32>) {
    var shape: dim3_;
    var fixed: dim3_;
    var original: dim3_;
    var packed: uint3_;
    var restored: dim3_;
    var local: dim3_;
    var partial: dim3_;
    var lane: u32;

    let _e4 = shape_1.value;
    shape = _e4;
    let _e8 = fixed_1.value;
    fixed = _e8;
    let lane_1 = (threadIdx.x + (blockIdx.x * 4u));
    if (lane_1 >= 4u) {
        return;
    }
    let base = (4u + (lane_1 * 14u));
    let _e21 = shape;
    original = _e21;
    let _e23 = original;
    packed = uint3_(_e23.x, _e23.y, _e23.z);
    let _e29 = packed;
    restored = dim3_(_e29.x, _e29.y, _e29.z);
    lane = u32();
    lane = lane_1;
    let _e38 = lane;
    let _e40 = shape.x;
    shape.x = (_e40 + _e38);
    let _e44 = shape.y;
    shape.y = (_e44 + 2u);
    let _e49 = shape.x;
    let _e51 = shape.y;
    shape = dim3_(_e49, _e51, 1u);
    local = dim3_(1u, 1u, 1u);
    partial = dim3_(2u, 1u, 1u);
    let _e65 = original.x;
    output[base] = _e65;
    let _e69 = original.y;
    output[u32((base + 1u))] = _e69;
    let _e75 = original.z;
    output[u32((base + 2u))] = _e75;
    let _e81 = shape.x;
    output[u32((base + 3u))] = _e81;
    let _e87 = shape.y;
    output[u32((base + 4u))] = _e87;
    let _e93 = shape.z;
    output[u32((base + 5u))] = _e93;
    let _e100 = local.x;
    let _e101 = local.y;
    let _e104 = local.z;
    output[u32((base + 6u))] = ((_e100 + _e101) + _e104);
    let _e111 = fixed.x;
    output[u32((base + 7u))] = _e111;
    let _e117 = fixed.y;
    output[u32((base + 8u))] = _e117;
    let _e123 = fixed.z;
    output[u32((base + 9u))] = _e123;
    let _e128 = shape;
    let _e129 = kind(_e128);
    let _e130 = packed;
    let _e131 = kind_1(_e130);
    output[u32((base + 10u))] = (_e129 + _e131);
    let _e139 = restored.x;
    let _e140 = restored.y;
    let _e143 = restored.z;
    output[u32((base + 11u))] = ((_e139 ^ _e140) ^ _e143);
    output[u32((base + 12u))] = 4u;
    let _e156 = partial.y;
    let _e157 = partial.z;
    output[u32((base + 13u))] = (_e156 + _e157);
}
