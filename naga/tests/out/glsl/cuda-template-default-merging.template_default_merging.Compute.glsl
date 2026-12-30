#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

const int Count_1 = 5;

layout(std430) buffer type_2_block_0Compute { uint _group_0_binding_0_cs[]; };

layout(std430) readonly buffer type_3_block_1Compute { int _group_0_binding_1_cs[]; };


int kind(uint value_6) {
    return 2;
}

uint value_unsigned_5_() {
    return uint(5);
}

uint self_named_unsigned() {
    return uint(9);
}

int choose_3_(int value_7) {
    return (3 + value_7);
}

int choose_5_(uint value_8) {
    return ((20 + 5) + int(value_8));
}

int choose_7_(int value_9) {
    return (7 + value_9);
}

uint caller_1_() {
    uint _e0 = value_unsigned_5_();
    return _e0;
}

void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    int Count = 0;
    int state = 0;
    bool local = false;
    bool local_1 = false;
    int index = 0;
    int value = 0;
    int old = 0;
    uint value_1 = 0u;
    int old_1 = 0;
    int value_2 = 0;
    int old_2 = 0;
    int value_3 = 0;
    int old_3 = 0;
    int value_4 = 0;
    int old_4 = 0;
    int value_5 = 0;
    int old_5 = 0;
    uint lane = threadIdx.x;
    uint base = (4u + (lane * 16u));
    Count = 99;
    uint _e8 = value_unsigned_5_();
    _group_0_binding_0_cs[base] = _e8;
    uint _e11 = value_unsigned_5_();
    _group_0_binding_0_cs[uint((base + 1u))] = _e11;
    uint _e16 = value_unsigned_5_();
    _group_0_binding_0_cs[uint((base + 2u))] = _e16;
    uint _e21 = value_unsigned_5_();
    _group_0_binding_0_cs[uint((base + 3u))] = _e21;
    uint _e26 = self_named_unsigned();
    _group_0_binding_0_cs[uint((base + 4u))] = _e26;
    uint _e31 = value_unsigned_5_();
    int _e32 = kind(_e31);
    _group_0_binding_0_cs[uint((base + 5u))] = uint(_e32);
    int _e39 = choose_3_(1);
    _group_0_binding_0_cs[uint((base + 6u))] = uint(_e39);
    int _e46 = choose_5_(1u);
    _group_0_binding_0_cs[uint((base + 7u))] = uint(_e46);
    int _e53 = choose_7_(1);
    _group_0_binding_0_cs[uint((base + 8u))] = uint(_e53);
    uint _e59 = caller_1_();
    _group_0_binding_0_cs[uint((base + 9u))] = _e59;
    state = (int(lane) + 1);
    value = 0;
    old = 0;
    value = 1;
    int _e74 = state;
    old = _e74;
    int _e76 = value;
    int _e79 = state;
    state = (_e79 + (2 + _e76));
    int _e81 = old;
    _group_0_binding_0_cs[uint((base + 10u))] = uint(_e81);
    value_1 = 0u;
    old_1 = 0;
    value_1 = 2u;
    int _e93 = state;
    old_1 = _e93;
    uint _e95 = value_1;
    int _e99 = state;
    state = (_e99 + (3 + int(_e95)));
    int _e101 = old_1;
    _group_0_binding_0_cs[uint((base + 11u))] = uint(_e101);
    local = false;
    if (false) {
        value_2 = 0;
        old_2 = 0;
        value_2 = 9;
        int _e115 = state;
        old_2 = _e115;
        int _e117 = value_2;
        int _e120 = state;
        state = (_e120 + (2 + _e117));
        int _e122 = old_2;
        local = (_e122 != 0);
    }
    local_1 = true;
    if (true) {
    } else {
        value_3 = 0;
        old_3 = 0;
        value_3 = 9;
        int _e133 = state;
        old_3 = _e133;
        int _e135 = value_3;
        int _e138 = state;
        state = (_e138 + (2 + _e135));
        int _e140 = old_3;
        local_1 = (_e140 != 0);
    }
    value_4 = 0;
    old_4 = 0;
    value_4 = 0;
    int _e149 = state;
    old_4 = _e149;
    int _e151 = value_4;
    int _e154 = state;
    state = (_e154 + (2 + _e151));
    int _e156 = state;
    _group_0_binding_0_cs[uint((base + 12u))] = uint(_e156);
    index = 0;
    int _e164 = index;
    index = (_e164 + 1);
    int _e170 = _group_0_binding_1_cs[uint(_e164)];
    value_5 = 0;
    old_5 = 0;
    value_5 = _e170;
    int _e176 = state;
    old_5 = _e176;
    int _e178 = value_5;
    int _e181 = state;
    state = (_e181 + (2 + _e178));
    int _e183 = old_5;
    _group_0_binding_0_cs[uint((base + 13u))] = uint(_e183);
    int _e189 = state;
    _group_0_binding_0_cs[uint((base + 14u))] = uint(_e189);
    int _e195 = index;
    _group_0_binding_0_cs[uint((base + 15u))] = uint(_e195);
}

