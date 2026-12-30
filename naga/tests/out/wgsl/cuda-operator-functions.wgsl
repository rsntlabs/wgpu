struct Record_cuda_record_0_ {
    value: i32,
    history: array<i32, 2>,
}

@group(0) @binding(0)
var<storage> input: array<vec2<i32>>;
@group(0) @binding(1)
var<storage, read_write> out: array<u32>;

fn operator_u002b(value: vec2<i32>) -> vec2<i32> {
    var value_1: vec2<i32>;

    value_1 = value;
    let _e3 = value_1.x;
    let _e5 = value_1.y;
    return vec2<i32>(_e3, _e5);
}

fn operator_u002d(value_2: vec2<i32>) -> vec2<i32> {
    var value_3: vec2<i32>;

    value_3 = value_2;
    let _e3 = value_3.x;
    let _e6 = value_3.y;
    return vec2<i32>(-(_e3), -(_e6));
}

fn operator_u007e(value_4: vec2<i32>) -> vec2<i32> {
    var value_5: vec2<i32>;

    value_5 = value_4;
    let _e3 = value_5.x;
    let _e6 = value_5.y;
    return vec2<i32>(~(_e3), ~(_e6));
}

fn operator_u0021_(value_6: vec2<i32>) -> bool {
    var value_7: vec2<i32>;
    var local_1: bool;

    value_7 = value_6;
    let _e4 = value_7.x;
    let _e5 = (_e4 == 0i);
    local_1 = _e5;
    if _e5 {
        let _e9 = value_7.y;
        local_1 = (_e9 == 0i);
    }
    let _e11 = local_1;
    return _e11;
}

fn operator_u002a(value_8: vec2<i32>) -> i32 {
    var value_9: vec2<i32>;

    value_9 = value_8;
    let _e4 = value_9.x;
    let _e7 = value_9.y;
    return ((_e4 * 10i) + _e7);
}

fn operator_u0026_(value_10: vec2<i32>) -> vec2<i32> {
    var value_11: vec2<i32>;

    value_11 = value_10;
    let _e3 = value_11.y;
    let _e5 = value_11.x;
    return vec2<i32>(_e3, _e5);
}

fn operator_u002b_1(left_1: vec2<i32>, right_1: vec2<i32>) -> vec2<i32> {
    var left_2: vec2<i32>;
    var right_2: vec2<i32>;

    left_2 = left_1;
    right_2 = right_1;
    let _e6 = left_2.x;
    let _e7 = right_2.x;
    let _e11 = left_2.y;
    let _e12 = right_2.y;
    return vec2<i32>((_e6 + _e7), (_e11 + _e12));
}

fn operator_u002d_1(left_3: vec2<i32>, right_3: vec2<i32>) -> vec2<i32> {
    var left_4: vec2<i32>;
    var right_4: vec2<i32>;

    left_4 = left_3;
    right_4 = right_3;
    let _e6 = left_4.x;
    let _e7 = right_4.x;
    let _e11 = left_4.y;
    let _e12 = right_4.y;
    return vec2<i32>((_e6 - _e7), (_e11 - _e12));
}

fn operator_u002a_1(left_5: vec2<i32>, right_5: vec2<i32>) -> vec2<i32> {
    var left_6: vec2<i32>;
    var right_6: vec2<i32>;

    left_6 = left_5;
    right_6 = right_5;
    let _e6 = left_6.x;
    let _e7 = right_6.x;
    let _e11 = left_6.y;
    let _e12 = right_6.y;
    return vec2<i32>((_e6 * _e7), (_e11 * _e12));
}

fn operator_u002f(left_7: vec2<i32>, right_7: vec2<i32>) -> vec2<i32> {
    var left_8: vec2<i32>;
    var right_8: vec2<i32>;

    left_8 = left_7;
    right_8 = right_7;
    let _e6 = left_8.x;
    let _e7 = right_8.x;
    let _e11 = left_8.y;
    let _e12 = right_8.y;
    return vec2<i32>((_e6 / _e7), (_e11 / _e12));
}

fn operator_u0025_(left_9: vec2<i32>, right_9: vec2<i32>) -> vec2<i32> {
    var left_10: vec2<i32>;
    var right_10: vec2<i32>;

    left_10 = left_9;
    right_10 = right_9;
    let _e6 = left_10.x;
    let _e7 = right_10.x;
    let _e11 = left_10.y;
    let _e12 = right_10.y;
    return vec2<i32>((_e6 % _e7), (_e11 % _e12));
}

fn operator_u0026_1(left_11: vec2<i32>, right_11: vec2<i32>) -> vec2<i32> {
    var left_12: vec2<i32>;
    var right_12: vec2<i32>;

    left_12 = left_11;
    right_12 = right_11;
    let _e6 = left_12.x;
    let _e7 = right_12.x;
    let _e11 = left_12.y;
    let _e12 = right_12.y;
    return vec2<i32>((_e6 & _e7), (_e11 & _e12));
}

