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
    uint base = (4u + (index * 9u));
    int value_1 = _group_0_binding_0_cs[index];
    counter = 0u;
    uint _e20 = uint(value_1);
    uint _e22 = (_e20 >> 31u);
    uint _e28 = ((_e20 ^ ((_e22 != 0u) ? 4294967295u : 0u)) + _e22);
    uint _e32 = (31u - uint(31 - findMSB((_e28 | 1u))));
    uint _e34 = min(_e32, 23u);
    uint _e36 = (_e32 - _e34);
    uint _e38 = ((_e28 << (23u - _e34)) >> _e36);
    uint _e46 = (1u << _e36);
    _group_0_binding_1_cs[base] = floatBitsToUint(uintBitsToFloat(((_e28 != 0u) ? ((_e22 << 31u) | ((((_e32 + 127u) << 23u) | (_e38 & 8388607u)) + (((((_e28 & (_e46 - 1u)) << 1u) | (_e38 & 1u)) > _e46) ? 1u : 0u))) : 0u)));
    int _e62 = forward(value_1);
    uint _e63 = uint(_e62);
    uint _e65 = (_e63 >> 31u);
    uint _e71 = ((_e63 ^ ((_e65 != 0u) ? 4294967295u : 0u)) + _e65);
    uint _e75 = (31u - uint(31 - findMSB((_e71 | 1u))));
    uint _e77 = min(_e75, 23u);
    uint _e79 = (_e75 - _e77);
    uint _e81 = ((_e71 << (23u - _e77)) >> _e79);
    uint _e89 = (1u << _e79);
    _group_0_binding_1_cs[uint((base + 1u))] = floatBitsToUint(uintBitsToFloat(((_e71 != 0u) ? ((_e65 << 31u) | ((((_e75 + 127u) << 23u) | (_e81 & 8388607u)) + (((((_e71 & (_e89 - 1u)) << 1u) | (_e81 & 1u)) > _e89) ? 1u : 0u))) : 0u)));
    uint _e107 = counter;
    counter = (_e107 + uint(1));
    uint _e111 = uint(value_1);
    uint _e113 = (_e111 >> 31u);
    uint _e119 = ((_e111 ^ ((_e113 != 0u) ? 4294967295u : 0u)) + _e113);
    uint _e123 = (31u - uint(31 - findMSB((_e119 | 1u))));
    uint _e125 = min(_e123, 23u);
    uint _e127 = (_e123 - _e125);
    uint _e129 = ((_e119 << (23u - _e125)) >> _e127);
    uint _e137 = (1u << _e127);
    _group_0_binding_1_cs[uint((base + 2u))] = floatBitsToUint(uintBitsToFloat(((_e119 != 0u) ? ((_e113 << 31u) | ((((_e123 + 127u) << 23u) | (_e129 & 8388607u)) + (((((_e119 & (_e137 - 1u)) << 1u) | (_e129 & 1u)) > _e137) ? 1u : 0u))) : 0u)));
    uint _e155 = counter;
    _group_0_binding_1_cs[uint((base + 3u))] = _e155;
    if (((index & 1u) != 0u)) {
        uint _e164 = counter;
        counter = (_e164 + uint(1));
        uint _e168 = uint(value_1);
        uint _e170 = (_e168 >> 31u);
        uint _e176 = ((_e168 ^ ((_e170 != 0u) ? 4294967295u : 0u)) + _e170);
        uint _e180 = (31u - uint(31 - findMSB((_e176 | 1u))));
        uint _e182 = min(_e180, 23u);
        uint _e184 = (_e180 - _e182);
        uint _e186 = ((_e176 << (23u - _e182)) >> _e184);
        uint _e194 = (1u << _e184);
        local = floatBitsToUint(uintBitsToFloat(((_e176 != 0u) ? ((_e170 << 31u) | ((((_e180 + 127u) << 23u) | (_e186 & 8388607u)) + (((((_e176 & (_e194 - 1u)) << 1u) | (_e186 & 1u)) > _e194) ? 1u : 0u))) : 0u)));
    } else {
        uint _e209 = counter;
        counter = (_e209 + uint(1));
        uint _e213 = uint(value_1);
        uint _e215 = (_e213 >> 31u);
        uint _e221 = ((_e213 ^ ((_e215 != 0u) ? 4294967295u : 0u)) + _e215);
        uint _e225 = (31u - uint(31 - findMSB((_e221 | 1u))));
        uint _e227 = min(_e225, 23u);
        uint _e229 = (_e225 - _e227);
        uint _e231 = ((_e221 << (23u - _e227)) >> _e229);
        uint _e239 = (1u << _e229);
        local = floatBitsToUint(uintBitsToFloat(((_e221 != 0u) ? ((_e215 << 31u) | ((((_e225 + 127u) << 23u) | (_e231 & 8388607u)) + (((((_e221 & (_e239 - 1u)) << 1u) | (_e231 & 1u)) > _e239) ? 1u : 0u))) : 0u)));
    }
    uint _e255 = local;
    _group_0_binding_1_cs[uint((base + 4u))] = _e255;
    uint _e260 = counter;
    _group_0_binding_1_cs[uint((base + 5u))] = _e260;
    uint _e267 = uint(int(4294967295u));
    uint _e269 = (_e267 >> 31u);
    uint _e275 = ((_e267 ^ ((_e269 != 0u) ? 4294967295u : 0u)) + _e269);
    uint _e279 = (31u - uint(31 - findMSB((_e275 | 1u))));
    uint _e281 = min(_e279, 23u);
    uint _e283 = (_e279 - _e281);
    uint _e285 = ((_e275 << (23u - _e281)) >> _e283);
    uint _e293 = (1u << _e283);
    _group_0_binding_1_cs[uint((base + 6u))] = floatBitsToUint(uintBitsToFloat(((_e275 != 0u) ? ((_e269 << 31u) | ((((_e279 + 127u) << 23u) | (_e285 & 8388607u)) + (((((_e275 & (_e293 - 1u)) << 1u) | (_e285 & 1u)) > _e293) ? 1u : 0u))) : 0u)));
    uint _e314 = uint(int(-(3.5)));
    uint _e316 = (_e314 >> 31u);
    uint _e322 = ((_e314 ^ ((_e316 != 0u) ? 4294967295u : 0u)) + _e316);
    uint _e326 = (31u - uint(31 - findMSB((_e322 | 1u))));
    uint _e328 = min(_e326, 23u);
    uint _e330 = (_e326 - _e328);
    uint _e332 = ((_e322 << (23u - _e328)) >> _e330);
    uint _e340 = (1u << _e330);
    _group_0_binding_1_cs[uint((base + 7u))] = floatBitsToUint(uintBitsToFloat(((_e322 != 0u) ? ((_e316 << 31u) | ((((_e326 + 127u) << 23u) | (_e332 & 8388607u)) + (((((_e322 & (_e340 - 1u)) << 1u) | (_e332 & 1u)) > _e340) ? 1u : 0u))) : 0u)));
    uint _e358 = uint(value_1);
    uint _e360 = (_e358 >> 31u);
    uint _e366 = ((_e358 ^ ((_e360 != 0u) ? 4294967295u : 0u)) + _e360);
    uint _e370 = (31u - uint(31 - findMSB((_e366 | 1u))));
    uint _e372 = min(_e370, 23u);
    _group_0_binding_1_cs[uint((base + 8u))] = floatBitsToUint(uintBitsToFloat(((_e366 != 0u) ? ((_e360 << 31u) | (((_e370 + 127u) << 23u) | (((_e366 << (23u - _e372)) >> (_e370 - _e372)) & 8388607u))) : 0u)));
}

