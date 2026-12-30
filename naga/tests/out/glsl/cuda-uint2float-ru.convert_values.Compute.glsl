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
    uint _e28 = (_e24 - _e26);
    _group_0_binding_1_cs[base] = floatBitsToUint(uintBitsToFloat(((value_1 != 0u) ? ((((_e24 + 127u) << 23u) | (((value_1 << (23u - _e26)) >> _e28) & 8388607u)) + (((value_1 & ((1u << _e28) - 1u)) != 0u) ? 1u : 0u)) : 0u)));
    uint _e50 = forward(value_1);
    uint _e55 = (31u - uint(31 - findMSB((_e50 | 1u))));
    uint _e57 = min(_e55, 23u);
    uint _e59 = (_e55 - _e57);
    _group_0_binding_1_cs[uint((base + 1u))] = floatBitsToUint(uintBitsToFloat(((_e50 != 0u) ? ((((_e55 + 127u) << 23u) | (((_e50 << (23u - _e57)) >> _e59) & 8388607u)) + (((_e50 & ((1u << _e59) - 1u)) != 0u) ? 1u : 0u)) : 0u)));
    uint _e83 = counter;
    counter = (_e83 + uint(1));
    uint _e91 = (31u - uint(31 - findMSB((value_1 | 1u))));
    uint _e93 = min(_e91, 23u);
    uint _e95 = (_e91 - _e93);
    _group_0_binding_1_cs[uint((base + 2u))] = floatBitsToUint(uintBitsToFloat(((value_1 != 0u) ? ((((_e91 + 127u) << 23u) | (((value_1 << (23u - _e93)) >> _e95) & 8388607u)) + (((value_1 & ((1u << _e95) - 1u)) != 0u) ? 1u : 0u)) : 0u)));
    uint _e119 = counter;
    _group_0_binding_1_cs[uint((base + 3u))] = _e119;
    if (((index & 1u) != 0u)) {
        uint _e128 = counter;
        counter = (_e128 + uint(1));
        uint _e136 = (31u - uint(31 - findMSB((value_1 | 1u))));
        uint _e138 = min(_e136, 23u);
        uint _e140 = (_e136 - _e138);
        local = floatBitsToUint(uintBitsToFloat(((value_1 != 0u) ? ((((_e136 + 127u) << 23u) | (((value_1 << (23u - _e138)) >> _e140) & 8388607u)) + (((value_1 & ((1u << _e140) - 1u)) != 0u) ? 1u : 0u)) : 0u)));
    } else {
        uint _e161 = counter;
        counter = (_e161 + uint(1));
        uint _e169 = (31u - uint(31 - findMSB((value_1 | 1u))));
        uint _e171 = min(_e169, 23u);
        uint _e173 = (_e169 - _e171);
        local = floatBitsToUint(uintBitsToFloat(((value_1 != 0u) ? ((((_e169 + 127u) << 23u) | (((value_1 << (23u - _e171)) >> _e173) & 8388607u)) + (((value_1 & ((1u << _e173) - 1u)) != 0u) ? 1u : 0u)) : 0u)));
    }
    uint _e195 = local;
    _group_0_binding_1_cs[uint((base + 4u))] = _e195;
    uint _e200 = counter;
    _group_0_binding_1_cs[uint((base + 5u))] = _e200;
    uint _e207 = uint(-(1));
    uint _e212 = (31u - uint(31 - findMSB((_e207 | 1u))));
    uint _e214 = min(_e212, 23u);
    uint _e216 = (_e212 - _e214);
    _group_0_binding_1_cs[uint((base + 6u))] = floatBitsToUint(uintBitsToFloat(((_e207 != 0u) ? ((((_e212 + 127u) << 23u) | (((_e207 << (23u - _e214)) >> _e216) & 8388607u)) + (((_e207 & ((1u << _e216) - 1u)) != 0u) ? 1u : 0u)) : 0u)));
    uint _e241 = uint(3.5);
    uint _e246 = (31u - uint(31 - findMSB((_e241 | 1u))));
    uint _e248 = min(_e246, 23u);
    uint _e250 = (_e246 - _e248);
    _group_0_binding_1_cs[uint((base + 7u))] = floatBitsToUint(uintBitsToFloat(((_e241 != 0u) ? ((((_e246 + 127u) << 23u) | (((_e241 << (23u - _e248)) >> _e250) & 8388607u)) + (((_e241 & ((1u << _e250) - 1u)) != 0u) ? 1u : 0u)) : 0u)));
    uint _e278 = (31u - uint(31 - findMSB((value_1 | 1u))));
    uint _e280 = min(_e278, 23u);
    _group_0_binding_1_cs[uint((base + 8u))] = floatBitsToUint(uintBitsToFloat(((value_1 != 0u) ? (((_e278 + 127u) << 23u) | (((value_1 << (23u - _e280)) >> (_e278 - _e280)) & 8388607u)) : 0u)));
    uint _e304 = (31u - uint(31 - findMSB((value_1 | 1u))));
    uint _e306 = min(_e304, 23u);
    uint _e308 = (_e304 - _e306);
    uint _e310 = ((value_1 << (23u - _e306)) >> _e308);
    uint _e317 = (1u << _e308);
    _group_0_binding_1_cs[uint((base + 9u))] = floatBitsToUint(uintBitsToFloat(((value_1 != 0u) ? ((((_e304 + 127u) << 23u) | (_e310 & 8388607u)) + (((((value_1 & (_e317 - 1u)) << 1u) | (_e310 & 1u)) > _e317) ? 1u : 0u)) : 0u)));
}

