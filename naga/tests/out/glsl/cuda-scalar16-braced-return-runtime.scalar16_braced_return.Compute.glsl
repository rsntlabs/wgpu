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
    uint counter = 0u;
    int16_t local = int16_t(0);
    int16_t local_1 = int16_t(0);
    bool take = false;
    int16_t local_2 = int16_t(0);
    uint local_3 = 0u;
    uint local_4 = 0u;
    bool local_5 = false;
    bool take_1 = false;
    int16_t local_6 = int16_t(0);
    uint local_7 = 0u;
    uint local_8 = 0u;
    bool local_9 = false;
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
    _group_0_binding_1_cs[uint((base + 1u))] = uint(int(_e27));
    int16_t _e34 = return16_zero();
    _group_0_binding_1_cs[uint((base + 2u))] = uint(int(_e34));
    uint16_t _e41 = return16_umax();
    _group_0_binding_1_cs[uint((base + 3u))] = uint(_e41);
    uint16_t _e47 = return16_uzero();
    _group_0_binding_1_cs[uint((base + 4u))] = uint(_e47);
    counter = 0u;
    take = false;
    local_2 = int16_t(0);
    local_3 = 0u;
    local_4 = 0u;
    local_5 = false;
    while(true) {
        take = take_2;
        bool _e66 = take;
        if (_e66) {
            uint _e67 = counter;
            local_3 = _e67;
            uint _e69 = local_3;
            counter = (_e69 + uint(1));
            uint _e73 = counter;
            local_4 = _e73;
            uint _e75 = local_4;
            local_2 = int16_t(_e75);
            int16_t _e78 = local_2;
            local = _e78;
            local_5 = true;
            break;
        }
        local = int16_t(0);
        local_5 = true;
        break;
        break;
    }
    int16_t _e85 = local;
    _group_0_binding_1_cs[uint((base + 5u))] = uint(int(_e85));
    uint _e92 = counter;
    _group_0_binding_1_cs[uint((base + 6u))] = _e92;
    take_1 = false;
    local_6 = int16_t(0);
    local_7 = 0u;
    local_8 = 0u;
    local_9 = false;
    while(true) {
        take_1 = true;
        bool _e109 = take_1;
        if (_e109) {
            uint _e110 = counter;
            local_7 = _e110;
            uint _e112 = local_7;
            counter = (_e112 + uint(1));
            uint _e116 = counter;
            local_8 = _e116;
            uint _e118 = local_8;
            local_6 = int16_t(_e118);
            int16_t _e121 = local_6;
            local_1 = _e121;
            local_9 = true;
            break;
        }
        local_1 = int16_t(0);
        local_9 = true;
        break;
        break;
    }
    int16_t _e128 = local_1;
    _group_0_binding_1_cs[uint((base + 7u))] = uint(int(_e128));
    uint _e135 = counter;
    _group_0_binding_1_cs[uint((base + 8u))] = _e135;
    int16_t _e143 = return16_copy_short(int16_t(-(7)));
    _group_0_binding_1_cs[uint((base + 9u))] = uint(int(_e143));
    uint16_t _e152 = return16_copy_unsigned_u0020_short(uint16_t(65535));
    _group_0_binding_1_cs[uint((base + 10u))] = uint(_e152);
}

