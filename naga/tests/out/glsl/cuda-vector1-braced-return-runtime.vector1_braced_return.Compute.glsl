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
    int1_ local_26 = int1_(0);
    local_26 = int1_(0);
    int1_ _e2 = local_26;
    return _e2;
}

uint1_ return1_uzero() {
    uint1_ local_27 = uint1_(0u);
    local_27 = uint1_(0u);
    uint1_ _e2 = local_27;
    return _e2;
}

float1_ return1_fzero() {
    float1_ local_28 = float1_(0.0);
    local_28 = float1_(0.0);
    float1_ _e2 = local_28;
    return _e2;
}

uint1_ return1_word(uint value) {
    uint1_ local_29 = uint1_(0u);
    local_29.x = value;
    uint1_ _e3 = local_29;
    return _e3;
}

float1_ return1_real() {
    float1_ local_30 = float1_(0.0);
    local_30.x = float(3);
    float1_ _e4 = local_30;
    return _e4;
}

float1_ return1_real_copy(float1_ value_1) {
    float1_ value_2 = float1_(0.0);
    float1_ local_31 = float1_(0.0);
    value_2 = value_1;
    float1_ _e3 = value_2;
    local_31 = _e3;
    float1_ _e4 = local_31;
    return _e4;
}

int1_ return1_copy_int1_(int1_ value_3) {
    int1_ value_4 = int1_(0);
    int1_ local_32 = int1_(0);
    value_4 = value_3;
    int1_ _e3 = value_4;
    local_32 = _e3;
    int1_ _e4 = local_32;
    return _e4;
}

uint1_ return1_copy_uint1_(uint1_ value_5) {
    uint1_ value_6 = uint1_(0u);
    uint1_ local_33 = uint1_(0u);
    value_6 = value_5;
    uint1_ _e3 = value_6;
    local_33 = _e3;
    uint1_ _e4 = local_33;
    return _e4;
}

void main() {
    uvec3 blockIdx = gl_WorkGroupID;
    uvec3 threadIdx = gl_LocalInvocationID;
    uint1_ empty_word = uint1_(0u);
    uint local = 0u;
    float1_ empty_real = float1_(0.0);
    uint local_1 = 0u;
    uint1_ word = uint1_(0u);
    uint local_2 = 0u;
    float1_ real = float1_(0.0);
    uint local_3 = 0u;
    uint counter = 0u;
    uint local_4 = 0u;
    int1_ local_5 = int1_(0);
    uint local_6 = 0u;
    uint local_7 = 0u;
    uint1_ copied = uint1_(0u);
    uint local_8 = 0u;
    float1_ copied_real = float1_(0.0);
    uint local_9 = 0u;
    bool early = false;
    int1_ local_10 = int1_(0);
    int local_11 = 0;
    int1_ local_12 = int1_(0);
    int local_13 = 0;
    uint local_14 = 0u;
    uint local_15 = 0u;
    uint local_16 = 0u;
    uint local_17 = 0u;
    bool local_18 = false;
    uint local_19 = 0u;
    uint local_20 = 0u;
    uint local_21 = 0u;
    uint local_22 = 0u;
    uint local_23 = 0u;
    int1_ local_24 = int1_(0);
    int1_ local_25 = int1_(0);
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
    local = uint((base + 1u));
    uint _e28 = local;
    _group_0_binding_1_cs[_e28] = int1_(int(_e21));
    float1_ _e30 = return1_fzero();
    empty_real = _e30;
    float _e33 = empty_real.x;
    local_1 = uint((base + 2u));
    uint _e40 = local_1;
    _group_0_binding_1_cs[_e40] = int1_(int(_e33));
    int _e45 = _group_0_binding_0_cs[lane].x;
    uint1_ _e47 = return1_word(uint(_e45));
    word = _e47;
    uint _e50 = word.x;
    local_2 = uint((base + 3u));
    uint _e57 = local_2;
    _group_0_binding_1_cs[_e57] = int1_(int(_e50));
    float1_ _e59 = return1_real();
    real = _e59;
    float _e62 = real.x;
    local_3 = uint((base + 4u));
    uint _e69 = local_3;
    _group_0_binding_1_cs[_e69] = int1_(int(_e62));
    counter = 0u;
    early = false;
    local_10 = int1_(0);
    local_11 = 0;
    local_12 = int1_(0);
    local_13 = 0;
    local_14 = 0u;
    local_15 = 0u;
    local_16 = 0u;
    local_17 = 0u;
    local_18 = false;
    while(true) {
        early = ((lane & 1u) != 0u);
        bool _e98 = early;
        if (_e98) {
            uint _e99 = counter;
            local_19 = _e99;
            uint _e101 = local_19;
            local_14 = _e101;
            uint _e103 = local_14;
            counter = (_e103 + uint(1));
            uint _e107 = counter;
            local_20 = _e107;
            uint _e109 = local_20;
            local_15 = _e109;
            uint _e111 = local_15;
            local_11 = int(_e111);
            int _e114 = local_11;
            local_10.x = _e114;
            int1_ _e117 = local_10;
            local_5 = _e117;
            local_18 = true;
            break;
        }
        uint _e120 = counter;
        local_21 = _e120;
        uint _e122 = local_21;
        counter = (_e122 + 3u);
        uint _e125 = counter;
        local_22 = _e125;
        uint _e127 = local_22;
        local_16 = _e127;
        uint _e129 = local_16;
        counter = (_e129 + uint(1));
        uint _e133 = counter;
        local_23 = _e133;
        uint _e135 = local_23;
        local_17 = _e135;
        uint _e137 = local_17;
        local_13 = int(_e137);
        int _e140 = local_13;
        local_12.x = _e140;
        int1_ _e143 = local_12;
        local_5 = _e143;
        local_18 = true;
        break;
        break;
    }
    int1_ _e147 = local_5;
    local_4 = uint((base + 5u));
    uint _e152 = local_4;
    _group_0_binding_1_cs[_e152] = _e147;
    uint _e154 = counter;
    local_6 = uint((base + 6u));
    uint _e161 = local_6;
    _group_0_binding_1_cs[_e161] = int1_(int(_e154));
    int1_ _e164 = _group_0_binding_0_cs[lane];
    local_25 = _e164;
    int1_ _e166 = local_25;
    local_24 = _e166;
    int1_ _e168 = local_24;
    int1_ _e169 = return1_copy_int1_(_e168);
    local_7 = uint((base + 7u));
    uint _e174 = local_7;
    _group_0_binding_1_cs[_e174] = _e169;
    int _e178 = _group_0_binding_0_cs[lane].x;
    uint1_ _e182 = return1_word((uint(_e178) + 1u));
    uint1_ _e183 = return1_copy_uint1_(_e182);
    copied = _e183;
    uint _e186 = copied.x;
    local_8 = uint((base + 8u));
    uint _e193 = local_8;
    _group_0_binding_1_cs[_e193] = int1_(int(_e186));
    float1_ _e195 = real;
    float1_ _e196 = return1_real_copy(_e195);
    copied_real = _e196;
    float _e199 = copied_real.x;
    local_9 = uint((base + 9u));
    uint _e206 = local_9;
    _group_0_binding_1_cs[_e206] = int1_(int(_e199));
}

