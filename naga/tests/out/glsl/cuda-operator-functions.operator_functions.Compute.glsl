#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 2, local_size_y = 1, local_size_z = 1) in;

struct Record_cuda_record_0_ {
    int value;
    int history[2];
};
layout(std430) readonly buffer type_4_block_0Compute { ivec2 _group_0_binding_0_cs[]; };

layout(std430) buffer type_6_block_1Compute { uint _group_0_binding_1_cs[]; };


ivec2 operator_u002b(ivec2 value) {
    ivec2 value_1 = ivec2(0);
    value_1 = value;
    int _e3 = value_1.x;
    int _e5 = value_1.y;
    return ivec2(_e3, _e5);
}

ivec2 operator_u002d(ivec2 value_2) {
    ivec2 value_3 = ivec2(0);
    value_3 = value_2;
    int _e3 = value_3.x;
    int _e6 = value_3.y;
    return ivec2(-(_e3), -(_e6));
}

ivec2 operator_u007e(ivec2 value_4) {
    ivec2 value_5 = ivec2(0);
    value_5 = value_4;
    int _e3 = value_5.x;
    int _e6 = value_5.y;
    return ivec2(~(_e3), ~(_e6));
}

bool operator_u0021_(ivec2 value_6) {
    ivec2 value_7 = ivec2(0);
    bool local_1 = false;
    value_7 = value_6;
    int _e4 = value_7.x;
    bool _e5 = (_e4 == 0);
    local_1 = _e5;
    if (_e5) {
        int _e9 = value_7.y;
        local_1 = (_e9 == 0);
    }
    bool _e11 = local_1;
    return _e11;
}

int operator_u002a(ivec2 value_8) {
    ivec2 value_9 = ivec2(0);
    value_9 = value_8;
    int _e4 = value_9.x;
    int _e7 = value_9.y;
    return ((_e4 * 10) + _e7);
}

ivec2 operator_u0026_(ivec2 value_10) {
    ivec2 value_11 = ivec2(0);
    value_11 = value_10;
    int _e3 = value_11.y;
    int _e5 = value_11.x;
    return ivec2(_e3, _e5);
}

ivec2 operator_u002b_1(ivec2 left_1, ivec2 right_1) {
    ivec2 left_2 = ivec2(0);
    ivec2 right_2 = ivec2(0);
    left_2 = left_1;
    right_2 = right_1;
    int _e6 = left_2.x;
    int _e7 = right_2.x;
    int _e11 = left_2.y;
    int _e12 = right_2.y;
    return ivec2((_e6 + _e7), (_e11 + _e12));
}

ivec2 operator_u002d_1(ivec2 left_3, ivec2 right_3) {
    ivec2 left_4 = ivec2(0);
    ivec2 right_4 = ivec2(0);
    left_4 = left_3;
    right_4 = right_3;
    int _e6 = left_4.x;
    int _e7 = right_4.x;
    int _e11 = left_4.y;
    int _e12 = right_4.y;
    return ivec2((_e6 - _e7), (_e11 - _e12));
}

ivec2 operator_u002a_1(ivec2 left_5, ivec2 right_5) {
    ivec2 left_6 = ivec2(0);
    ivec2 right_6 = ivec2(0);
    left_6 = left_5;
    right_6 = right_5;
    int _e6 = left_6.x;
    int _e7 = right_6.x;
    int _e11 = left_6.y;
    int _e12 = right_6.y;
    return ivec2((_e6 * _e7), (_e11 * _e12));
}

ivec2 operator_u002f(ivec2 left_7, ivec2 right_7) {
    ivec2 left_8 = ivec2(0);
    ivec2 right_8 = ivec2(0);
    left_8 = left_7;
    right_8 = right_7;
    int _e6 = left_8.x;
    int _e7 = right_8.x;
    int _e11 = left_8.y;
    int _e12 = right_8.y;
    return ivec2((_e6 / _e7), (_e11 / _e12));
}

ivec2 operator_u0025_(ivec2 left_9, ivec2 right_9) {
    ivec2 left_10 = ivec2(0);
    ivec2 right_10 = ivec2(0);
    left_10 = left_9;
    right_10 = right_9;
    int _e6 = left_10.x;
    int _e7 = right_10.x;
    int _e11 = left_10.y;
    int _e12 = right_10.y;
    return ivec2((_e6 - _e7 * (_e6 / _e7)), (_e11 - _e12 * (_e11 / _e12)));
}

