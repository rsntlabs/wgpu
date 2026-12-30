struct ReturnPair_cuda_record_0_ {
    x: i32,
    y: i32,
}

struct dim3_ {
    x: u32,
    y: u32,
    z: u32,
}

struct ReturnBundle_cuda_record_1_ {
    pair: ReturnPair_cuda_record_0_,
    values: array<u32, 2>,
    shape: dim3_,
}

struct type_6 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input: array<ReturnPair_cuda_record_0_>;
@group(0) @binding(1)
var<storage, read_write> output: array<ReturnBundle_cuda_record_1_>;
@group(0) @binding(2)
var<uniform> count: type_6;

fn record_return_empty() -> ReturnBundle_cuda_record_1_ {
    var local_41: ReturnBundle_cuda_record_1_;

    local_41 = ReturnBundle_cuda_record_1_(ReturnPair_cuda_record_0_(), array<u32, 2>(), dim3_(1u, 1u, 1u));
    let _e8 = local_41;
    return _e8;
}

fn record_return_partial() -> ReturnBundle_cuda_record_1_ {
    var local_42: ReturnBundle_cuda_record_1_;
    var local_43: u32;

    local_42.pair.x = 7i;
    local_42.pair.y = 11i;
    local_42.values[0] = u32(13i);
    local_43 = 1u;
    loop {
        let _e13 = local_43;
        if (_e13 >= 2u) {
            break;
        }
        local_42.values[_e13] = u32();
        continuing {
            let _e17 = local_43;
            local_43 = (_e17 + 1u);
        }
    }
    local_42.shape = dim3_(1u, 1u, 1u);
    let _e25 = local_42;
    return _e25;
}

fn record_return_choose(flag: bool, a: ReturnPair_cuda_record_0_, b: ReturnPair_cuda_record_0_) -> ReturnPair_cuda_record_0_ {
    var a_1: ReturnPair_cuda_record_0_;
    var b_1: ReturnPair_cuda_record_0_;
    var local_44: ReturnPair_cuda_record_0_;

    a_1 = a;
    b_1 = b;
    if flag {
        let _e5 = a_1;
        local_44 = _e5;
    } else {
        let _e7 = b_1;
        local_44 = _e7;
    }
    let _e10 = local_44;
    return _e10;
}

fn record_return_copy_ReturnBundle(value: ReturnBundle_cuda_record_1_) -> ReturnBundle_cuda_record_1_ {
    var value_1: ReturnBundle_cuda_record_1_;
    var local_45: ReturnBundle_cuda_record_1_;

    value_1 = value;
    let _e3 = value_1;
    local_45 = _e3;
    let _e4 = local_45;
    return _e4;
}

