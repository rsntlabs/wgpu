#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct type_4 {
    uint value;
};
layout(std430) readonly buffer type_2_block_0Compute { int _group_0_binding_0_cs[]; };

layout(std430) buffer type_3_block_1Compute { uint _group_0_binding_1_cs[]; };

layout(std140) uniform type_4_block_2Compute { type_4 _group_0_binding_2_cs; };


int forward(int value) {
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
    int value_1 = _group_0_binding_0_cs[index];
    counter = 0u;
    uint _e20 = uint(value_1);
    uint _e22 = (_e20 >> 31u);
    uint _e28 = ((_e20 ^ ((_e22 != 0u) ? 4294967295u : 0u)) + _e22);
    uint _e32 = (31u - uint(31 - findMSB((_e28 | 1u))));
    uint _e34 = min(_e32, 23u);
    uint _e36 = (_e32 - _e34);
    _group_0_binding_1_cs[base] = floatBitsToUint(uintBitsToFloat(((_e28 != 0u) ? ((_e22 << 31u) | ((((_e32 + 127u) << 23u) | (((_e28 << (23u - _e34)) >> _e36) & 8388607u)) + (((_e28 & ((1u << _e36) - 1u)) != 0u) ? (1u - _e22) : 0u))) : 0u)));
    int _e60 = forward(value_1);
    uint _e61 = uint(_e60);
    uint _e63 = (_e61 >> 31u);
    uint _e69 = ((_e61 ^ ((_e63 != 0u) ? 4294967295u : 0u)) + _e63);
    uint _e73 = (31u - uint(31 - findMSB((_e69 | 1u))));
    uint _e75 = min(_e73, 23u);
    uint _e77 = (_e73 - _e75);
    _group_0_binding_1_cs[uint((base + 1u))] = floatBitsToUint(uintBitsToFloat(((_e69 != 0u) ? ((_e63 << 31u) | ((((_e73 + 127u) << 23u) | (((_e69 << (23u - _e75)) >> _e77) & 8388607u)) + (((_e69 & ((1u << _e77) - 1u)) != 0u) ? (1u - _e63) : 0u))) : 0u)));
    uint _e103 = counter;
    counter = (_e103 + uint(1));
    uint _e107 = uint(value_1);
    uint _e109 = (_e107 >> 31u);
    uint _e115 = ((_e107 ^ ((_e109 != 0u) ? 4294967295u : 0u)) + _e109);
    uint _e119 = (31u - uint(31 - findMSB((_e115 | 1u))));
    uint _e121 = min(_e119, 23u);
    uint _e123 = (_e119 - _e121);
    _group_0_binding_1_cs[uint((base + 2u))] = floatBitsToUint(uintBitsToFloat(((_e115 != 0u) ? ((_e109 << 31u) | ((((_e119 + 127u) << 23u) | (((_e115 << (23u - _e121)) >> _e123) & 8388607u)) + (((_e115 & ((1u << _e123) - 1u)) != 0u) ? (1u - _e109) : 0u))) : 0u)));
    uint _e149 = counter;
    _group_0_binding_1_cs[uint((base + 3u))] = _e149;
    if (((index & 1u) != 0u)) {
        uint _e158 = counter;
        counter = (_e158 + uint(1));
        uint _e162 = uint(value_1);
        uint _e164 = (_e162 >> 31u);
        uint _e170 = ((_e162 ^ ((_e164 != 0u) ? 4294967295u : 0u)) + _e164);
        uint _e174 = (31u - uint(31 - findMSB((_e170 | 1u))));
        uint _e176 = min(_e174, 23u);
        uint _e178 = (_e174 - _e176);
        local = floatBitsToUint(uintBitsToFloat(((_e170 != 0u) ? ((_e164 << 31u) | ((((_e174 + 127u) << 23u) | (((_e170 << (23u - _e176)) >> _e178) & 8388607u)) + (((_e170 & ((1u << _e178) - 1u)) != 0u) ? (1u - _e164) : 0u))) : 0u)));
    } else {
        uint _e201 = counter;
        counter = (_e201 + uint(1));
        uint _e205 = uint(value_1);
        uint _e207 = (_e205 >> 31u);
        uint _e213 = ((_e205 ^ ((_e207 != 0u) ? 4294967295u : 0u)) + _e207);
        uint _e217 = (31u - uint(31 - findMSB((_e213 | 1u))));
        uint _e219 = min(_e217, 23u);
        uint _e221 = (_e217 - _e219);
        local = floatBitsToUint(uintBitsToFloat(((_e213 != 0u) ? ((_e207 << 31u) | ((((_e217 + 127u) << 23u) | (((_e213 << (23u - _e219)) >> _e221) & 8388607u)) + (((_e213 & ((1u << _e221) - 1u)) != 0u) ? (1u - _e207) : 0u))) : 0u)));
    }
    uint _e245 = local;
    _group_0_binding_1_cs[uint((base + 4u))] = _e245;
    uint _e250 = counter;
    _group_0_binding_1_cs[uint((base + 5u))] = _e250;
    uint _e257 = uint(int(4294967295u));
    uint _e259 = (_e257 >> 31u);
    uint _e265 = ((_e257 ^ ((_e259 != 0u) ? 4294967295u : 0u)) + _e259);
    uint _e269 = (31u - uint(31 - findMSB((_e265 | 1u))));
    uint _e271 = min(_e269, 23u);
    uint _e273 = (_e269 - _e271);
    _group_0_binding_1_cs[uint((base + 6u))] = floatBitsToUint(uintBitsToFloat(((_e265 != 0u) ? ((_e259 << 31u) | ((((_e269 + 127u) << 23u) | (((_e265 << (23u - _e271)) >> _e273) & 8388607u)) + (((_e265 & ((1u << _e273) - 1u)) != 0u) ? (1u - _e259) : 0u))) : 0u)));
    uint _e302 = uint(int(-(3.5)));
    uint _e304 = (_e302 >> 31u);
    uint _e310 = ((_e302 ^ ((_e304 != 0u) ? 4294967295u : 0u)) + _e304);
    uint _e314 = (31u - uint(31 - findMSB((_e310 | 1u))));
    uint _e316 = min(_e314, 23u);
    uint _e318 = (_e314 - _e316);
    _group_0_binding_1_cs[uint((base + 7u))] = floatBitsToUint(uintBitsToFloat(((_e310 != 0u) ? ((_e304 << 31u) | ((((_e314 + 127u) << 23u) | (((_e310 << (23u - _e316)) >> _e318) & 8388607u)) + (((_e310 & ((1u << _e318) - 1u)) != 0u) ? (1u - _e304) : 0u))) : 0u)));
    uint _e344 = uint(value_1);
    uint _e346 = (_e344 >> 31u);
    uint _e352 = ((_e344 ^ ((_e346 != 0u) ? 4294967295u : 0u)) + _e346);
    uint _e356 = (31u - uint(31 - findMSB((_e352 | 1u))));
    uint _e358 = min(_e356, 23u);
    _group_0_binding_1_cs[uint((base + 8u))] = floatBitsToUint(uintBitsToFloat(((_e352 != 0u) ? ((_e346 << 31u) | (((_e356 + 127u) << 23u) | (((_e352 << (23u - _e358)) >> (_e356 - _e358)) & 8388607u))) : 0u)));
    uint _e379 = uint(value_1);
    uint _e381 = (_e379 >> 31u);
    uint _e387 = ((_e379 ^ ((_e381 != 0u) ? 4294967295u : 0u)) + _e381);
    uint _e391 = (31u - uint(31 - findMSB((_e387 | 1u))));
    uint _e393 = min(_e391, 23u);
    uint _e395 = (_e391 - _e393);
    uint _e397 = ((_e387 << (23u - _e393)) >> _e395);
    uint _e405 = (1u << _e395);
    _group_0_binding_1_cs[uint((base + 9u))] = floatBitsToUint(uintBitsToFloat(((_e387 != 0u) ? ((_e381 << 31u) | ((((_e391 + 127u) << 23u) | (_e397 & 8388607u)) + (((((_e387 & (_e405 - 1u)) << 1u) | (_e397 & 1u)) > _e405) ? 1u : 0u))) : 0u)));
}

