#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 1, local_size_y = 1, local_size_z = 1) in;

struct Ratio_cuda_record_0_ {
    float value;
};
layout(std430) readonly buffer type_4_block_0Compute { uint _group_0_binding_0_cs[]; };

layout(std430) buffer type_4_block_1Compute { uint _group_0_binding_1_cs[]; };


uint _naga_divide_f32_(uint numerator_bits, uint denominator_bits) {
    uint numerator_significand = 0u;
    int numerator_exponent = 0;
    uint denominator_significand = 0u;
    int denominator_exponent = 0;
    uint quotient = 0u;
    uint remainder = 0u;
    uint iteration_1 = 0u;
    uint _e8 = (numerator_bits & 2147483647u);
    uint _e9 = (denominator_bits & 2147483647u);
    uint _e11 = ((numerator_bits ^ denominator_bits) & 2147483648u);
    uint _e12 = (_e11 | 2139095040u);
    bool _e16 = (_e8 == 0u);
    bool _e17 = (_e9 == 0u);
    bool _e19 = (_e8 == 2139095040u);
    bool _e20 = (_e9 == 2139095040u);
    if (((((_e8 > 2139095040u) || (_e9 > 2139095040u)) || (_e16 && _e17)) || (_e19 && _e20))) {
        return 2143289344u;
    }
    if ((_e19 || _e17)) {
        return _e12;
    }
    if ((_e16 || _e20)) {
        return _e11;
    }
    uint _e30 = (_e8 & 8388607u);
    uint _e31 = (_e8 >> 23u);
    numerator_significand = (_e30 | 8388608u);
    numerator_exponent = (int(_e31) - 127);
    if ((_e31 == 0u)) {
        uint _e41 = (uint(31 - findMSB(_e30)) - 8u);
        numerator_significand = (_e30 << _e41);
        numerator_exponent = (-126 - int(_e41));
    }
    uint _e46 = numerator_significand;
    int _e47 = numerator_exponent;
    uint _e52 = (_e9 & 8388607u);
    uint _e53 = (_e9 >> 23u);
    denominator_significand = (_e52 | 8388608u);
    denominator_exponent = (int(_e53) - 127);
    if ((_e53 == 0u)) {
        uint _e63 = (uint(31 - findMSB(_e52)) - 8u);
        denominator_significand = (_e52 << _e63);
        denominator_exponent = (-126 - int(_e63));
    }
    uint _e68 = denominator_significand;
    int _e69 = denominator_exponent;
    bool _e70 = (_e46 < _e68);
    int _e75 = ((_e47 - _e69) - int(_e70));
    if ((_e75 < -150)) {
        return _e11;
    }
    quotient = 1u;
    remainder = ((_e70 ? (_e46 << 1u) : _e46) - _e68);
    iteration_1 = 0u;
    bool loop_init = true;
    while(true) {
        if (!loop_init) {
            uint _e94 = iteration_1;
            iteration_1 = (_e94 + 1u);
        }
        loop_init = false;
        uint _e83 = iteration_1;
        if ((_e83 >= 23u)) {
            break;
        }
        uint _e85 = remainder;
        uint _e86 = quotient;
        uint _e87 = (_e85 << 1u);
        bool _e88 = (_e87 >= _e68);
        remainder = (_e88 ? (_e87 - _e68) : _e87);
        quotient = ((_e86 << 1u) | (_e88 ? 1u : 0u));
    }
    uint _e96 = quotient;
    uint _e97 = remainder;
    if ((_e75 < -126)) {
        uint _e103 = (uint((-126 - _e75)) & 31u);
        uint _e104 = (1u << _e103);
        uint _e106 = (_e96 & (_e104 - 1u));
        uint _e107 = (_e104 >> 1u);
        uint _e108 = (_e96 >> _e103);
        return (_e11 | (_e108 + (((_e106 > _e107) || ((_e106 == _e107) && ((_e97 != 0u) || ((_e108 & 1u) != 0u)))) ? 1u : 0u)));
    }
    uint _e120 = (_e97 << 1u);
    uint _e128 = (_e96 + (((_e120 > _e68) || ((_e120 == _e68) && ((_e96 & 1u) != 0u))) ? 1u : 0u));
    uint _e130 = (_e128 >> 24u);
    int _e133 = (_e75 + int(_e130));
    if ((_e133 > 127)) {
        return _e12;
    }
    return (_e11 | ((uint((_e133 + 127)) << 23u) | ((_e128 >> _e130) & 8388607u)));
}

