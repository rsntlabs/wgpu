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


int increment(int value_1) {
    int value_2 = 0;
    value_2 = value_1;
    int _e3 = value_2;
    value_2 = (_e3 + 2);
    int _e5 = value_2;
    return _e5;
}

int twice(int value_3) {
    int _e1 = increment(value_3);
    return (_e1 * 2);
}

int advance(int value_4) {
    int _e1 = twice(value_4);
    return (_e1 + 1);
}

int retreat(int value_5) {
    return (value_5 - 3);
}

float scaled(float value_6) {
    return ((value_6 * 1.5) + 0.5);
}

bool differs(int value_7, int other) {
    return (value_7 != other);
}

void consume(bool stop, int value_8) {
    int value_9 = 0;
    value_9 = value_8;
    if (stop) {
        return;
    }
    int _e3 = value_9;
    int _e4 = advance(_e3);
    value_9 = _e4;
    return;
}

void forward(bool stop_1, int value_10) {
    int _e2 = retreat(value_10);
    consume(stop_1, _e2);
    return;
}

uint plus_one(uint value_11) {
    return (value_11 + 1u);
}

void main() {
    uvec3 blockIdx = gl_WorkGroupID;
    uvec3 threadIdx = gl_LocalInvocationID;
    uint base = 0u;
    int value = 0;
    bool choose = false;
    int effect = 0;
    uint n_1 = _group_0_binding_2_cs.value;
    uint i = ((blockIdx.x * 64u) + threadIdx.x);
    if ((i < n_1)) {
        base = (i * 12u);
        int _e16 = _group_0_binding_1_cs[i];
        value = _e16;
        choose = ((i - 2u * (i / 2u)) == 0u);
        int _e23 = value;
        int _e24 = increment(_e23);
        uint _e25 = base;
        _group_0_binding_0_cs[_e25] = _e24;
        int _e28 = value;
        int _e29 = twice(_e28);
        uint _e30 = base;
        _group_0_binding_0_cs[uint((_e30 + 1u))] = _e29;
        int _e35 = value;
        int _e36 = advance(_e35);
        uint _e37 = base;
        _group_0_binding_0_cs[uint((_e37 + 2u))] = _e36;
        int _e42 = value;
        int _e43 = retreat(_e42);
        uint _e44 = base;
        _group_0_binding_0_cs[uint((_e44 + 3u))] = _e43;
        int _e49 = value;
        float _e51 = scaled(float(_e49));
        uint _e52 = base;
        _group_0_binding_0_cs[uint((_e52 + 4u))] = int(_e51);
        int _e58 = value;
        int _e60 = _group_0_binding_1_cs[i];
        bool _e61 = differs(_e58, _e60);
        uint _e62 = base;
        _group_0_binding_0_cs[uint((_e62 + 5u))] = int(_e61);
        int _e68 = value;
        effect = _e68;
        bool _e70 = choose;
        int _e71 = effect;
        effect = (_e71 + 1);
        consume(_e70, _e71);
        int _e74 = effect;
        uint _e75 = base;
        _group_0_binding_0_cs[uint((_e75 + 6u))] = _e74;
        bool _e80 = choose;
        int _e82 = effect;
        effect = (_e82 + 1);
        forward(!(_e80), _e82);
        int _e85 = effect;
        uint _e86 = base;
        _group_0_binding_0_cs[uint((_e86 + 7u))] = _e85;
        int _e91 = effect;
        int _e92 = advance(_e91);
        uint _e93 = base;
        _group_0_binding_0_cs[uint((_e93 + 8u))] = _e92;
        int _e98 = effect;
        uint _e102 = plus_one(uint((_e98 + 16)));
        uint _e103 = base;
        _group_0_binding_0_cs[uint((_e103 + 9u))] = int(_e102);
        int _e109 = effect;
        int _e111 = _group_0_binding_1_cs[i];
        bool _e112 = differs(_e109, _e111);
        uint _e113 = base;
        _group_0_binding_0_cs[uint((_e113 + 10u))] = int(_e112);
        int _e119 = effect;
        uint _e120 = base;
        _group_0_binding_0_cs[uint((_e120 + 11u))] = _e119;
    }
}

