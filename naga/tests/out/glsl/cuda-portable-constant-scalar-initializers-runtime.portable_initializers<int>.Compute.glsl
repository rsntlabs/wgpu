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
    int size = 0;
    uint direct = 0u;
    int signed_value = 0;
    uint unsigned_value = 0u;
    int flag = 0;
    uint local = 0u;
    uint stamp = 0u;
    uint sequence = 0u;
    uint count_2 = _group_0_binding_1_cs.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_2)) {
        return;
    }
    uint base = (1u + (lane * 4u));
    size = 3;
    direct = 7u;
    int _e19 = size;
    _group_0_binding_0_cs[base][uint(0)] = _e19;
    uint _e25 = direct;
    _group_0_binding_0_cs[base][uint(1)] = int(_e25);
    signed_value = -3;
    unsigned_value = 11u;
    int _e35 = signed_value;
    _group_0_binding_0_cs[uint((base + 1u))][uint(0)] = (_e35 + 5);
    flag = 1;
    int _e47 = flag;
    if ((_e47 != 0)) {
        uint _e50 = unsigned_value;
        int _e51 = flag;
        local = uint(1);
        uint _e62 = local;
        _group_0_binding_0_cs[uint((base + 1u))][_e62] = int((_e50 + uint(_e51)));
    }
    stamp = (lane + 1u);
    uint _e67 = stamp;
    stamp = (_e67 * 4u);
    sequence = 20u;
    uint _e72 = sequence;
    uint _e73 = stamp;
    _group_0_binding_0_cs[uint((base + 2u))][uint(0)] = int((_e72 + _e73));
    uint _e83 = stamp;
    _group_0_binding_0_cs[uint((base + 2u))][uint(1)] = int(_e83);
}

