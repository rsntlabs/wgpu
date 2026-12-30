#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 32, local_size_y = 1, local_size_z = 1) in;

layout(std430) readonly buffer type_4_block_0Compute { uint _group_0_binding_0_cs[]; };

layout(std430) buffer type_4_block_1Compute { uint _group_0_binding_1_cs[]; };


uint _naga_fmul_rn(uint left_bits, uint right_bits) {
    uint _e8 = (left_bits & 2147483647u);
    uint _e9 = (right_bits & 2147483647u);
    uint _e11 = ((left_bits ^ right_bits) & 2147483648u);
    if (((_e8 > 2139095040u) || (_e9 > 2139095040u))) {
        return 2143289344u;
    }
    bool _e17 = ((_e8 == 2139095040u) || (_e9 == 2139095040u));
    bool _e20 = ((_e8 == 0u) || (_e9 == 0u));
    if ((_e17 && _e20)) {
        return 2143289344u;
    }
    uint _e22 = (_e11 | 2139095040u);
    if (_e17) {
        return _e22;
    }
    if (_e20) {
        return _e11;
    }
    uint _e26 = (_e8 >> 23u);
    uint _e27 = (_e9 >> 23u);
    bool _e28 = (_e26 != 0u);
    bool _e29 = (_e27 != 0u);
    uint _e34 = ((_e8 & 8388607u) | (_e28 ? 8388608u : 0u));
    uint _e35 = ((_e9 & 8388607u) | (_e29 ? 8388608u : 0u));
    uint _e38 = (_e34 & 4095u);
    uint _e39 = (_e35 & 4095u);
    uint _e40 = (_e34 >> 12u);
    uint _e41 = (_e35 >> 12u);
    uint _e42 = (_e38 * _e39);
    uint _e47 = (((_e38 * _e41) + (_e40 * _e39)) + (_e42 >> 12u));
    uint _e50 = ((_e40 * _e41) + (_e47 >> 12u));
    uint _e54 = ((_e42 & 4095u) | ((_e47 & 4095u) << 12u));
    int _e64 = int(((_e50 != 0u) ? (55u - uint(31 - findMSB(_e50))) : (31u - uint(31 - findMSB((_e54 | 1u))))));
    int _e69 = (int((_e28 ? _e26 : 1u)) + int((_e29 ? _e27 : 1u)));
    int _e79 = (max((_e64 - 23), (151 - _e69)) - 3);
    uint _e103 = (uint(min(max(_e79, 0), 31)) & 31u);
    uint _e131 = (uint(min(max((_e79 - 24), 0), 31)) & 31u);
    uint _e151 = ((_e79 <= 0) ? (((_e50 << 24u) | _e54) << (uint(min(max((0 - _e79), 0), 31)) & 31u)) : ((_e79 < 24) ? (((_e50 << (uint(min(max((24 - _e79), 0), 31)) & 31u)) | (_e54 >> _e103)) | uint(((_e54 & ((1u << _e103) - 1u)) != 0u))) : ((_e79 == 24) ? (_e50 | uint((_e54 != 0u))) : ((_e79 < 48) ? ((_e50 >> _e131) | uint((((_e50 & ((1u << _e131) - 1u)) != 0u) || (_e54 != 0u)))) : uint(((_e50 | _e54) != 0u))))));
    uint _e155 = (_e151 & 7u);
    uint _e156 = (_e151 >> 3u);
    uint _e164 = (_e156 + uint(((_e155 > 4u) || ((_e155 == 4u) && ((_e156 & 1u) != 0u)))));
    bool _e166 = (_e164 >= 16777216u);
    uint _e168 = (_e166 ? (_e164 >> 1u) : _e164);
    int _e170 = (((_e64 + _e69) - 173) + int(_e166));
    if ((_e170 >= 255)) {
        return _e22;
    }
    return (_e11 | ((((_e168 >= 8388608u) ? uint(max(_e170, 1)) : 0u) << 23u) | (_e168 & 8388607u)));
}

float product_value(float first, float second) {
    uint _e4 = _naga_fmul_rn(floatBitsToUint(first), floatBitsToUint(second));
    return uintBitsToFloat(_e4);
}