fn operator_u007c(left_13: vec2<i32>, right_13: vec2<i32>) -> vec2<i32> {
    var left_14: vec2<i32>;
    var right_14: vec2<i32>;

    left_14 = left_13;
    right_14 = right_13;
    let _e6 = left_14.x;
    let _e7 = right_14.x;
    let _e11 = left_14.y;
    let _e12 = right_14.y;
    return vec2<i32>((_e6 | _e7), (_e11 | _e12));
}

fn operator_u005e(left_15: vec2<i32>, right_15: vec2<i32>) -> vec2<i32> {
    var left_16: vec2<i32>;
    var right_16: vec2<i32>;

    left_16 = left_15;
    right_16 = right_15;
    let _e6 = left_16.x;
    let _e7 = right_16.x;
    let _e11 = left_16.y;
    let _e12 = right_16.y;
    return vec2<i32>((_e6 ^ _e7), (_e11 ^ _e12));
}

fn operator_(left_17: vec2<i32>, right_17: vec2<i32>) -> vec2<i32> {
    var left_18: vec2<i32>;
    var right_18: vec2<i32>;

    left_18 = left_17;
    right_18 = right_17;
    let _e5 = left_18.x;
    let _e7 = right_18.x;
    let _e11 = left_18.y;
    let _e13 = right_18.y;
    return vec2<i32>((_e5 << u32(_e7)), (_e11 << u32(_e13)));
}

fn operator_1(left_19: vec2<i32>, right_19: vec2<i32>) -> vec2<i32> {
    var left_20: vec2<i32>;
    var right_20: vec2<i32>;

    left_20 = left_19;
    right_20 = right_19;
    let _e5 = left_20.x;
    let _e7 = right_20.x;
    let _e11 = left_20.y;
    let _e13 = right_20.y;
    return vec2<i32>((_e5 >> u32(_e7)), (_e11 >> u32(_e13)));
}

fn operator_u002a_2(value_12: Record_cuda_record_0_) -> Record_cuda_record_0_ {
    var value_13: Record_cuda_record_0_;

    value_13 = value_12;
    let _e3 = value_13.value;
    value_13.value = (_e3 + 1i);
    let _e6 = value_13;
    return _e6;
}

fn operator_u0026_2(value_14: Record_cuda_record_0_) -> i32 {
    var value_15: Record_cuda_record_0_;

    value_15 = value_14;
    let _e3 = value_15.value;
    return _e3;
}

fn operator_u002d_2(value_16: Record_cuda_record_0_) -> Record_cuda_record_0_ {
    var value_17: Record_cuda_record_0_;

    value_17 = value_16;
    let _e4 = value_17.value;
    value_17.value = -(_e4);
    let _e6 = value_17;
    return _e6;
}

fn operator_u002a_3(value_18: Record_cuda_record_0_, factor: i32) -> Record_cuda_record_0_ {
    var value_19: Record_cuda_record_0_;

    value_19 = value_18;
    let _e4 = value_19.value;
    value_19.value = (_e4 * factor);
    let _e9 = value_19.history[1i];
    value_19.history[1i] = (_e9 + factor);
    let _e11 = value_19;
    return _e11;
}

