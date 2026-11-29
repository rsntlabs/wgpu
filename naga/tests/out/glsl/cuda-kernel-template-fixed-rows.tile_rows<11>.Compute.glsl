#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct type_6 {
    uint value;
};
layout(std430) readonly buffer type_4_block_0Compute { int _group_0_binding_0_cs[][3]; };

layout(std430) buffer type_5_block_1Compute { int _group_0_binding_1_cs[][2]; };

layout(std140) uniform type_6_block_2Compute { type_6 _group_0_binding_2_cs; };


void main() {
    uvec3 blockIdx_1 = gl_WorkGroupID;
    uvec3 threadIdx_1 = gl_LocalInvocationID;
    uint count_2 = _group_0_binding_2_cs.value;
    uint lane = ((blockIdx_1.x * 4u) + threadIdx_1.x);
    if ((lane >= count_2)) {
        return;
    }
    uint row = (1u + (lane * 2u));
    int _e20 = _group_0_binding_0_cs[lane][uint(2)];
    _group_0_binding_1_cs[row][uint(0)] = (_e20 + 11);
    int _e32 = _group_0_binding_0_cs[lane][uint(0)];
    _group_0_binding_1_cs[row][uint(1)] = _e32;
}

