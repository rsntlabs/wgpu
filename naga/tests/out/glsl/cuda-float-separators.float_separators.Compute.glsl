#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 64, local_size_y = 1, local_size_z = 1) in;

struct type_3 {
    uint value;
};
layout(std430) buffer type_1_block_0Compute { float _group_0_binding_0_cs[]; };

layout(std430) readonly buffer type_1_block_1Compute { float _group_0_binding_1_cs[]; };

layout(std140) uniform type_3_block_2Compute { type_3 _group_0_binding_2_cs; };


void main() {
    uvec3 blockIdx = gl_WorkGroupID;
    uvec3 threadIdx = gl_LocalInvocationID;
    uint base = 0u;
    uint n_1 = _group_0_binding_2_cs.value;
    uint i = ((blockIdx.x * 64u) + threadIdx.x);
    if ((i < n_1)) {
        base = (i * 12u);
        uint _e14 = base;
        _group_0_binding_0_cs[_e14] = 1024.5;
        uint _e18 = base;
        _group_0_binding_0_cs[uint((_e18 + 1u))] = 0.125;
        uint _e24 = base;
        _group_0_binding_0_cs[uint((_e24 + 2u))] = 12.0;
        uint _e30 = base;
        _group_0_binding_0_cs[uint((_e30 + 3u))] = 25.0;
        uint _e36 = base;
        _group_0_binding_0_cs[uint((_e36 + 4u))] = 0.5;
        uint _e42 = base;
        _group_0_binding_0_cs[uint((_e42 + 5u))] = 6.25;
        uint _e50 = base;
        _group_0_binding_0_cs[uint((_e50 + 6u))] = -(1024.5);
        uint _e55 = base;
        _group_0_binding_0_cs[uint((_e55 + 7u))] = 0.125;
        uint _e61 = base;
        _group_0_binding_0_cs[uint((_e61 + 8u))] = 3.1415927;
        uint _e67 = base;
        _group_0_binding_0_cs[uint((_e67 + 9u))] = 1.0;
        uint _e73 = base;
        _group_0_binding_0_cs[uint((_e73 + 10u))] = 1.0000002;
        float _e81 = _group_0_binding_1_cs[i];
        uint _e86 = base;
        _group_0_binding_0_cs[uint((_e86 + 11u))] = ((_e81 * 0.25) + 10.0);
    }
}

