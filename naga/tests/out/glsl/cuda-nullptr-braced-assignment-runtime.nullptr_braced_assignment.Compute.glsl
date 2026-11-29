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
    uint local = 0u;
    uint local_1 = 0u;
    uint local_2 = 0u;
    uint order = 0u;
    uint counter = 0u;
    uint left_hits = 0u;
    uint right_hits = 0u;
    bool flag = false;
    uint local_3 = 0u;
    uint local_4 = 0u;
    uint local_5 = 0u;
    uint local_6 = 0u;
    uint local_7 = 0u;
    uint local_8 = 0u;
    uint local_9 = 0u;
    uint local_10 = 0u;
    uint local_11 = 0u;
    uint local_12 = 0u;
    uint local_13 = 0u;
    uint local_14 = 0u;
    uint count_1 = _group_0_binding_2_cs.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    uint base = (4u + (lane * 20u));
    _group_0_binding_1_cs[base] = uint(true);
    local = uint((base + 1u));
    uint _e25 = local;
    _group_0_binding_1_cs[_e25] = uint(true);
    local_1 = uint((base + 2u));
    uint _e33 = local_1;
    _group_0_binding_1_cs[_e33] = uint(true);
    local_2 = uint((base + 3u));
    uint _e41 = local_2;
    _group_0_binding_1_cs[_e41] = uint(true);
    order = 0u;
    counter = 0u;
    left_hits = 0u;
    right_hits = 0u;
    uint _e53 = _group_0_binding_0_cs[lane];
    flag = ((_e53 & 1u) != 0u);
    uint _e59 = order;
    order = ((_e59 * 10u) + 2u);
    bool _e64 = flag;
    flag = !(_e64);
    uint _e66 = counter;
    counter = (_e66 + uint(1));
    uint _e70 = order;
    order = ((_e70 * 10u) + 1u);
    bool _e75 = flag;
    if (_e75) {
        uint _e76 = left_hits;
        left_hits = (_e76 + uint(1));
    } else {
        uint _e80 = right_hits;
        right_hits = (_e80 + uint(1));
    }
    uint _e84 = order;
    local_3 = uint((base + 4u));
    uint _e89 = local_3;
    _group_0_binding_1_cs[_e89] = _e84;
    uint _e91 = counter;
    local_4 = uint((base + 5u));
    uint _e96 = local_4;
    _group_0_binding_1_cs[_e96] = _e91;
    uint _e98 = left_hits;
    local_5 = uint((base + 6u));
    uint _e103 = local_5;
    _group_0_binding_1_cs[_e103] = _e98;
    uint _e105 = right_hits;
    local_6 = uint((base + 7u));
    uint _e110 = local_6;
    _group_0_binding_1_cs[_e110] = _e105;
    bool _e112 = flag;
    local_7 = uint((base + 8u));
    uint _e118 = local_7;
    _group_0_binding_1_cs[_e118] = uint(_e112);
    bool _e120 = flag;
    if (_e120) {
    }
    local_8 = uint((base + 9u));
    uint _e127 = local_8;
    _group_0_binding_1_cs[_e127] = uint(true);
    local_14 = 0u;
    uint _e131 = counter;
    local_14 = _e131;
    uint _e133 = local_14;
    counter = (_e133 + uint(1));
    uint _e137 = counter;
    local_9 = uint((base + 10u));
    uint _e142 = local_9;
    _group_0_binding_1_cs[_e142] = _e137;
    local_10 = uint((base + 11u));
    uint _e150 = local_10;
    _group_0_binding_1_cs[_e150] = uint(true);
    null_assign_copy_decltype_u0028_nullptr_u0029_();
    local_11 = uint((base + 12u));
    uint _e158 = local_11;
    _group_0_binding_1_cs[_e158] = uint(true);
    uint _e160 = counter;
    counter = (_e160 + uint(1));
    uint _e164 = counter;
    local_12 = uint((base + 13u));
    uint _e169 = local_12;
    _group_0_binding_1_cs[_e169] = _e164;
    local_13 = uint((base + 14u));
    uint _e177 = local_13;
    _group_0_binding_1_cs[_e177] = uint(true);
}

