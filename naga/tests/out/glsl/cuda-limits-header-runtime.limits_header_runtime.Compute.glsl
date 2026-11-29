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
    uint local = 0u;
    uint local_1 = 0u;
    uint local_2 = 0u;
    uint local_3 = 0u;
    uint local_4 = 0u;
    uint local_5 = 0u;
    uint local_6 = 0u;
    uint count_1 = _group_0_binding_2_cs.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    uint bits = _group_0_binding_0_cs[lane];
    uint base = (4u + (lane * 12u));
    _group_0_binding_1_cs[base] = ((bits & uint(2147483647)) | (bits & uint((-(2147483647) - 1))));
    local = uint((base + 1u));
    uint _e36 = local;
    _group_0_binding_1_cs[_e36] = (bits ^ 4294967295u);
    uint _e42 = limit_kind((-(32767) - 1));
    local_1 = uint((base + 2u));
    uint _e47 = local_1;
    _group_0_binding_1_cs[_e47] = _e42;
    uint _e50 = limit_kind(32767);
    local_2 = uint((base + 3u));
    uint _e55 = local_2;
    _group_0_binding_1_cs[_e55] = _e50;
    uint _e58 = limit_kind(65535);
    local_3 = uint((base + 4u));
    uint _e63 = local_3;
    _group_0_binding_1_cs[_e63] = _e58;
    uint _e66 = limit_kind_1(4294967295u);
    local_4 = uint((base + 5u));
    uint _e71 = local_4;
    _group_0_binding_1_cs[_e71] = _e66;
    local_5 = uint((base + 6u));
    uint _e79 = local_5;
    _group_0_binding_1_cs[_e79] = uint(65535);
    local_6 = uint((base + 7u));
    uint _e90 = local_6;
    _group_0_binding_1_cs[_e90] = uint((-(32767) - 1));
}

