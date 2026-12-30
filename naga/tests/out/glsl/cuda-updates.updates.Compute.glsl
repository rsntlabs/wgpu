#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 1, local_size_y = 1, local_size_z = 1) in;

struct type_2 {
    int value;
};
layout(std430) buffer type_1_block_0Compute { int _group_0_binding_0_cs[]; };

layout(std140) uniform type_2_block_1Compute { type_2 _group_0_binding_1_cs; };


void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    int value = 0;
    int _e3 = _group_0_binding_1_cs.value;
    value = _e3;
    int previous = value;
    value = (previous + 1);
    uint _e9 = uint(threadIdx.x);
    int _e12 = _group_0_binding_0_cs[_e9];
    _group_0_binding_0_cs[_e9] = (_e12 + previous);
    int _e15 = value;
    value = (_e15 + 1);
    int _e18 = value;
    _group_0_binding_0_cs[uint(threadIdx.x)] = _e18;
}

