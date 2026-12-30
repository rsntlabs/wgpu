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
    var local_29: vec4<i32>;

    local_29.x = 7i;
    local_29.y = i32();
    local_29.z = i32();
    local_29.w = i32();
    let _e9 = local_29;
    return _e9;
}

fn vector_return_empty() -> vec2<u32> {
    var local_30: vec2<u32>;

    local_30 = vec2<u32>();
    let _e2 = local_30;
    return _e2;
}

fn vector_return_words() -> vec4<u32> {
    var local_31: vec4<u32>;

    local_31.x = 11u;
    local_31.y = 13u;
    local_31.z = 17u;
    local_31.w = 19u;
    let _e9 = local_31;
    return _e9;
}

fn vector_return_reals() -> vec2<f32> {
    var local_32: vec2<f32>;

    local_32.x = f32(1i);
    local_32.y = f32(2i);
    let _e7 = local_32;
    return _e7;
}

fn vector_return_real_partial() -> vec4<f32> {
    var local_33: vec4<f32>;

    local_33.x = 3f;
    local_33.y = 4f;
    local_33.z = f32();
    local_33.w = f32();
    let _e9 = local_33;
    return _e9;
}

fn vector_return_copy_int2_(value: vec2<i32>) -> vec2<i32> {
    var value_1: vec2<i32>;
    var local_34: vec2<i32>;

    value_1 = value;
    let _e3 = value_1;
    local_34 = _e3;
    let _e4 = local_34;
    return _e4;
}