ivec2 operator_u0026_1(ivec2 left_11, ivec2 right_11) {
    ivec2 left_12 = ivec2(0);
    ivec2 right_12 = ivec2(0);
    left_12 = left_11;
    right_12 = right_11;
    int _e6 = left_12.x;
    int _e7 = right_12.x;
    int _e11 = left_12.y;
    int _e12 = right_12.y;
    return ivec2((_e6 & _e7), (_e11 & _e12));
}

ivec2 operator_u007c(ivec2 left_13, ivec2 right_13) {
    ivec2 left_14 = ivec2(0);
    ivec2 right_14 = ivec2(0);
    left_14 = left_13;
    right_14 = right_13;
    int _e6 = left_14.x;
    int _e7 = right_14.x;
    int _e11 = left_14.y;
    int _e12 = right_14.y;
    return ivec2((_e6 | _e7), (_e11 | _e12));
}

ivec2 operator_u005e(ivec2 left_15, ivec2 right_15) {
    ivec2 left_16 = ivec2(0);
    ivec2 right_16 = ivec2(0);
    left_16 = left_15;
    right_16 = right_15;
    int _e6 = left_16.x;
    int _e7 = right_16.x;
    int _e11 = left_16.y;
    int _e12 = right_16.y;
    return ivec2((_e6 ^ _e7), (_e11 ^ _e12));
}

ivec2 operator(ivec2 left_17, ivec2 right_17) {
    ivec2 left_18 = ivec2(0);
    ivec2 right_18 = ivec2(0);
    left_18 = left_17;
    right_18 = right_17;
    int _e5 = left_18.x;
    int _e7 = right_18.x;
    int _e11 = left_18.y;
    int _e13 = right_18.y;
    return ivec2((_e5 << uint(_e7)), (_e11 << uint(_e13)));
}

ivec2 operator_1(ivec2 left_19, ivec2 right_19) {
    ivec2 left_20 = ivec2(0);
    ivec2 right_20 = ivec2(0);
    left_20 = left_19;
    right_20 = right_19;
    int _e5 = left_20.x;
    int _e7 = right_20.x;
    int _e11 = left_20.y;
    int _e13 = right_20.y;
    return ivec2((_e5 >> uint(_e7)), (_e11 >> uint(_e13)));
}

Record_cuda_record_0_ operator_u002a_2(Record_cuda_record_0_ value_12) {
    Record_cuda_record_0_ value_13 = Record_cuda_record_0_(0, int[2](0, 0));
    value_13 = value_12;
    int _e3 = value_13.value;
    value_13.value = (_e3 + 1);
    Record_cuda_record_0_ _e6 = value_13;
    return _e6;
}

int operator_u0026_2(Record_cuda_record_0_ value_14) {
    Record_cuda_record_0_ value_15 = Record_cuda_record_0_(0, int[2](0, 0));
    value_15 = value_14;
    int _e3 = value_15.value;
    return _e3;
}

Record_cuda_record_0_ operator_u002d_2(Record_cuda_record_0_ value_16) {
    Record_cuda_record_0_ value_17 = Record_cuda_record_0_(0, int[2](0, 0));
    value_17 = value_16;
    int _e4 = value_17.value;
    value_17.value = -(_e4);
    Record_cuda_record_0_ _e6 = value_17;
    return _e6;
}

Record_cuda_record_0_ operator_u002a_3(Record_cuda_record_0_ value_18, int factor) {
    Record_cuda_record_0_ value_19 = Record_cuda_record_0_(0, int[2](0, 0));
    value_19 = value_18;
    int _e4 = value_19.value;
    value_19.value = (_e4 * factor);
    int _e9 = value_19.history[1];
    value_19.history[1] = (_e9 + factor);
    Record_cuda_record_0_ _e11 = value_19;
    return _e11;
}

