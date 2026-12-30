#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct int1_ {
    int x;
};
struct uint1_ {
    uint x;
};
struct float1_ {
    float x;
};
struct type_5 {
    uint value;
};
layout(std430) readonly buffer type_4_block_0Compute { int1_ _group_0_binding_0_cs[]; };

layout(std430) buffer type_4_block_1Compute { int1_ _group_0_binding_1_cs[]; };

layout(std140) uniform type_5_block_2Compute { type_5 _group_0_binding_2_cs; };


int1_ return1_zero() {
    int1_ local_10 = int1_(0);
    local_10 = int1_(0);
    int1_ _e2 = local_10;
    return _e2;
}

uint1_ return1_uzero() {
    uint1_ local_11 = uint1_(0u);
    local_11 = uint1_(0u);
    uint1_ _e2 = local_11;
    return _e2;
}

float1_ return1_fzero() {
    float1_ local_12 = float1_(0.0);
    local_12 = float1_(0.0);
    float1_ _e2 = local_12;
    return _e2;
}

uint1_ return1_word(uint value) {
    uint1_ local_13 = uint1_(0u);
    local_13.x = value;
    uint1_ _e3 = local_13;
    return _e3;
}

float1_ return1_real() {
    float1_ local_14 = float1_(0.0);
    local_14.x = float(3);
    float1_ _e4 = local_14;
    return _e4;
}

float1_ return1_real_copy(float1_ value_1) {
    float1_ value_2 = float1_(0.0);
    float1_ local_15 = float1_(0.0);
    value_2 = value_1;
    float1_ _e3 = value_2;
    local_15 = _e3;
    float1_ _e4 = local_15;
    return _e4;
}

int1_ return1_copy_int1_(int1_ value_3) {
    int1_ value_4 = int1_(0);
    int1_ local_16 = int1_(0);
    value_4 = value_3;
    int1_ _e3 = value_4;
    local_16 = _e3;
    int1_ _e4 = local_16;
    return _e4;
}

uint1_ return1_copy_uint1_(uint1_ value_5) {
    uint1_ value_6 = uint1_(0u);
    uint1_ local_17 = uint1_(0u);
    value_6 = value_5;
    uint1_ _e3 = value_6;
    local_17 = _e3;
    uint1_ _e4 = local_17;
    return _e4;
}

void main() {
    uvec3 blockIdx = gl_WorkGroupID;
    uvec3 threadIdx = gl_LocalInvocationID;
    uint1_ empty_word = uint1_(0u);
    float1_ empty_real = float1_(0.0);
    uint1_ word = uint1_(0u);
    float1_ real = float1_(0.0);
    uint counter = 0u;
    int1_ local = int1_(0);
    uint1_ copied = uint1_(0u);
    float1_ copied_real = float1_(0.0);
    bool early = false;
    int1_ local_1 = int1_(0);
    int local_2 = 0;
    int1_ local_3 = int1_(0);
    int local_4 = 0;
    uint local_5 = 0u;
    uint local_6 = 0u;
    uint local_7 = 0u;
    uint local_8 = 0u;
    bool local_9 = false;
    uint count_1 = _group_0_binding_2_cs.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    uint base = (1u + (lane * 12u));
    int1_ _e15 = return1_zero();
    _group_0_binding_1_cs[base] = _e15;
    uint1_ _e18 = return1_uzero();
    empty_word = _e18;
    uint _e21 = empty_word.x;
    _group_0_binding_1_cs[uint((base + 1u))] = int1_(int(_e21));
    float1_ _e28 = return1_fzero();
    empty_real = _e28;
    float _e31 = empty_real.x;
    _group_0_binding_1_cs[uint((base + 2u))] = int1_(int(_e31));
    int _e41 = _group_0_binding_0_cs[lane].x;
    uint1_ _e43 = return1_word(uint(_e41));
    word = _e43;
    uint _e46 = word.x;
    _group_0_binding_1_cs[uint((base + 3u))] = int1_(int(_e46));
    float1_ _e53 = return1_real();
    real = _e53;
    float _e56 = real.x;
    _group_0_binding_1_cs[uint((base + 4u))] = int1_(int(_e56));
    counter = 0u;
    early = false;
    local_1 = int1_(0);
    local_2 = 0;
    local_3 = int1_(0);
    local_4 = 0;
    local_5 = 0u;
    local_6 = 0u;
    local_7 = 0u;
    local_8 = 0u;
    local_9 = false;
    while(true) {
        early = ((lane & 1u) != 0u);
        bool _e90 = early;
        if (_e90) {
            uint _e91 = counter;
            local_5 = _e91;
            uint _e93 = local_5;
            counter = (_e93 + uint(1));
            uint _e97 = counter;
            local_6 = _e97;
            uint _e99 = local_6;
            local_2 = int(_e99);
            int _e102 = local_2;
            local_1.x = _e102;
            int1_ _e105 = local_1;
            local = _e105;
            local_9 = true;
            break;
        }
        uint _e108 = counter;
        counter = (_e108 + 3u);
        uint _e111 = counter;
        local_7 = _e111;
        uint _e113 = local_7;
        counter = (_e113 + uint(1));
        uint _e117 = counter;
        local_8 = _e117;
        uint _e119 = local_8;
        local_4 = int(_e119);
        int _e122 = local_4;
        local_3.x = _e122;
        int1_ _e125 = local_3;
        local = _e125;
        local_9 = true;
        break;
        break;
    }
    int1_ _e129 = local;
    _group_0_binding_1_cs[uint((base + 5u))] = _e129;
    uint _e134 = counter;
    _group_0_binding_1_cs[uint((base + 6u))] = int1_(int(_e134));
    int1_ _e142 = _group_0_binding_0_cs[lane];
    int1_ _e143 = return1_copy_int1_(_e142);
    _group_0_binding_1_cs[uint((base + 7u))] = _e143;
    int _e150 = _group_0_binding_0_cs[lane].x;
    uint1_ _e154 = return1_word((uint(_e150) + 1u));
    uint1_ _e155 = return1_copy_uint1_(_e154);
    copied = _e155;
    uint _e158 = copied.x;
    _group_0_binding_1_cs[uint((base + 8u))] = int1_(int(_e158));
    float1_ _e165 = real;
    float1_ _e166 = return1_real_copy(_e165);
    copied_real = _e166;
    float _e169 = copied_real.x;
    _group_0_binding_1_cs[uint((base + 9u))] = int1_(int(_e169));
}

