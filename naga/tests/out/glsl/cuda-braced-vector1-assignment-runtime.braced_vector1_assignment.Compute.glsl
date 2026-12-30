#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct int1_ {
    int x;
};
struct type_3 {
    uint value;
};
struct uint1_ {
    uint x;
};
struct float1_ {
    float x;
};
layout(std430) readonly buffer type_1_block_0Compute { int1_ _group_0_binding_0_cs[]; };

layout(std430) buffer type_1_block_1Compute { int1_ _group_0_binding_1_cs[]; };

layout(std140) uniform type_3_block_2Compute { type_3 _group_0_binding_2_cs; };


void main() {
    uvec3 blockIdx = gl_WorkGroupID;
    uvec3 threadIdx = gl_LocalInvocationID;
    int1_ value = int1_(0);
    int1_ local = int1_(0);
    int1_ local_1 = int1_(0);
    uint cursor = 0u;
    int1_ local_2 = int1_(0);
    uint1_ words = uint1_(0u);
    uint1_ local_3 = uint1_(0u);
    uint1_ empty_word = uint1_(0u);
    uint1_ local_4 = uint1_(0u);
    uint1_ copy = uint1_(0u);
    float1_ real = float1_(0.0);
    float1_ local_5 = float1_(0.0);
    float1_ empty_real = float1_(0.0);
    float1_ local_6 = float1_(0.0);
    float1_ copied_real = float1_(0.0);
    int1_ local_7 = int1_(0);
    int1_ local_8 = int1_(0);
    int1_ local_9 = int1_(0);
    int1_ local_10 = int1_(0);
    uint count_1 = _group_0_binding_2_cs.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    int1_ _e13 = _group_0_binding_0_cs[lane];
    value = _e13;
    int _e16 = value.x;
    local.x = (_e16 + 10);
    int1_ _e21 = local;
    value = _e21;
    uint base = (1u + (lane * 8u));
    int1_ _e26 = value;
    _group_0_binding_1_cs[base] = _e26;
    local_1 = int1_(0);
    int1_ _e31 = local_1;
    value = _e31;
    int1_ _e32 = value;
    _group_0_binding_1_cs[uint((base + 6u))] = _e32;
    cursor = 0u;
    uint _e39 = cursor;
    cursor = (_e39 + uint(1));
    uint _e43 = cursor;
    local_2.x = int(_e43);
    int1_ _e47 = local_2;
    uint _e48 = cursor;
    cursor = (_e48 + uint(1));
    _group_0_binding_1_cs[uint((base + _e48))] = _e47;
    words.x = 7u;
    local_3 = uint1_(0u);
    uint1_ _e60 = local_3;
    words = _e60;
    uint1_ _e61 = words;
    empty_word = _e61;
    int _e65 = _group_0_binding_0_cs[lane].x;
    local_4.x = uint(_e65);
    uint1_ _e69 = local_4;
    words = _e69;
    copy.x = 0u;
    uint1_ _e73 = words;
    copy = _e73;
    real.x = 9.0;
    local_5 = float1_(0.0);
    float1_ _e79 = local_5;
    real = _e79;
    float1_ _e80 = real;
    empty_real = _e80;
    local_6.x = 2.0;
    float1_ _e85 = local_6;
    real = _e85;
    copied_real.x = 0.0;
    float1_ _e89 = real;
    copied_real = _e89;
    uint _e90 = cursor;
    local_7.x = int(_e90);
    int1_ _e94 = local_7;
    _group_0_binding_1_cs[uint((base + 2u))] = _e94;
    uint _e100 = empty_word.x;
    float _e103 = empty_real.x;
    local_8.x = (int(_e100) + int(_e103));
    int1_ _e108 = local_8;
    _group_0_binding_1_cs[uint((base + 3u))] = _e108;
    uint _e114 = copy.x;
    local_9.x = int(_e114);
    int1_ _e118 = local_9;
    _group_0_binding_1_cs[uint((base + 4u))] = _e118;
    float _e124 = copied_real.x;
    local_10.x = int(_e124);
    int1_ _e128 = local_10;
    _group_0_binding_1_cs[uint((base + 5u))] = _e128;
}

