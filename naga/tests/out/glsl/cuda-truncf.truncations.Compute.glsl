#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 32, local_size_y = 1, local_size_z = 1) in;

layout(std430) readonly buffer type_4_block_0Compute { uint _group_0_binding_0_cs[]; };

layout(std430) buffer type_4_block_1Compute { uint _group_0_binding_1_cs[]; };


uint _naga_truncf(uint input_bits) {
    uint _e4 = (input_bits & 2147483647u);
    return ((_e4 > 2139095040u) ? 2143289344u : ((_e4 >= 1258291200u) ? input_bits : ((_e4 < 1065353216u) ? (input_bits & 2147483648u) : (input_bits & ~(((1u << ((150u - (_e4 >> 23u)) & 31u)) - 1u))))));
}

float truncated(float value) {
    uint _e2 = _naga_truncf(floatBitsToUint(value));
    return uintBitsToFloat(_e2);
}

int truncf(bool value_1) {
    int local_3 = 0;
    if (value_1) {
        local_3 = 7;
    } else {
        local_3 = 9;
    }
    int _e6 = local_3;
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
    float local_2 = 0.0;
    uint index = (threadIdx.x + (blockIdx.x * 32u));
    if ((index >= 4096u)) {
        return;
    }
    uint base = (4u + (index * 12u));
    uint _e15 = _group_0_binding_0_cs[index];
    float value_2 = uintBitsToFloat(_e15);
    uint _e18 = _naga_truncf(floatBitsToUint(value_2));
    _group_0_binding_1_cs[base] = floatBitsToUint(uintBitsToFloat(_e18));
    float _e23 = truncated(value_2);
    _group_0_binding_1_cs[uint((base + 1u))] = floatBitsToUint(_e23);
    cursor = 0;
    int _e31 = cursor;
    cursor = (_e31 + 1);
    uint _e38 = _group_0_binding_0_cs[uint((index + uint(_e31)))];
    float _e40 = truncated(uintBitsToFloat(_e38));
    _group_0_binding_1_cs[uint((base + 2u))] = floatBitsToUint(_e40);
    local = false;
    if (false) {
        int _e48 = cursor;
        cursor = (_e48 + 1);
        uint _e53 = _naga_truncf(floatBitsToUint(float(_e48)));
        uint _e56 = _naga_fabsf(floatBitsToUint(uintBitsToFloat(_e53)));
        local = (_e56 != 0u);
    }
    local_1 = true;
    if (true) {
    } else {
        int _e61 = cursor;
        cursor = (_e61 + 1);
        uint _e66 = _naga_truncf(floatBitsToUint(float(_e61)));
        uint _e69 = _naga_fabsf(floatBitsToUint(uintBitsToFloat(_e66)));
        local_1 = (_e69 != 0u);
    }
    int _e72 = cursor;
    _group_0_binding_1_cs[uint((base + 3u))] = uint(_e72);
    uint _e81 = _naga_truncf(floatBitsToUint(-(0.0)));
    _group_0_binding_1_cs[uint((base + 4u))] = floatBitsToUint(uintBitsToFloat(_e81));
    uint _e91 = _naga_truncf(floatBitsToUint(-(0.25)));
    _group_0_binding_1_cs[uint((base + 5u))] = floatBitsToUint(uintBitsToFloat(_e91));
    uint _e101 = _naga_truncf(floatBitsToUint(-(1.75)));
    _group_0_binding_1_cs[uint((base + 6u))] = floatBitsToUint(uintBitsToFloat(_e101));
    float _e110 = truncated(float(3u));
    _group_0_binding_1_cs[uint((base + 7u))] = floatBitsToUint(_e110);
    int _e117 = truncf(true);
    _group_0_binding_1_cs[uint((base + 8u))] = uint(_e117);
    if (true) {
        uint _e125 = _naga_truncf(floatBitsToUint(value_2));
        local_2 = uintBitsToFloat(_e125);
    } else {
        int _e128 = cursor;
        cursor = (_e128 + 1);
        uint _e133 = _naga_truncf(floatBitsToUint(float(_e128)));
        local_2 = uintBitsToFloat(_e133);
    }
    float _e137 = local_2;
    _group_0_binding_1_cs[uint((base + 9u))] = floatBitsToUint(_e137);
    uint _e144 = _naga_truncf(floatBitsToUint(value_2));
    uint _e147 = _naga_truncf(floatBitsToUint(uintBitsToFloat(_e144)));
    _group_0_binding_1_cs[uint((base + 10u))] = floatBitsToUint(uintBitsToFloat(_e147));
    int _e154 = cursor;
    _group_0_binding_1_cs[uint((base + 11u))] = uint(_e154);
}

