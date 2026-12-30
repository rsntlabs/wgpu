#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct type_6 {
    uint value;
};
layout(std430) readonly buffer type_4_block_0Compute { uvec2 _group_0_binding_0_cs[]; };

layout(std430) buffer type_5_block_1Compute { uint _group_0_binding_1_cs[]; };

layout(std140) uniform type_6_block_2Compute { type_6 _group_0_binding_2_cs; };


uint kind(float value_4) {
    return 1u;
}

uint _naga_ldexpf(uint bits, int exponent) {
    uint _e12 = (bits & 2147483647u);
    uint _e13 = (bits & 2147483648u);
    if ((_e12 > 2139095040u)) {
        return 2143289344u;
    }
    if (((_e12 == 0u) || (_e12 == 2139095040u))) {
        return bits;
    }
    uint _e21 = (max(uint(31 - findMSB(_e12)), 8u) - 8u);
    uint _e23 = ((_e12 << _e21) & 8388607u);
    uint _e24 = (_e23 | 8388608u);
    int _e33 = ((max(int((_e12 >> 23u)), 1) - int(_e21)) + min(max(exponent, -512), 512));
    if ((_e33 >= 255)) {
        return (2139095040u | _e13);
    }
    if ((_e33 >= 1)) {
        return (((uint(_e33) << 23u) | _e23) | _e13);
    }
    uint _e45 = uint(min(max((1 - _e33), 1), 25));
    uint _e46 = (_e24 >> _e45);
    uint _e47 = (1u << _e45);
    uint _e49 = (_e24 & (_e47 - 1u));
    uint _e50 = (_e47 >> 1u);
    return ((_e46 + (((_e49 > _e50) || ((_e49 == _e50) && ((_e46 & 1u) != 0u))) ? 1u : 0u)) | _e13);
}

void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    uvec3 blockIdx = gl_WorkGroupID;
    uint counter = 0u;
    float value = 0.0;
    int value_1 = 0;
    float value_2 = 0.0;
    int value_3 = 0;
    uint count_1 = _group_0_binding_2_cs.value;
    uint index = (threadIdx.x + (blockIdx.x * 4u));
    if ((index >= count_1)) {
        return;
    }
    uint base = (4u + (index * 8u));
    uint _e18 = _group_0_binding_0_cs[index].x;
    float value_5 = uintBitsToFloat(_e18);
    uint _e22 = _group_0_binding_0_cs[index].y;
    int power = int(_e22);
    counter = 0u;
    uint _e27 = _naga_ldexpf(floatBitsToUint(value_5), power);
    _group_0_binding_1_cs[base] = floatBitsToUint(uintBitsToFloat(_e27));
    value = 0.0;
    value = value_5;
    uint _e35 = counter;
    counter = (_e35 + uint(1));
    float _e39 = value;
    value_1 = 0;
    value_1 = power;
    uint _e43 = counter;
    counter = (_e43 + uint(1));
    int _e47 = value_1;
    uint _e49 = _naga_ldexpf(floatBitsToUint(_e39), _e47);
    _group_0_binding_1_cs[uint((base + 1u))] = floatBitsToUint(uintBitsToFloat(_e49));
    uint _e56 = counter;
    _group_0_binding_1_cs[uint((base + 2u))] = _e56;
    uint _e62 = _naga_ldexpf(floatBitsToUint(value_5), power);
    uint _e64 = kind(uintBitsToFloat(_e62));
    _group_0_binding_1_cs[uint((base + 3u))] = _e64;
    uint _e70 = _naga_ldexpf(floatBitsToUint(value_5), power);
    _group_0_binding_1_cs[uint((base + 4u))] = floatBitsToUint(uintBitsToFloat(_e70));
    value_2 = 0.0;
    value_2 = value_5;
    uint _e80 = counter;
    counter = (_e80 + uint(1));
    float _e84 = value_2;
    value_3 = 0;
    value_3 = power;
    uint _e88 = counter;
    counter = (_e88 + uint(1));
    int _e92 = value_3;
    uint _e94 = _naga_ldexpf(floatBitsToUint(_e84), _e92);
    _group_0_binding_1_cs[uint((base + 5u))] = floatBitsToUint(uintBitsToFloat(_e94));
    uint _e101 = counter;
    _group_0_binding_1_cs[uint((base + 6u))] = _e101;
    uint _e107 = _naga_ldexpf(floatBitsToUint(value_5), power);
    uint _e109 = kind(uintBitsToFloat(_e107));
    _group_0_binding_1_cs[uint((base + 7u))] = _e109;
}