float quotient_1(float numerator, float denominator) {
    uint _e4 = _naga_divide_f32_(floatBitsToUint(numerator), floatBitsToUint(denominator));
    return uintBitsToFloat(_e4);
}

vec4 operator_u002f(vec4 left_1, vec4 right_4) {
    vec4 left_2 = vec4(0.0);
    vec4 right_5 = vec4(0.0);
    left_2 = left_1;
    right_5 = right_4;
    float _e6 = left_2.x;
    float _e7 = right_5.x;
    uint _e10 = _naga_divide_f32_(floatBitsToUint(_e6), floatBitsToUint(_e7));
    float _e14 = left_2.y;
    float _e15 = right_5.y;
    uint _e18 = _naga_divide_f32_(floatBitsToUint(_e14), floatBitsToUint(_e15));
    float _e22 = left_2.z;
    float _e23 = right_5.z;
    uint _e26 = _naga_divide_f32_(floatBitsToUint(_e22), floatBitsToUint(_e23));
    float _e30 = left_2.w;
    float _e31 = right_5.w;
    uint _e34 = _naga_divide_f32_(floatBitsToUint(_e30), floatBitsToUint(_e31));
    return vec4(uintBitsToFloat(_e10), uintBitsToFloat(_e18), uintBitsToFloat(_e26), uintBitsToFloat(_e34));
}

vec4 operator_u002f_1(vec4 left_3, float right_6) {
    vec4 left_4 = vec4(0.0);
    left_4 = left_3;
    float _e4 = left_4.x;
    uint _e7 = _naga_divide_f32_(floatBitsToUint(_e4), floatBitsToUint(right_6));
    float _e10 = left_4.y;
    uint _e13 = _naga_divide_f32_(floatBitsToUint(_e10), floatBitsToUint(right_6));
    float _e16 = left_4.z;
    uint _e19 = _naga_divide_f32_(floatBitsToUint(_e16), floatBitsToUint(right_6));
    float _e22 = left_4.w;
    uint _e25 = _naga_divide_f32_(floatBitsToUint(_e22), floatBitsToUint(right_6));
    return vec4(uintBitsToFloat(_e7), uintBitsToFloat(_e13), uintBitsToFloat(_e19), uintBitsToFloat(_e25));
}

vec4 operator_u002f_2(float left_5, vec4 right_7) {
    vec4 right_8 = vec4(0.0);
    right_8 = right_7;
    float _e4 = right_8.x;
    uint _e7 = _naga_divide_f32_(floatBitsToUint(left_5), floatBitsToUint(_e4));
    float _e10 = right_8.y;
    uint _e13 = _naga_divide_f32_(floatBitsToUint(left_5), floatBitsToUint(_e10));
    float _e16 = right_8.z;
    uint _e19 = _naga_divide_f32_(floatBitsToUint(left_5), floatBitsToUint(_e16));
    float _e22 = right_8.w;
    uint _e25 = _naga_divide_f32_(floatBitsToUint(left_5), floatBitsToUint(_e22));
    return vec4(uintBitsToFloat(_e7), uintBitsToFloat(_e13), uintBitsToFloat(_e19), uintBitsToFloat(_e25));
}

float operator_u002f_3(Ratio_cuda_record_0_ left_6, Ratio_cuda_record_0_ right_9) {
    Ratio_cuda_record_0_ left_7 = Ratio_cuda_record_0_(0.0);
    Ratio_cuda_record_0_ right_10 = Ratio_cuda_record_0_(0.0);
    left_7 = left_6;
    right_10 = right_9;
    float _e6 = left_7.value;
    float _e7 = right_10.value;
    return (_e6 + _e7);
}

