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
    var target_: AssignPair_cuda_record_0_;
    var snapshot: AssignPair_cuda_record_0_;
    var local_3: AssignPair_cuda_record_0_;
    var local_4: AssignBundle_cuda_record_1_;
    var pairs: array<AssignPair_cuda_record_0_, 3>;
    var cursor: u32;
    var counter: u32;
    var local_5: AssignPair_cuda_record_0_;
    var local_6: AssignBundle_cuda_record_1_;
    var a: AssignPair_cuda_record_0_;
    var b: AssignPair_cuda_record_0_;
    var local_7: AssignPair_cuda_record_0_;
    var local_8: AssignPair_cuda_record_0_;
    var local_9: AssignBundle_cuda_record_1_;
    var copied: AssignBundle_cuda_record_1_;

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
    output[u32((base + 1u))] = _e68;
    let _e75 = input[lane];
    target_ = _e75;
    let _e78 = target_.y;
    local_3.x = _e78;
    let _e83 = target_.x;
    local_3.y = _e83;
    let _e84 = local_3;
    target_ = _e84;
    let _e85 = target_;
    snapshot = _e85;
    target_.x = 99i;
    let _e89 = snapshot;
    local_4.pair = _e89;
    let _e94 = target_.x;
    local_4.values[0] = u32(_e94);
    let _e99 = target_.y;
    local_4.values[1] = u32(_e99);
    local_4.shape = dim3_(17u, 19u, 23u);
    let _e106 = local_4;
    value = _e106;
    let _e107 = value;
    output[u32((base + 3u))] = _e107;
    pairs[0].x = 31i;
    pairs[0].y = 37i;
    pairs[1].x = 41i;
    pairs[1].y = 43i;
    pairs[2].x = 47i;
    pairs[2].y = 53i;
    cursor = 0u;
    counter = 0u;
    cursor = 1u;
    let _e133 = counter;
    counter = (_e133 + u32(1i));
    let _e137 = counter;
    local_5.x = i32(_e137);
    let _e142 = counter;
    counter = (_e142 + u32(1i));
    let _e146 = counter;
    local_5.y = i32(_e146);
    let _e148 = local_5;
    let _e149 = cursor;
    cursor = (_e149 + u32(1i));
    pairs[_e149] = _e148;
    let _e156 = pairs[0i];
    local_6.pair = _e156;
    let _e163 = pairs[1i].x;
    local_6.values[0] = u32(_e163);
    let _e170 = pairs[1i].y;
    local_6.values[1] = u32(_e170);
    let _e173 = cursor;
    let _e174 = counter;
    let _e178 = pairs[2i].x;
    local_6.shape = dim3_(_e173, _e174, u32(_e178));
    let _e181 = local_6;
    value = _e181;
    let _e182 = value;
    output[u32((base + 4u))] = _e182;
    a.x = 3i;
    a.y = 7i;
    b.x = 11i;
    b.y = 13i;
    local_7.x = 17i;
    local_7.y = 19i;
    let _e202 = local_7;
    b = _e202;
    let _e203 = b;
    a = _e203;
    a.x = 23i;
    local_8.x = 29i;
    local_8.y = 31i;
    let _e211 = local_8;
    if ((lane & 1u) != 0u) {
        a = _e211;
    } else {
        b = _e211;
    }
    let _e216 = a;
    local_9.pair = _e216;
    let _e221 = b.x;
    local_9.values[0] = u32(_e221);
    let _e226 = b.y;
    local_9.values[1] = u32(_e226);
    local_9.shape = dim3_(1u, 1u, 1u);
    let _e233 = local_9;
    value = _e233;
    let _e234 = value;
    output[u32((base + 5u))] = _e234;
    copied = AssignBundle_cuda_record_1_(AssignPair_cuda_record_0_(), array<u32, 2>(), dim3_(1u, 1u, 1u));
    let _e247 = value;
    copied = _e247;
    value.pair.x = 101i;
    let _e251 = copied;
    output[u32((base + 6u))] = _e251;
}
