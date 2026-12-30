#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct type_2 {
    uint value;
};
layout(std430) readonly buffer type_1_block_0Compute { uint _group_0_binding_0_cs[]; };

layout(std430) buffer type_1_block_1Compute { uint _group_0_binding_1_cs[]; };

layout(std140) uniform type_2_block_2Compute { type_2 _group_0_binding_2_cs; };


void null_assign_copy_decltype_u0028_nullptr_u0029_() {
    return;
}

void main() {
    uvec3 blockIdx = gl_WorkGroupID;
    uvec3 threadIdx = gl_LocalInvocationID;
    uint order = 0u;
    uint counter = 0u;
    uint left_hits = 0u;
    uint right_hits = 0u;
    bool flag = false;
    uint local = 0u;
    uint count_1 = _group_0_binding_2_cs.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    uint base = (4u + (lane * 20u));
    _group_0_binding_1_cs[base] = uint(true);
    _group_0_binding_1_cs[uint((base + 1u))] = uint(true);
    _group_0_binding_1_cs[uint((base + 2u))] = uint(true);
    _group_0_binding_1_cs[uint((base + 3u))] = uint(true);
    order = 0u;
    counter = 0u;
    left_hits = 0u;
    right_hits = 0u;
    uint _e47 = _group_0_binding_0_cs[lane];
    flag = ((_e47 & 1u) != 0u);
    uint _e53 = order;
    order = ((_e53 * 10u) + 2u);
    bool _e58 = flag;
    flag = !(_e58);
    uint _e60 = counter;
    counter = (_e60 + uint(1));
    uint _e64 = order;
    order = ((_e64 * 10u) + 1u);
    bool _e69 = flag;
    if (_e69) {
        uint _e70 = left_hits;
        left_hits = (_e70 + uint(1));
    } else {
        uint _e74 = right_hits;
        right_hits = (_e74 + uint(1));
    }
    uint _e78 = order;
    _group_0_binding_1_cs[uint((base + 4u))] = _e78;
    uint _e83 = counter;
    _group_0_binding_1_cs[uint((base + 5u))] = _e83;
    uint _e88 = left_hits;
    _group_0_binding_1_cs[uint((base + 6u))] = _e88;
    uint _e93 = right_hits;
    _group_0_binding_1_cs[uint((base + 7u))] = _e93;
    bool _e98 = flag;
    _group_0_binding_1_cs[uint((base + 8u))] = uint(_e98);
    bool _e104 = flag;
    if (_e104) {
    }
    _group_0_binding_1_cs[uint((base + 9u))] = uint(true);
    local = 0u;
    uint _e113 = counter;
    local = _e113;
    uint _e115 = local;
    counter = (_e115 + uint(1));
    uint _e119 = counter;
    _group_0_binding_1_cs[uint((base + 10u))] = _e119;
    _group_0_binding_1_cs[uint((base + 11u))] = uint(true);
    null_assign_copy_decltype_u0028_nullptr_u0029_();
    _group_0_binding_1_cs[uint((base + 12u))] = uint(true);
    uint _e136 = counter;
    counter = (_e136 + uint(1));
    uint _e140 = counter;
    _group_0_binding_1_cs[uint((base + 13u))] = _e140;
    _group_0_binding_1_cs[uint((base + 14u))] = uint(true);
}

