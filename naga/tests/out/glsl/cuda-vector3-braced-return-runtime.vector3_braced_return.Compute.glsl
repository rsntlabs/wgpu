#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct int3_ {
    int x;
    int y;
    int z;
};
struct uint3_ {
    uint x;
    uint y;
    uint z;
};
struct float3_ {
    float x;
    float y;
    float z;
};
struct type_5 {
    uint value;
};
layout(std430) readonly buffer type_4_block_0Compute { int3_ _group_0_binding_0_cs[]; };

layout(std430) buffer type_4_block_1Compute { int3_ _group_0_binding_1_cs[]; };

layout(std140) uniform type_5_block_2Compute { type_5 _group_0_binding_2_cs; };


int3_ return3_partial() {
    int3_ local_22 = int3_(0, 0, 0);
    local_22.x = 7;
    local_22.y = 0;
    local_22.z = 0;
    int3_ _e7 = local_22;
    return _e7;
}

uint3_ return3_empty() {
    uint3_ local_23 = uint3_(0u, 0u, 0u);
    local_23 = uint3_(0u, 0u, 0u);
    uint3_ _e2 = local_23;
    return _e2;
}

float3_ return3_reals() {
    float3_ local_24 = float3_(0.0, 0.0, 0.0);
    local_24.x = 1.0;
    local_24.y = 2.0;
    local_24.z = 0.0;
    float3_ _e7 = local_24;
    return _e7;
}

int3_ return3_cycle(int3_ value) {
    int3_ value_1 = int3_(0, 0, 0);
    int3_ local_25 = int3_(0, 0, 0);
    value_1 = value;
    int _e4 = value_1.z;
    local_25.x = _e4;
    int _e7 = value_1.x;
    local_25.y = _e7;
    int _e10 = value_1.y;
    local_25.z = _e10;
    int3_ _e12 = local_25;
    return _e12;
}

int3_ return3_copy_int3_(int3_ value_2) {
    int3_ value_3 = int3_(0, 0, 0);
    int3_ local_26 = int3_(0, 0, 0);
    value_3 = value_2;
    int3_ _e3 = value_3;
    local_26 = _e3;
    int3_ _e4 = local_26;
    return _e4;
}

void main() {
    uvec3 blockIdx = gl_WorkGroupID;
    uvec3 threadIdx = gl_LocalInvocationID;
    uint counter = 0u;
    int3_ local = int3_(0, 0, 0);
    uint3_ empty = uint3_(0u, 0u, 0u);
    float3_ reals = float3_(0.0, 0.0, 0.0);
    bool early = false;
    int3_ local_1 = int3_(0, 0, 0);
    int local_2 = 0;
    int local_3 = 0;
    int local_4 = 0;
    int3_ local_5 = int3_(0, 0, 0);
    int local_6 = 0;
    int local_7 = 0;
    int local_8 = 0;
    uint local_9 = 0u;
    uint local_10 = 0u;
    uint local_11 = 0u;
    uint local_12 = 0u;
    uint local_13 = 0u;
    uint local_14 = 0u;
    uint local_15 = 0u;
    uint local_16 = 0u;
    uint local_17 = 0u;
    uint local_18 = 0u;
    uint local_19 = 0u;
    uint local_20 = 0u;
    bool local_21 = false;
    uint count_1 = _group_0_binding_2_cs.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    counter = 0u;
    uint base = (1u + (lane * 8u));
    early = false;
    local_1 = int3_(0, 0, 0);
    local_2 = 0;
    local_3 = 0;
    local_4 = 0;
    local_5 = int3_(0, 0, 0);
    local_6 = 0;
    local_7 = 0;
    local_8 = 0;
    local_9 = 0u;
    local_10 = 0u;
    local_11 = 0u;
    local_12 = 0u;
    local_13 = 0u;
    local_14 = 0u;
    local_15 = 0u;
    local_16 = 0u;
    local_17 = 0u;
    local_18 = 0u;
    local_19 = 0u;
    local_20 = 0u;
    local_21 = false;
    while(true) {
        early = ((lane & 1u) != 0u);
        bool _e66 = early;
        if (_e66) {
            uint _e67 = counter;
            local_9 = _e67;
            uint _e69 = local_9;
            counter = (_e69 + uint(1));
            uint _e73 = counter;
            local_10 = _e73;
            uint _e75 = local_10;
            local_2 = int(_e75);
            int _e78 = local_2;
            local_1.x = _e78;
            uint _e81 = counter;
            local_11 = _e81;
            uint _e83 = local_11;
            counter = (_e83 + uint(1));
            uint _e87 = counter;
            local_12 = _e87;
            uint _e89 = local_12;
            local_3 = int(_e89);
            int _e92 = local_3;
            local_1.y = _e92;
            uint _e94 = counter;
            local_13 = _e94;
            uint _e96 = local_13;
            counter = (_e96 + uint(1));
            uint _e100 = counter;
            local_14 = _e100;
            uint _e102 = local_14;
            local_4 = int(_e102);
            int _e105 = local_4;
            local_1.z = _e105;
            int3_ _e107 = local_1;
            local = _e107;
            local_21 = true;
            break;
        }
        uint _e110 = counter;
        counter = (_e110 + 3u);
        uint _e113 = counter;
        local_15 = _e113;
        uint _e115 = local_15;
        counter = (_e115 + uint(1));
        uint _e119 = counter;
        local_16 = _e119;
        uint _e121 = local_16;
        local_6 = int(_e121);
        int _e124 = local_6;
        local_5.x = _e124;
        uint _e127 = counter;
        local_17 = _e127;
        uint _e129 = local_17;
        counter = (_e129 + uint(1));
        uint _e133 = counter;
        local_18 = _e133;
        uint _e135 = local_18;
        local_7 = int(_e135);
        int _e138 = local_7;
        local_5.y = _e138;
        uint _e140 = counter;
        local_19 = _e140;
        uint _e142 = local_19;
        counter = (_e142 + uint(1));
        uint _e146 = counter;
        local_20 = _e146;
        uint _e148 = local_20;
        local_8 = int(_e148);
        int _e151 = local_8;
        local_5.z = _e151;
        int3_ _e153 = local_5;
        local = _e153;
        local_21 = true;
        break;
        break;
    }
    int3_ _e157 = local;
    _group_0_binding_1_cs[base] = _e157;
    int3_ _e160 = return3_partial();
    _group_0_binding_1_cs[uint((base + 1u))] = _e160;
    uint3_ _e165 = return3_empty();
    empty = _e165;
    uint _e168 = empty.x;
    uint _e171 = empty.y;
    uint _e174 = empty.z;
    _group_0_binding_1_cs[uint((base + 3u))] = int3_(int(_e168), int(_e171), int(_e174));
    float3_ _e181 = return3_reals();
    reals = _e181;
    float _e184 = reals.x;
    float _e187 = reals.y;
    float _e190 = reals.z;
    _group_0_binding_1_cs[uint((base + 4u))] = int3_(int(_e184), int(_e187), int(_e190));
    int3_ _e199 = _group_0_binding_0_cs[lane];
    int3_ _e200 = return3_cycle(_e199);
    int3_ _e201 = return3_copy_int3_(_e200);
    _group_0_binding_1_cs[uint((base + 5u))] = _e201;
    uint _e206 = counter;
    _group_0_binding_1_cs[uint((base + 6u))] = int3_(int(_e206), 17, 19);
}

