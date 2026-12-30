#version 450 core
#extension GL_ARB_compute_shader : require
#extension GL_ARB_shader_storage_buffer_object : require
#extension GL_EXT_shader_explicit_arithmetic_types_int16 : require
layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct Record_cuda_record_0_ {
    int16_t signed_value;
    uint16_t unsigned_value;
    uint wide;
    int16_t tail;
    uint16_t tag;
};
struct type_6 {
    uint16_t value;
};
layout(std430) readonly buffer type_4_block_0Compute { Record_cuda_record_0_ _group_0_binding_0_cs[]; };

layout(std430) buffer type_4_block_1Compute { Record_cuda_record_0_ _group_0_binding_1_cs[]; };

layout(std430) buffer type_5_block_2Compute { uint _group_0_binding_2_cs[]; };

layout(std140) uniform type_6_block_3Compute { type_6 _group_0_binding_3_cs; };


int promoted(int value) {
    return 31;
}

int exact(int16_t value_1) {
    return 41;
}

int exact_1(uint16_t value_2) {
    return 43;
}

int16_t identity_short(int16_t value_3) {
    return value_3;
}

uint16_t identity_unsigned_u0020_short(uint16_t value_4) {
    return value_4;
}

int signed_type_u002d_1_() {
    int _e1 = exact(int16_t(-1));
    return _e1;
}

int unsigned_type_65535u() {
    int _e1 = exact_1(uint16_t(65535));
    return _e1;
}

void main() {
    uvec3 blockIdx = gl_WorkGroupID;
    uvec3 threadIdx = gl_LocalInvocationID;
    Record_cuda_record_0_ original = Record_cuda_record_0_(int16_t(0), uint16_t(0), 0u, int16_t(0), uint16_t(0));
    Record_cuda_record_0_ result = Record_cuda_record_0_(int16_t(0), uint16_t(0), 0u, int16_t(0), uint16_t(0));
    int16_t signed_value = int16_t(0);
    uint16_t unsigned_value = uint16_t(0);
    uint local = 0u;
    int16_t local_1 = int16_t(0);
    uint16_t count_1 = _group_0_binding_3_cs.value;
    uint index = ((blockIdx.x * 4u) + threadIdx.x);
    if ((index >= uint(count_1))) {
        return;
    }
    Record_cuda_record_0_ _e14 = _group_0_binding_0_cs[index];
    original = _e14;
    Record_cuda_record_0_ _e16 = original;
    result = _e16;
    uint16_t _e20 = original.unsigned_value;
    uint16_t _e22 = original.unsigned_value;
    int promoted_sum = (int(_e20) + int(_e22));
    int16_t _e26 = original.signed_value;
    int16_t _e27 = identity_short(_e26);
    signed_value = _e27;
    uint16_t _e30 = original.unsigned_value;
    uint16_t _e31 = identity_unsigned_u0020_short(_e30);
    unsigned_value = _e31;
    int16_t _e33 = signed_value;
    signed_value = int16_t((int(_e33) + 3));
    int16_t _e41 = signed_value;
    signed_value = int16_t((int(_e41) / int(int16_t(-(1)))));
    uint16_t _e48 = unsigned_value;
    unsigned_value = uint16_t((int(_e48) + int(uint16_t(1))));
    uint16_t _e53 = unsigned_value;
    local = uint(1);
    uint _e58 = local;
    unsigned_value = uint16_t((int(_e53) << _e58));
    int16_t _e61 = signed_value;
    result.signed_value = int16_t(float(_e61));
    uint16_t _e65 = unsigned_value;
    result.unsigned_value = uint16_t(float(_e65));
    result.wide = uint(promoted_sum);
    int16_t _e72 = original.tail;
    result.tail = int16_t(~(int(_e72)));
    uint16_t _e78 = original.tag;
    result.tag = uint16_t((int(_e78) + 1));
    Record_cuda_record_0_ _e84 = result;
    _group_0_binding_1_cs[index] = _e84;
    uint base = (index * 16u);
    _group_0_binding_2_cs[base] = uint(promoted_sum);
    uint16_t _e93 = original.unsigned_value;
    int _e95 = promoted(int(_e93));
    _group_0_binding_2_cs[uint((base + 1u))] = uint(_e95);
    int16_t _e102 = original.signed_value;
    int _e103 = exact(_e102);
    _group_0_binding_2_cs[uint((base + 2u))] = uint(_e103);
    uint16_t _e110 = original.unsigned_value;
    int _e111 = exact_1(_e110);
    _group_0_binding_2_cs[uint((base + 3u))] = uint(_e111);
    int _e117 = signed_type_u002d_1_();
    _group_0_binding_2_cs[uint((base + 4u))] = uint(_e117);
    int _e123 = unsigned_type_65535u();
    _group_0_binding_2_cs[uint((base + 5u))] = uint(_e123);
    uint16_t _e130 = original.unsigned_value;
    _group_0_binding_2_cs[uint((base + 6u))] = uint(int(_e130));
    uint16_t _e138 = original.unsigned_value;
    _group_0_binding_2_cs[uint((base + 7u))] = uint(-(int(_e138)));
    uint16_t _e147 = original.unsigned_value;
    _group_0_binding_2_cs[uint((base + 8u))] = uint(~(int(_e147)));
    _group_0_binding_2_cs[uint((base + 9u))] = uint((int(int16_t(-(32768))) / int(int16_t(-(1)))));
    int16_t _e171 = original.signed_value;
    uint16_t _e173 = original.unsigned_value;
    _group_0_binding_2_cs[uint((base + 10u))] = uint((int(_e171) < int(_e173)));
    int16_t _e182 = original.signed_value;
    _group_0_binding_2_cs[uint((base + 11u))] = uint((uint(_e182) < 1u));
    int16_t _e192 = result.signed_value;
    _group_0_binding_2_cs[uint((base + 12u))] = uint(_e192);
    uint16_t _e199 = result.unsigned_value;
    _group_0_binding_2_cs[uint((base + 13u))] = uint(_e199);
    int16_t _e206 = original.tail;
    _group_0_binding_2_cs[uint((base + 14u))] = uint(_e206);
    if (((index & 1u) != 0u)) {
        int16_t _e217 = original.signed_value;
        local_1 = _e217;
    } else {
        int16_t _e220 = result.tail;
        local_1 = _e220;
    }
    int16_t _e223 = local_1;
    int _e224 = exact(_e223);
    _group_0_binding_2_cs[uint((base + 15u))] = uint(_e224);
}

