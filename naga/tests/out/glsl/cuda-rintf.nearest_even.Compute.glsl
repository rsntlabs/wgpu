#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 32, local_size_y = 1, local_size_z = 1) in;

layout(std430) readonly buffer type_4_block_0Compute { uint _group_0_binding_0_cs[]; };

layout(std430) buffer type_4_block_1Compute { uint _group_0_binding_1_cs[]; };


uint _naga_rintf(uint input_bits) {
    uint _e5 = (input_bits & 2147483647u);
    uint _e13 = (1u << ((150u - (_e5 >> 23u)) & 31u));
    uint _e14 = (_e13 - 1u);
    uint _e15 = (input_bits & _e14);
    uint _e18 = (input_bits & ~(_e14));
    uint _e20 = (_e13 >> 1u);
    return ((_e5 > 2139095040u) ? 2143289344u : ((_e5 >= 1258291200u) ? input_bits : ((_e5 < 1065353216u) ? ((_e5 == 0u) ? input_bits : ((input_bits & 2147483648u) | (((_e5 > 1056964608u) ? 1u : 0u) * 1065353216u))) : ((((_e15 > _e20) || ((_e15 == _e20) && ((_e18 & _e13) != 0u))) && (_e15 != 0u)) ? (_e18 + _e13) : _e18))));
}

float rounded_even(float value) {
    uint _e2 = _naga_rintf(floatBitsToUint(value));
    return uintBitsToFloat(_e2);
}

int rintf(bool value_1) {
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

uint _naga_roundf(uint input_bits_2) {
    uint _e5 = (input_bits_2 & 2147483647u);
    uint _e6 = (input_bits_2 & 2147483648u);
    uint _e13 = (1u << ((150u - (_e5 >> 23u)) & 31u));
    uint _e14 = (_e13 - 1u);
    uint _e15 = (input_bits_2 & _e14);
    uint _e18 = (input_bits_2 & ~(_e14));
    return ((_e5 > 2139095040u) ? 2143289344u : ((_e5 >= 1258291200u) ? input_bits_2 : ((_e5 < 1065353216u) ? ((_e5 == 0u) ? input_bits_2 : ((_e5 >= 1056964608u) ? (_e6 | 1065353216u) : _e6)) : (((_e15 >= (_e13 >> 1u)) && (_e15 != 0u)) ? (_e18 + _e13) : _e18))));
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
    uint base = (4u + (index * 14u));
    uint _e15 = _group_0_binding_0_cs[index];
    float value_2 = uintBitsToFloat(_e15);
    uint _e18 = _naga_rintf(floatBitsToUint(value_2));
    _group_0_binding_1_cs[base] = floatBitsToUint(uintBitsToFloat(_e18));
    float _e23 = rounded_even(value_2);
    _group_0_binding_1_cs[uint((base + 1u))] = floatBitsToUint(_e23);
    cursor = 0;
    int _e31 = cursor;
    cursor = (_e31 + 1);
    uint _e38 = _group_0_binding_0_cs[uint((index + uint(_e31)))];
    float _e40 = rounded_even(uintBitsToFloat(_e38));
    _group_0_binding_1_cs[uint((base + 2u))] = floatBitsToUint(_e40);
    local = false;
    if (false) {
        int _e48 = cursor;
        cursor = (_e48 + 1);
        uint _e53 = _naga_rintf(floatBitsToUint(float(_e48)));
        uint _e56 = _naga_fabsf(floatBitsToUint(uintBitsToFloat(_e53)));
        local = (_e56 != 0u);
    }
    local_1 = true;
    if (true) {
    } else {
        int _e61 = cursor;
        cursor = (_e61 + 1);
        uint _e66 = _naga_rintf(floatBitsToUint(float(_e61)));
        uint _e69 = _naga_fabsf(floatBitsToUint(uintBitsToFloat(_e66)));
        local_1 = (_e69 != 0u);
    }
    int _e72 = cursor;
    _group_0_binding_1_cs[uint((base + 3u))] = uint(_e72);
    uint _e81 = _naga_rintf(floatBitsToUint(-(0.5)));
    _group_0_binding_1_cs[uint((base + 4u))] = floatBitsToUint(uintBitsToFloat(_e81));
    uint _e90 = _naga_rintf(floatBitsToUint(0.5));
    _group_0_binding_1_cs[uint((base + 5u))] = floatBitsToUint(uintBitsToFloat(_e90));
    uint _e99 = _naga_rintf(floatBitsToUint(2.5));
    _group_0_binding_1_cs[uint((base + 6u))] = floatBitsToUint(uintBitsToFloat(_e99));
    uint _e108 = _naga_roundf(floatBitsToUint(2.5));
    _group_0_binding_1_cs[uint((base + 7u))] = floatBitsToUint(uintBitsToFloat(_e108));
    uint _e118 = _naga_rintf(floatBitsToUint(-(2.5)));
    _group_0_binding_1_cs[uint((base + 8u))] = floatBitsToUint(uintBitsToFloat(_e118));
    uint _e128 = _naga_roundf(floatBitsToUint(-(2.5)));
    _group_0_binding_1_cs[uint((base + 9u))] = floatBitsToUint(uintBitsToFloat(_e128));
    float _e137 = rounded_even(float(3u));
    _group_0_binding_1_cs[uint((base + 10u))] = floatBitsToUint(_e137);
    int _e144 = rintf(true);
    _group_0_binding_1_cs[uint((base + 11u))] = uint(_e144);
    if (true) {
        uint _e152 = _naga_rintf(floatBitsToUint(value_2));
        uint _e155 = _naga_rintf(floatBitsToUint(uintBitsToFloat(_e152)));
        local_2 = uintBitsToFloat(_e155);
    } else {
        int _e158 = cursor;
        cursor = (_e158 + 1);
        uint _e163 = _naga_rintf(floatBitsToUint(float(_e158)));
        local_2 = uintBitsToFloat(_e163);
    }
    float _e167 = local_2;
    _group_0_binding_1_cs[uint((base + 12u))] = floatBitsToUint(_e167);
    int _e173 = cursor;
    _group_0_binding_1_cs[uint((base + 13u))] = uint(_e173);
}

