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
    uint local_2 = 0u;
    uint cursor = 0u;
    uint local_3 = 0u;
    int1_ local_4 = int1_(0);
    uint1_ words = uint1_(0u);
    uint1_ local_5 = uint1_(0u);
    uint1_ empty_word = uint1_(0u);
    uint1_ local_6 = uint1_(0u);
    uint1_ copy = uint1_(0u);
    uint1_ local_7 = uint1_(0u);
    float1_ real = float1_(0.0);
    float1_ local_8 = float1_(0.0);
    float1_ empty_real = float1_(0.0);
    float1_ local_9 = float1_(0.0);
    float1_ copied_real = float1_(0.0);
    float1_ local_10 = float1_(0.0);
    uint local_11 = 0u;
    int1_ local_12 = int1_(0);
    uint local_13 = 0u;
    int1_ local_14 = int1_(0);
    uint local_15 = 0u;
    int1_ local_16 = int1_(0);
    uint local_17 = 0u;
    int1_ local_18 = int1_(0);
    int1_ local_19 = int1_(0);
    int1_ local_20 = int1_(0);
    uint count_1 = _group_0_binding_2_cs.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    int1_ _e13 = _group_0_binding_0_cs[lane];
    local_20 = _e13;
    int1_ _e15 = local_20;
    local_19 = _e15;
    int1_ _e17 = local_19;
    value = _e17;
    int _e20 = value.x;
    local.x = (_e20 + 10);
    int1_ _e25 = local;
    value = _e25;
    uint base = (1u + (lane * 8u));
    int1_ _e30 = value;
    _group_0_binding_1_cs[base] = _e30;
    local_1 = int1_(0);
    int1_ _e35 = local_1;
    value = _e35;
    int1_ _e36 = value;
    local_2 = uint((base + 6u));
    uint _e41 = local_2;
    _group_0_binding_1_cs[_e41] = _e36;
    cursor = 0u;
    uint _e45 = cursor;
    cursor = (_e45 + uint(1));
    uint _e49 = cursor;
    local_4.x = int(_e49);
    int1_ _e53 = local_4;
    uint _e54 = cursor;
    cursor = (_e54 + uint(1));
    local_3 = uint((base + _e54));
    uint _e61 = local_3;
    _group_0_binding_1_cs[_e61] = _e53;
    words.x = 7u;
    local_5 = uint1_(0u);
    uint1_ _e68 = local_5;
    words = _e68;
    uint1_ _e69 = words;
    empty_word = _e69;
    int _e73 = _group_0_binding_0_cs[lane].x;
    local_6.x = uint(_e73);
    uint1_ _e77 = local_6;
    words = _e77;
    copy.x = 0u;
    uint1_ _e81 = words;
    local_7 = _e81;
    uint1_ _e83 = local_7;
    copy = _e83;
    real.x = 9.0;
    local_8 = float1_(0.0);
    float1_ _e89 = local_8;
    real = _e89;
    float1_ _e90 = real;
    empty_real = _e90;
    local_9.x = 2.0;
    float1_ _e95 = local_9;
    real = _e95;
    copied_real.x = 0.0;
    float1_ _e99 = real;
    local_10 = _e99;
    float1_ _e101 = local_10;
    copied_real = _e101;
    uint _e102 = cursor;
    local_12.x = int(_e102);
    int1_ _e106 = local_12;
    local_11 = uint((base + 2u));
    uint _e111 = local_11;
    _group_0_binding_1_cs[_e111] = _e106;
    uint _e114 = empty_word.x;
    float _e117 = empty_real.x;
    local_14.x = (int(_e114) + int(_e117));
    int1_ _e122 = local_14;
    local_13 = uint((base + 3u));
    uint _e127 = local_13;
    _group_0_binding_1_cs[_e127] = _e122;
    uint _e130 = copy.x;
    local_16.x = int(_e130);
    int1_ _e134 = local_16;
    local_15 = uint((base + 4u));
    uint _e139 = local_15;
    _group_0_binding_1_cs[_e139] = _e134;
    float _e142 = copied_real.x;
    local_18.x = int(_e142);
    int1_ _e146 = local_18;
    local_17 = uint((base + 5u));
    uint _e151 = local_17;
    _group_0_binding_1_cs[_e151] = _e146;
}

