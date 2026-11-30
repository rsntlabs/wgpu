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
    uint local_5 = 0u;
    uint local_6 = 0u;
    uint stamp_1 = 0u;
    uint local_7 = 0u;
    uint local_8 = 0u;
    uint local_9 = 0u;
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
    local_5 = uint((base + 1u));
    uint _e42 = local_5;
    _group_0_binding_0_cs[_e42][uint(0)] = uint((_e32 + 5));
    uint _e45 = unsigned_value_1;
    local_6 = uint((base + 1u));
    uint _e52 = local_6;
    _group_0_binding_0_cs[_e52][uint(1)] = _e45;
    stamp_1 = (lane + 1u);
    uint _e58 = stamp_1;
    stamp_1 = (_e58 * 4u);
    uint _e61 = stamp_1;
    local_7 = uint((base + 2u));
    uint _e66 = stamp_1;
    stamp_1 = (_e66 + uint(1));
    local_8 = uint((_e66 & 1u));
    uint _e74 = local_7;
    uint _e76 = local_8;
    _group_0_binding_0_cs[_e74][_e76] = _e61;
    uint _e78 = stamp_1;
    local_9 = uint((base + 2u));
    uint _e85 = local_9;
    _group_0_binding_0_cs[_e85][uint(1)] = _e78;
}

