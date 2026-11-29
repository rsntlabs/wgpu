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


void null_return_empty() {
    return;
}

void null_return_copy() {
    return;
}

uint null_return_tag() {
    return 17u;
}

void null_return_template_decltype_u0028_nullptr_u0029_() {
    return;
}

void main() {
    uvec3 blockIdx = gl_WorkGroupID;
    uvec3 threadIdx = gl_LocalInvocationID;
    uint local = 0u;
    uint local_1 = 0u;
    uint counter = 0u;
    uint local_2 = 0u;
    uint local_3 = 0u;
    uint local_4 = 0u;
    uint local_5 = 0u;
    uint local_6 = 0u;
    uint local_7 = 0u;
    uint local_8 = 0u;
    uint local_9 = 0u;
    uint local_10 = 0u;
    bool early = false;
    bool local_11 = false;
    uint local_12 = 0u;
    uint local_13 = 0u;
    uint local_14 = 0u;
    bool early_1 = false;
    bool local_15 = false;
    uint local_16 = 0u;
    uint local_17 = 0u;
    uint local_18 = 0u;
    bool early_2 = false;
    bool local_19 = false;
    uint local_20 = 0u;
    uint local_21 = 0u;
    uint local_22 = 0u;
    uint count_1 = _group_0_binding_2_cs.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    uint base = (4u + (lane * 16u));
    null_return_empty();
    _group_0_binding_1_cs[base] = uint(true);
    null_return_copy();
    local = uint((base + 1u));
    uint _e25 = local;
    _group_0_binding_1_cs[_e25] = uint(true);
    null_return_template_decltype_u0028_nullptr_u0029_();
    local_1 = uint((base + 2u));
    uint _e33 = local_1;
    _group_0_binding_1_cs[_e33] = uint(true);
    counter = 0u;
    uint _e39 = _group_0_binding_0_cs[lane];
    early = false;
    local_11 = false;
    while(true) {
        early = ((_e39 & 1u) != 0u);
        bool _e49 = early;
        if (_e49) {
            uint _e50 = counter;
            local_12 = _e50;
            uint _e52 = local_12;
            counter = (_e52 + uint(1));
            local_11 = true;
            break;
        }
        uint _e57 = counter;
        local_13 = _e57;
        uint _e59 = local_13;
        counter = (_e59 + 3u);
        uint _e62 = counter;
        local_14 = _e62;
        uint _e64 = local_14;
        counter = (_e64 + uint(1));
        local_11 = true;
        break;
        break;
    }
    local_2 = uint((base + 3u));
    uint _e75 = local_2;
    _group_0_binding_1_cs[_e75] = uint(true);
    uint _e77 = counter;
    local_3 = uint((base + 4u));
    uint _e82 = local_3;
    _group_0_binding_1_cs[_e82] = _e77;
    early_1 = false;
    local_15 = false;
    while(true) {
        early_1 = false;
        bool _e90 = early_1;
        if (_e90) {
            uint _e91 = counter;
            local_16 = _e91;
            uint _e93 = local_16;
            counter = (_e93 + uint(1));
            local_15 = true;
            break;
        }
        uint _e98 = counter;
        local_17 = _e98;
        uint _e100 = local_17;
        counter = (_e100 + 3u);
        uint _e103 = counter;
        local_18 = _e103;
        uint _e105 = local_18;
        counter = (_e105 + uint(1));
        local_15 = true;
        break;
        break;
    }
    local_4 = uint((base + 5u));
    uint _e116 = local_4;
    _group_0_binding_1_cs[_e116] = uint(true);
    uint _e118 = counter;
    local_5 = uint((base + 6u));
    uint _e123 = local_5;
    _group_0_binding_1_cs[_e123] = _e118;
    uint _e125 = counter;
    counter = (_e125 + uint(1));
    local_6 = uint((base + 7u));
    uint _e135 = local_6;
    _group_0_binding_1_cs[_e135] = uint(true);
    uint _e137 = counter;
    local_7 = uint((base + 8u));
    uint _e142 = local_7;
    _group_0_binding_1_cs[_e142] = _e137;
    early_2 = false;
    local_19 = false;
    while(true) {
        early_2 = true;
        bool _e150 = early_2;
        if (_e150) {
            uint _e151 = counter;
            local_20 = _e151;
            uint _e153 = local_20;
            counter = (_e153 + uint(1));
            local_19 = true;
            break;
        }
        uint _e158 = counter;
        local_21 = _e158;
        uint _e160 = local_21;
        counter = (_e160 + 3u);
        uint _e163 = counter;
        local_22 = _e163;
        uint _e165 = local_22;
        counter = (_e165 + uint(1));
        local_19 = true;
        break;
        break;
    }
    uint _e170 = null_return_tag();
    local_8 = uint((base + 9u));
    uint _e175 = local_8;
    _group_0_binding_1_cs[_e175] = _e170;
    uint _e177 = counter;
    local_9 = uint((base + 10u));
    uint _e182 = local_9;
    _group_0_binding_1_cs[_e182] = _e177;
    null_return_copy();
    local_10 = uint((base + 11u));
    uint _e190 = local_10;
    _group_0_binding_1_cs[_e190] = uint(true);
}

