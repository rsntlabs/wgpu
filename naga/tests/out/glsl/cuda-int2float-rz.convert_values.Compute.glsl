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
    uint base = (4u + (index * 8u));
    int value_1 = _group_0_binding_0_cs[index];
    counter = 0u;
    uint _e20 = uint(value_1);
    uint _e22 = (_e20 >> 31u);
    uint _e28 = ((_e20 ^ ((_e22 != 0u) ? 4294967295u : 0u)) + _e22);
    uint _e32 = (31u - uint(31 - findMSB((_e28 | 1u))));
    uint _e34 = min(_e32, 23u);
    _group_0_binding_1_cs[base] = floatBitsToUint(uintBitsToFloat(((_e28 != 0u) ? ((_e22 << 31u) | (((_e32 + 127u) << 23u) | (((_e28 << (23u - _e34)) >> (_e32 - _e34)) & 8388607u))) : 0u)));
    int _e53 = forward(value_1);
    uint _e54 = uint(_e53);
    uint _e56 = (_e54 >> 31u);
    uint _e62 = ((_e54 ^ ((_e56 != 0u) ? 4294967295u : 0u)) + _e56);
    uint _e66 = (31u - uint(31 - findMSB((_e62 | 1u))));
    uint _e68 = min(_e66, 23u);
    _group_0_binding_1_cs[uint((base + 1u))] = floatBitsToUint(uintBitsToFloat(((_e62 != 0u) ? ((_e56 << 31u) | (((_e66 + 127u) << 23u) | (((_e62 << (23u - _e68)) >> (_e66 - _e68)) & 8388607u))) : 0u)));
    uint _e89 = counter;
    counter = (_e89 + uint(1));
    uint _e93 = uint(value_1);
    uint _e95 = (_e93 >> 31u);
    uint _e101 = ((_e93 ^ ((_e95 != 0u) ? 4294967295u : 0u)) + _e95);
    uint _e105 = (31u - uint(31 - findMSB((_e101 | 1u))));
    uint _e107 = min(_e105, 23u);
    _group_0_binding_1_cs[uint((base + 2u))] = floatBitsToUint(uintBitsToFloat(((_e101 != 0u) ? ((_e95 << 31u) | (((_e105 + 127u) << 23u) | (((_e101 << (23u - _e107)) >> (_e105 - _e107)) & 8388607u))) : 0u)));
    uint _e128 = counter;
    _group_0_binding_1_cs[uint((base + 3u))] = _e128;
    if (((index & 1u) != 0u)) {
        uint _e137 = counter;
        counter = (_e137 + uint(1));
        uint _e141 = uint(value_1);
        uint _e143 = (_e141 >> 31u);
        uint _e149 = ((_e141 ^ ((_e143 != 0u) ? 4294967295u : 0u)) + _e143);
        uint _e153 = (31u - uint(31 - findMSB((_e149 | 1u))));
        uint _e155 = min(_e153, 23u);
        local = floatBitsToUint(uintBitsToFloat(((_e149 != 0u) ? ((_e143 << 31u) | (((_e153 + 127u) << 23u) | (((_e149 << (23u - _e155)) >> (_e153 - _e155)) & 8388607u))) : 0u)));
    } else {
        uint _e173 = counter;
        counter = (_e173 + uint(1));
        uint _e177 = uint(value_1);
        uint _e179 = (_e177 >> 31u);
        uint _e185 = ((_e177 ^ ((_e179 != 0u) ? 4294967295u : 0u)) + _e179);
        uint _e189 = (31u - uint(31 - findMSB((_e185 | 1u))));
        uint _e191 = min(_e189, 23u);
        local = floatBitsToUint(uintBitsToFloat(((_e185 != 0u) ? ((_e179 << 31u) | (((_e189 + 127u) << 23u) | (((_e185 << (23u - _e191)) >> (_e189 - _e191)) & 8388607u))) : 0u)));
    }
    uint _e210 = local;
    _group_0_binding_1_cs[uint((base + 4u))] = _e210;
    uint _e215 = counter;
    _group_0_binding_1_cs[uint((base + 5u))] = _e215;
    uint _e222 = uint(int(4294967295u));
    uint _e224 = (_e222 >> 31u);
    uint _e230 = ((_e222 ^ ((_e224 != 0u) ? 4294967295u : 0u)) + _e224);
    uint _e234 = (31u - uint(31 - findMSB((_e230 | 1u))));
    uint _e236 = min(_e234, 23u);
    _group_0_binding_1_cs[uint((base + 6u))] = floatBitsToUint(uintBitsToFloat(((_e230 != 0u) ? ((_e224 << 31u) | (((_e234 + 127u) << 23u) | (((_e230 << (23u - _e236)) >> (_e234 - _e236)) & 8388607u))) : 0u)));
    uint _e260 = uint(int(-(3.5)));
    uint _e262 = (_e260 >> 31u);
    uint _e268 = ((_e260 ^ ((_e262 != 0u) ? 4294967295u : 0u)) + _e262);
    uint _e272 = (31u - uint(31 - findMSB((_e268 | 1u))));
    uint _e274 = min(_e272, 23u);
    _group_0_binding_1_cs[uint((base + 7u))] = floatBitsToUint(uintBitsToFloat(((_e268 != 0u) ? ((_e262 << 31u) | (((_e272 + 127u) << 23u) | (((_e268 << (23u - _e274)) >> (_e272 - _e274)) & 8388607u))) : 0u)));
}

