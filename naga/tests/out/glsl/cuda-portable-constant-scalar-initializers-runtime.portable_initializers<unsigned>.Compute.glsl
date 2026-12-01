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
    int size_1 = 0;
    uint direct_1 = 0u;
    int signed_value_1 = 0;
    uint unsigned_value_1 = 0u;
    uint local_6 = 0u;
    int flag_1 = 0;
    uint local_7 = 0u;
    uint local_8 = 0u;
    uint stamp_1 = 0u;
    uint sequence_1 = 0u;
    uint local_9 = 0u;
    uint local_10 = 0u;
    uint local_11 = 0u;
    uint count_2 = _group_0_binding_1_cs.value;
    uint lane = ((blockIdx_1.x * 4u) + threadIdx_1.x);
    if ((lane >= count_2)) {
        return;
    }
    uint base = (1u + (lane * 4u));
    size_1 = 3;
    direct_1 = 7u;
    int _e19 = size_1;
    _group_0_binding_0_cs[base][uint(0)] = uint(_e19);
    uint _e26 = direct_1;
    _group_0_binding_0_cs[base][uint(1)] = _e26;
    signed_value_1 = -3;
    unsigned_value_1 = 11u;
    int _e35 = signed_value_1;
    local_6 = uint((base + 1u));
    uint _e45 = local_6;
    _group_0_binding_0_cs[_e45][uint(0)] = uint((_e35 + 5));
    flag_1 = 1;
    int _e50 = flag_1;
    if ((_e50 != 0)) {
        uint _e53 = unsigned_value_1;
        int _e54 = flag_1;
        local_7 = uint((base + 1u));
        local_8 = uint(1);
        uint _e64 = local_7;
        local_11 = _e64;
        uint _e66 = local_11;
        uint _e68 = local_8;
        _group_0_binding_0_cs[_e66][_e68] = (_e53 + uint(_e54));
    }
    stamp_1 = (lane + 1u);
    uint _e73 = stamp_1;
    stamp_1 = (_e73 * 4u);
    sequence_1 = 20u;
    uint _e78 = sequence_1;
    uint _e79 = stamp_1;
    local_9 = uint((base + 2u));
    uint _e87 = local_9;
    _group_0_binding_0_cs[_e87][uint(0)] = (_e78 + _e79);
    uint _e90 = stamp_1;
    local_10 = uint((base + 2u));
    uint _e97 = local_10;
    _group_0_binding_0_cs[_e97][uint(1)] = _e90;
}

