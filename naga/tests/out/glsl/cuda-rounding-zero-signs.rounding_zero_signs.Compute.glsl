#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 12, local_size_y = 1, local_size_z = 1) in;

layout(std430) readonly buffer type_2_block_0Compute { uint _group_0_binding_0_cs[]; };

layout(std430) buffer type_2_block_1Compute { uint _group_0_binding_1_cs[]; };


uint _naga_floorf(uint input_bits) {
    uint _e5 = (input_bits & 2147483647u);
    uint _e6 = (input_bits & 2147483648u);
    uint _e14 = (1u << ((150u - (_e5 >> 23u)) & 31u));
    uint _e15 = (_e14 - 1u);
    uint _e19 = (input_bits & ~(_e15));
    return ((_e5 > 2139095040u) ? 2143289344u : ((_e5 >= 1258291200u) ? input_bits : ((_e5 < 1065353216u) ? ((_e5 == 0u) ? input_bits : (_e6 | ((_e6 >> 31u) * 1065353216u))) : (((_e6 != 0u) && ((input_bits & _e15) != 0u)) ? (_e19 + _e14) : _e19))));
}

float floor_value(float value) {
    uint _e2 = _naga_floorf(floatBitsToUint(value));
    return uintBitsToFloat(_e2);
}

uint _naga_ceilf(uint input_bits_1) {
    uint _e5 = (input_bits_1 & 2147483647u);
    uint _e6 = (input_bits_1 & 2147483648u);
    uint _e13 = (1u << ((150u - (_e5 >> 23u)) & 31u));
    uint _e14 = (_e13 - 1u);
    uint _e18 = (input_bits_1 & ~(_e14));
    return ((_e5 > 2139095040u) ? 2143289344u : ((_e5 >= 1258291200u) ? input_bits_1 : ((_e5 < 1065353216u) ? ((_e5 == 0u) ? input_bits_1 : (_e6 | ((1u - (_e6 >> 31u)) * 1065353216u))) : (((_e6 == 0u) && ((input_bits_1 & _e14) != 0u)) ? (_e18 + _e13) : _e18))));
}

float ceil_value(float value_1) {
    uint _e2 = _naga_ceilf(floatBitsToUint(value_1));
    return uintBitsToFloat(_e2);
}

void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    int cursor = 0;
    uint index = threadIdx.x;
    uint bits = _group_0_binding_0_cs[index];
    uint base = (4u + (index * 14u));
    uint _e11 = _naga_floorf(floatBitsToUint(uintBitsToFloat(bits)));
    _group_0_binding_1_cs[base] = floatBitsToUint(uintBitsToFloat(_e11));
    uint _e18 = _naga_ceilf(floatBitsToUint(uintBitsToFloat(bits)));
    _group_0_binding_1_cs[uint((base + 1u))] = floatBitsToUint(uintBitsToFloat(_e18));
    float _e26 = floor_value(uintBitsToFloat(bits));
    _group_0_binding_1_cs[uint((base + 2u))] = floatBitsToUint(_e26);
    float _e33 = ceil_value(uintBitsToFloat(bits));
    _group_0_binding_1_cs[uint((base + 3u))] = floatBitsToUint(_e33);
    uint _e41 = _naga_floorf(floatBitsToUint(0.0));
    _group_0_binding_1_cs[uint((base + 4u))] = floatBitsToUint(uintBitsToFloat(_e41));
    uint _e51 = _naga_floorf(floatBitsToUint(-(0.0)));
    _group_0_binding_1_cs[uint((base + 5u))] = floatBitsToUint(uintBitsToFloat(_e51));
    uint _e60 = _naga_ceilf(floatBitsToUint(0.0));
    _group_0_binding_1_cs[uint((base + 6u))] = floatBitsToUint(uintBitsToFloat(_e60));
    uint _e70 = _naga_ceilf(floatBitsToUint(-(0.0)));
    _group_0_binding_1_cs[uint((base + 7u))] = floatBitsToUint(uintBitsToFloat(_e70));
    uint _e79 = _naga_floorf(floatBitsToUint(0.25));
    _group_0_binding_1_cs[uint((base + 8u))] = floatBitsToUint(uintBitsToFloat(_e79));
    uint _e89 = _naga_ceilf(floatBitsToUint(-(0.25)));
    _group_0_binding_1_cs[uint((base + 9u))] = floatBitsToUint(uintBitsToFloat(_e89));
    cursor = 0;
    int _e98 = cursor;
    cursor = (_e98 + 1);
    uint _e105 = _group_0_binding_0_cs[uint((index + uint(_e98)))];
    float _e107 = floor_value(uintBitsToFloat(_e105));
    _group_0_binding_1_cs[uint((base + 10u))] = floatBitsToUint(_e107);
    int _e113 = cursor;
    cursor = (_e113 + 1);
    float _e117 = ceil_value(float(_e113));
    _group_0_binding_1_cs[uint((base + 11u))] = floatBitsToUint(_e117);
    int _e123 = cursor;
    _group_0_binding_1_cs[uint((base + 12u))] = uint((_e123 - 1));
    int _e131 = cursor;
    _group_0_binding_1_cs[uint((base + 13u))] = uint(_e131);
}

