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
    uint local = 0u;
    uint local_1 = 0u;
    uint local_2 = 0u;
    uint64_t u = uint64_t(0);
    uint local_3 = 0u;
    uint local_4 = 0u;
    int64_t ll = int64_t(0);
    uint local_5 = 0u;
    uint local_6 = 0u;
    uint64_t ull = uint64_t(0);
    uint local_7 = 0u;
    uint local_8 = 0u;
    uint local_9 = 0u;
    uint local_10 = 0u;
    uint local_11 = 0u;
    uint local_12 = 0u;
    int64_t values[3] = int64_t[3](int64_t(0), int64_t(0), int64_t(0));
    uint cursor = 0u;
    uint local_13 = 0u;
    uint local_14 = 0u;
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
    local = uint((base + 1u));
    uint _e34 = local;
    _group_0_binding_1_cs[_e34] = uint64_t(_e28);
    s = 9223372036854775807l;
    int64_t _e37 = s;
    local_1 = uint((base + 2u));
    uint _e43 = local_1;
    _group_0_binding_1_cs[_e43] = uint64_t(_e37);
    s = 0l;
    int64_t _e46 = s;
    local_2 = uint((base + 3u));
    uint _e52 = local_2;
    _group_0_binding_1_cs[_e52] = uint64_t(_e46);
    u = 7ul;
    u = 18446744073709551615ul;
    uint64_t _e57 = u;
    local_3 = uint((base + 4u));
    uint _e62 = local_3;
    _group_0_binding_1_cs[_e62] = _e57;
    u = 0ul;
    uint64_t _e65 = u;
    local_4 = uint((base + 5u));
    uint _e70 = local_4;
    _group_0_binding_1_cs[_e70] = _e65;
    ll = 9l;
    ll = (-(9223372036854775807l) - 1l);
    int64_t _e78 = ll;
    local_5 = uint((base + 6u));
    uint _e84 = local_5;
    _group_0_binding_1_cs[_e84] = uint64_t(_e78);
    ll = 0l;
    int64_t _e87 = ll;
    local_6 = uint((base + 7u));
    uint _e93 = local_6;
    _group_0_binding_1_cs[_e93] = uint64_t(_e87);
    ull = 7ul;
    ull = 18446744073709551615ul;
    uint64_t _e98 = ull;
    local_7 = uint((base + 8u));
    uint _e103 = local_7;
    _group_0_binding_1_cs[_e103] = _e98;
    ull = 0ul;
    uint64_t _e106 = ull;
    local_8 = uint((base + 9u));
    uint _e111 = local_8;
    _group_0_binding_1_cs[_e111] = _e106;
    s = 1l;
    int64_t _e114 = s;
    uint _e115 = scalar64_kind(_e114);
    local_9 = uint((base + 10u));
    uint _e121 = local_9;
    _group_0_binding_1_cs[_e121] = uint64_t(_e115);
    u = 1ul;
    uint64_t _e124 = u;
    uint _e125 = scalar64_kind_1(_e124);
    local_10 = uint((base + 11u));
    uint _e131 = local_10;
    _group_0_binding_1_cs[_e131] = uint64_t(_e125);
    ll = 1l;
    int64_t _e134 = ll;
    uint _e135 = scalar64_kind_2(_e134);
    local_11 = uint((base + 12u));
    uint _e141 = local_11;
    _group_0_binding_1_cs[_e141] = uint64_t(_e135);
    ull = 1ul;
    uint64_t _e144 = ull;
    uint _e145 = scalar64_kind_3(_e144);
    local_12 = uint((base + 13u));
    uint _e151 = local_12;
    _group_0_binding_1_cs[_e151] = uint64_t(_e145);
    values[0] = 9l;
    values[1] = 8l;
    values[2] = 7l;
    cursor = 0u;
    uint _e162 = cursor;
    cursor = (_e162 + uint(1));
    uint _e166 = cursor;
    uint _e168 = cursor;
    cursor = (_e168 + uint(1));
    values[_e168] = int64_t(_e166);
    uint _e173 = cursor;
    local_13 = uint((base + 14u));
    uint _e179 = local_13;
    _group_0_binding_1_cs[_e179] = uint64_t(_e173);
    int64_t _e183 = values[1];
    local_14 = uint((base + 15u));
    uint _e189 = local_14;
    _group_0_binding_1_cs[_e189] = uint64_t(_e183);
}

