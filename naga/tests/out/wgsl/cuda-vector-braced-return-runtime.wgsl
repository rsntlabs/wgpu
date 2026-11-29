struct type_11 {
    value: u32,
}

@group(0) @binding(0)
var<storage> input: array<u32>;
@group(0) @binding(1)
var<storage, read_write> output: array<u32>;
@group(0) @binding(2)
var<uniform> count: type_11;

fn vector_return_partial() -> vec4<i32> {
    var local_63: vec4<i32>;

    local_63.x = 7i;
    local_63.y = i32();
    local_63.z = i32();
    local_63.w = i32();
    let _e9 = local_63;
    return _e9;
}

fn vector_return_empty() -> vec2<u32> {
    var local_64: vec2<u32>;

    local_64 = vec2<u32>();
    let _e2 = local_64;
    return _e2;
}

fn vector_return_words() -> vec4<u32> {
    var local_65: vec4<u32>;

    local_65.x = 11u;
    local_65.y = 13u;
    local_65.z = 17u;
    local_65.w = 19u;
    let _e9 = local_65;
    return _e9;
}

fn vector_return_reals() -> vec2<f32> {
    var local_66: vec2<f32>;

    local_66.x = f32(1i);
    local_66.y = f32(2i);
    let _e7 = local_66;
    return _e7;
}

fn vector_return_real_partial() -> vec4<f32> {
    var local_67: vec4<f32>;

    local_67.x = 3f;
    local_67.y = 4f;
    local_67.z = f32();
    local_67.w = f32();
    let _e9 = local_67;
    return _e9;
}

fn vector_return_copy_int2_(value: vec2<i32>) -> vec2<i32> {
    var value_1: vec2<i32>;
    var local_68: vec2<i32>;

    value_1 = value;
    let _e3 = value_1;
    local_68 = _e3;
    let _e4 = local_68;
    return _e4;
}

