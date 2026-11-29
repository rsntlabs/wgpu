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
    uint local = 0u;
    uint local_1 = 0u;
    uint local_2 = 0u;
    uint counter = 0u;
    uint local_3 = 0u;
    uint local_4 = 0u;
    uint local_5 = 0u;
    int local_6 = 0;
    uint local_7 = 0u;
    uint local_8 = 0u;
    uint local_9 = 0u;
    uint local_10 = 0u;
    uint local_11 = 0u;
    uint local_12 = 0u;
    uint local_13 = 0u;
    uint local_14 = 0u;
    uint local_15 = 0u;
    int local_16 = 0;
    uint local_17 = 0u;
    uint local_18 = 0u;
    bool take = false;
    int local_19 = 0;
    uint local_20 = 0u;
    uint local_21 = 0u;
    bool local_22 = false;
    uint local_23 = 0u;
    uint local_24 = 0u;
    int local_25 = 0;
    uint local_26 = 0u;
    uint local_27 = 0u;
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
    local = uint((base + 1u));
    uint _e32 = local;
    _group_0_binding_1_cs[_e32] = uint(_e26);
    uint _e34 = return_zero_word();
    local_1 = uint((base + 2u));
    uint _e39 = local_1;
    _group_0_binding_1_cs[_e39] = _e34;
    float _e41 = return_zero_float();
    local_2 = uint((base + 3u));
    uint _e47 = local_2;
    _group_0_binding_1_cs[_e47] = uint(_e41);
    counter = 0u;
    local_16 = 0;
    local_17 = 0u;
    local_18 = 0u;
    uint _e57 = counter;
    local_17 = _e57;
    uint _e59 = local_17;
    counter = (_e59 + uint(1));
    uint _e63 = counter;
    local_18 = _e63;
    uint _e65 = local_18;
    local_16 = int(_e65);
    int _e68 = local_16;
    local_3 = uint((base + 4u));
    uint _e74 = local_3;
    _group_0_binding_1_cs[_e74] = uint(_e68);
    uint _e76 = counter;
    local_4 = uint((base + 5u));
    uint _e81 = local_4;
    _group_0_binding_1_cs[_e81] = _e76;
    take = false;
    local_19 = 0;
    local_20 = 0u;
    local_21 = 0u;
    local_22 = false;
    while(true) {
        take = take_1;
        bool _e94 = take;
        if (_e94) {
            uint _e95 = counter;
            local_23 = _e95;
            uint _e97 = local_23;
            local_20 = _e97;
            uint _e99 = local_20;
            counter = (_e99 + uint(1));
            uint _e103 = counter;
            local_24 = _e103;
            uint _e105 = local_24;
            local_21 = _e105;
            uint _e107 = local_21;
            local_19 = int(_e107);
            int _e110 = local_19;
            local_6 = _e110;
            local_22 = true;
            break;
        }
        local_6 = 0;
        local_22 = true;
        break;
        break;
    }
    int _e117 = local_6;
    local_5 = uint((base + 6u));
    uint _e123 = local_5;
    _group_0_binding_1_cs[_e123] = uint(_e117);
    uint _e125 = counter;
    local_7 = uint((base + 7u));
    uint _e130 = local_7;
    _group_0_binding_1_cs[_e130] = _e125;
    int _e133 = return_copy_int(int(seed));
    local_8 = uint((base + 8u));
    uint _e139 = local_8;
    _group_0_binding_1_cs[_e139] = uint(_e133);
    uint _e141 = return_copy_unsigned(seed);
    local_9 = uint((base + 9u));
    uint _e146 = local_9;
    _group_0_binding_1_cs[_e146] = _e141;
    float _e149 = return_copy_float(3.0);
    local_10 = uint((base + 10u));
    uint _e155 = local_10;
    _group_0_binding_1_cs[_e155] = uint(_e149);
    bool _e157 = return_copy_bool(take_1);
    local_11 = uint((base + 11u));
    uint _e163 = local_11;
    _group_0_binding_1_cs[_e163] = uint(_e157);
    local_25 = 0;
    local_26 = 0u;
    local_27 = 0u;
    uint _e171 = counter;
    local_26 = _e171;
    uint _e173 = local_26;
    counter = (_e173 + uint(1));
    uint _e177 = counter;
    local_27 = _e177;
    uint _e179 = local_27;
    local_25 = int(_e179);
    int _e182 = local_25;
    local_12 = uint((base + 12u));
    uint _e188 = local_12;
    _group_0_binding_1_cs[_e188] = uint(_e182);
    uint _e190 = counter;
    local_13 = uint((base + 13u));
    uint _e195 = local_13;
    _group_0_binding_1_cs[_e195] = _e190;
    int _e197 = return_seven();
    local_14 = uint((base + 14u));
    uint _e203 = local_14;
    _group_0_binding_1_cs[_e203] = uint(_e197);
    bool _e205 = return_true();
    local_15 = uint((base + 15u));
    uint _e211 = local_15;
    _group_0_binding_1_cs[_e211] = uint(_e205);
}

