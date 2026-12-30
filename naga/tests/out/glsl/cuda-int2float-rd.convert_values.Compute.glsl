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
    _group_0_binding_1_cs[base] = floatBitsToUint(uintBitsToFloat(((_e28 != 0u) ? ((_e22 << 31u) | ((((_e32 + 127u) << 23u) | (((_e28 << (23u - _e34)) >> _e36) & 8388607u)) + (((_e28 & ((1u << _e36) - 1u)) != 0u) ? _e22 : 0u))) : 0u)));
    int _e59 = forward(value_1);
    uint _e60 = uint(_e59);
    uint _e62 = (_e60 >> 31u);
    uint _e68 = ((_e60 ^ ((_e62 != 0u) ? 4294967295u : 0u)) + _e62);
    uint _e72 = (31u - uint(31 - findMSB((_e68 | 1u))));
    uint _e74 = min(_e72, 23u);
    uint _e76 = (_e72 - _e74);
    _group_0_binding_1_cs[uint((base + 1u))] = floatBitsToUint(uintBitsToFloat(((_e68 != 0u) ? ((_e62 << 31u) | ((((_e72 + 127u) << 23u) | (((_e68 << (23u - _e74)) >> _e76) & 8388607u)) + (((_e68 & ((1u << _e76) - 1u)) != 0u) ? _e62 : 0u))) : 0u)));
    uint _e101 = counter;
    counter = (_e101 + uint(1));
    uint _e105 = uint(value_1);
    uint _e107 = (_e105 >> 31u);
    uint _e113 = ((_e105 ^ ((_e107 != 0u) ? 4294967295u : 0u)) + _e107);
    uint _e117 = (31u - uint(31 - findMSB((_e113 | 1u))));
    uint _e119 = min(_e117, 23u);
    uint _e121 = (_e117 - _e119);
    _group_0_binding_1_cs[uint((base + 2u))] = floatBitsToUint(uintBitsToFloat(((_e113 != 0u) ? ((_e107 << 31u) | ((((_e117 + 127u) << 23u) | (((_e113 << (23u - _e119)) >> _e121) & 8388607u)) + (((_e113 & ((1u << _e121) - 1u)) != 0u) ? _e107 : 0u))) : 0u)));
    uint _e146 = counter;
    _group_0_binding_1_cs[uint((base + 3u))] = _e146;
    if (((index & 1u) != 0u)) {
        uint _e155 = counter;
        counter = (_e155 + uint(1));
        uint _e159 = uint(value_1);
        uint _e161 = (_e159 >> 31u);
        uint _e167 = ((_e159 ^ ((_e161 != 0u) ? 4294967295u : 0u)) + _e161);
        uint _e171 = (31u - uint(31 - findMSB((_e167 | 1u))));
        uint _e173 = min(_e171, 23u);
        uint _e175 = (_e171 - _e173);
        local = floatBitsToUint(uintBitsToFloat(((_e167 != 0u) ? ((_e161 << 31u) | ((((_e171 + 127u) << 23u) | (((_e167 << (23u - _e173)) >> _e175) & 8388607u)) + (((_e167 & ((1u << _e175) - 1u)) != 0u) ? _e161 : 0u))) : 0u)));
    } else {
        uint _e197 = counter;
        counter = (_e197 + uint(1));
        uint _e201 = uint(value_1);
        uint _e203 = (_e201 >> 31u);
        uint _e209 = ((_e201 ^ ((_e203 != 0u) ? 4294967295u : 0u)) + _e203);
        uint _e213 = (31u - uint(31 - findMSB((_e209 | 1u))));
        uint _e215 = min(_e213, 23u);
        uint _e217 = (_e213 - _e215);
        local = floatBitsToUint(uintBitsToFloat(((_e209 != 0u) ? ((_e203 << 31u) | ((((_e213 + 127u) << 23u) | (((_e209 << (23u - _e215)) >> _e217) & 8388607u)) + (((_e209 & ((1u << _e217) - 1u)) != 0u) ? _e203 : 0u))) : 0u)));
    }
    uint _e240 = local;
    _group_0_binding_1_cs[uint((base + 4u))] = _e240;
    uint _e245 = counter;
    _group_0_binding_1_cs[uint((base + 5u))] = _e245;
    uint _e252 = uint(int(4294967295u));
    uint _e254 = (_e252 >> 31u);
    uint _e260 = ((_e252 ^ ((_e254 != 0u) ? 4294967295u : 0u)) + _e254);
    uint _e264 = (31u - uint(31 - findMSB((_e260 | 1u))));
    uint _e266 = min(_e264, 23u);
    uint _e268 = (_e264 - _e266);
    _group_0_binding_1_cs[uint((base + 6u))] = floatBitsToUint(uintBitsToFloat(((_e260 != 0u) ? ((_e254 << 31u) | ((((_e264 + 127u) << 23u) | (((_e260 << (23u - _e266)) >> _e268) & 8388607u)) + (((_e260 & ((1u << _e268) - 1u)) != 0u) ? _e254 : 0u))) : 0u)));
    uint _e296 = uint(int(-(3.5)));
    uint _e298 = (_e296 >> 31u);
    uint _e304 = ((_e296 ^ ((_e298 != 0u) ? 4294967295u : 0u)) + _e298);
    uint _e308 = (31u - uint(31 - findMSB((_e304 | 1u))));
    uint _e310 = min(_e308, 23u);
    uint _e312 = (_e308 - _e310);
    _group_0_binding_1_cs[uint((base + 7u))] = floatBitsToUint(uintBitsToFloat(((_e304 != 0u) ? ((_e298 << 31u) | ((((_e308 + 127u) << 23u) | (((_e304 << (23u - _e310)) >> _e312) & 8388607u)) + (((_e304 & ((1u << _e312) - 1u)) != 0u) ? _e298 : 0u))) : 0u)));
    uint _e337 = uint(value_1);
    uint _e339 = (_e337 >> 31u);
    uint _e345 = ((_e337 ^ ((_e339 != 0u) ? 4294967295u : 0u)) + _e339);
    uint _e349 = (31u - uint(31 - findMSB((_e345 | 1u))));
    uint _e351 = min(_e349, 23u);
    _group_0_binding_1_cs[uint((base + 8u))] = floatBitsToUint(uintBitsToFloat(((_e345 != 0u) ? ((_e339 << 31u) | (((_e349 + 127u) << 23u) | (((_e345 << (23u - _e351)) >> (_e349 - _e351)) & 8388607u))) : 0u)));
    uint _e372 = uint(value_1);
    uint _e374 = (_e372 >> 31u);
    uint _e380 = ((_e372 ^ ((_e374 != 0u) ? 4294967295u : 0u)) + _e374);
    uint _e384 = (31u - uint(31 - findMSB((_e380 | 1u))));
    uint _e386 = min(_e384, 23u);
    uint _e388 = (_e384 - _e386);
    uint _e390 = ((_e380 << (23u - _e386)) >> _e388);
    uint _e398 = (1u << _e388);
    _group_0_binding_1_cs[uint((base + 9u))] = floatBitsToUint(uintBitsToFloat(((_e380 != 0u) ? ((_e374 << 31u) | ((((_e384 + 127u) << 23u) | (_e390 & 8388607u)) + (((((_e380 & (_e398 - 1u)) << 1u) | (_e390 & 1u)) > _e398) ? 1u : 0u))) : 0u)));
}

