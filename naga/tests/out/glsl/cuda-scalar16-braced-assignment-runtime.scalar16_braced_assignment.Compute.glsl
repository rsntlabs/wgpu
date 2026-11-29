#version 450 core
#extension GL_ARB_compute_shader : require
#extension GL_ARB_shader_storage_buffer_object : require
#extension GL_EXT_shader_explicit_arithmetic_types_int16 : require
layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct type_4 {
    uint value;
};
layout(std430) readonly buffer type_1_block_0Compute { int16_t _group_0_binding_0_cs[]; };

layout(std430) buffer type_1_block_1Compute { int16_t _group_0_binding_1_cs[]; };

layout(std430) buffer type_3_block_2Compute { uint _group_0_binding_2_cs[]; };

layout(std140) uniform type_4_block_3Compute { type_4 _group_0_binding_3_cs; };


void main() {
    uvec3 blockIdx = gl_WorkGroupID;
    uvec3 threadIdx = gl_LocalInvocationID;
    int16_t value = int16_t(0);
    uint local = 0u;
    uint local_1 = 0u;
    int16_t values[3] = int16_t[3](int16_t(0), int16_t(0), int16_t(0));
    uint cursor = 0u;
    uint local_2 = 0u;
    uint local_3 = 0u;
    uint16_t word = uint16_t(0);
    uint local_4 = 0u;
    uint local_5 = 0u;
    uint local_6 = 0u;
    uint local_7 = 0u;
    uint local_8 = 0u;
    uint count_1 = _group_0_binding_3_cs.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    uint base = (2u + (lane * 8u));
    value = int16_t(9);
    value = int16_t(-(32768));
    int16_t _e21 = value;
    _group_0_binding_1_cs[base] = _e21;
    value = int16_t(32767);
    int16_t _e26 = value;
    local = uint((base + 1u));
    uint _e31 = local;
    _group_0_binding_1_cs[_e31] = _e26;
    value = int16_t(0);
    int16_t _e34 = value;
    local_1 = uint((base + 2u));
    uint _e39 = local_1;
    _group_0_binding_1_cs[_e39] = _e34;
    values[0] = int16_t(9);
    values[1] = int16_t(8);
    values[2] = int16_t(7);
    cursor = 0u;
    uint _e53 = cursor;
    cursor = (_e53 + uint(1));
    uint _e57 = cursor;
    uint _e59 = cursor;
    cursor = (_e59 + uint(1));
    values[_e59] = int16_t(_e57);
    int16_t _e66 = values[1];
    local_2 = uint((base + 3u));
    uint _e71 = local_2;
    _group_0_binding_1_cs[_e71] = _e66;
    int16_t _e75 = _group_0_binding_0_cs[lane];
    value = _e75;
    int16_t _e76 = value;
    local_3 = uint((base + 4u));
    uint _e81 = local_3;
    _group_0_binding_1_cs[_e81] = _e76;
    word = uint16_t(7);
    word = uint16_t(65535);
    uint offset = (4u + (lane * 8u));
    uint16_t _e92 = word;
    _group_0_binding_2_cs[offset] = uint(_e92);
    word = uint16_t(32768);
    uint16_t _e98 = word;
    local_4 = uint((offset + 1u));
    uint _e104 = local_4;
    _group_0_binding_2_cs[_e104] = uint(_e98);
    word = uint16_t(0);
    uint16_t _e107 = word;
    local_5 = uint((offset + 2u));
    uint _e113 = local_5;
    _group_0_binding_2_cs[_e113] = uint(_e107);
    uint _e115 = cursor;
    local_6 = uint((offset + 3u));
    uint _e120 = local_6;
    _group_0_binding_2_cs[_e120] = _e115;
    int16_t _e124 = values[0];
    local_7 = uint((offset + 4u));
    uint _e130 = local_7;
    _group_0_binding_2_cs[_e130] = uint(_e124);
    int16_t _e134 = values[2];
    local_8 = uint((offset + 5u));
    uint _e140 = local_8;
    _group_0_binding_2_cs[_e140] = uint(_e134);
}

