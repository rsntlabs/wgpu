#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct type_2 {
    uint value;
};
layout(std430) readonly buffer type_1_block_0Compute { uint _group_0_binding_0_cs[]; };

layout(std430) buffer type_1_block_1Compute { uint _group_0_binding_1_cs[]; };

layout(std140) uniform type_2_block_2Compute { type_2 _group_0_binding_2_cs; };


uint forward(uint value) {
    return value;
}

void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    uvec3 blockIdx = gl_WorkGroupID;
    uint counter = 0u;
    uint local = 0u;
    uint count_1 = _group_0_binding_2_cs.value;
    uint index = (threadIdx.x + (blockIdx.x * 4u));
    if ((index >= count_1)) {
        return;
    }
    uint base = (4u + (index * 10u));
    uint value_1 = _group_0_binding_0_cs[index];
    counter = 0u;
    uint _e24 = (31u - uint(31 - findMSB((value_1 | 1u))));
    uint _e26 = min(_e24, 23u);
    _group_0_binding_1_cs[base] = floatBitsToUint(uintBitsToFloat(((value_1 != 0u) ? (((_e24 + 127u) << 23u) | (((value_1 << (23u - _e26)) >> (_e24 - _e26)) & 8388607u)) : 0u)));
    uint _e44 = forward(value_1);
    uint _e49 = (31u - uint(31 - findMSB((_e44 | 1u))));
    uint _e51 = min(_e49, 23u);
    _group_0_binding_1_cs[uint((base + 1u))] = floatBitsToUint(uintBitsToFloat(((_e44 != 0u) ? (((_e49 + 127u) << 23u) | (((_e44 << (23u - _e51)) >> (_e49 - _e51)) & 8388607u)) : 0u)));
    uint _e71 = counter;
    counter = (_e71 + uint(1));
    uint _e79 = (31u - uint(31 - findMSB((value_1 | 1u))));
    uint _e81 = min(_e79, 23u);
    _group_0_binding_1_cs[uint((base + 2u))] = floatBitsToUint(uintBitsToFloat(((value_1 != 0u) ? (((_e79 + 127u) << 23u) | (((value_1 << (23u - _e81)) >> (_e79 - _e81)) & 8388607u)) : 0u)));
    uint _e101 = counter;
    _group_0_binding_1_cs[uint((base + 3u))] = _e101;
    if (((index & 1u) != 0u)) {
        uint _e110 = counter;
        counter = (_e110 + uint(1));
        uint _e118 = (31u - uint(31 - findMSB((value_1 | 1u))));
        uint _e120 = min(_e118, 23u);
        local = floatBitsToUint(uintBitsToFloat(((value_1 != 0u) ? (((_e118 + 127u) << 23u) | (((value_1 << (23u - _e120)) >> (_e118 - _e120)) & 8388607u)) : 0u)));
    } else {
        uint _e137 = counter;
        counter = (_e137 + uint(1));
        uint _e145 = (31u - uint(31 - findMSB((value_1 | 1u))));
        uint _e147 = min(_e145, 23u);
        local = floatBitsToUint(uintBitsToFloat(((value_1 != 0u) ? (((_e145 + 127u) << 23u) | (((value_1 << (23u - _e147)) >> (_e145 - _e147)) & 8388607u)) : 0u)));
    }
    uint _e165 = local;
    _group_0_binding_1_cs[uint((base + 4u))] = _e165;
    uint _e170 = counter;
    _group_0_binding_1_cs[uint((base + 5u))] = _e170;
    uint _e177 = uint(-(1));
    uint _e182 = (31u - uint(31 - findMSB((_e177 | 1u))));
    uint _e184 = min(_e182, 23u);
    _group_0_binding_1_cs[uint((base + 6u))] = floatBitsToUint(uintBitsToFloat(((_e177 != 0u) ? (((_e182 + 127u) << 23u) | (((_e177 << (23u - _e184)) >> (_e182 - _e184)) & 8388607u)) : 0u)));
    uint _e205 = uint(3.5);
    uint _e210 = (31u - uint(31 - findMSB((_e205 | 1u))));
    uint _e212 = min(_e210, 23u);
    _group_0_binding_1_cs[uint((base + 7u))] = floatBitsToUint(uintBitsToFloat(((_e205 != 0u) ? (((_e210 + 127u) << 23u) | (((_e205 << (23u - _e212)) >> (_e210 - _e212)) & 8388607u)) : 0u)));
    uint _e236 = (31u - uint(31 - findMSB((value_1 | 1u))));
    uint _e238 = min(_e236, 23u);
    uint _e240 = (_e236 - _e238);
    _group_0_binding_1_cs[uint((base + 8u))] = floatBitsToUint(uintBitsToFloat(((value_1 != 0u) ? ((((_e236 + 127u) << 23u) | (((value_1 << (23u - _e238)) >> _e240) & 8388607u)) + (((value_1 & ((1u << _e240) - 1u)) != 0u) ? 1u : 0u)) : 0u)));
    uint _e268 = (31u - uint(31 - findMSB((value_1 | 1u))));
    uint _e270 = min(_e268, 23u);
    uint _e272 = (_e268 - _e270);
    uint _e274 = ((value_1 << (23u - _e270)) >> _e272);
    uint _e281 = (1u << _e272);
    _group_0_binding_1_cs[uint((base + 9u))] = floatBitsToUint(uintBitsToFloat(((value_1 != 0u) ? ((((_e268 + 127u) << 23u) | (_e274 & 8388607u)) + (((((value_1 & (_e281 - 1u)) << 1u) | (_e274 & 1u)) > _e281) ? 1u : 0u)) : 0u)));
}

