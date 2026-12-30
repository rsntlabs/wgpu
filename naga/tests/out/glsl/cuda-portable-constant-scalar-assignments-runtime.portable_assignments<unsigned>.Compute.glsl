#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct type_5 {
    uint value;
};
layout(std430) buffer type_7_block_0Compute { uint _group_0_binding_0_cs[][2]; };

layout(std140) uniform type_5_block_1Compute { type_5 _group_0_binding_1_cs; };


void main() {
    uvec3 blockIdx_1 = gl_WorkGroupID;
    uvec3 threadIdx_1 = gl_LocalInvocationID;
    int signed_value_1 = 0;
    uint unsigned_value_1 = 0u;
    uint stamp_1 = 0u;
    uint count_2 = _group_0_binding_1_cs.value;
    uint lane = ((blockIdx_1.x * 4u) + threadIdx_1.x);
    if ((lane >= count_2)) {
        return;
    }
    uint base = (1u + (lane * 4u));
    _group_0_binding_0_cs[base][uint(0)] = 3u;
    _group_0_binding_0_cs[base][uint(1)] = 7u;
    signed_value_1 = 0;
    unsigned_value_1 = 0u;
    signed_value_1 = -3;
    unsigned_value_1 = 11u;
    int _e32 = signed_value_1;
    _group_0_binding_0_cs[uint((base + 1u))][uint(0)] = uint((_e32 + 5));
    uint _e43 = unsigned_value_1;
    _group_0_binding_0_cs[uint((base + 1u))][uint(1)] = _e43;
    stamp_1 = (lane + 1u);
    uint _e54 = stamp_1;
    stamp_1 = (_e54 * 4u);
    uint _e57 = stamp_1;
    uint _e61 = stamp_1;
    stamp_1 = (_e61 + uint(1));
    _group_0_binding_0_cs[uint((base + 2u))][uint((_e61 & 1u))] = _e57;
    uint _e70 = stamp_1;
    _group_0_binding_0_cs[uint((base + 2u))][uint(1)] = _e70;
}