int _fmul_rn(bool first_1, bool second_1) {
    int local_4 = 0;
    if (first_1) {
        local_4 = 7;
    } else {
        local_4 = 9;
    }
    int _e6 = local_4;
    return _e6;
}

uint _naga_fabsf(uint input_bits) {
    uint _e2 = (input_bits & 2147483647u);
    return ((_e2 > 2139095040u) ? 2143289344u : _e2);
}

void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    uvec3 blockIdx = gl_WorkGroupID;
    int cursor = 0;
    bool local = false;
    bool local_1 = false;
    uint local_2 = 0u;
    uint local_3 = 0u;
    uint index = (threadIdx.x + (blockIdx.x * 32u));
    if ((index >= 4096u)) {
        return;
    }
    uint base = (4u + (index * 10u));
    uint _e18 = _group_0_binding_0_cs[uint((index * 2u))];
    float first_2 = uintBitsToFloat(_e18);
    uint _e26 = _group_0_binding_0_cs[uint(((index * 2u) + 1u))];
    float second_2 = uintBitsToFloat(_e26);
    uint _e30 = _naga_fmul_rn(floatBitsToUint(first_2), floatBitsToUint(second_2));
    _group_0_binding_1_cs[base] = floatBitsToUint(uintBitsToFloat(_e30));
    float _e35 = product_value(first_2, second_2);
    _group_0_binding_1_cs[uint((base + 1u))] = floatBitsToUint(_e35);
    cursor = 0;
    int _e45 = cursor;
    cursor = (_e45 + 1);
    uint _e52 = _group_0_binding_0_cs[uint(((index * 2u) + uint(_e45)))];
    int _e56 = cursor;
    cursor = (_e56 + 1);
    uint _e63 = _group_0_binding_0_cs[uint(((index * 2u) + uint(_e56)))];
    float _e65 = product_value(uintBitsToFloat(_e52), uintBitsToFloat(_e63));
    _group_0_binding_1_cs[uint((base + 2u))] = floatBitsToUint(_e65);
    local = false;
    if (false) {
        int _e73 = cursor;
        cursor = (_e73 + 1);
        uint _e79 = _naga_fmul_rn(floatBitsToUint(float(_e73)), floatBitsToUint(first_2));
        uint _e82 = _naga_fabsf(floatBitsToUint(uintBitsToFloat(_e79)));
        local = (_e82 != 0u);
    }
    local_1 = true;
    if (true) {
    } else {
        int _e87 = cursor;
        cursor = (_e87 + 1);
        uint _e93 = _naga_fmul_rn(floatBitsToUint(first_2), floatBitsToUint(float(_e87)));
        uint _e96 = _naga_fabsf(floatBitsToUint(uintBitsToFloat(_e93)));
        local_1 = (_e96 != 0u);
    }
    int _e99 = cursor;
    _group_0_binding_1_cs[uint((base + 3u))] = uint(_e99);
    uint _e111 = _naga_fmul_rn(floatBitsToUint(-(0.0)), floatBitsToUint(-(0.0)));
    _group_0_binding_1_cs[uint((base + 4u))] = floatBitsToUint(uintBitsToFloat(_e111));
    uint _e123 = _naga_fmul_rn(floatBitsToUint(-(0.0)), floatBitsToUint(0.0));
    _group_0_binding_1_cs[uint((base + 5u))] = floatBitsToUint(uintBitsToFloat(_e123));
    float _e134 = product_value(float(2), float(3u));
    _group_0_binding_1_cs[uint((base + 6u))] = floatBitsToUint(_e134);
    int _e142 = _fmul_rn(true, false);
    _group_0_binding_1_cs[uint((base + 7u))] = uint(_e142);
    uint _e150 = _naga_fmul_rn(floatBitsToUint(second_2), floatBitsToUint(first_2));
    _group_0_binding_1_cs[uint((base + 8u))] = floatBitsToUint(uintBitsToFloat(_e150));
    local_2 = 1065353217u;
    uint _e159 = local_2;
    local_3 = 1065353214u;
    uint _e163 = local_3;
    uint _e167 = _naga_fmul_rn(floatBitsToUint(uintBitsToFloat(_e159)), floatBitsToUint(uintBitsToFloat(_e163)));
    _group_0_binding_1_cs[uint((base + 9u))] = floatBitsToUint((uintBitsToFloat(_e167) - 1.0));
}

