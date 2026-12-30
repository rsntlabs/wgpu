#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 64, local_size_y = 1, local_size_z = 1) in;

struct type_5 {
    uint value;
};
layout(std430) buffer type_4_block_0Compute { int _group_0_binding_0_cs[]; };

layout(std430) readonly buffer type_4_block_1Compute { int _group_0_binding_1_cs[]; };

layout(std140) uniform type_5_block_2Compute { type_5 _group_0_binding_2_cs; };


bool classify(bool value_1) {
    return !(value_1);
}

int classify_1(int value_2) {
    return (value_2 + 10);
}

uint classify_2(uint value_3) {
    return (value_3 + 20u);
}

float classify_3(float value_4) {
    return ((value_4 * 1.5) + 0.5);
}

int rank(int left, float right) {
    return ((left * 10) + int(right));
}

int rank_1(float left_1, int right_1) {
    return ((100 + (int(left_1) * 10)) + right_1);
}

int pair(float left_2, int right_2) {
    return ((int(left_2) * 10) + right_2);
}

int promote(uint left_3, float right_3) {
    return ((200 + int(left_3)) + int(right_3));
}

void touch(bool stop, int value_5) {
    int value_6 = 0;
    value_6 = value_5;
    if (stop) {
        return;
    }
    int _e3 = value_6;
    int _e4 = classify_1(_e3);
    value_6 = _e4;
    return;
}

int touch_1(int value_7) {
    int _e1 = classify_1(value_7);
    return (_e1 + 3);
}

int stage(int value_8) {
    return (value_8 + 2);
}

int frozen(float value_9) {
    int _e2 = stage(int(value_9));
    return _e2;
}

int stage_1(float value_10) {
    return (int(value_10) + 100);
}

void main() {
    uvec3 blockIdx = gl_WorkGroupID;
    uvec3 threadIdx = gl_LocalInvocationID;
    uint base = 0u;
    int value = 0;
    bool choose = false;
    int effect = 0;
    int nested = 0;
    int argument = 0;
    int captured = 0;
    uint n_1 = _group_0_binding_2_cs.value;
    uint i = ((blockIdx.x * 64u) + threadIdx.x);
    if ((i < n_1)) {
        base = (i * 13u);
        int _e16 = _group_0_binding_1_cs[i];
        value = _e16;
        choose = ((i - 2u * (i / 2u)) == 0u);
        bool _e23 = choose;
        bool _e24 = classify(_e23);
        uint _e25 = base;
        _group_0_binding_0_cs[_e25] = int(_e24);
        int _e29 = value;
        int _e30 = classify_1(_e29);
        uint _e31 = base;
        _group_0_binding_0_cs[uint((_e31 + 1u))] = _e30;
        int _e36 = value;
        uint _e40 = classify_2(uint((_e36 + 16)));
        uint _e41 = base;
        _group_0_binding_0_cs[uint((_e41 + 2u))] = int(_e40);
        int _e47 = value;
        float _e49 = classify_3(float(_e47));
        uint _e50 = base;
        _group_0_binding_0_cs[uint((_e50 + 3u))] = int(_e49);
        bool _e56 = choose;
        int _e57 = value;
        int _e62 = rank(int(_e56), (float(_e57) + 0.5));
        uint _e63 = base;
        _group_0_binding_0_cs[uint((_e63 + 4u))] = _e62;
        int _e68 = value;
        bool _e72 = choose;
        int _e74 = rank_1((float(_e68) + 0.5), int(_e72));
        uint _e75 = base;
        _group_0_binding_0_cs[uint((_e75 + 5u))] = _e74;
        int _e80 = value;
        int _e84 = value;
        int _e86 = promote(uint((_e80 + 16)), float(_e84));
        uint _e87 = base;
        _group_0_binding_0_cs[uint((_e87 + 6u))] = _e86;
        int _e92 = value;
        effect = _e92;
        bool _e94 = choose;
        int _e95 = effect;
        effect = (_e95 + 1);
        touch(_e94, _e95);
        int _e98 = effect;
        uint _e99 = base;
        _group_0_binding_0_cs[uint((_e99 + 7u))] = _e98;
        int _e104 = effect;
        int _e105 = touch_1(_e104);
        uint _e106 = base;
        _group_0_binding_0_cs[uint((_e106 + 8u))] = _e105;
        int _e111 = value;
        int _e115 = frozen((float(_e111) + 0.75));
        uint _e116 = base;
        _group_0_binding_0_cs[uint((_e116 + 9u))] = _e115;
        int _e121 = value;
        int _e125 = stage_1((float(_e121) + 0.75));
        uint _e126 = base;
        _group_0_binding_0_cs[uint((_e126 + 10u))] = _e125;
        int _e131 = effect;
        effect = (_e131 + 1);
        int _e134 = classify_1(_e131);
        int _e135 = touch_1(_e134);
        nested = _e135;
        int _e137 = nested;
        int _e140 = effect;
        uint _e142 = base;
        _group_0_binding_0_cs[uint((_e142 + 11u))] = ((_e137 * 10) + _e140);
        int _e147 = value;
        argument = (_e147 + 8);
        int _e151 = argument;
        int _e152 = argument;
        argument = (_e152 + 1);
        int _e156 = pair(float(_e151), _e152);
        captured = _e156;
        int _e158 = captured;
        int _e161 = argument;
        uint _e163 = base;
        _group_0_binding_0_cs[uint((_e163 + 12u))] = ((_e158 * 100) + _e161);
    }
}

