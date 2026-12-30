#version 450 core
#extension GL_ARB_compute_shader : require
#extension GL_ARB_shader_storage_buffer_object : require
#extension GL_ARB_gpu_shader_int64 : require
layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct type_6 {
    uint value;
};
layout(std430) readonly buffer type_4_block_0Compute { uint _group_0_binding_0_cs[]; };

layout(std430) buffer type_5_block_1Compute { uint64_t _group_0_binding_1_cs[]; };

layout(std140) uniform type_6_block_2Compute { type_6 _group_0_binding_2_cs; };


int64_t return64_min() {
    return (-(9223372036854775807l) - 1l);
}

int64_t return64_max() {
    return 9223372036854775807l;
}

uint64_t return64_umax() {
    return 18446744073709551615ul;
}

int64_t return64_llmin() {
    return (-(9223372036854775807l) - 1l);
}

uint64_t return64_ullmax() {
    return 18446744073709551615ul;
}

int64_t return64_zero() {
    return 0l;
}

uint64_t return64_uzero() {
    return 0ul;
}

int64_t return64_llzero() {
    return 0l;
}

uint64_t return64_ullzero() {
    return 0ul;
}

uint return64_kind(int64_t value) {
    return 1u;
}

uint return64_kind_1(uint64_t value_1) {
    return 2u;
}

uint return64_kind_2(int64_t value_2) {
    return 3u;
}

uint return64_kind_3(uint64_t value_3) {
    return 4u;
}

int64_t return64_copy_long(int64_t value_4) {
    return value_4;
}

int64_t return64_copy_long_u0020_long(int64_t value_5) {
    return value_5;
}

void main() {
    uvec3 blockIdx = gl_WorkGroupID;
    uvec3 threadIdx = gl_LocalInvocationID;
    uint counter = 0u;
    int64_t local = int64_t(0);
    int64_t local_1 = int64_t(0);
    bool take = false;
    int64_t local_2 = int64_t(0);
    uint local_3 = 0u;
    uint local_4 = 0u;
    bool local_5 = false;
    bool take_1 = false;
    int64_t local_6 = int64_t(0);
    uint local_7 = 0u;
    uint local_8 = 0u;
    bool local_9 = false;
    uint count_1 = _group_0_binding_2_cs.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    uint base = (4u + (lane * 24u));
    int64_t _e15 = return64_min();
    _group_0_binding_1_cs[base] = uint64_t(_e15);
    int64_t _e19 = return64_max();
    _group_0_binding_1_cs[uint((base + 1u))] = uint64_t(_e19);
    uint64_t _e25 = return64_umax();
    _group_0_binding_1_cs[uint((base + 2u))] = _e25;
    int64_t _e30 = return64_llmin();
    _group_0_binding_1_cs[uint((base + 3u))] = uint64_t(_e30);
    uint64_t _e36 = return64_ullmax();
    _group_0_binding_1_cs[uint((base + 4u))] = _e36;
    int64_t _e41 = return64_zero();
    _group_0_binding_1_cs[uint((base + 5u))] = uint64_t(_e41);
    uint64_t _e47 = return64_uzero();
    _group_0_binding_1_cs[uint((base + 6u))] = _e47;
    int64_t _e52 = return64_llzero();
    _group_0_binding_1_cs[uint((base + 7u))] = uint64_t(_e52);
    uint64_t _e58 = return64_ullzero();
    _group_0_binding_1_cs[uint((base + 8u))] = _e58;
    int64_t _e63 = return64_min();
    uint _e64 = return64_kind(_e63);
    _group_0_binding_1_cs[uint((base + 9u))] = uint64_t(_e64);
    uint64_t _e70 = return64_umax();
    uint _e71 = return64_kind_1(_e70);
    _group_0_binding_1_cs[uint((base + 10u))] = uint64_t(_e71);
    int64_t _e77 = return64_llmin();
    uint _e78 = return64_kind_2(_e77);
    _group_0_binding_1_cs[uint((base + 11u))] = uint64_t(_e78);
    uint64_t _e84 = return64_ullmax();
    uint _e85 = return64_kind_3(_e84);
    _group_0_binding_1_cs[uint((base + 12u))] = uint64_t(_e85);
    counter = 0u;
    uint _e95 = _group_0_binding_0_cs[lane];
    bool take_2 = ((_e95 & 1u) != 0u);
    take = false;
    local_2 = int64_t(0);
    local_3 = 0u;
    local_4 = 0u;
    local_5 = false;
    while(true) {
        take = take_2;
        bool _e111 = take;
        if (_e111) {
            uint _e112 = counter;
            local_3 = _e112;
            uint _e114 = local_3;
            counter = (_e114 + uint(1));
            uint _e118 = counter;
            local_4 = _e118;
            uint _e120 = local_4;
            local_2 = int64_t(_e120);
            int64_t _e123 = local_2;
            local = _e123;
            local_5 = true;
            break;
        }
        local = 0l;
        local_5 = true;
        break;
        break;
    }
    int64_t _e130 = local;
    _group_0_binding_1_cs[uint((base + 13u))] = uint64_t(_e130);
    uint _e136 = counter;
    _group_0_binding_1_cs[uint((base + 14u))] = uint64_t(_e136);
    take_1 = false;
    local_6 = int64_t(0);
    local_7 = 0u;
    local_8 = 0u;
    local_9 = false;
    while(true) {
        take_1 = true;
        bool _e154 = take_1;
        if (_e154) {
            uint _e155 = counter;
            local_7 = _e155;
            uint _e157 = local_7;
            counter = (_e157 + uint(1));
            uint _e161 = counter;
            local_8 = _e161;
            uint _e163 = local_8;
            local_6 = int64_t(_e163);
            int64_t _e166 = local_6;
            local_1 = _e166;
            local_9 = true;
            break;
        }
        local_1 = 0l;
        local_9 = true;
        break;
        break;
    }
    int64_t _e173 = local_1;
    _group_0_binding_1_cs[uint((base + 15u))] = uint64_t(_e173);
    uint _e179 = counter;
    _group_0_binding_1_cs[uint((base + 16u))] = uint64_t(_e179);
    int64_t _e186 = return64_copy_long(1l);
    uint _e187 = return64_kind(_e186);
    _group_0_binding_1_cs[uint((base + 17u))] = uint64_t(_e187);
    int64_t _e194 = return64_copy_long_u0020_long(1l);
    uint _e195 = return64_kind_2(_e194);
    _group_0_binding_1_cs[uint((base + 18u))] = uint64_t(_e195);
}

