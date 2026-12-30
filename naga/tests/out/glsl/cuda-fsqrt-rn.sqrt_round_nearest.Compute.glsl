#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 32, local_size_y = 1, local_size_z = 1) in;

layout(std430) readonly buffer type_4_block_0Compute { uint _group_0_binding_0_cs[]; };

layout(std430) buffer type_4_block_1Compute { uint _group_0_binding_1_cs[]; };


uint _naga_sqrtf(uint input_bits) {
    uint significand = 0u;
    uint adjusted_exponent = 0u;
    uint upper_word = 0u;
    uint lower_word = 0u;
    uint root = 0u;
    uint remainder = 0u;
    uint iteration = 0u;
    uint _e5 = (input_bits & 2147483647u);
    if (((_e5 == 0u) || (input_bits == 2139095040u))) {
        return input_bits;
    }
    if ((((input_bits & 2147483648u) != 0u) || (_e5 > 2139095040u))) {
        return 2143289344u;
    }
    uint _e19 = (input_bits & 8388607u);
    uint _e20 = (_e5 >> 23u);
    significand = (_e19 | 8388608u);
    adjusted_exponent = (_e20 + 127u);
    if ((_e20 == 0u)) {
        uint _e28 = (uint(31 - findMSB(_e19)) - 8u);
        significand = (_e19 << _e28);
        adjusted_exponent = (128u - _e28);
    }
    uint _e32 = significand;
    uint _e33 = adjusted_exponent;
    uint _e34 = (_e33 & 1u);
    upper_word = (_e32 >> (9u - _e34));
    lower_word = (_e32 << (23u + _e34));
    root = 0u;
    remainder = 0u;
    iteration = 0u;
    bool loop_init = true;
    while(true) {
        if (!loop_init) {
            uint _e72 = iteration;
            iteration = (_e72 + 1u);
        }
        loop_init = false;
        uint _e50 = iteration;
        if ((_e50 >= 24u)) {
            break;
        }
        uint _e52 = upper_word;
        uint _e53 = lower_word;
        uint _e54 = root;
        uint _e55 = remainder;
        uint _e63 = ((_e55 << 2u) | (_e52 >> 14u));
        uint _e65 = ((_e54 << 2u) | 1u);
        bool _e66 = (_e63 >= _e65);
        uint _e69 = (_e54 << 1u);
        upper_word = (((_e52 << 2u) | (_e53 >> 30u)) & 65535u);
        lower_word = (_e53 << 2u);
        remainder = (_e66 ? (_e63 - _e65) : _e63);
        root = (_e66 ? (_e69 | 1u) : _e69);
    }
    uint _e74 = root;
    uint _e75 = remainder;
    return (((_e33 >> 1u) << 23u) | (((_e75 > _e74) ? (_e74 + 1u) : _e74) & 8388607u));
}

float sqrt_value(float value) {
    uint _e2 = _naga_sqrtf(floatBitsToUint(value));
    return uintBitsToFloat(_e2);
}

int _fsqrt_rn(bool value_1) {
    int local_4 = 0;
    if (value_1) {
        local_4 = 7;
    } else {
        local_4 = 9;
    }
    int _e6 = local_4;
    return _e6;
}

uint _naga_fabsf(uint input_bits_1) {
    uint _e2 = (input_bits_1 & 2147483647u);
    return ((_e2 > 2139095040u) ? 2143289344u : _e2);
}

void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    uvec3 blockIdx = gl_WorkGroupID;
    int cursor = 0;
    bool local = false;
    bool local_1 = false;
    uint local_2 = 0u;
    float local_3 = 0.0;
    uint index = (threadIdx.x + (blockIdx.x * 32u));
    if ((index >= 4096u)) {
        return;
    }
    uint base = (4u + (index * 10u));
    uint _e15 = _group_0_binding_0_cs[index];
    float value_2 = uintBitsToFloat(_e15);
    uint _e18 = _naga_sqrtf(floatBitsToUint(value_2));
    _group_0_binding_1_cs[base] = floatBitsToUint(uintBitsToFloat(_e18));
    float _e23 = sqrt_value(value_2);
    _group_0_binding_1_cs[uint((base + 1u))] = floatBitsToUint(_e23);
    cursor = 0;
    int _e31 = cursor;
    cursor = (_e31 + 1);
    uint _e38 = _group_0_binding_0_cs[uint((index + uint(_e31)))];
    float _e40 = sqrt_value(uintBitsToFloat(_e38));
    _group_0_binding_1_cs[uint((base + 2u))] = floatBitsToUint(_e40);
    local = false;
    if (false) {
        int _e48 = cursor;
        cursor = (_e48 + 1);
        uint _e53 = _naga_sqrtf(floatBitsToUint(float(_e48)));
        uint _e56 = _naga_fabsf(floatBitsToUint(uintBitsToFloat(_e53)));
        local = (_e56 != 0u);
    }
    local_1 = true;
    if (true) {
    } else {
        int _e61 = cursor;
        cursor = (_e61 + 1);
        uint _e66 = _naga_sqrtf(floatBitsToUint(float(_e61)));
        uint _e69 = _naga_fabsf(floatBitsToUint(uintBitsToFloat(_e66)));
        local_1 = (_e69 != 0u);
    }
    int _e72 = cursor;
    _group_0_binding_1_cs[uint((base + 3u))] = uint(_e72);
    uint _e81 = _naga_sqrtf(floatBitsToUint(-(0.0)));
    _group_0_binding_1_cs[uint((base + 4u))] = floatBitsToUint(uintBitsToFloat(_e81));
    local_2 = 2139095040u;
    uint _e90 = local_2;
    uint _e93 = _naga_sqrtf(floatBitsToUint(uintBitsToFloat(_e90)));
    _group_0_binding_1_cs[uint((base + 5u))] = floatBitsToUint(uintBitsToFloat(_e93));
    float _e102 = sqrt_value(float(4u));
    _group_0_binding_1_cs[uint((base + 6u))] = floatBitsToUint(_e102);
    int _e109 = _fsqrt_rn(true);
    _group_0_binding_1_cs[uint((base + 7u))] = uint(_e109);
    if (true) {
        uint _e117 = _naga_sqrtf(floatBitsToUint(value_2));
        local_3 = uintBitsToFloat(_e117);
    } else {
        int _e120 = cursor;
        cursor = (_e120 + 1);
        uint _e125 = _naga_sqrtf(floatBitsToUint(float(_e120)));
        local_3 = uintBitsToFloat(_e125);
    }
    float _e129 = local_3;
    _group_0_binding_1_cs[uint((base + 8u))] = floatBitsToUint(_e129);
    int _e135 = cursor;
    _group_0_binding_1_cs[uint((base + 9u))] = uint(_e135);
}

