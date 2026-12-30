#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct type_5 {
    uint value;
};
layout(std430) readonly buffer type_3_block_0Compute { uint _group_0_binding_0_cs[]; };

layout(std430) buffer type_4_block_1Compute { int _group_0_binding_1_cs[]; };

layout(std140) uniform type_5_block_2Compute { type_5 _group_0_binding_2_cs; };


float forward(float value) {
    return value;
}

uint _naga_floorf(uint input_bits) {
    uint _e5 = (input_bits & 2147483647u);
    uint _e6 = (input_bits & 2147483648u);
    uint _e14 = (1u << ((150u - (_e5 >> 23u)) & 31u));
    uint _e15 = (_e14 - 1u);
    uint _e19 = (input_bits & ~(_e15));
    return ((_e5 > 2139095040u) ? 2143289344u : ((_e5 >= 1258291200u) ? input_bits : ((_e5 < 1065353216u) ? ((_e5 == 0u) ? input_bits : (_e6 | ((_e6 >> 31u) * 1065353216u))) : (((_e6 != 0u) && ((input_bits & _e15) != 0u)) ? (_e19 + _e14) : _e19))));
}

void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    uvec3 blockIdx = gl_WorkGroupID;
    uint counter = 0u;
    int local = 0;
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
    uint _e22 = _naga_floorf(floatBitsToUint(value_1));
    _group_0_binding_1_cs[base] = int(uintBitsToFloat(_e22));
    float _e27 = forward(value_1);
    uint _e29 = _naga_floorf(floatBitsToUint(_e27));
    _group_0_binding_1_cs[uint((base + 1u))] = int(uintBitsToFloat(_e29));
    uint _e36 = counter;
    counter = (_e36 + uint(1));
    uint _e41 = _naga_floorf(floatBitsToUint(value_1));
    _group_0_binding_1_cs[uint((base + 2u))] = int(uintBitsToFloat(_e41));
    uint _e48 = counter;
    _group_0_binding_1_cs[uint((base + 3u))] = int(_e48);
    if (((index & 1u) != 0u)) {
        uint _e58 = counter;
        counter = (_e58 + uint(1));
        uint _e63 = _naga_floorf(floatBitsToUint(value_1));
        local = int(uintBitsToFloat(_e63));
    } else {
        uint _e67 = counter;
        counter = (_e67 + uint(1));
        uint _e72 = _naga_floorf(floatBitsToUint(value_1));
        local = int(uintBitsToFloat(_e72));
    }
    int _e77 = local;
    _group_0_binding_1_cs[uint((base + 4u))] = _e77;
    uint _e82 = counter;
    _group_0_binding_1_cs[uint((base + 5u))] = int(_e82);
    uint _e91 = _naga_floorf(floatBitsToUint(float(16777217)));
    _group_0_binding_1_cs[uint((base + 6u))] = int(uintBitsToFloat(_e91));
    local_1 = 7;
    extra = 0;
    extra = 3;
    int _e104 = local_1;
    int _e105 = extra;
    _group_0_binding_1_cs[uint((base + 7u))] = (_e104 + _e105);
}

