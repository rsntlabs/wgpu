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

float nearby_value(float value) {
    uint _e2 = _naga_rintf(floatBitsToUint(value));
    return uintBitsToFloat(_e2);
}

int nearbyintf(bool value_1) {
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
    if ((index >= 32u)) {
        return;
    }
    uint base = (4u + (index * 12u));
    uint _e15 = _group_0_binding_0_cs[index];
    float value_2 = uintBitsToFloat(_e15);
    uint _e18 = _naga_rintf(floatBitsToUint(value_2));
    _group_0_binding_1_cs[base] = floatBitsToUint(uintBitsToFloat(_e18));
    uint _e24 = _naga_rintf(floatBitsToUint(value_2));
    _group_0_binding_1_cs[uint((base + 1u))] = floatBitsToUint(uintBitsToFloat(_e24));
    float _e31 = nearby_value(value_2);
    _group_0_binding_1_cs[uint((base + 2u))] = floatBitsToUint(_e31);
    cursor = 0;
    int _e39 = cursor;
    cursor = (_e39 + 1);
    uint _e46 = _group_0_binding_0_cs[uint((index + uint(_e39)))];
    float _e48 = nearby_value(uintBitsToFloat(_e46));
    _group_0_binding_1_cs[uint((base + 3u))] = floatBitsToUint(_e48);
    local = false;
    if (false) {
        int _e56 = cursor;
        cursor = (_e56 + 1);
        uint _e61 = _naga_rintf(floatBitsToUint(float(_e56)));
        uint _e64 = _naga_fabsf(floatBitsToUint(uintBitsToFloat(_e61)));
        local = (_e64 != 0u);
    }
    local_1 = true;
    if (true) {
    } else {
        int _e69 = cursor;
        cursor = (_e69 + 1);
        uint _e74 = _naga_rintf(floatBitsToUint(float(_e69)));
        uint _e77 = _naga_fabsf(floatBitsToUint(uintBitsToFloat(_e74)));
        local_1 = (_e77 != 0u);
    }
    int _e80 = cursor;
    _group_0_binding_1_cs[uint((base + 4u))] = uint(_e80);
    uint _e89 = _naga_rintf(floatBitsToUint(-(0.5)));
    _group_0_binding_1_cs[uint((base + 5u))] = floatBitsToUint(uintBitsToFloat(_e89));
    uint _e98 = _naga_rintf(floatBitsToUint(2.5));
    _group_0_binding_1_cs[uint((base + 6u))] = floatBitsToUint(uintBitsToFloat(_e98));
    uint _e107 = _naga_roundf(floatBitsToUint(2.5));
    _group_0_binding_1_cs[uint((base + 7u))] = floatBitsToUint(uintBitsToFloat(_e107));
    float _e116 = nearby_value(float(3u));
    _group_0_binding_1_cs[uint((base + 8u))] = floatBitsToUint(_e116);
    int _e123 = nearbyintf(true);
    _group_0_binding_1_cs[uint((base + 9u))] = uint(_e123);
    if (true) {
        uint _e131 = _naga_rintf(floatBitsToUint(value_2));
        uint _e134 = _naga_rintf(floatBitsToUint(uintBitsToFloat(_e131)));
        local_2 = uintBitsToFloat(_e134);
    } else {
        int _e137 = cursor;
        cursor = (_e137 + 1);
        uint _e142 = _naga_rintf(floatBitsToUint(float(_e137)));
        local_2 = uintBitsToFloat(_e142);
    }
    float _e146 = local_2;
    _group_0_binding_1_cs[uint((base + 10u))] = floatBitsToUint(_e146);
    int _e152 = cursor;
    _group_0_binding_1_cs[uint((base + 11u))] = uint(_e152);
}

