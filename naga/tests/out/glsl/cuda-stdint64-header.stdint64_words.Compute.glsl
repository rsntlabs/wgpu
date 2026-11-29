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
    uint local = 0u;
    uint local_1 = 0u;
    uint local_2 = 0u;
    uint local_3 = 0u;
    uint local_4 = 0u;
    uint local_5 = 0u;
    uint local_6 = 0u;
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
    local = uint((base + 1u));
    uint _e33 = local;
    _group_0_binding_2_cs[_e33] = u;
    uint _e35 = kind(s);
    local_1 = uint((base + 2u));
    uint _e41 = local_1;
    _group_0_binding_2_cs[_e41] = uint64_t(_e35);
    uint _e43 = kind_1(u);
    local_2 = uint((base + 3u));
    uint _e49 = local_2;
    _group_0_binding_2_cs[_e49] = uint64_t(_e43);
    uint _e51 = kind_2(s);
    local_3 = uint((base + 4u));
    uint _e57 = local_3;
    _group_0_binding_2_cs[_e57] = uint64_t(_e51);
    uint _e59 = kind_3(u);
    local_4 = uint((base + 5u));
    uint _e65 = local_4;
    _group_0_binding_2_cs[_e65] = uint64_t(_e59);
    local_5 = uint((base + 6u));
    uint _e81 = local_5;
    _group_0_binding_2_cs[_e81] = uint64_t((s < (((-(9223372036854775807l) - 1l) + 9223372036854775807l) + 1l)));
    uint _e83 = cursor;
    local_6 = uint((base + 7u));
    uint _e89 = local_6;
    _group_0_binding_2_cs[_e89] = uint64_t(_e83);
}

