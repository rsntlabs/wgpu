#version 450 core
#extension GL_ARB_compute_shader : require
#extension GL_ARB_shader_storage_buffer_object : require
#extension GL_EXT_shader_explicit_arithmetic_types_int16 : require
layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct type_5 {
    uint value;
};
layout(std430) readonly buffer type_4_block_0Compute { uint _group_0_binding_0_cs[]; };

layout(std430) buffer type_4_block_1Compute { uint _group_0_binding_1_cs[]; };

layout(std140) uniform type_5_block_2Compute { type_5 _group_0_binding_2_cs; };


int16_t return16_min() {
    return int16_t(-(32768));
}

int16_t return16_max() {
    return int16_t(32767);
}

int16_t return16_zero() {
    return int16_t(0);
}

uint16_t return16_umax() {
    return uint16_t(65535);
}

uint16_t return16_uzero() {
    return uint16_t(0);
}

int16_t return16_copy_short(int16_t value) {
    return value;
}

uint16_t return16_copy_unsigned_u0020_short(uint16_t value_1) {
    return value_1;
}

void main() {
    uvec3 blockIdx = gl_WorkGroupID;
    uvec3 threadIdx = gl_LocalInvocationID;
    uint local = 0u;
    uint local_1 = 0u;
    uint local_2 = 0u;
    uint local_3 = 0u;
    uint counter = 0u;
    uint local_4 = 0u;
    int16_t local_5 = int16_t(0);
    uint local_6 = 0u;
    uint local_7 = 0u;
    int16_t local_8 = int16_t(0);
    uint local_9 = 0u;
    uint local_10 = 0u;
    uint local_11 = 0u;
    bool take = false;
    int16_t local_12 = int16_t(0);
    uint local_13 = 0u;
    uint local_14 = 0u;
    bool local_15 = false;
    uint local_16 = 0u;
    uint local_17 = 0u;
    bool take_1 = false;
    int16_t local_18 = int16_t(0);
    uint local_19 = 0u;
    uint local_20 = 0u;
    bool local_21 = false;
    uint local_22 = 0u;
    uint local_23 = 0u;
    uint count_1 = _group_0_binding_2_cs.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    uint _e13 = _group_0_binding_0_cs[lane];
    bool take_2 = ((_e13 & 1u) != 0u);
    uint base = (4u + (lane * 12u));
    int16_t _e22 = return16_min();
    _group_0_binding_1_cs[base] = uint(int(_e22));
    int16_t _e27 = return16_max();
    local = uint((base + 1u));
    uint _e34 = local;
    _group_0_binding_1_cs[_e34] = uint(int(_e27));
    int16_t _e36 = return16_zero();
    local_1 = uint((base + 2u));
    uint _e43 = local_1;
    _group_0_binding_1_cs[_e43] = uint(int(_e36));
    uint16_t _e45 = return16_umax();
    local_2 = uint((base + 3u));
    uint _e51 = local_2;
    _group_0_binding_1_cs[_e51] = uint(_e45);
    uint16_t _e53 = return16_uzero();
    local_3 = uint((base + 4u));
    uint _e59 = local_3;
    _group_0_binding_1_cs[_e59] = uint(_e53);
    counter = 0u;
    take = false;
    local_12 = int16_t(0);
    local_13 = 0u;
    local_14 = 0u;
    local_15 = false;
    while(true) {
        take = take_2;
        bool _e74 = take;
        if (_e74) {
            uint _e75 = counter;
            local_16 = _e75;
            uint _e77 = local_16;
            local_13 = _e77;
            uint _e79 = local_13;
            counter = (_e79 + uint(1));
            uint _e83 = counter;
            local_17 = _e83;
            uint _e85 = local_17;
            local_14 = _e85;
            uint _e87 = local_14;
            local_12 = int16_t(_e87);
            int16_t _e90 = local_12;
            local_5 = _e90;
            local_15 = true;
            break;
        }
        local_5 = int16_t(0);
        local_15 = true;
        break;
        break;
    }
    int16_t _e97 = local_5;
    local_4 = uint((base + 5u));
    uint _e104 = local_4;
    _group_0_binding_1_cs[_e104] = uint(int(_e97));
    uint _e106 = counter;
    local_6 = uint((base + 6u));
    uint _e111 = local_6;
    _group_0_binding_1_cs[_e111] = _e106;
    take_1 = false;
    local_18 = int16_t(0);
    local_19 = 0u;
    local_20 = 0u;
    local_21 = false;
    while(true) {
        take_1 = true;
        bool _e125 = take_1;
        if (_e125) {
            uint _e126 = counter;
            local_22 = _e126;
            uint _e128 = local_22;
            local_19 = _e128;
            uint _e130 = local_19;
            counter = (_e130 + uint(1));
            uint _e134 = counter;
            local_23 = _e134;
            uint _e136 = local_23;
            local_20 = _e136;
            uint _e138 = local_20;
            local_18 = int16_t(_e138);
            int16_t _e141 = local_18;
            local_8 = _e141;
            local_21 = true;
            break;
        }
        local_8 = int16_t(0);
        local_21 = true;
        break;
        break;
    }
    int16_t _e148 = local_8;
    local_7 = uint((base + 7u));
    uint _e155 = local_7;
    _group_0_binding_1_cs[_e155] = uint(int(_e148));
    uint _e157 = counter;
    local_9 = uint((base + 8u));
    uint _e162 = local_9;
    _group_0_binding_1_cs[_e162] = _e157;
    int16_t _e167 = return16_copy_short(int16_t(-(7)));
    local_10 = uint((base + 9u));
    uint _e174 = local_10;
    _group_0_binding_1_cs[_e174] = uint(int(_e167));
    uint16_t _e178 = return16_copy_unsigned_u0020_short(uint16_t(65535));
    local_11 = uint((base + 10u));
    uint _e184 = local_11;
    _group_0_binding_1_cs[_e184] = uint(_e178);
}

