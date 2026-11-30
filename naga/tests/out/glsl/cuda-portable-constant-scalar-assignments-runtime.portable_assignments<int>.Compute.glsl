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
    uint local = 0u;
    uint local_1 = 0u;
    uint stamp = 0u;
    uint local_2 = 0u;
    uint local_3 = 0u;
    uint local_4 = 0u;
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
    local = uint((base + 1u));
    uint _e41 = local;
    _group_0_binding_0_cs[_e41][uint(0)] = (_e32 + 5);
    uint _e44 = unsigned_value;
    local_1 = uint((base + 1u));
    uint _e52 = local_1;
    _group_0_binding_0_cs[_e52][uint(1)] = int(_e44);
    stamp = (lane + 1u);
    uint _e58 = stamp;
    stamp = (_e58 * 4u);
    uint _e61 = stamp;
    local_2 = uint((base + 2u));
    uint _e66 = stamp;
    stamp = (_e66 + uint(1));
    local_3 = uint((_e66 & 1u));
    uint _e75 = local_2;
    uint _e77 = local_3;
    _group_0_binding_0_cs[_e75][_e77] = int(_e61);
    uint _e79 = stamp;
    local_4 = uint((base + 2u));
    uint _e87 = local_4;
    _group_0_binding_0_cs[_e87][uint(1)] = int(_e79);
}

