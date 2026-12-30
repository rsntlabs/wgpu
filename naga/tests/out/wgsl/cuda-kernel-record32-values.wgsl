struct Five_cuda_record_0_ {
    a: i32,
    b: u32,
    c: f32,
    d: u32,
    e: i32,
}

struct Six_cuda_record_1_ {
    a: i32,
    b: u32,
    c: f32,
    d: u32,
    e: i32,
    f: u32,
}

struct Seven_cuda_record_2_ {
    a: i32,
    b: u32,
    c: f32,
    d: u32,
    e: i32,
    f: u32,
    g: f32,
}

struct Eight_cuda_record_3_ {
    a: i32,
    b: u32,
    c: f32,
    d: u32,
    e: i32,
    f: u32,
    g: f32,
    h: u32,
}

struct Small_cuda_record_4_ {
    value: u32,
}

struct type_4 {
    value: Five_cuda_record_0_,
}

struct type_5 {
    value: Six_cuda_record_1_,
}

struct type_6 {
    value: Seven_cuda_record_2_,
}

struct type_7 {
    value: Eight_cuda_record_3_,
}

struct type_8 {
    value: Small_cuda_record_4_,
}

@group(0) @binding(0)
var<storage, read_write> output: array<u32>;
@group(0) @binding(1)
var<uniform> five_1: type_4;
@group(0) @binding(2)
var<uniform> six_1: type_5;
@group(0) @binding(3)
var<uniform> seven_1: type_6;
@group(0) @binding(4)
var<uniform> eight_1: type_7;
@group(0) @binding(5)
var<uniform> small_1: type_8;
@group(0) @binding(6)
var<storage> input: array<Five_cuda_record_0_>;

@compute @workgroup_size(4, 1, 1)
fn record32_values(@builtin(local_invocation_id) threadIdx: vec3<u32>, @builtin(workgroup_id) blockIdx: vec3<u32>) {
    var five: Five_cuda_record_0_;
    var six: Six_cuda_record_1_;
    var seven: Seven_cuda_record_2_;
    var eight: Eight_cuda_record_3_;
    var small: Small_cuda_record_4_;
    var original: Five_cuda_record_0_;
    var saved: Seven_cuda_record_2_;
    var changed: Eight_cuda_record_3_;
    var stored: Five_cuda_record_0_;
    var lane: u32;

    let _e4 = five_1.value;
    five = _e4;
    let _e8 = six_1.value;
    six = _e8;
    let _e12 = seven_1.value;
    seven = _e12;
    let _e16 = eight_1.value;
    eight = _e16;
    let _e20 = small_1.value;
    small = _e20;
    let lane_1 = (threadIdx.x + (blockIdx.x * 4u));
    if (lane_1 >= 4u) {
        return;
    }
    let base = (4u + (lane_1 * 12u));
    let _e33 = five;
    original = _e33;
    let _e35 = seven;
    saved = _e35;
    lane = u32();
    lane = lane_1;
    let _e40 = lane;
    let _e43 = five.e;
    five.e = (_e43 + i32(_e40));
    let _e48 = seven.g;
    seven.g = (_e48 + f32(lane_1));
    let _e50 = eight;
    changed = _e50;
    let _e53 = changed.h;
    changed.h = (_e53 + lane_1);
    let _e55 = changed;
    eight = _e55;
    let _e58 = input[lane_1];
    stored = _e58;
    let _e61 = original.e;
    output[base] = u32((_e61 + 30i));
    let _e68 = five.e;
    output[u32((base + 1u))] = u32((_e68 + 30i));
    let _e77 = six.e;
    output[u32((base + 2u))] = u32((_e77 + 30i));
    let _e86 = six.f;
    output[u32((base + 3u))] = _e86;
    let _e92 = seven.g;
    output[u32((base + 4u))] = bitcast<u32>(_e92);
    let _e99 = saved.g;
    output[u32((base + 5u))] = bitcast<u32>(_e99);
    let _e106 = eight.h;
    output[u32((base + 6u))] = _e106;
    let _e112 = eight.f;
    output[u32((base + 7u))] = _e112;
    let _e118 = eight.g;
    output[u32((base + 8u))] = bitcast<u32>(_e118);
    let _e125 = eight.e;
    output[u32((base + 9u))] = u32((_e125 + 30i));
    let _e134 = small.value;
    output[u32((base + 10u))] = _e134;
    let _e141 = stored.a;
    let _e142 = stored.e;
    let _e146 = stored.b;
    let _e149 = stored.d;
    let _e152 = stored.c;
    output[u32((base + 11u))] = (((u32((_e141 + _e142)) + _e146) + _e149) + u32(_e152));
}
