#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct type_3 {
    uint value;
};
layout(std430) readonly buffer type_2_block_0Compute { uint _group_0_binding_0_cs[]; };

layout(std430) buffer type_2_block_1Compute { uint _group_0_binding_1_cs[]; };

layout(std140) uniform type_3_block_2Compute { type_3 _group_0_binding_2_cs; };


uint kind(float value_1) {
    return 1u;
}

void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    uvec3 blockIdx = gl_WorkGroupID;
    uint counter = 0u;
    float value = 0.0;
    uint count_1 = _group_0_binding_2_cs.value;
    uint index = (threadIdx.x + (blockIdx.x * 4u));
    if ((index >= count_1)) {
        return;
    }
    uint base = (4u + (index * 4u));
    uint _e17 = _group_0_binding_0_cs[index];
    float value_2 = uintBitsToFloat(_e17);
    counter = 0u;
    uint _e23 = (floatBitsToUint(value_2) & 2147483647u);
    uint _e25 = (_e23 >> 23u);
    bool _e38 = (_e23 > 2139095040u);
    _group_0_binding_1_cs[base] = floatBitsToUint(uintBitsToFloat((((_e23 == 0u) || _e38) ? (_e38 ? 2143289344u : 4286578688u) : ((_e23 == 2139095040u) ? 2139095040u : floatBitsToUint(float(((_e25 == 0u) ? (-118 - int(uint(31 - findMSB(_e23)))) : (int(_e25) - 127))))))));
    value = 0.0;
    value = value_2;
    uint _e56 = counter;
    counter = (_e56 + uint(1));
    float _e60 = value;
    uint _e63 = (floatBitsToUint(_e60) & 2147483647u);
    uint _e65 = (_e63 >> 23u);
    bool _e78 = (_e63 > 2139095040u);
    _group_0_binding_1_cs[uint((base + 1u))] = floatBitsToUint(uintBitsToFloat((((_e63 == 0u) || _e78) ? (_e78 ? 2143289344u : 4286578688u) : ((_e63 == 2139095040u) ? 2139095040u : floatBitsToUint(float(((_e65 == 0u) ? (-118 - int(uint(31 - findMSB(_e63)))) : (int(_e65) - 127))))))));
    uint _e95 = counter;
    _group_0_binding_1_cs[uint((base + 2u))] = _e95;
    uint _e102 = (floatBitsToUint(value_2) & 2147483647u);
    uint _e104 = (_e102 >> 23u);
    bool _e117 = (_e102 > 2139095040u);
    uint _e129 = kind(uintBitsToFloat((((_e102 == 0u) || _e117) ? (_e117 ? 2143289344u : 4286578688u) : ((_e102 == 2139095040u) ? 2139095040u : floatBitsToUint(float(((_e104 == 0u) ? (-118 - int(uint(31 - findMSB(_e102)))) : (int(_e104) - 127))))))));
    _group_0_binding_1_cs[uint((base + 3u))] = _e129;
}