@compute @workgroup_size(4, 1, 1)
fn vector_braced_return(@builtin(workgroup_id) blockIdx: vec3<u32>, @builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var counter: u32;
    var pair: vec2<i32>;
    var local: vec2<i32>;
    var four: vec4<i32>;
    var partial: vec4<i32>;
    var empty: vec2<u32>;
    var words: vec4<u32>;
    var reals: vec2<f32>;
    var real_partial: vec4<f32>;
    var original: vec2<i32>;
    var copied: vec2<i32>;
    var early: bool;
    var local_1: vec2<i32>;
    var local_2: i32;
    var local_3: i32;
    var local_4: vec2<i32>;
    var local_5: i32;
    var local_6: i32;
    var local_7: u32;
    var local_8: u32;
    var local_9: u32;
    var local_10: u32;
    var local_11: u32;
    var local_12: u32;
    var local_13: u32;
    var local_14: u32;
    var local_15: bool;
    var local_16: vec4<i32>;
    var local_17: i32;
    var local_18: i32;
    var local_19: i32;
    var local_20: i32;
    var local_21: u32;
    var local_22: u32;
    var local_23: u32;
    var local_24: u32;
    var local_25: u32;
    var local_26: u32;
    var local_27: u32;
    var local_28: u32;

    let count_1 = count.value;
    let lane = ((blockIdx.x * 4u) + threadIdx.x);
    if (lane >= count_1) {
        return;
    }
    let seed = input[lane];
    counter = 0u;
    early = bool();
    local_1 = vec2<i32>();
    local_2 = i32();
    local_3 = i32();
    local_4 = vec2<i32>();
    local_5 = i32();
    local_6 = i32();
    local_7 = u32();
    local_8 = u32();
    local_9 = u32();
    local_10 = u32();
    local_11 = u32();
    local_12 = u32();
    local_13 = u32();
    local_14 = u32();
    local_15 = false;
    loop {
        early = ((seed & 1u) != 0u);
        let _e53 = early;
        if _e53 {
            let _e54 = counter;
            local_7 = _e54;
            let _e56 = local_7;
            counter = (_e56 + u32(1i));
            let _e60 = counter;
            local_8 = _e60;
            let _e62 = local_8;
            local_2 = i32(_e62);
            let _e65 = local_2;
            local_1.x = _e65;
            let _e68 = counter;
            local_9 = _e68;
            let _e70 = local_9;
            counter = (_e70 + u32(1i));
            let _e74 = counter;
            local_10 = _e74;
            let _e76 = local_10;
            local_3 = i32(_e76);
            let _e79 = local_3;
            local_1.y = _e79;
            let _e81 = local_1;
            local = _e81;
            local_15 = true;
            break;
        }
        let _e84 = counter;
        counter = (_e84 + 3u);
        let _e87 = counter;
        local_11 = _e87;
        let _e89 = local_11;
        counter = (_e89 + u32(1i));
        let _e93 = counter;
        local_12 = _e93;
        let _e95 = local_12;
        local_5 = i32(_e95);
        let _e98 = local_5;
        local_4.x = _e98;
        let _e101 = counter;
        local_13 = _e101;
        let _e103 = local_13;
        counter = (_e103 + u32(1i));
        let _e107 = counter;
        local_14 = _e107;
        let _e109 = local_14;
        local_6 = i32(_e109);
        let _e112 = local_6;
        local_4.y = _e112;
        let _e114 = local_4;
        local = _e114;
        local_15 = true;
        break;
        break;
    }
    let _e118 = local;
    pair = _e118;
    local_16 = vec4<i32>();
    local_17 = i32();
    local_18 = i32();
    local_19 = i32();
    local_20 = i32();
    local_21 = u32();
    local_22 = u32();
    local_23 = u32();
    local_24 = u32();
    local_25 = u32();
    local_26 = u32();
    local_27 = u32();
    local_28 = u32();
    let _e146 = counter;
    local_21 = _e146;
    let _e148 = local_21;
    counter = (_e148 + u32(1i));
    let _e152 = counter;
    local_22 = _e152;
    let _e154 = local_22;
    local_17 = i32(_e154);
    let _e157 = local_17;
    local_16.x = _e157;
    let _e160 = counter;
    local_23 = _e160;
    let _e162 = local_23;
    counter = (_e162 + u32(1i));
    let _e166 = counter;
    local_24 = _e166;
    let _e168 = local_24;
    local_18 = i32(_e168);
    let _e171 = local_18;
    local_16.y = _e171;
    let _e173 = counter;
    local_25 = _e173;
    let _e175 = local_25;
    counter = (_e175 + u32(1i));
    let _e179 = counter;
    local_26 = _e179;
    let _e181 = local_26;
    local_19 = i32(_e181);
    let _e184 = local_19;
    local_16.z = _e184;
    let _e186 = counter;
    local_27 = _e186;
    let _e188 = local_27;
    counter = (_e188 + u32(1i));
    let _e192 = counter;
    local_28 = _e192;
    let _e194 = local_28;
    local_20 = i32(_e194);
    let _e197 = local_20;
    local_16.w = _e197;
    let _e199 = local_16;
    four = _e199;
    let _e201 = vector_return_partial();
    partial = _e201;
    let _e203 = vector_return_empty();
    empty = _e203;
    let _e205 = vector_return_words();
    words = _e205;
    let _e207 = vector_return_reals();
    reals = _e207;
    let _e209 = vector_return_real_partial();
    real_partial = _e209;
    original.x = i32(seed);
    original.y = i32((seed + 1u));
    let _e218 = original;
    let _e219 = vector_return_copy_int2_(_e218);
    copied = _e219;
    let base = (4u + (lane * 28u));
    let _e226 = pair.x;
    output[base] = u32(_e226);
    let _e231 = pair.y;
    output[u32((base + 1u))] = u32(_e231);
    let _e238 = four.x;
    output[u32((base + 2u))] = u32(_e238);
    let _e245 = four.y;
    output[u32((base + 3u))] = u32(_e245);
    let _e252 = four.z;
    output[u32((base + 4u))] = u32(_e252);
    let _e259 = four.w;
    output[u32((base + 5u))] = u32(_e259);
    let _e265 = counter;
    output[u32((base + 6u))] = _e265;
    let _e271 = partial.x;
    output[u32((base + 7u))] = u32(_e271);
    let _e278 = partial.y;
    output[u32((base + 8u))] = u32(_e278);
    let _e285 = partial.z;
    output[u32((base + 9u))] = u32(_e285);
    let _e292 = partial.w;
    output[u32((base + 10u))] = u32(_e292);
    let _e299 = empty.x;
    output[u32((base + 11u))] = _e299;
    let _e305 = empty.y;
    output[u32((base + 12u))] = _e305;
    let _e311 = reals.x;
    output[u32((base + 13u))] = u32(_e311);
    let _e318 = reals.y;
    output[u32((base + 14u))] = u32(_e318);
    let _e325 = real_partial.x;
    output[u32((base + 15u))] = u32(_e325);
    let _e332 = real_partial.y;
    output[u32((base + 16u))] = u32(_e332);
    let _e339 = real_partial.z;
    output[u32((base + 17u))] = u32(_e339);
    let _e346 = real_partial.w;
    output[u32((base + 18u))] = u32(_e346);
    let _e353 = words.x;
    output[u32((base + 19u))] = _e353;
    let _e359 = words.y;
    output[u32((base + 20u))] = _e359;
    let _e365 = words.z;
    output[u32((base + 21u))] = _e365;
    let _e371 = words.w;
    output[u32((base + 22u))] = _e371;
    let _e377 = copied.x;
    output[u32((base + 23u))] = u32(_e377);
    let _e384 = copied.y;
    output[u32((base + 24u))] = u32(_e384);
}