void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    ivec2 left = ivec2(0);
    ivec2 right = ivec2(0);
    Record_cuda_record_0_ original = Record_cuda_record_0_(0, int[2](0, 0));
    Record_cuda_record_0_ scaled = Record_cuda_record_0_(0, int[2](0, 0));
    Record_cuda_record_0_ local = Record_cuda_record_0_(0, int[2](0, 0));
    uint base = (threadIdx.x * 36u);
    ivec2 _e8 = _group_0_binding_0_cs[uint(threadIdx.x)];
    left = _e8;
    right = ivec2(3, 2);
    ivec2 _e14 = left;
    ivec2 _e15 = operator_u002b(_e14);
    _group_0_binding_1_cs[uint((base + 0u))] = uint(_e15.x);
    ivec2 _e23 = left;
    ivec2 _e24 = operator_u002d(_e23);
    _group_0_binding_1_cs[uint((base + 1u))] = uint(_e24.y);
    ivec2 _e31 = left;
    ivec2 _e32 = operator_u007e(_e31);
    _group_0_binding_1_cs[uint((base + 2u))] = uint(_e32.x);
    ivec2 _e39 = left;
    bool _e40 = operator_u0021_(_e39);
    _group_0_binding_1_cs[uint((base + 3u))] = uint(_e40);
    ivec2 _e46 = left;
    int _e47 = operator_u002a(_e46);
    _group_0_binding_1_cs[uint((base + 4u))] = uint(_e47);
    ivec2 _e53 = left;
    ivec2 _e54 = operator_u0026_(_e53);
    _group_0_binding_1_cs[uint((base + 5u))] = uint(_e54.x);
    ivec2 _e61 = left;
    ivec2 _e62 = right;
    ivec2 _e63 = operator_u002b_1(_e61, _e62);
    _group_0_binding_1_cs[uint((base + 6u))] = uint(_e63.x);
    ivec2 _e70 = left;
    ivec2 _e71 = right;
    ivec2 _e72 = operator_u002d_1(_e70, _e71);
    _group_0_binding_1_cs[uint((base + 7u))] = uint(_e72.y);
    ivec2 _e79 = left;
    ivec2 _e80 = right;
    ivec2 _e81 = operator_u002a_1(_e79, _e80);
    _group_0_binding_1_cs[uint((base + 8u))] = uint(_e81.x);
    ivec2 _e88 = left;
    ivec2 _e89 = right;
    ivec2 _e90 = operator_u002f(_e88, _e89);
    _group_0_binding_1_cs[uint((base + 9u))] = uint(_e90.y);
    ivec2 _e97 = left;
    ivec2 _e98 = right;
    ivec2 _e99 = operator_u0025_(_e97, _e98);
    _group_0_binding_1_cs[uint((base + 10u))] = uint(_e99.y);
    ivec2 _e106 = left;
    ivec2 _e107 = right;
    ivec2 _e108 = operator_u0026_1(_e106, _e107);
    _group_0_binding_1_cs[uint((base + 11u))] = uint(_e108.x);
    ivec2 _e115 = left;
    ivec2 _e116 = right;
    ivec2 _e117 = operator_u007c(_e115, _e116);
    _group_0_binding_1_cs[uint((base + 12u))] = uint(_e117.y);
    ivec2 _e124 = left;
    ivec2 _e125 = right;
    ivec2 _e126 = operator_u005e(_e124, _e125);
    _group_0_binding_1_cs[uint((base + 13u))] = uint(_e126.x);
    ivec2 _e133 = left;
    ivec2 _e134 = right;
    ivec2 _e135 = operator(_e133, _e134);
    _group_0_binding_1_cs[uint((base + 14u))] = uint(_e135.x);
    ivec2 _e142 = left;
    ivec2 _e143 = right;
    ivec2 _e144 = operator_1(_e142, _e143);
    _group_0_binding_1_cs[uint((base + 15u))] = uint(_e144.y);
    ivec2 _e151 = left;
    ivec2 _e152 = operator_u002b(_e151);
    _group_0_binding_1_cs[uint((base + 16u))] = uint(_e152.y);
    ivec2 _e159 = left;
    ivec2 _e160 = right;
    ivec2 _e161 = operator_u002d_1(_e159, _e160);
    _group_0_binding_1_cs[uint((base + 17u))] = uint(_e161.x);
    ivec2 _e168 = left;
    int _e169 = operator_u002a(_e168);
    _group_0_binding_1_cs[uint((base + 18u))] = uint(_e169);
    ivec2 _e175 = left;
    ivec2 _e176 = right;
    ivec2 _e177 = operator_u0026_1(_e175, _e176);
    _group_0_binding_1_cs[uint((base + 19u))] = uint(_e177.y);
    ivec2 _e184 = left;
    ivec2 _e185 = operator_u0026_(_e184);
    int _e186 = operator_u002a(_e185);
    _group_0_binding_1_cs[uint((base + 20u))] = uint(_e186);
    ivec2 _e192 = left;
    ivec2 _e193 = operator_u0026_(_e192);
    ivec2 _e194 = operator_u0026_(_e193);
    _group_0_binding_1_cs[uint((base + 21u))] = uint(_e194.x);
    ivec2 _e201 = left;
    ivec2 _e202 = right;
    ivec2 _e203 = right;
    ivec2 _e204 = operator_u002a_1(_e202, _e203);
    ivec2 _e205 = operator_u002b_1(_e201, _e204);
    _group_0_binding_1_cs[uint((base + 22u))] = uint(_e205.x);
    ivec2 _e212 = left;
    ivec2 _e213 = right;
    ivec2 _e217 = operator_u002b_1(_e213, ivec2(1, 1));
    ivec2 _e218 = operator(_e212, _e217);
    _group_0_binding_1_cs[uint((base + 23u))] = uint(_e218.x);
    ivec2 _e225 = left;
    ivec2 _e226 = right;
    ivec2 _e230 = operator_u0026_1(_e226, ivec2(1, 1));
    ivec2 _e231 = operator_u007c(_e225, _e230);
    _group_0_binding_1_cs[uint((base + 24u))] = uint(_e231.y);
    ivec2 _e238 = left;
    ivec2 _e239 = right;
    ivec2 _e240 = operator_u002d_1(_e238, _e239);
    ivec2 _e241 = right;
    ivec2 _e242 = operator_u002d_1(_e240, _e241);
    _group_0_binding_1_cs[uint((base + 25u))] = uint(_e242.x);
    original.value = 9;
    original.history[0] = 1;
    original.history[1] = 2;
    Record_cuda_record_0_ _e257 = original;
    Record_cuda_record_0_ _e259 = operator_u002a_3(_e257, 3);
    scaled = _e259;
    local.value = 9;
    local.history[0] = 1;
    local.history[1] = 2;
    Record_cuda_record_0_ _e269 = local;
    int _e270 = operator_u0026_2(_e269);
    _group_0_binding_1_cs[uint((base + 26u))] = uint(_e270);
    Record_cuda_record_0_ _e276 = original;
    Record_cuda_record_0_ _e277 = operator_u002a_2(_e276);
    int _e278 = operator_u0026_2(_e277);
    _group_0_binding_1_cs[uint((base + 27u))] = uint(_e278);
    int _e285 = scaled.value;
    _group_0_binding_1_cs[uint((base + 28u))] = uint(_e285);
    int _e294 = scaled.history[1];
    _group_0_binding_1_cs[uint((base + 29u))] = uint(_e294);
    int _e301 = original.value;
    _group_0_binding_1_cs[uint((base + 30u))] = uint(_e301);
    int _e310 = original.history[1];
    _group_0_binding_1_cs[uint((base + 31u))] = uint(_e310);
    Record_cuda_record_0_ _e316 = original;
    Record_cuda_record_0_ _e317 = operator_u002d_2(_e316);
    _group_0_binding_1_cs[uint((base + 32u))] = uint(_e317.value);
    Record_cuda_record_0_ _e324 = original;
    Record_cuda_record_0_ _e326 = operator_u002a_3(_e324, 2);
    _group_0_binding_1_cs[uint((base + 33u))] = uint(_e326.value);
    Record_cuda_record_0_ _e333 = original;
    Record_cuda_record_0_ _e334 = operator_u002a_2(_e333);
    int _e335 = operator_u0026_2(_e334);
    _group_0_binding_1_cs[uint((base + 34u))] = uint(_e335);
    bool _e344 = operator_u0021_(ivec2(0, 0));
    _group_0_binding_1_cs[uint((base + 35u))] = uint(_e344);
}

