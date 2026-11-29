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
    uint local = 0u;
    uint local_1 = 0u;
    uint local_2 = 0u;
    uint local_3 = 0u;
    uint local_4 = 0u;
    uint local_5 = 0u;
    uint local_6 = 0u;
    uint local_7 = 0u;
    uint local_8 = 0u;
    uint local_9 = 0u;
    uint local_10 = 0u;
    uint local_11 = 0u;
    uint counter = 0u;
    uint local_12 = 0u;
    int64_t local_13 = int64_t(0);
    uint local_14 = 0u;
    uint local_15 = 0u;
    int64_t local_16 = int64_t(0);
    uint local_17 = 0u;
    uint local_18 = 0u;
    uint local_19 = 0u;
    bool take = false;
    int64_t local_20 = int64_t(0);
    uint local_21 = 0u;
    uint local_22 = 0u;
    bool local_23 = false;
    uint local_24 = 0u;
    uint local_25 = 0u;
    bool take_1 = false;
    int64_t local_26 = int64_t(0);
    uint local_27 = 0u;
    uint local_28 = 0u;
    bool local_29 = false;
    uint local_30 = 0u;
    uint local_31 = 0u;
    uint count_1 = _group_0_binding_2_cs.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    uint base = (4u + (lane * 24u));
    int64_t _e15 = return64_min();
    _group_0_binding_1_cs[base] = uint64_t(_e15);
    int64_t _e19 = return64_max();
    local = uint((base + 1u));
    uint _e25 = local;
    _group_0_binding_1_cs[_e25] = uint64_t(_e19);
    uint64_t _e27 = return64_umax();
    local_1 = uint((base + 2u));
    uint _e32 = local_1;
    _group_0_binding_1_cs[_e32] = _e27;
    int64_t _e34 = return64_llmin();
    local_2 = uint((base + 3u));
    uint _e40 = local_2;
    _group_0_binding_1_cs[_e40] = uint64_t(_e34);
    uint64_t _e42 = return64_ullmax();
    local_3 = uint((base + 4u));
    uint _e47 = local_3;
    _group_0_binding_1_cs[_e47] = _e42;
    int64_t _e49 = return64_zero();
    local_4 = uint((base + 5u));
    uint _e55 = local_4;
    _group_0_binding_1_cs[_e55] = uint64_t(_e49);
    uint64_t _e57 = return64_uzero();
    local_5 = uint((base + 6u));
    uint _e62 = local_5;
    _group_0_binding_1_cs[_e62] = _e57;
    int64_t _e64 = return64_llzero();
    local_6 = uint((base + 7u));
    uint _e70 = local_6;
    _group_0_binding_1_cs[_e70] = uint64_t(_e64);
    uint64_t _e72 = return64_ullzero();
    local_7 = uint((base + 8u));
    uint _e77 = local_7;
    _group_0_binding_1_cs[_e77] = _e72;
    int64_t _e79 = return64_min();
    uint _e80 = return64_kind(_e79);
    local_8 = uint((base + 9u));
    uint _e86 = local_8;
    _group_0_binding_1_cs[_e86] = uint64_t(_e80);
    uint64_t _e88 = return64_umax();
    uint _e89 = return64_kind_1(_e88);
    local_9 = uint((base + 10u));
    uint _e95 = local_9;
    _group_0_binding_1_cs[_e95] = uint64_t(_e89);
    int64_t _e97 = return64_llmin();
    uint _e98 = return64_kind_2(_e97);
    local_10 = uint((base + 11u));
    uint _e104 = local_10;
    _group_0_binding_1_cs[_e104] = uint64_t(_e98);
    uint64_t _e106 = return64_ullmax();
    uint _e107 = return64_kind_3(_e106);
    local_11 = uint((base + 12u));
    uint _e113 = local_11;
    _group_0_binding_1_cs[_e113] = uint64_t(_e107);
    counter = 0u;
    uint _e119 = _group_0_binding_0_cs[lane];
    bool take_2 = ((_e119 & 1u) != 0u);
    take = false;
    local_20 = int64_t(0);
    local_21 = 0u;
    local_22 = 0u;
    local_23 = false;
    while(true) {
        take = take_2;
        bool _e135 = take;
        if (_e135) {
            uint _e136 = counter;
            local_24 = _e136;
            uint _e138 = local_24;
            local_21 = _e138;
            uint _e140 = local_21;
            counter = (_e140 + uint(1));
            uint _e144 = counter;
            local_25 = _e144;
            uint _e146 = local_25;
            local_22 = _e146;
            uint _e148 = local_22;
            local_20 = int64_t(_e148);
            int64_t _e151 = local_20;
            local_13 = _e151;
            local_23 = true;
            break;
        }
        local_13 = 0l;
        local_23 = true;
        break;
        break;
    }
    int64_t _e158 = local_13;
    local_12 = uint((base + 13u));
    uint _e164 = local_12;
    _group_0_binding_1_cs[_e164] = uint64_t(_e158);
    uint _e166 = counter;
    local_14 = uint((base + 14u));
    uint _e172 = local_14;
    _group_0_binding_1_cs[_e172] = uint64_t(_e166);
    take_1 = false;
    local_26 = int64_t(0);
    local_27 = 0u;
    local_28 = 0u;
    local_29 = false;
    while(true) {
        take_1 = true;
        bool _e186 = take_1;
        if (_e186) {
            uint _e187 = counter;
            local_30 = _e187;
            uint _e189 = local_30;
            local_27 = _e189;
            uint _e191 = local_27;
            counter = (_e191 + uint(1));
            uint _e195 = counter;
            local_31 = _e195;
            uint _e197 = local_31;
            local_28 = _e197;
            uint _e199 = local_28;
            local_26 = int64_t(_e199);
            int64_t _e202 = local_26;
            local_16 = _e202;
            local_29 = true;
            break;
        }
        local_16 = 0l;
        local_29 = true;
        break;
        break;
    }
    int64_t _e209 = local_16;
    local_15 = uint((base + 15u));
    uint _e215 = local_15;
    _group_0_binding_1_cs[_e215] = uint64_t(_e209);
    uint _e217 = counter;
    local_17 = uint((base + 16u));
    uint _e223 = local_17;
    _group_0_binding_1_cs[_e223] = uint64_t(_e217);
    int64_t _e226 = return64_copy_long(1l);
    uint _e227 = return64_kind(_e226);
    local_18 = uint((base + 17u));
    uint _e233 = local_18;
    _group_0_binding_1_cs[_e233] = uint64_t(_e227);
    int64_t _e236 = return64_copy_long_u0020_long(1l);
    uint _e237 = return64_kind_2(_e236);
    local_19 = uint((base + 18u));
    uint _e243 = local_19;
    _group_0_binding_1_cs[_e243] = uint64_t(_e237);
}

