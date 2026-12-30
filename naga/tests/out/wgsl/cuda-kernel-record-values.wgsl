struct One_cuda_record_0_ {
    x: i32,
}

struct Two_cuda_record_1_ {
    x: u32,
    y: f32,
}

struct Trio_cuda_record_2_ {
    x: i32,
    y: u32,
    z: f32,
}

struct Four_cuda_record_3_ {
    x: i32,
    y: u32,
    z: f32,
    w: u32,
}

struct Twin_cuda_record_4_ {
    x: i32,
    y: u32,
    z: f32,
}

struct type_4 {
    value: One_cuda_record_0_,
}

struct type_5 {
    value: Two_cuda_record_1_,
}

struct type_6 {
    value: Trio_cuda_record_2_,
}

struct type_7 {
    value: Four_cuda_record_3_,
}

@group(0) @binding(0)
var<storage, read_write> output: array<u32>;
@group(0) @binding(1)
var<uniform> one_1: type_4;
@group(0) @binding(2)
var<uniform> two_1: type_5;
@group(0) @binding(3)
var<uniform> three_1: type_6;
@group(0) @binding(4)
var<uniform> four_1: type_7;
@group(0) @binding(5)
var<storage> input: array<Trio_cuda_record_2_>;

fn kind(param: Trio_cuda_record_2_) -> u32 {
    return 11u;
}

fn kind_1(param_1: Twin_cuda_record_4_) -> u32 {
    return 22u;
}

@compute @workgroup_size(4, 1, 1)
fn record_values(@builtin(local_invocation_id) threadIdx: vec3<u32>, @builtin(workgroup_id) blockIdx: vec3<u32>) {
    var one: One_cuda_record_0_;
    var two: Two_cuda_record_1_;
    var three: Trio_cuda_record_2_;
    var four: Four_cuda_record_3_;
    var original: Trio_cuda_record_2_;
    var changed: Four_cuda_record_3_;
    var other: Twin_cuda_record_4_;
    var stored: Trio_cuda_record_2_;
    var lane: u32;

    let _e4 = one_1.value;
    one = _e4;
    let _e8 = two_1.value;
    two = _e8;
    let _e12 = three_1.value;
    three = _e12;
    let _e16 = four_1.value;
    four = _e16;
    let lane_1 = (threadIdx.x + (blockIdx.x * 4u));
    if (lane_1 >= 4u) {
        return;
    }
    let base = (4u + (lane_1 * 12u));
    let _e29 = three;
    original = _e29;
    let _e33 = one.x;
    one.x = (_e33 + i32(lane_1));
    lane = u32();
    lane = lane_1;
    let _e38 = lane;
    let _e40 = three.y;
    three.y = (_e40 + _e38);
    let _e45 = three.x;
    three.x = (_e45 - i32(lane_1));
    let _e47 = four;
    changed = _e47;
    let _e51 = changed.x;
    changed.x = (_e51 + i32(lane_1));
    let _e54 = changed.y;
    changed.y = (_e54 + 1u);
    let _e58 = changed.z;
    changed.z = (_e58 * 2f);
    let _e61 = changed;
    four = _e61;
    let _e63 = original.x;
    other.x = _e63;
    let _e67 = original.y;
    other.y = _e67;
    let _e70 = original.z;
    other.z = _e70;
    let _e74 = input[lane_1];
    stored = _e74;
    let _e77 = one.x;
    output[base] = u32((_e77 + 10i));
    let _e84 = two.x;
    output[u32((base + 1u))] = _e84;
    let _e90 = two.y;
    output[u32((base + 2u))] = bitcast<u32>(_e90);
    let _e97 = three.x;
    output[u32((base + 3u))] = u32((_e97 + 20i));
    let _e106 = three.y;
    output[u32((base + 4u))] = _e106;
    let _e112 = three.z;
    output[u32((base + 5u))] = bitcast<u32>(_e112);
    let _e119 = four.x;
    output[u32((base + 6u))] = u32((_e119 + 20i));
    let _e128 = four.y;
    output[u32((base + 7u))] = _e128;
    let _e134 = four.z;
    output[u32((base + 8u))] = bitcast<u32>(_e134);
    let _e141 = four.w;
    output[u32((base + 9u))] = _e141;
    let _e147 = original.y;
    output[u32((base + 10u))] = _e147;
    let _e152 = three;
    let _e153 = kind(_e152);
    let _e154 = other;
    let _e155 = kind_1(_e154);
    let _e158 = stored.x;
    let _e162 = stored.y;
    let _e165 = stored.z;
    output[u32((base + 11u))] = ((((_e153 + _e155) + u32(_e158)) + _e162) + u32(_e165));
}
