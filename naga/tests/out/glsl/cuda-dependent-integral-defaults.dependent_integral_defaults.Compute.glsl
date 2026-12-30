#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

const int Initial_1 = 6;

layout(std430) buffer type_3_block_0Compute { uint _group_0_binding_0_cs[]; };

layout(std430) readonly buffer type_4_block_1Compute { int _group_0_binding_1_cs[]; };


uint chain_6_6u_6_() {
    return uint(6);
}

uint chain_7_7u_7_() {
    return uint(7);
}

int merged_8_8_() {
    return 8;
}

uint flag_0_false() {
    return uint(false);
}

uint flag_1_true() {
    return uint(true);
}

uint cross_u002d_1_7u() {
    return 7u;
}

uint wide_65535ULL_65535u() {
    return 65535u;
}

uint mixed_unsigned_4_4_() {
    return uint(4);
}

int mixed_int_9_9_() {
    return 9;
}

uint choose_3_3_unsigned(uint value) {
    return (value + uint(3));
}

void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    int Initial = 0;
    int state = 0;
    bool local = false;
    bool local_1 = false;
    int index = 0;
    int old = 0;
    int old_1 = 0;
    int old_2 = 0;
    int old_3 = 0;
    uint lane = threadIdx.x;
    uint base = (4u + (lane * 16u));
    Initial = 99;
    uint _e8 = chain_6_6u_6_();
    _group_0_binding_0_cs[base] = _e8;
    uint _e11 = chain_6_6u_6_();
    _group_0_binding_0_cs[uint((base + 1u))] = _e11;
    uint _e16 = chain_6_6u_6_();
    _group_0_binding_0_cs[uint((base + 2u))] = _e16;
    uint _e21 = chain_7_7u_7_();
    _group_0_binding_0_cs[uint((base + 3u))] = _e21;
    int _e26 = merged_8_8_();
    _group_0_binding_0_cs[uint((base + 4u))] = uint(_e26);
    uint _e32 = flag_0_false();
    _group_0_binding_0_cs[uint((base + 5u))] = _e32;
    uint _e37 = flag_1_true();
    _group_0_binding_0_cs[uint((base + 6u))] = _e37;
    uint _e42 = cross_u002d_1_7u();
    _group_0_binding_0_cs[uint((base + 7u))] = _e42;
    uint _e47 = wide_65535ULL_65535u();
    _group_0_binding_0_cs[uint((base + 8u))] = _e47;
    uint _e52 = mixed_unsigned_4_4_();
    _group_0_binding_0_cs[uint((base + 9u))] = _e52;
    int _e57 = mixed_int_9_9_();
    _group_0_binding_0_cs[uint((base + 10u))] = uint(_e57);
    uint _e64 = choose_3_3_unsigned(2u);
    _group_0_binding_0_cs[uint((base + 11u))] = _e64;
    state = (int(lane) + 1);
    old = 0;
    int _e75 = state;
    old = _e75;
    int _e77 = state;
    state = (_e77 + 2);
    int _e80 = old;
    _group_0_binding_0_cs[uint((base + 12u))] = uint(_e80);
    local = false;
    if (false) {
        old_1 = 0;
        int _e90 = state;
        old_1 = _e90;
        int _e92 = state;
        state = (_e92 + 99);
        int _e95 = old_1;
        local = (_e95 != 0);
    }
    local_1 = true;
    if (true) {
    } else {
        old_2 = 0;
        int _e102 = state;
        old_2 = _e102;
        int _e104 = state;
        state = (_e104 + 99);
        int _e107 = old_2;
        local_1 = (_e107 != 0);
    }
    old_3 = 0;
    int _e112 = state;
    old_3 = _e112;
    int _e114 = state;
    state = (_e114 + 3);
    int _e117 = state;
    _group_0_binding_0_cs[uint((base + 13u))] = uint(_e117);
    index = 0;
    int _e125 = index;
    index = (_e125 + 1);
    int _e131 = _group_0_binding_1_cs[uint(_e125)];
    uint _e133 = choose_3_3_unsigned(uint(_e131));
    _group_0_binding_0_cs[uint((base + 14u))] = _e133;
    int _e138 = index;
    _group_0_binding_0_cs[uint((base + 15u))] = uint(_e138);
}

