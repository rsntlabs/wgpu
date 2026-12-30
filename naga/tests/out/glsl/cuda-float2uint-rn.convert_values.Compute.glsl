#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct type_4 {
    uint value;
};
layout(std430) readonly buffer type_3_block_0Compute { uint _group_0_binding_0_cs[]; };

layout(std430) buffer type_3_block_1Compute { uint _group_0_binding_1_cs[]; };

layout(std140) uniform type_4_block_2Compute { type_4 _group_0_binding_2_cs; };


float forward(float value) {
    return value;
}

uint _naga_rintf(uint input_bits) {
    uint _e5 = (input_bits & 2147483647u);
    uint _e13 = (1u << ((150u - (_e5 >> 23u)) & 31u));
    uint _e14 = (_e13 - 1u);
    uint _e15 = (input_bits & _e14);
    uint _e18 = (input_bits & ~(_e14));
    uint _e20 = (_e13 >> 1u);
    return ((_e5 > 2139095040u) ? 2143289344u : ((_e5 >= 1258291200u) ? input_bits : ((_e5 < 1065353216u) ? ((_e5 == 0u) ? input_bits : ((input_bits & 2147483648u) | (((_e5 > 1056964608u) ? 1u : 0u) * 1065353216u))) : ((((_e15 > _e20) || ((_e15 == _e20) && ((_e18 & _e13) != 0u))) && (_e15 != 0u)) ? (_e18 + _e13) : _e18))));
}

void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    uvec3 blockIdx = gl_WorkGroupID;
    uint counter = 0u;
    uint local = 0u;
    int local_1 = 0;
    int extra = 0;
    uint count_1 = _group_0_binding_2_cs.value;
    uint index = (threadIdx.x + (blockIdx.x * 4u));
    if ((index >= count_1)) {
        return;
    }
    uint base = (4u + (index * 8u));
    uint _e17 = _group_0_binding_0_cs[index];
    float value_1 = uintBitsToFloat(_e17);
    counter = 0u;
    uint _e22 = _naga_rintf(floatBitsToUint(value_1));
    _group_0_binding_1_cs[base] = uint(uintBitsToFloat(_e22));
    float _e27 = forward(value_1);
    uint _e29 = _naga_rintf(floatBitsToUint(_e27));
    _group_0_binding_1_cs[uint((base + 1u))] = uint(uintBitsToFloat(_e29));
    uint _e36 = counter;
    counter = (_e36 + uint(1));
    uint _e41 = _naga_rintf(floatBitsToUint(value_1));
    _group_0_binding_1_cs[uint((base + 2u))] = uint(uintBitsToFloat(_e41));
    uint _e48 = counter;
    _group_0_binding_1_cs[uint((base + 3u))] = uint(int(_e48));
    if (((index & 1u) != 0u)) {
        uint _e59 = counter;
        counter = (_e59 + uint(1));
        uint _e64 = _naga_rintf(floatBitsToUint(value_1));
        local = uint(uintBitsToFloat(_e64));
    } else {
        uint _e68 = counter;
        counter = (_e68 + uint(1));
        uint _e73 = _naga_rintf(floatBitsToUint(value_1));
        local = uint(uintBitsToFloat(_e73));
    }
    uint _e78 = local;
    _group_0_binding_1_cs[uint((base + 4u))] = _e78;
    uint _e83 = counter;
    _group_0_binding_1_cs[uint((base + 5u))] = uint(int(_e83));
    uint _e93 = _naga_rintf(floatBitsToUint(float(16777217u)));
    _group_0_binding_1_cs[uint((base + 6u))] = uint(uintBitsToFloat(_e93));
    local_1 = 7;
    extra = 0;
    extra = 3;
    int _e106 = local_1;
    int _e107 = extra;
    _group_0_binding_1_cs[uint((base + 7u))] = uint((_e106 + _e107));
}

