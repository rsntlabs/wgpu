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


int step_(int value_1) {
    int value_2 = 0;
    value_2 = value_1;
    int _e3 = value_2;
    value_2 = (_e3 + 3);
    int _e5 = value_2;
    return _e5;
}

int doubled(int value_3) {
    int _e1 = step_(value_3);
    return (_e1 * 2);
}

uint advance(uint value_4) {
    return (value_4 + 5u);
}

uint retreat(uint value_5) {
    return (value_5 - 2u);
}

float scale(float value_6, int bias) {
    return ((value_6 * 2.0) + float(bias));
}

bool same(int left, int right) {
    return (left == right);
}

void consume(bool stop, int value_7) {
    int value_8 = 0;
    value_8 = value_7;
    if (stop) {
        return;
    }
    int _e3 = value_8;
    int _e4 = doubled(_e3);
    value_8 = _e4;
    return;
}

void forward(bool stop_1, int value_9) {
    int _e2 = step_(value_9);
    consume(stop_1, _e2);
    return;
}

int device_only(int value_10) {
    int _e1 = step_(value_10);
    return (_e1 + 1);
}

void main() {
    uvec3 blockIdx = gl_WorkGroupID;
    uvec3 threadIdx = gl_LocalInvocationID;
    uint base = 0u;
    int value = 0;
    uint n_1 = _group_0_binding_2_cs.value;
    uint i = ((blockIdx.x * 64u) + threadIdx.x);
    if ((i < n_1)) {
        base = (i * 12u);
        int _e16 = _group_0_binding_1_cs[i];
        value = _e16;
        int _e18 = value;
        int _e19 = step_(_e18);
        uint _e20 = base;
        _group_0_binding_0_cs[_e20] = _e19;
        int _e23 = value;
        uint _e24 = base;
        _group_0_binding_0_cs[uint((_e24 + 1u))] = _e23;
        int _e29 = value;
        int _e30 = doubled(_e29);
        uint _e31 = base;
        _group_0_binding_0_cs[uint((_e31 + 2u))] = _e30;
        int _e36 = value;
        uint _e38 = advance(uint(_e36));
        uint _e39 = base;
        _group_0_binding_0_cs[uint((_e39 + 3u))] = int(_e38);
        int _e45 = value;
        uint _e47 = retreat(uint(_e45));
        uint _e48 = base;
        _group_0_binding_0_cs[uint((_e48 + 4u))] = int(_e47);
        int _e54 = value;
        float _e57 = scale(float(_e54), 4);
        uint _e58 = base;
        _group_0_binding_0_cs[uint((_e58 + 5u))] = int(_e57);
        int _e64 = value;
        int _e66 = _group_0_binding_1_cs[i];
        bool _e67 = same(_e64, _e66);
        uint _e68 = base;
        _group_0_binding_0_cs[uint((_e68 + 6u))] = int(_e67);
        int _e78 = value;
        value = (_e78 + 1);
        consume(((i - 2u * (i / 2u)) == 0u), _e78);
        int _e81 = value;
        uint _e82 = base;
        _group_0_binding_0_cs[uint((_e82 + 7u))] = _e81;
        int _e91 = value;
        value = (_e91 + 1);
        forward(((i - 2u * (i / 2u)) != 0u), _e91);
        int _e94 = value;
        uint _e95 = base;
        _group_0_binding_0_cs[uint((_e95 + 8u))] = _e94;
        int _e100 = value;
        int _e102 = _group_0_binding_1_cs[i];
        bool _e103 = same(_e100, _e102);
        uint _e104 = base;
        _group_0_binding_0_cs[uint((_e104 + 9u))] = int(_e103);
        int _e110 = value;
        int _e111 = step_(_e110);
        int _e112 = device_only(_e111);
        uint _e113 = base;
        _group_0_binding_0_cs[uint((_e113 + 10u))] = _e112;
        int _e118 = value;
        uint _e119 = base;
        _group_0_binding_0_cs[uint((_e119 + 11u))] = _e118;
    }
}