@compute @workgroup_size(2, 1, 1)
fn operator_functions(@builtin(local_invocation_id) threadIdx: vec3<u32>) {
    var left: vec2<i32>;
    var right: vec2<i32>;
    var original: Record_cuda_record_0_;
    var scaled: Record_cuda_record_0_;
    var local: Record_cuda_record_0_;

    let base = (threadIdx.x * 36u);
    let _e8 = input[u32(threadIdx.x)];
    left = _e8;
    right = vec2<i32>(3i, 2i);
    let _e14 = left;
    let _e15 = operator_u002b(_e14);
    out[u32((base + 0u))] = u32(_e15.x);
    let _e23 = left;
    let _e24 = operator_u002d(_e23);
    out[u32((base + 1u))] = u32(_e24.y);
    let _e31 = left;
    let _e32 = operator_u007e(_e31);
    out[u32((base + 2u))] = u32(_e32.x);
    let _e39 = left;
    let _e40 = operator_u0021_(_e39);
    out[u32((base + 3u))] = u32(_e40);
    let _e46 = left;
    let _e47 = operator_u002a(_e46);
    out[u32((base + 4u))] = u32(_e47);
    let _e53 = left;
    let _e54 = operator_u0026_(_e53);
    out[u32((base + 5u))] = u32(_e54.x);
    let _e61 = left;
    let _e62 = right;
    let _e63 = operator_u002b_1(_e61, _e62);
    out[u32((base + 6u))] = u32(_e63.x);
    let _e70 = left;
    let _e71 = right;
    let _e72 = operator_u002d_1(_e70, _e71);
    out[u32((base + 7u))] = u32(_e72.y);
    let _e79 = left;
    let _e80 = right;
    let _e81 = operator_u002a_1(_e79, _e80);
    out[u32((base + 8u))] = u32(_e81.x);
    let _e88 = left;
    let _e89 = right;
    let _e90 = operator_u002f(_e88, _e89);
    out[u32((base + 9u))] = u32(_e90.y);
    let _e97 = left;
    let _e98 = right;
    let _e99 = operator_u0025_(_e97, _e98);
    out[u32((base + 10u))] = u32(_e99.y);
    let _e106 = left;
    let _e107 = right;
    let _e108 = operator_u0026_1(_e106, _e107);
    out[u32((base + 11u))] = u32(_e108.x);
    let _e115 = left;
    let _e116 = right;
    let _e117 = operator_u007c(_e115, _e116);
    out[u32((base + 12u))] = u32(_e117.y);
    let _e124 = left;
    let _e125 = right;
    let _e126 = operator_u005e(_e124, _e125);
    out[u32((base + 13u))] = u32(_e126.x);
    let _e133 = left;
    let _e134 = right;
    let _e135 = operator_(_e133, _e134);
    out[u32((base + 14u))] = u32(_e135.x);
    let _e142 = left;
    let _e143 = right;
    let _e144 = operator_1(_e142, _e143);
    out[u32((base + 15u))] = u32(_e144.y);
    let _e151 = left;
    let _e152 = operator_u002b(_e151);
    out[u32((base + 16u))] = u32(_e152.y);
    let _e159 = left;
    let _e160 = right;
    let _e161 = operator_u002d_1(_e159, _e160);
    out[u32((base + 17u))] = u32(_e161.x);
    let _e168 = left;
    let _e169 = operator_u002a(_e168);
    out[u32((base + 18u))] = u32(_e169);
    let _e175 = left;
    let _e176 = right;
    let _e177 = operator_u0026_1(_e175, _e176);
    out[u32((base + 19u))] = u32(_e177.y);
    let _e184 = left;
    let _e185 = operator_u0026_(_e184);
    let _e186 = operator_u002a(_e185);
    out[u32((base + 20u))] = u32(_e186);
    let _e192 = left;
    let _e193 = operator_u0026_(_e192);
    let _e194 = operator_u0026_(_e193);
    out[u32((base + 21u))] = u32(_e194.x);
    let _e201 = left;
    let _e202 = right;
    let _e203 = right;
    let _e204 = operator_u002a_1(_e202, _e203);
    let _e205 = operator_u002b_1(_e201, _e204);
    out[u32((base + 22u))] = u32(_e205.x);
    let _e212 = left;
    let _e213 = right;
    let _e217 = operator_u002b_1(_e213, vec2<i32>(1i, 1i));
    let _e218 = operator_(_e212, _e217);
    out[u32((base + 23u))] = u32(_e218.x);
    let _e225 = left;
    let _e226 = right;
    let _e230 = operator_u0026_1(_e226, vec2<i32>(1i, 1i));
    let _e231 = operator_u007c(_e225, _e230);
    out[u32((base + 24u))] = u32(_e231.y);
    let _e238 = left;
    let _e239 = right;
    let _e240 = operator_u002d_1(_e238, _e239);
    let _e241 = right;
    let _e242 = operator_u002d_1(_e240, _e241);
    out[u32((base + 25u))] = u32(_e242.x);
    original.value = 9i;
    original.history[0] = 1i;
    original.history[1] = 2i;
    let _e257 = original;
    let _e259 = operator_u002a_3(_e257, 3i);
    scaled = _e259;
    local.value = 9i;
    local.history[0] = 1i;
    local.history[1] = 2i;
    let _e269 = local;
    let _e270 = operator_u0026_2(_e269);
    out[u32((base + 26u))] = u32(_e270);
    let _e276 = original;
    let _e277 = operator_u002a_2(_e276);
    let _e278 = operator_u0026_2(_e277);
    out[u32((base + 27u))] = u32(_e278);
    let _e285 = scaled.value;
    out[u32((base + 28u))] = u32(_e285);
    let _e294 = scaled.history[1i];
    out[u32((base + 29u))] = u32(_e294);
    let _e301 = original.value;
    out[u32((base + 30u))] = u32(_e301);
    let _e310 = original.history[1i];
    out[u32((base + 31u))] = u32(_e310);
    let _e316 = original;
    let _e317 = operator_u002d_2(_e316);
    out[u32((base + 32u))] = u32(_e317.value);
    let _e324 = original;
    let _e326 = operator_u002a_3(_e324, 2i);
    out[u32((base + 33u))] = u32(_e326.value);
    let _e333 = original;
    let _e334 = operator_u002a_2(_e333);
    let _e335 = operator_u0026_2(_e334);
    out[u32((base + 34u))] = u32(_e335);
    let _e344 = operator_u0021_(vec2<i32>(0i, 0i));
    out[u32((base + 35u))] = u32(_e344);
}
