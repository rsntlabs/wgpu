#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 64, local_size_y = 1, local_size_z = 1) in;

struct type_5 {
    uint value;
};
layout(std430) buffer type_4_block_0Compute { int _group_0_binding_0_cs[]; };

layout(std140) uniform type_5_block_1Compute { type_5 _group_0_binding_1_cs; };


float affine(float value_1, float scale, int offset) {
    float value_2 = 0.0;
    value_2 = value_1;
    float _e4 = value_2;
    value_2 = (_e4 * scale);
    float _e6 = value_2;
    return (_e6 + float(offset));
}

bool nonnegative(int value_3) {
    return (value_3 >= 0);
}

uint sum_steps(uint count, bool include_even) {
    uint total = 0u;
    uint i = 0u;
    bool local = false;
    total = 0u;
    {
        i = 0u;
        bool loop_init = true;
        while(true) {
            if (!loop_init) {
                uint _e18 = i;
                i = (_e18 + uint(1));
            }
            loop_init = false;
            uint _e6 = i;
            if ((_e6 < count)) {
            } else {
                break;
            }
            local = include_even;
            if (include_even) {
            } else {
                uint _e9 = i;
                local = ((_e9 - 2u * (_e9 / 2u)) != 0u);
            }
            bool _e14 = local;
            if (_e14) {
                uint _e15 = i;
                uint _e16 = total;
                total = (_e16 + _e15);
            }
        }
    }
    uint _e22 = total;
    return _e22;
}

int choose(int value_4) {
    bool _e1 = nonnegative(value_4);
    if (_e1) {
        float _e5 = affine(float(value_4), 2.0, 1);
        return int(_e5);
    }
    return -(value_4);
}

int pair(int a, int b) {
    return ((a * 10) + b);
}

void main() {
    uvec3 blockIdx = gl_WorkGroupID;
    uvec3 threadIdx = gl_LocalInvocationID;
    uint base = 0u;
    int value = 0;
    int argument = 0;
    uint n_1 = _group_0_binding_1_cs.value;
    uint i_1 = ((blockIdx.x * 64u) + threadIdx.x);
    if ((i_1 < n_1)) {
        base = (i_1 * 10u);
        value = (int(i_1) - 35);
        argument = 3;
        int _e20 = value;
        int _e21 = choose(_e20);
        uint _e22 = base;
        _group_0_binding_0_cs[_e22] = _e21;
        int _e25 = value;
        float _e29 = affine(float(_e25), 1.5, 2);
        uint _e30 = base;
        _group_0_binding_0_cs[uint((_e30 + 1u))] = int(_e29);
        uint _e39 = sum_steps(uint(5), true);
        uint _e40 = base;
        _group_0_binding_0_cs[uint((_e40 + 2u))] = int(_e39);
        uint _e50 = sum_steps(5u, (0 != 0));
        uint _e51 = base;
        _group_0_binding_0_cs[uint((_e51 + 3u))] = int(_e50);
        int _e57 = value;
        float _e63 = affine(float(_e57), float(2u), int(true));
        uint _e64 = base;
        _group_0_binding_0_cs[uint((_e64 + 4u))] = int(_e63);
        int _e70 = value;
        uint _e71 = base;
        _group_0_binding_0_cs[uint((_e71 + 5u))] = _e70;
        int _e76 = value;
        int _e77 = choose(_e76);
        int _e78 = value;
        int _e81 = choose((_e78 + 1));
        uint _e83 = base;
        _group_0_binding_0_cs[uint((_e83 + 6u))] = (_e77 + _e81);
        int _e88 = value;
        bool _e89 = nonnegative(_e88);
        uint _e90 = base;
        _group_0_binding_0_cs[uint((_e90 + 7u))] = int(_e89);
        int _e96 = argument;
        int _e97 = argument;
        argument = (_e97 + 1);
        int _e100 = pair(_e96, _e97);
        uint _e101 = base;
        _group_0_binding_0_cs[uint((_e101 + 8u))] = _e100;
        int _e106 = argument;
        uint _e107 = base;
        _group_0_binding_0_cs[uint((_e107 + 9u))] = _e106;
    }
}

