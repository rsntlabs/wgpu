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
    uint local = 0u;
    int flag = 0;
    uint local_1 = 0u;
    uint local_2 = 0u;
    uint stamp = 0u;
    uint sequence = 0u;
    uint local_3 = 0u;
    uint local_4 = 0u;
    uint local_5 = 0u;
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
    local = uint((base + 1u));
    uint _e44 = local;
    _group_0_binding_0_cs[_e44][uint(0)] = (_e35 + 5);
    flag = 1;
    int _e49 = flag;
    if ((_e49 != 0)) {
        uint _e52 = unsigned_value;
        int _e53 = flag;
        local_1 = uint((base + 1u));
        local_2 = uint(1);
        uint _e64 = local_1;
        local_5 = _e64;
        uint _e66 = local_5;
        uint _e68 = local_2;
        _group_0_binding_0_cs[_e66][_e68] = int((_e52 + uint(_e53)));
    }
    stamp = (lane + 1u);
    uint _e73 = stamp;
    stamp = (_e73 * 4u);
    sequence = 20u;
    uint _e78 = sequence;
    uint _e79 = stamp;
    local_3 = uint((base + 2u));
    uint _e88 = local_3;
    _group_0_binding_0_cs[_e88][uint(0)] = int((_e78 + _e79));
    uint _e91 = stamp;
    local_4 = uint((base + 2u));
    uint _e99 = local_4;
    _group_0_binding_0_cs[_e99][uint(1)] = int(_e91);
}

