#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct type_5 {
    uint value;
};
layout(std430) buffer type_4_block_0Compute { int _group_0_binding_0_cs[][2]; };

layout(std140) uniform type_5_block_1Compute { type_5 _group_0_binding_1_cs; };


void main() {
    uvec3 blockIdx = gl_WorkGroupID;
    uvec3 threadIdx = gl_LocalInvocationID;
    int signed_value = 0;
    uint unsigned_value = 0u;
    uint stamp = 0u;
    uint count_2 = _group_0_binding_1_cs.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_2)) {
        return;
    }
    uint base = (1u + (lane * 4u));
    _group_0_binding_0_cs[base][uint(0)] = 3;
    _group_0_binding_0_cs[base][uint(1)] = 7;
    signed_value = 0;
    unsigned_value = 0u;
    signed_value = -3;
    unsigned_value = 11u;
    int _e32 = signed_value;
    _group_0_binding_0_cs[uint((base + 1u))][uint(0)] = (_e32 + 5);
    uint _e42 = unsigned_value;
    _group_0_binding_0_cs[uint((base + 1u))][uint(1)] = int(_e42);
    stamp = (lane + 1u);
    uint _e54 = stamp;
    stamp = (_e54 * 4u);
    uint _e57 = stamp;
    uint _e61 = stamp;
    stamp = (_e61 + uint(1));
    _group_0_binding_0_cs[uint((base + 2u))][uint((_e61 & 1u))] = int(_e57);
    uint _e71 = stamp;
    _group_0_binding_0_cs[uint((base + 2u))][uint(1)] = int(_e71);
}

