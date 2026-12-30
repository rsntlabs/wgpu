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
    int16_t values[3] = int16_t[3](int16_t(0), int16_t(0), int16_t(0));
    uint cursor = 0u;
    uint16_t word = uint16_t(0);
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
    _group_0_binding_1_cs[uint((base + 1u))] = _e26;
    value = int16_t(0);
    int16_t _e32 = value;
    _group_0_binding_1_cs[uint((base + 2u))] = _e32;
    values[0] = int16_t(9);
    values[1] = int16_t(8);
    values[2] = int16_t(7);
    cursor = 0u;
    uint _e49 = cursor;
    cursor = (_e49 + uint(1));
    uint _e53 = cursor;
    uint _e55 = cursor;
    cursor = (_e55 + uint(1));
    values[_e55] = int16_t(_e53);
    int16_t _e62 = values[1];
    _group_0_binding_1_cs[uint((base + 3u))] = _e62;
    int16_t _e69 = _group_0_binding_0_cs[lane];
    value = _e69;
    int16_t _e70 = value;
    _group_0_binding_1_cs[uint((base + 4u))] = _e70;
    word = uint16_t(7);
    word = uint16_t(65535);
    uint offset = (4u + (lane * 8u));
    uint16_t _e84 = word;
    _group_0_binding_2_cs[offset] = uint(_e84);
    word = uint16_t(32768);
    uint16_t _e90 = word;
    _group_0_binding_2_cs[uint((offset + 1u))] = uint(_e90);
    word = uint16_t(0);
    uint16_t _e97 = word;
    _group_0_binding_2_cs[uint((offset + 2u))] = uint(_e97);
    uint _e103 = cursor;
    _group_0_binding_2_cs[uint((offset + 3u))] = _e103;
    int16_t _e110 = values[0];
    _group_0_binding_2_cs[uint((offset + 4u))] = uint(_e110);
    int16_t _e118 = values[2];
    _group_0_binding_2_cs[uint((offset + 5u))] = uint(_e118);
}

