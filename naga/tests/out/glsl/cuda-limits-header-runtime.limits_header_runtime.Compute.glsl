#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct type_3 {
    uint value;
};
layout(std430) readonly buffer type_2_block_0Compute { uint _group_0_binding_0_cs[]; };

layout(std430) buffer type_2_block_1Compute { uint _group_0_binding_1_cs[]; };

layout(std140) uniform type_3_block_2Compute { type_3 _group_0_binding_2_cs; };


uint limit_kind(int value) {
    return 1u;
}

uint limit_kind_1(uint value_1) {
    return 2u;
}

void main() {
    uvec3 blockIdx = gl_WorkGroupID;
    uvec3 threadIdx = gl_LocalInvocationID;
    uint count_1 = _group_0_binding_2_cs.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    uint bits = _group_0_binding_0_cs[lane];
    uint base = (4u + (lane * 12u));
    _group_0_binding_1_cs[base] = ((bits & uint(2147483647)) | (bits & uint((-(2147483647) - 1))));
    _group_0_binding_1_cs[uint((base + 1u))] = (bits ^ 4294967295u);
    uint _e40 = limit_kind((-(32767) - 1));
    _group_0_binding_1_cs[uint((base + 2u))] = _e40;
    uint _e46 = limit_kind(32767);
    _group_0_binding_1_cs[uint((base + 3u))] = _e46;
    uint _e52 = limit_kind(65535);
    _group_0_binding_1_cs[uint((base + 4u))] = _e52;
    uint _e58 = limit_kind_1(4294967295u);
    _group_0_binding_1_cs[uint((base + 5u))] = _e58;
    _group_0_binding_1_cs[uint((base + 6u))] = uint(65535);
    _group_0_binding_1_cs[uint((base + 7u))] = uint((-(32767) - 1));
}

