#version 450 core
#extension GL_ARB_compute_shader : require
#extension GL_ARB_shader_storage_buffer_object : require
#extension GL_ARB_gpu_shader_int64 : require
layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct type_5 {
    uint value;
};
layout(std430) readonly buffer type_3_block_0Compute { int64_t _group_0_binding_0_cs[]; };

layout(std430) buffer type_4_block_1Compute { uint64_t _group_0_binding_1_cs[]; };

layout(std140) uniform type_5_block_2Compute { type_5 _group_0_binding_2_cs; };


uint scalar64_kind(int64_t value) {
    return 1u;
}

uint scalar64_kind_1(uint64_t value_1) {
    return 2u;
}

uint scalar64_kind_2(int64_t value_2) {
    return 3u;
}

uint scalar64_kind_3(uint64_t value_3) {
    return 4u;
}

void main() {
    uvec3 blockIdx = gl_WorkGroupID;
    uvec3 threadIdx = gl_LocalInvocationID;
    int64_t s = int64_t(0);
    uint64_t u = uint64_t(0);
    int64_t ll = int64_t(0);
    uint64_t ull = uint64_t(0);
    int64_t values[3] = int64_t[3](int64_t(0), int64_t(0), int64_t(0));
    uint cursor = 0u;
    uint count_1 = _group_0_binding_2_cs.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    uint base = (4u + (lane * 20u));
    s = 9l;
    int64_t _e19 = _group_0_binding_0_cs[lane];
    s = _e19;
    int64_t _e20 = s;
    _group_0_binding_1_cs[base] = uint64_t(_e20);
    s = (-(9223372036854775807l) - 1l);
    int64_t _e28 = s;
    _group_0_binding_1_cs[uint((base + 1u))] = uint64_t(_e28);
    s = 9223372036854775807l;
    int64_t _e35 = s;
    _group_0_binding_1_cs[uint((base + 2u))] = uint64_t(_e35);
    s = 0l;
    int64_t _e42 = s;
    _group_0_binding_1_cs[uint((base + 3u))] = uint64_t(_e42);
    u = 7ul;
    u = 18446744073709551615ul;
    uint64_t _e51 = u;
    _group_0_binding_1_cs[uint((base + 4u))] = _e51;
    u = 0ul;
    uint64_t _e57 = u;
    _group_0_binding_1_cs[uint((base + 5u))] = _e57;
    ll = 9l;
    ll = (-(9223372036854775807l) - 1l);
    int64_t _e68 = ll;
    _group_0_binding_1_cs[uint((base + 6u))] = uint64_t(_e68);
    ll = 0l;
    int64_t _e75 = ll;
    _group_0_binding_1_cs[uint((base + 7u))] = uint64_t(_e75);
    ull = 7ul;
    ull = 18446744073709551615ul;
    uint64_t _e84 = ull;
    _group_0_binding_1_cs[uint((base + 8u))] = _e84;
    ull = 0ul;
    uint64_t _e90 = ull;
    _group_0_binding_1_cs[uint((base + 9u))] = _e90;
    s = 1l;
    int64_t _e96 = s;
    uint _e97 = scalar64_kind(_e96);
    _group_0_binding_1_cs[uint((base + 10u))] = uint64_t(_e97);
    u = 1ul;
    uint64_t _e104 = u;
    uint _e105 = scalar64_kind_1(_e104);
    _group_0_binding_1_cs[uint((base + 11u))] = uint64_t(_e105);
    ll = 1l;
    int64_t _e112 = ll;
    uint _e113 = scalar64_kind_2(_e112);
    _group_0_binding_1_cs[uint((base + 12u))] = uint64_t(_e113);
    ull = 1ul;
    uint64_t _e120 = ull;
    uint _e121 = scalar64_kind_3(_e120);
    _group_0_binding_1_cs[uint((base + 13u))] = uint64_t(_e121);
    values[0] = 9l;
    values[1] = 8l;
    values[2] = 7l;
    cursor = 0u;
    uint _e136 = cursor;
    cursor = (_e136 + uint(1));
    uint _e140 = cursor;
    uint _e142 = cursor;
    cursor = (_e142 + uint(1));
    values[_e142] = int64_t(_e140);
    uint _e147 = cursor;
    _group_0_binding_1_cs[uint((base + 14u))] = uint64_t(_e147);
    int64_t _e155 = values[1];
    _group_0_binding_1_cs[uint((base + 15u))] = uint64_t(_e155);
}

