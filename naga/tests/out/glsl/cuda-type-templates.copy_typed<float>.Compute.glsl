#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct type_3 {
    uint value;
};
layout(std430) buffer type_5_block_0Compute { float _group_0_binding_0_cs[]; };

layout(std430) readonly buffer type_5_block_1Compute { float _group_0_binding_1_cs[]; };

layout(std140) uniform type_3_block_2Compute { type_3 _group_0_binding_2_cs; };


uint copied_unsigned(uint value) {
    return value;
}

float copied_float(float value_1) {
    return value_1;
}

void main() {
    uvec3 blockIdx_1 = gl_WorkGroupID;
    uvec3 threadIdx_1 = gl_LocalInvocationID;
    uint count_2 = _group_0_binding_2_cs.value;
    uint index = ((blockIdx_1.x * 4u) + threadIdx_1.x);
    if ((index < count_2)) {
        float _e13 = _group_0_binding_1_cs[index];
        float _e14 = copied_float(_e13);
        _group_0_binding_0_cs[index] = _e14;
    }
}

