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
    var local_72: ReturnBundle_cuda_record_1_;

    local_72 = ReturnBundle_cuda_record_1_(ReturnPair_cuda_record_0_(), array<u32, 2>(), dim3_(1u, 1u, 1u));
    let _e8 = local_72;
    return _e8;
}

fn record_return_partial() -> ReturnBundle_cuda_record_1_ {
    var local_73: ReturnBundle_cuda_record_1_;
    var local_74: u32;

    local_73.pair.x = 7i;
    local_73.pair.y = 11i;
    local_73.values[0] = u32(13i);
    local_74 = 1u;
    loop {
        let _e13 = local_74;
        if (_e13 >= 2u) {
            break;
        }
        local_73.values[_e13] = u32();
        continuing {
            let _e17 = local_74;
            local_74 = (_e17 + 1u);
        }
    }
    local_73.shape = dim3_(1u, 1u, 1u);
    let _e25 = local_73;
    return _e25;
}

fn record_return_choose(flag: bool, a: ReturnPair_cuda_record_0_, b: ReturnPair_cuda_record_0_) -> ReturnPair_cuda_record_0_ {
    var a_1: ReturnPair_cuda_record_0_;
    var b_1: ReturnPair_cuda_record_0_;
    var local_75: ReturnPair_cuda_record_0_;
    var local_76: ReturnPair_cuda_record_0_;

    a_1 = a;
    b_1 = b;
    if flag {
        let _e5 = a_1;
        local_76 = _e5;
    } else {
        let _e7 = b_1;
        local_76 = _e7;
    }
    let _e10 = local_76;
    local_75 = _e10;
    let _e12 = local_75;
    return _e12;
}

fn record_return_copy_ReturnBundle(value: ReturnBundle_cuda_record_1_) -> ReturnBundle_cuda_record_1_ {
    var value_1: ReturnBundle_cuda_record_1_;
    var local_77: ReturnBundle_cuda_record_1_;

    value_1 = value;
    let _e3 = value_1;
    local_77 = _e3;
    let _e4 = local_77;
    return _e4;
}