@compute @workgroup_size(4, 1, 1)
fn record_braced_return(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var counter: u32;
    var local: ReturnBundle_cuda_record_1_;
    var selected: ReturnPair_cuda_record_0_;
    var local_1: ReturnPair_cuda_record_0_;
    var original: ReturnBundle_cuda_record_1_;
    var metadata: ReturnBundle_cuda_record_1_;
    var early: bool;
    var local_2: ReturnBundle_cuda_record_1_;
    var local_3: u32;
    var local_4: u32;
    var local_5: u32;
    var local_6: u32;
    var local_7: u32;
    var local_8: u32;
    var local_9: ReturnBundle_cuda_record_1_;
    var local_10: u32;
    var local_11: u32;
    var local_12: u32;
    var local_13: u32;
    var local_14: u32;
    var local_15: u32;
    var local_16: u32;
    var local_17: u32;
    var local_18: u32;
    var local_19: u32;
    var local_20: u32;
    var local_21: u32;
    var local_22: u32;
    var local_23: u32;
    var local_24: u32;
    var local_25: u32;
    var local_26: u32;
    var local_27: u32;
    var local_28: u32;
    var local_29: u32;
    var local_30: u32;
    var local_31: u32;
    var local_32: u32;
    var local_33: u32;
    var local_34: u32;
    var local_35: u32;
    var local_36: u32;
    var local_37: u32;
    var local_38: u32;
    var local_39: u32;
    var local_40: bool;

    let count_1 = count.value;
    let lane = ((blockIdx.x * 4u) + threadIdx.x);
    if (lane >= count_1) {
        return;
    }
    let base = (1u + (lane * 6u));
    let _e15 = record_return_empty();
    output[base] = _e15;
    let _e18 = record_return_partial();
    output[u32((base + 1u))] = _e18;
    counter = 0u;
    early = bool();
    local_2 = ReturnBundle_cuda_record_1_();
    local_3 = u32();
    local_4 = u32();
    local_5 = u32();
    local_6 = u32();
    local_7 = u32();
    local_8 = u32();
    local_9 = ReturnBundle_cuda_record_1_();
    local_10 = u32();
    local_11 = u32();
    local_12 = u32();
    local_13 = u32();
    local_14 = u32();
    local_15 = u32();
    local_16 = u32();
    local_17 = u32();
    local_18 = u32();
    local_19 = u32();
    local_20 = u32();
    local_21 = u32();
    local_22 = u32();
    local_23 = u32();
    local_24 = u32();
    local_25 = u32();
    local_26 = u32();
    local_27 = u32();
    local_28 = u32();
    local_29 = u32();
    local_30 = u32();
    local_31 = u32();
    local_32 = u32();
    local_33 = u32();
    local_34 = u32();
    local_35 = u32();
    local_36 = u32();
    local_37 = u32();
    local_38 = u32();
    local_39 = u32();
    local_40 = false;
    loop {
        early = ((lane & 1u) != 0u);
        let _e110 = early;
        if _e110 {
            let _e113 = counter;
            local_16 = _e113;
            let _e115 = local_16;
            counter = (_e115 + u32(1i));
            let _e119 = counter;
            local_17 = _e119;
            let _e121 = local_17;
            local_3 = _e121;
            let _e123 = local_3;
            local_2.pair.x = i32(_e123);
            let _e127 = counter;
            local_18 = _e127;
            let _e129 = local_18;
            counter = (_e129 + u32(1i));
            let _e133 = counter;
            local_19 = _e133;
            let _e135 = local_19;
            local_4 = _e135;
            let _e137 = local_4;
            local_2.pair.y = i32(_e137);
            let _e140 = counter;
            local_20 = _e140;
            let _e142 = local_20;
            counter = (_e142 + u32(1i));
            let _e146 = counter;
            local_21 = _e146;
            let _e148 = local_21;
            local_5 = _e148;
            let _e150 = local_5;
            local_2.values[0] = _e150;
            let _e153 = counter;
            local_22 = _e153;
            let _e155 = local_22;
            counter = (_e155 + u32(1i));
            let _e159 = counter;
            local_23 = _e159;
            let _e161 = local_23;
            local_6 = _e161;
            let _e163 = local_6;
            local_2.values[1] = _e163;
            let _e165 = counter;
            local_24 = _e165;
            let _e167 = local_24;
            counter = (_e167 + u32(1i));
            let _e171 = counter;
            local_25 = _e171;
            let _e173 = local_25;
            local_7 = _e173;
            let _e175 = local_7;
            let _e176 = counter;
            local_26 = _e176;
            let _e178 = local_26;
            counter = (_e178 + u32(1i));
            let _e182 = counter;
            local_27 = _e182;
            let _e184 = local_27;
            local_8 = _e184;
            let _e186 = local_8;
            local_2.shape = dim3_(_e175, _e186, 1u);
            let _e189 = local_2;
            local = _e189;
            local_40 = true;
            break;
        }
        let _e192 = counter;
        counter = (_e192 + 3u);
        let _e197 = counter;
        local_28 = _e197;
        let _e199 = local_28;
        counter = (_e199 + u32(1i));
        let _e203 = counter;
        local_29 = _e203;
        let _e205 = local_29;
        local_10 = _e205;
        let _e207 = local_10;
        local_9.pair.x = i32(_e207);
        let _e211 = counter;
        local_30 = _e211;
        let _e213 = local_30;
        counter = (_e213 + u32(1i));
        let _e217 = counter;
        local_31 = _e217;
        let _e219 = local_31;
        local_11 = _e219;
        let _e221 = local_11;
        local_9.pair.y = i32(_e221);
        let _e224 = counter;
        local_32 = _e224;
        let _e226 = local_32;
        counter = (_e226 + u32(1i));
        let _e230 = counter;
        local_33 = _e230;
        let _e232 = local_33;
        local_12 = _e232;
        let _e234 = local_12;
        local_9.values[0] = _e234;
        let _e237 = counter;
        local_34 = _e237;
        let _e239 = local_34;
        counter = (_e239 + u32(1i));
        let _e243 = counter;
        local_35 = _e243;
        let _e245 = local_35;
        local_13 = _e245;
        let _e247 = local_13;
        local_9.values[1] = _e247;
        let _e249 = counter;
        local_36 = _e249;
        let _e251 = local_36;
        counter = (_e251 + u32(1i));
        let _e255 = counter;
        local_37 = _e255;
        let _e257 = local_37;
        local_14 = _e257;
        let _e259 = local_14;
        let _e260 = counter;
        local_38 = _e260;
        let _e262 = local_38;
        counter = (_e262 + u32(1i));
        let _e266 = counter;
        local_39 = _e266;
        let _e268 = local_39;
        local_15 = _e268;
        let _e270 = local_15;
        local_9.shape = dim3_(_e259, _e270, 1u);
        let _e273 = local_9;
        local = _e273;
        local_40 = true;
        break;
        break;
    }
    let _e277 = local;
    output[u32((base + 2u))] = _e277;
    let _e288 = input[lane];
    local_1.x = 71i;
    local_1.y = 73i;
    let _e294 = local_1;
    let _e295 = record_return_choose(((lane & 1u) != 0u), _e288, _e294);
    selected = _e295;
    let _e297 = selected;
    original.pair = _e297;
    original.values[0] = 17u;
    original.values[1] = 19u;
    original.shape = dim3_(23u, 29u, 31u);
    let _e310 = original;
    let _e311 = record_return_copy_ReturnBundle(_e310);
    output[u32((base + 4u))] = _e311;
    let _e318 = counter;
    metadata.pair.x = i32(_e318);
    metadata.pair.y = 41i;
    metadata.values[0] = 43u;
    metadata.values[1] = 47u;
    metadata.shape = dim3_(53u, 59u, 61u);
    let _e333 = metadata;
    output[u32((base + 5u))] = _e333;
}