uint _naga_fabsf(uint input_bits) {
    uint _e2 = (input_bits & 2147483647u);
    return ((_e2 > 2139095040u) ? 2143289344u : _e2);
}

void main() {
    vec4 values = vec4(0.0);
    vec4 divisors = vec4(0.0);
    vec4 divided = vec4(0.0);
    float scalar = 0.0;
    float bank[2] = float[2](0.0, 0.0);
    uint index = 0u;
    float divisor = 0.0;
    Ratio_cuda_record_0_ first = Ratio_cuda_record_0_(0.0);
    Ratio_cuda_record_0_ second = Ratio_cuda_record_0_(0.0);
    Ratio_cuda_record_0_ updated = Ratio_cuda_record_0_(0.0);
    float third = 0.0;
    float left = 0.0;
    float right = 0.0;
    float selected_numerator = 0.0;
    float selected_denominator = 0.0;
    bool choose = false;
    float local = 0.0;
    bool local_1 = false;
    bool local_2 = false;
    float scale = 0.0;
    int iteration = 0;
    vec4 right_1 = vec4(0.0);
    float right_2 = 0.0;
    float right_3 = 0.0;
    uint _e4 = _group_0_binding_0_cs[uint(0)];
    float numerator_1 = uintBitsToFloat(_e4);
    uint _e9 = _group_0_binding_0_cs[uint(1)];
    float denominator_1 = uintBitsToFloat(_e9);
    uint _e13 = _naga_divide_f32_(floatBitsToUint(numerator_1), floatBitsToUint(denominator_1));
    _group_0_binding_1_cs[uint(0)] = floatBitsToUint(uintBitsToFloat(_e13));
    float _e20 = quotient_1(numerator_1, denominator_1);
    _group_0_binding_1_cs[uint(1)] = floatBitsToUint(_e20);
    uint _e29 = _naga_divide_f32_(floatBitsToUint(numerator_1), floatBitsToUint(float(3)));
    _group_0_binding_1_cs[uint(2)] = floatBitsToUint(uintBitsToFloat(_e29));
    uint _e39 = _naga_divide_f32_(floatBitsToUint(float(3)), floatBitsToUint(numerator_1));
    _group_0_binding_1_cs[uint(3)] = floatBitsToUint(uintBitsToFloat(_e39));
    uint _e50 = _group_0_binding_0_cs[uint(3)];
    values = vec4(numerator_1, 1.0, -(0.0), uintBitsToFloat(_e50));
    divisors = vec4(denominator_1, 3.0, 3.0, 2.0);
    vec4 _e60 = values;
    vec4 _e61 = divisors;
    vec4 _e62 = operator_u002f(_e60, _e61);
    divided = _e62;
    float _e65 = divided.x;
    _group_0_binding_1_cs[uint(4)] = floatBitsToUint(_e65);
    float _e71 = divided.y;
    _group_0_binding_1_cs[uint(5)] = floatBitsToUint(_e71);
    float _e77 = divided.z;
    _group_0_binding_1_cs[uint(6)] = floatBitsToUint(_e77);
    float _e83 = divided.w;
    _group_0_binding_1_cs[uint(7)] = floatBitsToUint(_e83);
    vec4 _e88 = values;
    vec4 _e90 = operator_u002f_1(_e88, 3.0);
    divided = _e90;
    float _e92 = divided.x;
    _group_0_binding_1_cs[uint(8)] = floatBitsToUint(_e92);
    float _e98 = divided.y;
    _group_0_binding_1_cs[uint(9)] = floatBitsToUint(_e98);
    float _e104 = divided.z;
    _group_0_binding_1_cs[uint(10)] = floatBitsToUint(_e104);
    float _e110 = divided.w;
    _group_0_binding_1_cs[uint(11)] = floatBitsToUint(_e110);
    vec4 _e115 = divisors;
    vec4 _e117 = operator_u002f_2(3.0, _e115);
    divided = _e117;
    float _e119 = divided.x;
    _group_0_binding_1_cs[uint(12)] = floatBitsToUint(_e119);
    float _e125 = divided.y;
    _group_0_binding_1_cs[uint(13)] = floatBitsToUint(_e125);
    float _e131 = divided.z;
    _group_0_binding_1_cs[uint(14)] = floatBitsToUint(_e131);
    float _e137 = divided.w;
    _group_0_binding_1_cs[uint(15)] = floatBitsToUint(_e137);
    vec4 _e142 = values;
    divided = _e142;
    vec4 _e143 = divisors;
    right_1 = vec4(0.0);
    right_1 = _e143;
    vec4 _e147 = divided;
    vec4 _e148 = right_1;
    vec4 _e149 = operator_u002f(_e147, _e148);
    divided = _e149;
    float _e151 = divided.x;
    _group_0_binding_1_cs[uint(16)] = floatBitsToUint(_e151);
    float _e157 = divided.y;
    _group_0_binding_1_cs[uint(17)] = floatBitsToUint(_e157);
    float _e163 = divided.z;
    _group_0_binding_1_cs[uint(18)] = floatBitsToUint(_e163);
    float _e169 = divided.w;
    _group_0_binding_1_cs[uint(19)] = floatBitsToUint(_e169);
    vec4 _e174 = values;
    divided = _e174;
    right_2 = 0.0;
    right_2 = 3.0;
    vec4 _e179 = divided;
    float _e180 = right_2;
    vec4 _e181 = operator_u002f_1(_e179, _e180);
    divided = _e181;
    float _e183 = divided.x;
    _group_0_binding_1_cs[uint(20)] = floatBitsToUint(_e183);
    float _e189 = divided.y;
    _group_0_binding_1_cs[uint(21)] = floatBitsToUint(_e189);
    float _e195 = divided.z;
    _group_0_binding_1_cs[uint(22)] = floatBitsToUint(_e195);
    float _e201 = divided.w;
    _group_0_binding_1_cs[uint(23)] = floatBitsToUint(_e201);
    scalar = numerator_1;
    float _e207 = scalar;
    uint _e210 = _naga_divide_f32_(floatBitsToUint(_e207), floatBitsToUint(denominator_1));
    scalar = uintBitsToFloat(_e210);
    float _e212 = scalar;
    _group_0_binding_1_cs[uint(24)] = floatBitsToUint(_e212);
    float _e217 = scalar;
    _group_0_binding_1_cs[uint(25)] = floatBitsToUint(_e217);
    bank[0] = numerator_1;
    bank[1] = 7.0;
    index = 0u;
    divisor = denominator_1;
    float _e229 = divisor;
    divisor = (_e229 + float(1));
    uint _e233 = index;
    index = (_e233 + uint(1));
    float _e238 = bank[_e233];
    uint _e241 = _naga_divide_f32_(floatBitsToUint(_e238), floatBitsToUint(_e229));
    bank[_e233] = uintBitsToFloat(_e241);
    float _e243 = bank[_e233];
    _group_0_binding_1_cs[uint(26)] = floatBitsToUint(_e243);
    float _e250 = bank[0];
    _group_0_binding_1_cs[uint(27)] = floatBitsToUint(_e250);
    uint _e255 = index;
    _group_0_binding_1_cs[uint(28)] = _e255;
    float _e259 = divisor;
    _group_0_binding_1_cs[uint(29)] = floatBitsToUint(_e259);
    float _e266 = bank[1];
    _group_0_binding_1_cs[uint(30)] = floatBitsToUint(_e266);
    _group_0_binding_1_cs[uint(31)] = uint((-(7) / 3));
    _group_0_binding_1_cs[uint(32)] = (4294967295u / 3u);
    first.value = 2.0;
    second.value = 3.0;
    Ratio_cuda_record_0_ _e291 = first;
    Ratio_cuda_record_0_ _e292 = second;
    float _e293 = operator_u002f_3(_e291, _e292);
    _group_0_binding_1_cs[uint(33)] = floatBitsToUint(_e293);
    right_3 = 0.0;
    right_3 = 3.0;
    float _e302 = right_3;
    float _e304 = first.value;
    first.value = (_e304 + _e302);
    Ratio_cuda_record_0_ _e307 = first;
    updated = _e307;
    float _e310 = updated.value;
    _group_0_binding_1_cs[uint(34)] = floatBitsToUint(_e310);
    float _e316 = first.value;
    _group_0_binding_1_cs[uint(35)] = floatBitsToUint(_e316);
    third = 0.33333334;
    float _e323 = third;
    _group_0_binding_1_cs[uint(36)] = floatBitsToUint(_e323);
    left = 2.0;
    right = 3.0;
    float _e332 = left;
    left = (_e332 + float(1));
    float _e336 = right;
    right = (_e336 + float(1));
    uint _e342 = _naga_divide_f32_(floatBitsToUint(_e332), floatBitsToUint(_e336));
    _group_0_binding_1_cs[uint(37)] = floatBitsToUint(uintBitsToFloat(_e342));
    float _e348 = left;
    _group_0_binding_1_cs[uint(38)] = floatBitsToUint(_e348);
    float _e353 = right;
    _group_0_binding_1_cs[uint(39)] = floatBitsToUint(_e353);
    selected_numerator = numerator_1;
    selected_denominator = denominator_1;
    choose = false;
    bool _e362 = choose;
    if (_e362) {
        float _e363 = selected_numerator;
        selected_numerator = (_e363 + float(1));
        float _e367 = selected_denominator;
        selected_denominator = (_e367 + float(1));
        float _e371 = quotient_1(_e363, _e367);
        local = _e371;
    } else {
        float _e373 = selected_numerator;
        selected_numerator = (_e373 + float(1));
        float _e377 = selected_denominator;
        selected_denominator = (_e377 + float(1));
        uint _e383 = _naga_divide_f32_(floatBitsToUint(_e373), floatBitsToUint(_e377));
        local = uintBitsToFloat(_e383);
    }
    float _e387 = local;
    _group_0_binding_1_cs[uint(40)] = floatBitsToUint(_e387);
    float _e392 = selected_numerator;
    _group_0_binding_1_cs[uint(41)] = floatBitsToUint(_e392);
    float _e397 = selected_denominator;
    _group_0_binding_1_cs[uint(42)] = floatBitsToUint(_e397);
    local_1 = false;
    if (false) {
        float _e404 = selected_numerator;
        selected_numerator = (_e404 + float(1));
        float _e408 = selected_denominator;
        selected_denominator = (_e408 + float(1));
        float _e412 = quotient_1(_e404, _e408);
        uint _e414 = _naga_fabsf(floatBitsToUint(_e412));
        local_1 = (_e414 != 0u);
    }
    bool _e417 = local_1;
    _group_0_binding_1_cs[uint(43)] = uint(_e417);
    float _e422 = selected_numerator;
    _group_0_binding_1_cs[uint(44)] = floatBitsToUint(_e422);
    local_2 = true;
    if (true) {
    } else {
        float _e429 = selected_numerator;
        selected_numerator = (_e429 + float(1));
        float _e433 = selected_denominator;
        selected_denominator = (_e433 + float(1));
        float _e437 = quotient_1(_e429, _e433);
        uint _e439 = _naga_fabsf(floatBitsToUint(_e437));
        local_2 = (_e439 != 0u);
    }
    bool _e442 = local_2;
    _group_0_binding_1_cs[uint(45)] = uint(_e442);
    float _e447 = selected_denominator;
    _group_0_binding_1_cs[uint(46)] = floatBitsToUint(_e447);
    scale = 6.0;
    float _e454 = scale;
    uint _e458 = _naga_divide_f32_(floatBitsToUint(_e454), floatBitsToUint(2.0));
    scale = uintBitsToFloat(_e458);
    float _e460 = scale;
    uint _e464 = _naga_divide_f32_(floatBitsToUint(_e460), floatBitsToUint(3.0));
    scale = uintBitsToFloat(_e464);
    float _e466 = scale;
    _group_0_binding_1_cs[uint(47)] = floatBitsToUint(_e466);
    float _e471 = scale;
    _group_0_binding_1_cs[uint(48)] = floatBitsToUint(_e471);
    scale = 8.0;
    {
        iteration = 0;
        bool loop_init_1 = true;
        while(true) {
            if (!loop_init_1) {
                int _e491 = iteration;
                iteration = (_e491 + 1);
            }
            loop_init_1 = false;
            int _e479 = iteration;
            if ((_e479 < 2)) {
            } else {
                break;
            }
            int _e482 = iteration;
            if ((_e482 == 0)) {
                continue;
            }
            float _e485 = scale;
            uint _e489 = _naga_divide_f32_(floatBitsToUint(_e485), floatBitsToUint(2.0));
            scale = uintBitsToFloat(_e489);
        }
    }
    float _e494 = scale;
    _group_0_binding_1_cs[uint(49)] = floatBitsToUint(_e494);
    left = 2.0;
    right = 3.0;
    float _e501 = left;
    left = (_e501 + float(1));
    float _e505 = right;
    right = (_e505 + float(1));
    uint _e511 = _naga_divide_f32_(floatBitsToUint(_e501), floatBitsToUint(_e505));
    _group_0_binding_1_cs[uint(50)] = floatBitsToUint(uintBitsToFloat(_e511));
    float _e517 = left;
    _group_0_binding_1_cs[uint(51)] = floatBitsToUint(_e517);
    float _e522 = right;
    _group_0_binding_1_cs[uint(52)] = floatBitsToUint(_e522);
    uint _e529 = _naga_divide_f32_(floatBitsToUint(numerator_1), floatBitsToUint(denominator_1));
    uint _e534 = _naga_divide_f32_(floatBitsToUint(uintBitsToFloat(_e529)), floatBitsToUint(3.0));
    _group_0_binding_1_cs[uint(53)] = floatBitsToUint(uintBitsToFloat(_e534));
    uint _e543 = _naga_divide_f32_(floatBitsToUint(24.0), floatBitsToUint(denominator_1));
    uint _e548 = _naga_divide_f32_(floatBitsToUint(uintBitsToFloat(_e543)), floatBitsToUint(2.0));
    _group_0_binding_1_cs[uint(54)] = floatBitsToUint(uintBitsToFloat(_e548));
    uint _e557 = _naga_divide_f32_(floatBitsToUint(denominator_1), floatBitsToUint(2.0));
    uint _e562 = _naga_divide_f32_(floatBitsToUint(24.0), floatBitsToUint(uintBitsToFloat(_e557)));
    _group_0_binding_1_cs[uint(55)] = floatBitsToUint(uintBitsToFloat(_e562));
    uint _e572 = _naga_divide_f32_(floatBitsToUint(numerator_1), floatBitsToUint(float(true)));
    _group_0_binding_1_cs[uint(56)] = floatBitsToUint(uintBitsToFloat(_e572));
    uint _e582 = _naga_divide_f32_(floatBitsToUint(float(4294967295u)), floatBitsToUint(denominator_1));
    _group_0_binding_1_cs[uint(57)] = floatBitsToUint(uintBitsToFloat(_e582));
    uint _e591 = _group_0_binding_0_cs[uint(2)];
    uint _e595 = _naga_divide_f32_(floatBitsToUint(numerator_1), floatBitsToUint(uintBitsToFloat(_e591)));
    _group_0_binding_1_cs[uint(58)] = floatBitsToUint(uintBitsToFloat(_e595));
    uint _e604 = _group_0_binding_0_cs[uint(2)];
    uint _e609 = _group_0_binding_0_cs[uint(2)];
    uint _e613 = _naga_divide_f32_(floatBitsToUint(uintBitsToFloat(_e604)), floatBitsToUint(uintBitsToFloat(_e609)));
    _group_0_binding_1_cs[uint(59)] = floatBitsToUint(uintBitsToFloat(_e613));
    uint _e622 = _group_0_binding_0_cs[uint(3)];
    uint _e627 = _group_0_binding_0_cs[uint(3)];
    uint _e631 = _naga_divide_f32_(floatBitsToUint(uintBitsToFloat(_e622)), floatBitsToUint(uintBitsToFloat(_e627)));
    _group_0_binding_1_cs[uint(60)] = floatBitsToUint(uintBitsToFloat(_e631));
}