@compute @workgroup_size(4, 1, 1)
fn record_braced_return(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var local: u32;
    var counter: u32;
    var local_1: u32;
    var local_2: ReturnBundle_cuda_record_1_;
    var selected: ReturnPair_cuda_record_0_;
    var local_3: ReturnPair_cuda_record_0_;
    var original: ReturnBundle_cuda_record_1_;
    var local_4: u32;
    var metadata: ReturnBundle_cuda_record_1_;
    var local_5: u32;
    var early: bool;
    var local_6: ReturnBundle_cuda_record_1_;
    var local_7: u32;
    var local_8: u32;
    var local_9: u32;
    var local_10: u32;
    var local_11: u32;
    var local_12: u32;
    var local_13: ReturnBundle_cuda_record_1_;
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
    var local_40: u32;
    var local_41: u32;
    var local_42: u32;
    var local_43: u32;
    var local_44: bool;
    var local_45: u32;
    var local_46: u32;
    var local_47: u32;
    var local_48: u32;
    var local_49: u32;
    var local_50: u32;
    var local_51: u32;
    var local_52: u32;
    var local_53: u32;
    var local_54: u32;
    var local_55: u32;
    var local_56: u32;
    var local_57: u32;
    var local_58: u32;
    var local_59: u32;
    var local_60: u32;
    var local_61: u32;
    var local_62: u32;
    var local_63: u32;
    var local_64: u32;
    var local_65: u32;
    var local_66: u32;
    var local_67: u32;
    var local_68: u32;
    var local_69: u32;
    var local_70: ReturnPair_cuda_record_0_;
    var local_71: ReturnPair_cuda_record_0_;

    let count_1 = count.value;
    let lane = ((blockIdx.x * 4u) + threadIdx.x);
    if (lane >= count_1) {
        return;
    }
    let base = (1u + (lane * 6u));
    let _e15 = record_return_empty();
    output[base] = _e15;
    let _e18 = record_return_partial();
    local = u32((base + 1u));
    let _e23 = local;
    output[_e23] = _e18;
    counter = 0u;
    early = bool();
    local_6 = ReturnBundle_cuda_record_1_();
    local_7 = u32();
    local_8 = u32();
    local_9 = u32();
    local_10 = u32();
    local_11 = u32();
    local_12 = u32();
    local_13 = ReturnBundle_cuda_record_1_();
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
    local_40 = u32();
    local_41 = u32();
    local_42 = u32();
    local_43 = u32();
    local_44 = false;
    loop {
        early = ((lane & 1u) != 0u);
        let _e112 = early;
        if _e112 {
            let _e115 = counter;
            local_45 = _e115;
            let _e117 = local_45;
            local_20 = _e117;
            let _e119 = local_20;
            counter = (_e119 + u32(1i));
            let _e123 = counter;
            local_46 = _e123;
            let _e125 = local_46;
            local_21 = _e125;
            let _e127 = local_21;
            local_7 = _e127;
            let _e129 = local_7;
            local_6.pair.x = i32(_e129);
            let _e133 = counter;
            local_47 = _e133;
            let _e135 = local_47;
            local_22 = _e135;
            let _e137 = local_22;
            counter = (_e137 + u32(1i));
            let _e141 = counter;
            local_48 = _e141;
            let _e143 = local_48;
            local_23 = _e143;
            let _e145 = local_23;
            local_8 = _e145;
            let _e147 = local_8;
            local_6.pair.y = i32(_e147);
            let _e150 = counter;
            local_49 = _e150;
            let _e152 = local_49;
            local_24 = _e152;
            let _e154 = local_24;
            counter = (_e154 + u32(1i));
            let _e158 = counter;
            local_50 = _e158;
            let _e160 = local_50;
            local_25 = _e160;
            let _e162 = local_25;
            local_9 = _e162;
            let _e164 = local_9;
            local_6.values[0] = _e164;
            let _e167 = counter;
            local_51 = _e167;
            let _e169 = local_51;
            local_26 = _e169;
            let _e171 = local_26;
            counter = (_e171 + u32(1i));
            let _e175 = counter;
            local_52 = _e175;
            let _e177 = local_52;
            local_27 = _e177;
            let _e179 = local_27;
            local_10 = _e179;
            let _e181 = local_10;
            local_6.values[1] = _e181;
            let _e183 = counter;
            local_53 = _e183;
            let _e185 = local_53;
            local_28 = _e185;
            let _e187 = local_28;
            counter = (_e187 + u32(1i));
            let _e191 = counter;
            local_54 = _e191;
            let _e193 = local_54;
            local_29 = _e193;
            let _e195 = local_29;
            local_11 = _e195;
            let _e197 = local_11;
            let _e198 = counter;
            local_55 = _e198;
            let _e200 = local_55;
            local_30 = _e200;
            let _e202 = local_30;
            counter = (_e202 + u32(1i));
            let _e206 = counter;
            local_56 = _e206;
            let _e208 = local_56;
            local_31 = _e208;
            let _e210 = local_31;
            local_12 = _e210;
            let _e212 = local_12;
            local_6.shape = dim3_(_e197, _e212, 1u);
            let _e215 = local_6;
            local_2 = _e215;
            local_44 = true;
            break;
        }
        let _e218 = counter;
        local_57 = _e218;
        let _e220 = local_57;
        counter = (_e220 + 3u);
        let _e225 = counter;
        local_58 = _e225;
        let _e227 = local_58;
        local_32 = _e227;
        let _e229 = local_32;
        counter = (_e229 + u32(1i));
        let _e233 = counter;
        local_59 = _e233;
        let _e235 = local_59;
        local_33 = _e235;
        let _e237 = local_33;
        local_14 = _e237;
        let _e239 = local_14;
        local_13.pair.x = i32(_e239);
        let _e243 = counter;
        local_60 = _e243;
        let _e245 = local_60;
        local_34 = _e245;
        let _e247 = local_34;
        counter = (_e247 + u32(1i));
        let _e251 = counter;
        local_61 = _e251;
        let _e253 = local_61;
        local_35 = _e253;
        let _e255 = local_35;
        local_15 = _e255;
        let _e257 = local_15;
        local_13.pair.y = i32(_e257);
        let _e260 = counter;
        local_62 = _e260;
        let _e262 = local_62;
        local_36 = _e262;
        let _e264 = local_36;
        counter = (_e264 + u32(1i));
        let _e268 = counter;
        local_63 = _e268;
        let _e270 = local_63;
        local_37 = _e270;
        let _e272 = local_37;
        local_16 = _e272;
        let _e274 = local_16;
        local_13.values[0] = _e274;
        let _e277 = counter;
        local_64 = _e277;
        let _e279 = local_64;
        local_38 = _e279;
        let _e281 = local_38;
        counter = (_e281 + u32(1i));
        let _e285 = counter;
        local_65 = _e285;
        let _e287 = local_65;
        local_39 = _e287;
        let _e289 = local_39;
        local_17 = _e289;
        let _e291 = local_17;
        local_13.values[1] = _e291;
        let _e293 = counter;
        local_66 = _e293;
        let _e295 = local_66;
        local_40 = _e295;
        let _e297 = local_40;
        counter = (_e297 + u32(1i));
        let _e301 = counter;
        local_67 = _e301;
        let _e303 = local_67;
        local_41 = _e303;
        let _e305 = local_41;
        local_18 = _e305;
        let _e307 = local_18;
        let _e308 = counter;
        local_68 = _e308;
        let _e310 = local_68;
        local_42 = _e310;
        let _e312 = local_42;
        counter = (_e312 + u32(1i));
        let _e316 = counter;
        local_69 = _e316;
        let _e318 = local_69;
        local_43 = _e318;
        let _e320 = local_43;
        local_19 = _e320;
        let _e322 = local_19;
        local_13.shape = dim3_(_e307, _e322, 1u);
        let _e325 = local_13;
        local_2 = _e325;
        local_44 = true;
        break;
        break;
    }
    let _e329 = local_2;
    local_1 = u32((base + 2u));
    let _e334 = local_1;
    output[_e334] = _e329;
    let _e342 = input[lane];
    local_71 = _e342;
    let _e344 = local_71;
    local_70 = _e344;
    let _e346 = local_70;
    local_3.x = 71i;
    local_3.y = 73i;
    let _e352 = local_3;
    let _e353 = record_return_choose(((lane & 1u) != 0u), _e346, _e352);
    selected = _e353;
    let _e355 = selected;
    original.pair = _e355;
    original.values[0] = 17u;
    original.values[1] = 19u;
    original.shape = dim3_(23u, 29u, 31u);
    let _e368 = original;
    let _e369 = record_return_copy_ReturnBundle(_e368);
    local_4 = u32((base + 4u));
    let _e374 = local_4;
    output[_e374] = _e369;
    let _e378 = counter;
    metadata.pair.x = i32(_e378);
    metadata.pair.y = 41i;
    metadata.values[0] = 43u;
    metadata.values[1] = 47u;
    metadata.shape = dim3_(53u, 59u, 61u);
    let _e393 = metadata;
    local_5 = u32((base + 5u));
    let _e398 = local_5;
    output[_e398] = _e393;
}
