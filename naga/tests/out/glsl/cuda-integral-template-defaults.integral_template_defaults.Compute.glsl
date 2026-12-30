#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

const int N_1 = 4;

uvec3 threadIdx_1 = uvec3(0u);

layout(std430) buffer type_4_block_0Compute { uint _group_0_binding_0_cs[]; };

layout(std430) readonly buffer type_5_block_1Compute { int _group_0_binding_1_cs[]; };


int choose(int value) {
    return (value + 10);
}

int self_named_4_() {
    return 4;
}

int inherited_5_() {
    return 5;
}

int value_7_() {
    return 7;
}

int add_3_int(int value_1) {
    return (value_1 + 3);
}

uint add_7_unsigned(uint value_2) {
    return (value_2 + uint(7));
}

uint mixed_unsigned_5_() {
    return uint(5);
}

int mixed_int_8_() {
    return 8;
}

uint flags_true_4u() {
    return (uint(true) + 4u);
}

int cast_value_3_() {
    return 3;
}

int comma_value_2_() {
    return 2;
}

int shifted_4_() {
    return 4;
}

int choose_20_unsigned(uint value_3) {
    return (int(value_3) + 20);
}

int choose_20_int(int value_4) {
    return (value_4 + 20);
}

int skipped_thread_true() {
    return int(true);
}

int skipped_grid_false() {
    return int(false);
}

int skipped_call_true() {
    return int(true);
}

void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    int N = 0;
    int state = 0;
    bool local = false;
    bool local_1 = false;
    int index = 0;
    int old = 0;
    int old_1 = 0;
    int old_2 = 0;
    int old_3 = 0;
    int old_4 = 0;
    threadIdx_1 = threadIdx;
    uint lane = threadIdx.x;
    uint base = (4u + (lane * 24u));
    N = 99;
    int _e9 = self_named_4_();
    _group_0_binding_0_cs[base] = uint(_e9);
    int _e13 = inherited_5_();
    _group_0_binding_0_cs[uint((base + 1u))] = uint(_e13);
    int _e19 = value_7_();
    _group_0_binding_0_cs[uint((base + 2u))] = uint(_e19);
    int _e25 = value_7_();
    _group_0_binding_0_cs[uint((base + 3u))] = uint(_e25);
    int _e31 = value_7_();
    _group_0_binding_0_cs[uint((base + 4u))] = uint(_e31);
    int _e38 = add_3_int(2);
    _group_0_binding_0_cs[uint((base + 5u))] = uint(_e38);
    uint _e45 = add_7_unsigned(3u);
    _group_0_binding_0_cs[uint((base + 6u))] = _e45;
    uint _e50 = mixed_unsigned_5_();
    _group_0_binding_0_cs[uint((base + 7u))] = _e50;
    int _e55 = mixed_int_8_();
    _group_0_binding_0_cs[uint((base + 8u))] = uint(_e55);
    uint _e61 = flags_true_4u();
    _group_0_binding_0_cs[uint((base + 9u))] = _e61;
    int _e66 = cast_value_3_();
    _group_0_binding_0_cs[uint((base + 10u))] = uint(_e66);
    int _e72 = comma_value_2_();
    _group_0_binding_0_cs[uint((base + 11u))] = uint(_e72);
    int _e78 = shifted_4_();
    _group_0_binding_0_cs[uint((base + 12u))] = uint(_e78);
    int _e85 = choose(1);
    _group_0_binding_0_cs[uint((base + 13u))] = uint(_e85);
    int _e92 = choose_20_unsigned(1u);
    _group_0_binding_0_cs[uint((base + 14u))] = uint(_e92);
    int _e99 = choose_20_int(1);
    _group_0_binding_0_cs[uint((base + 15u))] = uint(_e99);
    state = (int(lane) + 1);
    old = 0;
    int _e111 = state;
    old = _e111;
    int _e113 = state;
    state = (_e113 + 2);
    int _e116 = old;
    _group_0_binding_0_cs[uint((base + 16u))] = uint(_e116);
    old_1 = 0;
    int _e124 = state;
    old_1 = _e124;
    int _e126 = state;
    state = (_e126 + 3);
    int _e129 = old_1;
    _group_0_binding_0_cs[uint((base + 17u))] = uint(_e129);
    local = false;
    if (false) {
        old_2 = 0;
        int _e139 = state;
        old_2 = _e139;
        int _e141 = state;
        state = (_e141 + 2);
        int _e144 = old_2;
        local = (_e144 != 0);
    }
    local_1 = true;
    if (true) {
    } else {
        old_3 = 0;
        int _e151 = state;
        old_3 = _e151;
        int _e153 = state;
        state = (_e153 + 2);
        int _e156 = old_3;
        local_1 = (_e156 != 0);
    }
    old_4 = 0;
    int _e161 = state;
    old_4 = _e161;
    int _e163 = state;
    state = (_e163 + 2);
    int _e166 = state;
    _group_0_binding_0_cs[uint((base + 18u))] = uint(_e166);
    int _e172 = skipped_thread_true();
    _group_0_binding_0_cs[uint((base + 19u))] = uint(_e172);
    int _e178 = skipped_grid_false();
    _group_0_binding_0_cs[uint((base + 20u))] = uint(_e178);
    int _e184 = skipped_call_true();
    _group_0_binding_0_cs[uint((base + 21u))] = uint(_e184);
    index = 0;
    int _e192 = index;
    index = (_e192 + 1);
    int _e198 = _group_0_binding_1_cs[uint(_e192)];
    int _e199 = add_3_int(_e198);
    _group_0_binding_0_cs[uint((base + 22u))] = uint(_e199);
    int _e205 = index;
    _group_0_binding_0_cs[uint((base + 23u))] = uint(_e205);
}

