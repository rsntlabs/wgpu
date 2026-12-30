struct Sample_cuda_record_0_ {
    value: i32,
    payload: array<i32, 2>,
}

@group(0) @binding(0)
var<storage, read_write> out: array<u32>;

fn operator_u0026_u0026_(left_1: Sample_cuda_record_0_, right_1: Sample_cuda_record_0_) -> Sample_cuda_record_0_ {
    var left_2: Sample_cuda_record_0_;
    var right_2: Sample_cuda_record_0_;

    left_2 = left_1;
    right_2 = right_1;
    let _e7 = left_2.value;
    let _e10 = right_2.value;
    left_2.value = ((_e7 * 10i) + _e10);
    let _e18 = right_2.payload[0i];
    let _e19 = left_2.payload[1i];
    left_2.payload[1i] = (_e19 + _e18);
    let _e21 = left_2;
    return _e21;
}

fn operator_u007c_u007c(left_3: Sample_cuda_record_0_, right_3: Sample_cuda_record_0_) -> Sample_cuda_record_0_ {
    var left_4: Sample_cuda_record_0_;
    var right_4: Sample_cuda_record_0_;

    left_4 = left_3;
    right_4 = right_3;
    let _e7 = left_4.value;
    let _e10 = right_4.value;
    left_4.value = ((_e7 * 100i) + _e10);
    let _e18 = right_4.payload[1i];
    let _e19 = left_4.payload[0i];
    left_4.payload[0i] = (_e19 + _e18);
    let _e21 = left_4;
    return _e21;
}

fn operator_u0026_u0026_1(left_5: Sample_cuda_record_0_, right_5: i32) -> i32 {
    var left_6: Sample_cuda_record_0_;

    left_6 = left_5;
    let _e4 = left_6.value;
    return ((_e4 * 10i) + right_5);
}

fn operator_u007c_u007c_1(left_7: i32, right_6: Sample_cuda_record_0_) -> i32 {
    var right_7: Sample_cuda_record_0_;

    right_7 = right_6;
    let _e6 = right_7.value;
    return ((left_7 * 100i) + _e6);
}

fn operator_u0026_u0026_2(left_8: vec2<i32>, right_8: vec2<i32>) -> vec2<i32> {
    var left_9: vec2<i32>;
    var right_9: vec2<i32>;

    left_9 = left_8;
    right_9 = right_8;
    let _e6 = left_9.x;
    let _e9 = right_9.x;
    let _e13 = left_9.y;
    let _e16 = right_9.y;
    return vec2<i32>(((_e6 * 10i) + _e9), ((_e13 * 10i) + _e16));
}

fn operator_u007c_u007c_2(left_10: vec2<i32>, right_10: vec2<i32>) -> vec2<i32> {
    var left_11: vec2<i32>;
    var right_11: vec2<i32>;

    left_11 = left_10;
    right_11 = right_10;
    let _e6 = left_11.x;
    let _e9 = right_11.x;
    let _e13 = left_11.y;
    let _e16 = right_11.y;
    return vec2<i32>(((_e6 * 100i) + _e9), ((_e13 * 100i) + _e16));
}

