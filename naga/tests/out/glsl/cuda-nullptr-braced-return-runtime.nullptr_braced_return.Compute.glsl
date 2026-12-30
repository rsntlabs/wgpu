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
    uint counter = 0u;
    bool early = false;
    bool local = false;
    bool early_1 = false;
    bool local_1 = false;
    bool early_2 = false;
    bool local_2 = false;
    uint count_1 = _group_0_binding_2_cs.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    uint base = (4u + (lane * 16u));
    null_return_empty();
    _group_0_binding_1_cs[base] = uint(true);
    null_return_copy();
    _group_0_binding_1_cs[uint((base + 1u))] = uint(true);
    null_return_template_decltype_u0028_nullptr_u0029_();
    _group_0_binding_1_cs[uint((base + 2u))] = uint(true);
    counter = 0u;
    uint _e35 = _group_0_binding_0_cs[lane];
    early = false;
    local = false;
    while(true) {
        early = ((_e35 & 1u) != 0u);
        bool _e45 = early;
        if (_e45) {
            uint _e46 = counter;
            counter = (_e46 + uint(1));
            local = true;
            break;
        }
        uint _e51 = counter;
        counter = (_e51 + 3u);
        uint _e54 = counter;
        counter = (_e54 + uint(1));
        local = true;
        break;
        break;
    }
    _group_0_binding_1_cs[uint((base + 3u))] = uint(true);
    uint _e65 = counter;
    _group_0_binding_1_cs[uint((base + 4u))] = _e65;
    early_1 = false;
    local_1 = false;
    while(true) {
        early_1 = false;
        bool _e76 = early_1;
        if (_e76) {
            uint _e77 = counter;
            counter = (_e77 + uint(1));
            local_1 = true;
            break;
        }
        uint _e82 = counter;
        counter = (_e82 + 3u);
        uint _e85 = counter;
        counter = (_e85 + uint(1));
        local_1 = true;
        break;
        break;
    }
    _group_0_binding_1_cs[uint((base + 5u))] = uint(true);
    uint _e96 = counter;
    _group_0_binding_1_cs[uint((base + 6u))] = _e96;
    uint _e101 = counter;
    counter = (_e101 + uint(1));
    _group_0_binding_1_cs[uint((base + 7u))] = uint(true);
    uint _e111 = counter;
    _group_0_binding_1_cs[uint((base + 8u))] = _e111;
    early_2 = false;
    local_2 = false;
    while(true) {
        early_2 = true;
        bool _e122 = early_2;
        if (_e122) {
            uint _e123 = counter;
            counter = (_e123 + uint(1));
            local_2 = true;
            break;
        }
        uint _e128 = counter;
        counter = (_e128 + 3u);
        uint _e131 = counter;
        counter = (_e131 + uint(1));
        local_2 = true;
        break;
        break;
    }
    uint _e136 = null_return_tag();
    _group_0_binding_1_cs[uint((base + 9u))] = _e136;
    uint _e141 = counter;
    _group_0_binding_1_cs[uint((base + 10u))] = _e141;
    null_return_copy();
    _group_0_binding_1_cs[uint((base + 11u))] = uint(true);
}

