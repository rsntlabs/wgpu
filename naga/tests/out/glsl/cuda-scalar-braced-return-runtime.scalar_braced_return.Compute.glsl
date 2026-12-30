#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct type_5 {
    uint value;
};
layout(std430) readonly buffer type_4_block_0Compute { uint _group_0_binding_0_cs[]; };

layout(std430) buffer type_4_block_1Compute { uint _group_0_binding_1_cs[]; };

layout(std140) uniform type_5_block_2Compute { type_5 _group_0_binding_2_cs; };


int return_zero_int() {
    return 0;
}

bool return_zero_bool() {
    return false;
}

uint return_zero_word() {
    return 0u;
}

float return_zero_float() {
    return 0.0;
}

int return_seven() {
    return 7;
}

bool return_true() {
    return (1 != 0);
}

int return_copy_int(int value) {
    return value;
}

uint return_copy_unsigned(uint value_1) {
    return value_1;
}

float return_copy_float(float value_2) {
    return value_2;
}

bool return_copy_bool(bool value_3) {
    return value_3;
}

void main() {
    uvec3 blockIdx = gl_WorkGroupID;
    uvec3 threadIdx = gl_LocalInvocationID;
    uint counter = 0u;
    int local = 0;
    int local_1 = 0;
    uint local_2 = 0u;
    uint local_3 = 0u;
    bool take = false;
    int local_4 = 0;
    uint local_5 = 0u;
    uint local_6 = 0u;
    bool local_7 = false;
    int local_8 = 0;
    uint local_9 = 0u;
    uint local_10 = 0u;
    uint count_1 = _group_0_binding_2_cs.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    uint seed = _group_0_binding_0_cs[lane];
    bool take_1 = ((seed & 1u) != 0u);
    uint base = (4u + (lane * 20u));
    int _e22 = return_zero_int();
    _group_0_binding_1_cs[base] = uint(_e22);
    bool _e26 = return_zero_bool();
    _group_0_binding_1_cs[uint((base + 1u))] = uint(_e26);
    uint _e32 = return_zero_word();
    _group_0_binding_1_cs[uint((base + 2u))] = _e32;
    float _e37 = return_zero_float();
    _group_0_binding_1_cs[uint((base + 3u))] = uint(_e37);
    counter = 0u;
    local_1 = 0;
    local_2 = 0u;
    local_3 = 0u;
    uint _e51 = counter;
    local_2 = _e51;
    uint _e53 = local_2;
    counter = (_e53 + uint(1));
    uint _e57 = counter;
    local_3 = _e57;
    uint _e59 = local_3;
    local_1 = int(_e59);
    int _e62 = local_1;
    _group_0_binding_1_cs[uint((base + 4u))] = uint(_e62);
    uint _e68 = counter;
    _group_0_binding_1_cs[uint((base + 5u))] = _e68;
    take = false;
    local_4 = 0;
    local_5 = 0u;
    local_6 = 0u;
    local_7 = false;
    while(true) {
        take = take_1;
        bool _e84 = take;
        if (_e84) {
            uint _e85 = counter;
            local_5 = _e85;
            uint _e87 = local_5;
            counter = (_e87 + uint(1));
            uint _e91 = counter;
            local_6 = _e91;
            uint _e93 = local_6;
            local_4 = int(_e93);
            int _e96 = local_4;
            local = _e96;
            local_7 = true;
            break;
        }
        local = 0;
        local_7 = true;
        break;
        break;
    }
    int _e103 = local;
    _group_0_binding_1_cs[uint((base + 6u))] = uint(_e103);
    uint _e109 = counter;
    _group_0_binding_1_cs[uint((base + 7u))] = _e109;
    int _e115 = return_copy_int(int(seed));
    _group_0_binding_1_cs[uint((base + 8u))] = uint(_e115);
    uint _e121 = return_copy_unsigned(seed);
    _group_0_binding_1_cs[uint((base + 9u))] = _e121;
    float _e127 = return_copy_float(3.0);
    _group_0_binding_1_cs[uint((base + 10u))] = uint(_e127);
    bool _e133 = return_copy_bool(take_1);
    _group_0_binding_1_cs[uint((base + 11u))] = uint(_e133);
    local_8 = 0;
    local_9 = 0u;
    local_10 = 0u;
    uint _e145 = counter;
    local_9 = _e145;
    uint _e147 = local_9;
    counter = (_e147 + uint(1));
    uint _e151 = counter;
    local_10 = _e151;
    uint _e153 = local_10;
    local_8 = int(_e153);
    int _e156 = local_8;
    _group_0_binding_1_cs[uint((base + 12u))] = uint(_e156);
    uint _e162 = counter;
    _group_0_binding_1_cs[uint((base + 13u))] = _e162;
    int _e167 = return_seven();
    _group_0_binding_1_cs[uint((base + 14u))] = uint(_e167);
    bool _e173 = return_true();
    _group_0_binding_1_cs[uint((base + 15u))] = uint(_e173);
}

