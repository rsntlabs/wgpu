struct AssignPair_cuda_record_0_ {
    x: i32,
    y: i32,
}

struct dim3_ {
    x: u32,
    y: u32,
    z: u32,
}

struct AssignBundle_cuda_record_1_ {
    pair: AssignPair_cuda_record_0_,
    values: array<u32, 2>,
    shape: dim3_,
}

struct type_5 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input: array<AssignPair_cuda_record_0_>;
@group(0) @binding(1)
var<storage, read_write> output: array<AssignBundle_cuda_record_1_>;
@group(0) @binding(2)
var<uniform> count: type_5;

@compute @workgroup_size(4, 1, 1)
fn record_braced_assignment(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var value: AssignBundle_cuda_record_1_;
    var local: AssignBundle_cuda_record_1_;
    var local_1: AssignBundle_cuda_record_1_;
    var local_2: u32;
    var local_3: u32;
    var target_: AssignPair_cuda_record_0_;
    var snapshot: AssignPair_cuda_record_0_;
    var local_4: AssignPair_cuda_record_0_;
    var local_5: AssignBundle_cuda_record_1_;
    var local_6: u32;
    var pairs: array<AssignPair_cuda_record_0_, 3>;
    var cursor: u32;
    var counter: u32;
    var local_7: AssignPair_cuda_record_0_;
    var local_8: i32;
    var local_9: i32;
    var local_10: AssignBundle_cuda_record_1_;
    var local_11: u32;
    var a: AssignPair_cuda_record_0_;
    var b: AssignPair_cuda_record_0_;
    var local_12: AssignPair_cuda_record_0_;
    var local_13: AssignPair_cuda_record_0_;
    var local_14: AssignBundle_cuda_record_1_;
    var local_15: u32;
    var copied: AssignBundle_cuda_record_1_;
    var local_16: AssignBundle_cuda_record_1_;
    var local_17: u32;
    var local_18: AssignPair_cuda_record_0_;
    var local_19: AssignPair_cuda_record_0_;

    let count_1 = count.value;
    let lane = ((blockIdx.x * 4u) + threadIdx.x);
    if (lane >= count_1) {
        return;
    }
    let base = (1u + (lane * 8u));
    value.pair.x = 9i;
    value.pair.y = 8i;
    value.values[0] = 7u;
    value.values[1] = 6u;
    value.shape = dim3_(5u, 4u, 3u);
    local = AssignBundle_cuda_record_1_(AssignPair_cuda_record_0_(), array<u32, 2>(), dim3_(1u, 1u, 1u));
    let _e39 = local;
    value = _e39;
    let _e40 = value;
    output[base] = _e40;
    local_1.pair.x = 7i;
    local_1.pair.y = 11i;
    local_1.values[0] = 13u;
    local_2 = 1u;
    loop {
        let _e54 = local_2;
        if (_e54 >= 2u) {
            break;
        }
        local_1.values[_e54] = u32();
        continuing {
            let _e59 = local_2;
            local_2 = (_e59 + 1u);
        }
    }
    local_1.shape = dim3_(1u, 1u, 1u);
    let _e67 = local_1;
    value = _e67;
    let _e68 = value;
    local_3 = u32((base + 1u));
    let _e73 = local_3;
    output[_e73] = _e68;
    let _e77 = input[lane];
    local_19 = _e77;
    let _e79 = local_19;
    local_18 = _e79;
    let _e81 = local_18;
    target_ = _e81;
    let _e84 = target_.y;
    local_4.x = _e84;
    let _e89 = target_.x;
    local_4.y = _e89;
    let _e90 = local_4;
    target_ = _e90;
    let _e91 = target_;
    snapshot = _e91;
    target_.x = 99i;
    let _e95 = snapshot;
    local_5.pair = _e95;
    let _e100 = target_.x;
    local_5.values[0] = u32(_e100);
    let _e105 = target_.y;
    local_5.values[1] = u32(_e105);
    local_5.shape = dim3_(17u, 19u, 23u);
    let _e112 = local_5;
    value = _e112;
    let _e113 = value;
    local_6 = u32((base + 3u));
    let _e118 = local_6;
    output[_e118] = _e113;
    pairs[0].x = 31i;
    pairs[0].y = 37i;
    pairs[1].x = 41i;
    pairs[1].y = 43i;
    pairs[2].x = 47i;
    pairs[2].y = 53i;
    cursor = 0u;
    counter = 0u;
    cursor = 1u;
    let _e141 = counter;
    counter = (_e141 + u32(1i));
    let _e145 = counter;
    local_8 = i32(_e145);
    let _e148 = local_8;
    local_7.x = _e148;
    let _e152 = counter;
    counter = (_e152 + u32(1i));
    let _e156 = counter;
    local_9 = i32(_e156);
    let _e159 = local_9;
    local_7.y = _e159;
    let _e160 = local_7;
    let _e161 = cursor;
    cursor = (_e161 + u32(1i));
    pairs[_e161] = _e160;
    let _e168 = pairs[0i];
    local_10.pair = _e168;
    let _e175 = pairs[1i].x;
    local_10.values[0] = u32(_e175);
    let _e182 = pairs[1i].y;
    local_10.values[1] = u32(_e182);
    let _e185 = cursor;
    let _e186 = counter;
    let _e190 = pairs[2i].x;
    local_10.shape = dim3_(_e185, _e186, u32(_e190));
    let _e193 = local_10;
    value = _e193;
    let _e194 = value;
    local_11 = u32((base + 4u));
    let _e199 = local_11;
    output[_e199] = _e194;
    a.x = 3i;
    a.y = 7i;
    b.x = 11i;
    b.y = 13i;
    local_12.x = 17i;
    local_12.y = 19i;
    let _e216 = local_12;
    b = _e216;
    let _e217 = b;
    a = _e217;
    a.x = 23i;
    local_13.x = 29i;
    local_13.y = 31i;
    let _e225 = local_13;
    if ((lane & 1u) != 0u) {
        a = _e225;
    } else {
        b = _e225;
    }
    let _e230 = a;
    local_14.pair = _e230;
    let _e235 = b.x;
    local_14.values[0] = u32(_e235);
    let _e240 = b.y;
    local_14.values[1] = u32(_e240);
    local_14.shape = dim3_(1u, 1u, 1u);
    let _e247 = local_14;
    value = _e247;
    let _e248 = value;
    local_15 = u32((base + 5u));
    let _e253 = local_15;
    output[_e253] = _e248;
    copied = AssignBundle_cuda_record_1_(AssignPair_cuda_record_0_(), array<u32, 2>(), dim3_(1u, 1u, 1u));
    let _e263 = value;
    local_16 = _e263;
    let _e265 = local_16;
    copied = _e265;
    value.pair.x = 101i;
    let _e269 = copied;
    local_17 = u32((base + 6u));
    let _e274 = local_17;
    output[_e274] = _e269;
}