@compute @workgroup_size(4, 1, 1)
fn vector_braced_return(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var counter: u32;
    var pair: vec2<i32>;
    var local: vec2<i32>;
    var four: vec4<i32>;
    var local_1: vec4<i32>;
    var partial: vec4<i32>;
    var empty: vec2<u32>;
    var words: vec4<u32>;
    var reals: vec2<f32>;
    var real_partial: vec4<f32>;
    var original: vec2<i32>;
    var copied: vec2<i32>;
    var local_2: u32;
    var local_3: u32;
    var local_4: u32;
    var local_5: u32;
    var local_6: u32;
    var local_7: u32;
    var local_8: u32;
    var local_9: u32;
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
    var early: bool;
    var local_26: vec2<i32>;
    var local_27: i32;
    var local_28: i32;
    var local_29: vec2<i32>;
    var local_30: i32;
    var local_31: i32;
    var local_32: u32;
    var local_33: u32;
    var local_34: u32;
    var local_35: u32;
    var local_36: u32;
    var local_37: u32;
    var local_38: u32;
    var local_39: u32;
    var local_40: bool;
    var local_41: u32;
    var local_42: u32;
    var local_43: u32;
    var local_44: u32;
    var local_45: u32;
    var local_46: u32;
    var local_47: u32;
    var local_48: u32;
    var local_49: u32;
    var local_50: vec4<i32>;
    var local_51: i32;
    var local_52: i32;
    var local_53: i32;
    var local_54: i32;
    var local_55: u32;
    var local_56: u32;
    var local_57: u32;
    var local_58: u32;
    var local_59: u32;
    var local_60: u32;
    var local_61: u32;
    var local_62: u32;

    let count_1 = count.value;
    let lane = ((blockIdx.x * 4u) + threadIdx.x);
    if (lane >= count_1) {
        return;
    }
    let seed = input[lane];
    counter = 0u;
    early = bool();
    local_26 = vec2<i32>();
    local_27 = i32();
    local_28 = i32();
    local_29 = vec2<i32>();
    local_30 = i32();
    local_31 = i32();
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
        early = ((seed & 1u) != 0u);
        let _e53 = early;
        if _e53 {
            let _e54 = counter;
            local_41 = _e54;
            let _e56 = local_41;
            local_32 = _e56;
            let _e58 = local_32;
            counter = (_e58 + u32(1i));
            let _e62 = counter;
            local_42 = _e62;
            let _e64 = local_42;
            local_33 = _e64;
            let _e66 = local_33;
            local_27 = i32(_e66);
            let _e69 = local_27;
            local_26.x = _e69;
            let _e72 = counter;
            local_43 = _e72;
            let _e74 = local_43;
            local_34 = _e74;
            let _e76 = local_34;
            counter = (_e76 + u32(1i));
            let _e80 = counter;
            local_44 = _e80;
            let _e82 = local_44;
            local_35 = _e82;
            let _e84 = local_35;
            local_28 = i32(_e84);
            let _e87 = local_28;
            local_26.y = _e87;
            let _e89 = local_26;
            local = _e89;
            local_40 = true;
            break;
        }
        let _e92 = counter;
        local_45 = _e92;
        let _e94 = local_45;
        counter = (_e94 + 3u);
        let _e97 = counter;
        local_46 = _e97;
        let _e99 = local_46;
        local_36 = _e99;
        let _e101 = local_36;
        counter = (_e101 + u32(1i));
        let _e105 = counter;
        local_47 = _e105;
        let _e107 = local_47;
        local_37 = _e107;
        let _e109 = local_37;
        local_30 = i32(_e109);
        let _e112 = local_30;
        local_29.x = _e112;
        let _e115 = counter;
        local_48 = _e115;
        let _e117 = local_48;
        local_38 = _e117;
        let _e119 = local_38;
        counter = (_e119 + u32(1i));
        let _e123 = counter;
        local_49 = _e123;
        let _e125 = local_49;
        local_39 = _e125;
        let _e127 = local_39;
        local_31 = i32(_e127);
        let _e130 = local_31;
        local_29.y = _e130;
        let _e132 = local_29;
        local = _e132;
        local_40 = true;
        break;
        break;
    }
    let _e136 = local;
    pair = _e136;
    local_50 = vec4<i32>();
    local_51 = i32();
    local_52 = i32();
    local_53 = i32();
    local_54 = i32();
    local_55 = u32();
    local_56 = u32();
    local_57 = u32();
    local_58 = u32();
    local_59 = u32();
    local_60 = u32();
    local_61 = u32();
    local_62 = u32();
    let _e164 = counter;
    local_55 = _e164;
    let _e166 = local_55;
    counter = (_e166 + u32(1i));
    let _e170 = counter;
    local_56 = _e170;
    let _e172 = local_56;
    local_51 = i32(_e172);
    let _e175 = local_51;
    local_50.x = _e175;
    let _e178 = counter;
    local_57 = _e178;
    let _e180 = local_57;
    counter = (_e180 + u32(1i));
    let _e184 = counter;
    local_58 = _e184;
    let _e186 = local_58;
    local_52 = i32(_e186);
    let _e189 = local_52;
    local_50.y = _e189;
    let _e191 = counter;
    local_59 = _e191;
    let _e193 = local_59;
    counter = (_e193 + u32(1i));
    let _e197 = counter;
    local_60 = _e197;
    let _e199 = local_60;
    local_53 = i32(_e199);
    let _e202 = local_53;
    local_50.z = _e202;
    let _e204 = counter;
    local_61 = _e204;
    let _e206 = local_61;
    counter = (_e206 + u32(1i));
    let _e210 = counter;
    local_62 = _e210;
    let _e212 = local_62;
    local_54 = i32(_e212);
    let _e215 = local_54;
    local_50.w = _e215;
    let _e217 = local_50;
    local_1 = _e217;
    let _e219 = local_1;
    four = _e219;
    let _e221 = vector_return_partial();
    partial = _e221;
    let _e223 = vector_return_empty();
    empty = _e223;
    let _e225 = vector_return_words();
    words = _e225;
    let _e227 = vector_return_reals();
    reals = _e227;
    let _e229 = vector_return_real_partial();
    real_partial = _e229;
    original.x = i32(seed);
    original.y = i32((seed + 1u));
    let _e238 = original;
    let _e239 = vector_return_copy_int2_(_e238);
    copied = _e239;
    let base = (4u + (lane * 28u));
    let _e246 = pair.x;
    output[base] = u32(_e246);
    let _e251 = pair.y;
    local_2 = u32((base + 1u));
    let _e257 = local_2;
    output[_e257] = u32(_e251);
    let _e260 = four.x;
    local_3 = u32((base + 2u));
    let _e266 = local_3;
    output[_e266] = u32(_e260);
    let _e269 = four.y;
    local_4 = u32((base + 3u));
    let _e275 = local_4;
    output[_e275] = u32(_e269);
    let _e278 = four.z;
    local_5 = u32((base + 4u));
    let _e284 = local_5;
    output[_e284] = u32(_e278);
    let _e287 = four.w;
    local_6 = u32((base + 5u));
    let _e293 = local_6;
    output[_e293] = u32(_e287);
    let _e295 = counter;
    local_7 = u32((base + 6u));
    let _e300 = local_7;
    output[_e300] = _e295;
    let _e303 = partial.x;
    local_8 = u32((base + 7u));
    let _e309 = local_8;
    output[_e309] = u32(_e303);
    let _e312 = partial.y;
    local_9 = u32((base + 8u));
    let _e318 = local_9;
    output[_e318] = u32(_e312);
    let _e321 = partial.z;
    local_10 = u32((base + 9u));
    let _e327 = local_10;
    output[_e327] = u32(_e321);
    let _e330 = partial.w;
    local_11 = u32((base + 10u));
    let _e336 = local_11;
    output[_e336] = u32(_e330);
    let _e339 = empty.x;
    local_12 = u32((base + 11u));
    let _e344 = local_12;
    output[_e344] = _e339;
    let _e347 = empty.y;
    local_13 = u32((base + 12u));
    let _e352 = local_13;
    output[_e352] = _e347;
    let _e355 = reals.x;
    local_14 = u32((base + 13u));
    let _e361 = local_14;
    output[_e361] = u32(_e355);
    let _e364 = reals.y;
    local_15 = u32((base + 14u));
    let _e370 = local_15;
    output[_e370] = u32(_e364);
    let _e373 = real_partial.x;
    local_16 = u32((base + 15u));
    let _e379 = local_16;
    output[_e379] = u32(_e373);
    let _e382 = real_partial.y;
    local_17 = u32((base + 16u));
    let _e388 = local_17;
    output[_e388] = u32(_e382);
    let _e391 = real_partial.z;
    local_18 = u32((base + 17u));
    let _e397 = local_18;
    output[_e397] = u32(_e391);
    let _e400 = real_partial.w;
    local_19 = u32((base + 18u));
    let _e406 = local_19;
    output[_e406] = u32(_e400);
    let _e409 = words.x;
    local_20 = u32((base + 19u));
    let _e414 = local_20;
    output[_e414] = _e409;
    let _e417 = words.y;
    local_21 = u32((base + 20u));
    let _e422 = local_21;
    output[_e422] = _e417;
    let _e425 = words.z;
    local_22 = u32((base + 21u));
    let _e430 = local_22;
    output[_e430] = _e425;
    let _e433 = words.w;
    local_23 = u32((base + 22u));
    let _e438 = local_23;
    output[_e438] = _e433;
    let _e441 = copied.x;
    local_24 = u32((base + 23u));
    let _e447 = local_24;
    output[_e447] = u32(_e441);
    let _e450 = copied.y;
    local_25 = u32((base + 24u));
    let _e456 = local_25;
    output[_e456] = u32(_e450);
}
