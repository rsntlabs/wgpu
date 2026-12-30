#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 64, local_size_y = 1, local_size_z = 1) in;

struct type_5 {
    uint value;
};
layout(std430) buffer type_4_block_0Compute { int _group_0_binding_0_cs[]; };

layout(std140) uniform type_5_block_1Compute { type_5 _group_0_binding_1_cs; };


int next_value(int value_1) {
    return (value_1 + 1);
}

void consume(bool stop, int value_2, uint count, float scale) {
    int value_3 = 0;
    value_3 = value_2;
    int _e5 = value_3;
    value_3 = int((uint(_e5) + count));
    if (stop) {
        return;
    }
    int _e9 = value_3;
    value_3 = int((float(_e9) * scale));
    return;
}

void forward(bool stop_1, int value_4) {
    int _e2 = next_value(value_4);
    consume(stop_1, _e2, 2u, 0.5);
    return;
}

void main() {
    uvec3 blockIdx = gl_WorkGroupID;
    uvec3 threadIdx = gl_LocalInvocationID;
    uint base = 0u;
    int value = 0;
    int iterations = 0;
    uint n_1 = _group_0_binding_1_cs.value;
    uint i = ((blockIdx.x * 64u) + threadIdx.x);
    if ((i < n_1)) {
        base = (i * 6u);
        value = 2;
        int _e16 = value;
        value = (_e16 + 1);
        consume(false, _e16, 1u, 1.5);
        int _e22 = value;
        uint _e23 = base;
        _group_0_binding_0_cs[_e23] = _e22;
        int _e26 = value;
        value = (_e26 + 1);
        int _e29 = next_value(_e26);
        consume(true, _e29, 2u, 0.5);
        int _e33 = value;
        uint _e34 = base;
        _group_0_binding_0_cs[uint((_e34 + 1u))] = _e33;
        int _e43 = value;
        value = (_e43 + 1);
        forward(((i - 2u * (i / 2u)) == 0u), _e43);
        int _e46 = value;
        uint _e47 = base;
        _group_0_binding_0_cs[uint((_e47 + 2u))] = _e46;
        iterations = 0;
        {
            int _e57 = value;
            value = (_e57 + 1);
            consume((0 != 0), _e57, uint(0), float(1u));
            bool loop_init = true;
            while(true) {
                if (!loop_init) {
                    int _e73 = value;
                    value = (_e73 + 1);
                    int _e76 = value;
                    consume(false, _e76, 0u, 1.0);
                }
                loop_init = false;
                int _e64 = iterations;
                if ((_e64 < 3)) {
                } else {
                    break;
                }
                int _e67 = iterations;
                iterations = (_e67 + 1);
                int _e70 = iterations;
                if ((_e70 == 1)) {
                    continue;
                }
            }
        }
        int _e80 = value;
        uint _e81 = base;
        _group_0_binding_0_cs[uint((_e81 + 3u))] = _e80;
        int _e86 = iterations;
        uint _e87 = base;
        _group_0_binding_0_cs[uint((_e87 + 4u))] = _e86;
        int _e92 = value;
        int _e93 = next_value(_e92);
        uint _e94 = base;
        _group_0_binding_0_cs[uint((_e94 + 5u))] = _e93;
    }
}