@compute @workgroup_size(2, 1, 1)
fn logical_operators(@builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var left: Sample_cuda_record_0_;
    var right: Sample_cuda_record_0_;
    var both: Sample_cuda_record_0_;
    var either: Sample_cuda_record_0_;
    var first: vec2<i32>;
    var second: vec2<i32>;
    var local: Sample_cuda_record_0_;
    var local_1: Sample_cuda_record_0_;
    var counter: i32;
    var evaluated: Sample_cuda_record_0_;
    var local_2: Sample_cuda_record_0_;
    var local_3: Sample_cuda_record_0_;
    var local_4: bool;
    var local_5: bool;
    var local_6: bool;
    var local_7: bool;

    let base = (threadIdx.x * 24u);
    left.value = 2i;
    left.payload[0] = 3i;
    left.payload[1] = 4i;
    right.value = 5i;
    right.payload[0] = 6i;
    right.payload[1] = 7i;
    let _e20 = left;
    let _e21 = right;
    let _e22 = operator_u0026_u0026_(_e20, _e21);
    both = _e22;
    let _e24 = left;
    let _e25 = right;
    let _e26 = operator_u007c_u007c(_e24, _e25);
    either = _e26;
    let _e29 = both.value;
    out[u32((base + 0u))] = u32(_e29);
    let _e39 = both.payload[1i];
    out[u32((base + 1u))] = u32(_e39);
    let _e46 = either.value;
    out[u32((base + 2u))] = u32(_e46);
    let _e55 = either.payload[0i];
    out[u32((base + 3u))] = u32(_e55);
    let _e62 = left.value;
    out[u32((base + 4u))] = u32(_e62);
    let _e71 = left.payload[1i];
    out[u32((base + 5u))] = u32(_e71);
    let _e77 = left;
    let _e79 = operator_u0026_u0026_1(_e77, 9i);
    out[u32((base + 6u))] = u32(_e79);
    let _e85 = right;
    let _e87 = operator_u007c_u007c_1(0i, _e85);
    out[u32((base + 7u))] = u32(_e87);
    let _e93 = left;
    let _e94 = right;
    let _e95 = operator_u0026_u0026_(_e93, _e94);
    out[u32((base + 8u))] = u32(_e95.value);
    let _e102 = left;
    let _e103 = right;
    let _e104 = operator_u007c_u007c(_e102, _e103);
    out[u32((base + 9u))] = u32(_e104.payload[0i]);
    first = vec2<i32>(2i, 3i);
    second = vec2<i32>(4i, 5i);
    let _e121 = first;
    let _e122 = second;
    let _e123 = operator_u0026_u0026_2(_e121, _e122);
    out[u32((base + 10u))] = u32(_e123.x);
    let _e130 = first;
    let _e131 = second;
    let _e132 = operator_u007c_u007c_2(_e130, _e131);
    out[u32((base + 11u))] = u32(_e132.y);
    let _e139 = first;
    let _e140 = second;
    let _e141 = operator_u0026_u0026_2(_e139, _e140);
    let _e142 = first;
    let _e143 = operator_u0026_u0026_2(_e141, _e142);
    out[u32((base + 12u))] = u32(_e143.x);
    let _e150 = first;
    let _e151 = second;
    let _e152 = first;
    let _e153 = operator_u0026_u0026_2(_e151, _e152);
    let _e154 = operator_u007c_u007c_2(_e150, _e153);
    out[u32((base + 13u))] = u32(_e154.y);
    let _e161 = first;
    let _e162 = second;
    let _e163 = operator_u007c_u007c_2(_e161, _e162);
    let _e164 = first;
    let _e165 = operator_u0026_u0026_2(_e163, _e164);
    out[u32((base + 14u))] = u32(_e165.x);
    if true {
        let _e173 = left;
        local = _e173;
    } else {
        let _e175 = right;
        local = _e175;
    }
    let _e178 = local;
    let _e180 = operator_u0026_u0026_1(_e178, 1i);
    out[u32((base + 15u))] = u32(_e180);
    if true {
        let _e187 = left;
        let _e188 = right;
        let _e189 = operator_u0026_u0026_(_e187, _e188);
        local_1 = _e189;
    } else {
        let _e191 = right;
        let _e192 = left;
        let _e193 = operator_u007c_u007c(_e191, _e192);
        local_1 = _e193;
    }
    let _e196 = local_1;
    out[u32((base + 16u))] = u32(_e196.value);
    counter = 0i;
    if false {
        let _e206 = counter;
        counter = (_e206 + 1i);
        local_2.value = _e206;
        local_2.payload[0] = 1i;
        local_2.payload[1] = 2i;
        let _e216 = local_2;
        let _e217 = right;
        let _e218 = operator_u0026_u0026_(_e216, _e217);
        evaluated = _e218;
    } else {
        let _e220 = left;
        let _e221 = counter;
        counter = (_e221 + 1i);
        local_3.value = _e221;
        local_3.payload[0] = 1i;
        local_3.payload[1] = 2i;
        let _e231 = local_3;
        let _e232 = operator_u007c_u007c(_e220, _e231);
        evaluated = _e232;
    }
    let _e236 = evaluated.value;
    out[u32((base + 17u))] = u32(_e236);
    let _e242 = counter;
    out[u32((base + 18u))] = u32(_e242);
    local_4 = false;
    if false {
        let _e250 = left;
        let _e251 = right;
        let _e252 = operator_u0026_u0026_(_e250, _e251);
        local_4 = (_e252.value != 0i);
    }
    let _e256 = local_4;
    out[u32((base + 19u))] = u32(_e256);
    local_5 = true;
    if true {
    } else {
        let _e264 = left;
        let _e265 = right;
        let _e266 = operator_u007c_u007c(_e264, _e265);
        local_5 = (_e266.value != 0i);
    }
    let _e270 = local_5;
    out[u32((base + 20u))] = u32(_e270);
    let _e278 = (2i != 0i);
    local_6 = _e278;
    if _e278 {
        local_6 = (3i != 0i);
    }
    let _e283 = local_6;
    out[u32((base + 21u))] = u32(_e283);
    let _e291 = (0i != 0i);
    local_7 = _e291;
    if _e291 {
    } else {
        local_7 = (4i != 0i);
    }
    let _e296 = local_7;
    out[u32((base + 22u))] = u32(_e296);
    out[u32((base + 23u))] = threadIdx.x;
}
