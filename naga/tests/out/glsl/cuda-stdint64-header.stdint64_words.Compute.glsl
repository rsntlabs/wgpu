#version 450 core
#extension GL_ARB_compute_shader : require
#extension GL_ARB_shader_storage_buffer_object : require
#extension GL_ARB_gpu_shader_int64 : require
layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct type_5 {
    uint value;
};
layout(std430) readonly buffer type_3_block_0Compute { int64_t _group_0_binding_0_cs[]; };

layout(std430) readonly buffer type_4_block_1Compute { uint64_t _group_0_binding_1_cs[]; };

layout(std430) buffer type_4_block_2Compute { uint64_t _group_0_binding_2_cs[]; };

layout(std140) uniform type_5_block_3Compute { type_5 _group_0_binding_3_cs; };


uint kind(int64_t value) {
    return 1u;
}

uint kind_1(uint64_t value_1) {
    return 2u;
}

uint kind_2(int64_t value_2) {
    return 3u;
}

uint kind_3(uint64_t value_3) {
    return 4u;
}

void main() {
    uvec3 blockIdx = gl_WorkGroupID;
    uvec3 threadIdx = gl_LocalInvocationID;
    uint cursor = 0u;
    uint count_1 = _group_0_binding_3_cs.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    cursor = lane;
    uint _e12 = cursor;
    cursor = (_e12 + uint(1));
    int64_t s = _group_0_binding_0_cs[_e12];
    uint64_t u = _group_0_binding_1_cs[lane];
    uint base = (2u + (lane * 8u));
    _group_0_binding_2_cs[base] = uint64_t(s);
    _group_0_binding_2_cs[uint((base + 1u))] = u;
    uint _e33 = kind(s);
    _group_0_binding_2_cs[uint((base + 2u))] = uint64_t(_e33);
    uint _e39 = kind_1(u);
    _group_0_binding_2_cs[uint((base + 3u))] = uint64_t(_e39);
    uint _e45 = kind_2(s);
    _group_0_binding_2_cs[uint((base + 4u))] = uint64_t(_e45);
    uint _e51 = kind_3(u);
    _group_0_binding_2_cs[uint((base + 5u))] = uint64_t(_e51);
    _group_0_binding_2_cs[uint((base + 6u))] = uint64_t((s < (((-(9223372036854775807l) - 1l) + 9223372036854775807l) + 1l)));
    uint _e71 = cursor;
    _group_0_binding_2_cs[uint((base + 7u))] = uint64_t(_e71);
}

