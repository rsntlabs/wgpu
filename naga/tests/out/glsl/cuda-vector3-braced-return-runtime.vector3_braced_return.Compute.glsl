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
    int3_ local_42 = int3_(0, 0, 0);
    local_42.x = 7;
    local_42.y = 0;
    local_42.z = 0;
    int3_ _e7 = local_42;
    return _e7;
}

uint3_ return3_empty() {
    uint3_ local_43 = uint3_(0u, 0u, 0u);
    local_43 = uint3_(0u, 0u, 0u);
    uint3_ _e2 = local_43;
    return _e2;
}

float3_ return3_reals() {
    float3_ local_44 = float3_(0.0, 0.0, 0.0);
    local_44.x = 1.0;
    local_44.y = 2.0;
    local_44.z = 0.0;
    float3_ _e7 = local_44;
    return _e7;
}

int3_ return3_cycle(int3_ value) {
    int3_ value_1 = int3_(0, 0, 0);
    int3_ local_45 = int3_(0, 0, 0);
    value_1 = value;
    int _e4 = value_1.z;
    local_45.x = _e4;
    int _e7 = value_1.x;
    local_45.y = _e7;
    int _e10 = value_1.y;
    local_45.z = _e10;
    int3_ _e12 = local_45;
    return _e12;
}

int3_ return3_copy_int3_(int3_ value_2) {
    int3_ value_3 = int3_(0, 0, 0);
    int3_ local_46 = int3_(0, 0, 0);
    value_3 = value_2;
    int3_ _e3 = value_3;
    local_46 = _e3;
    int3_ _e4 = local_46;
    return _e4;
}

void main() {
    uvec3 blockIdx = gl_WorkGroupID;
    uvec3 threadIdx = gl_LocalInvocationID;
    uint counter = 0u;
    int3_ local = int3_(0, 0, 0);
    uint local_1 = 0u;
    uint3_ empty = uint3_(0u, 0u, 0u);
    uint local_2 = 0u;
    float3_ reals = float3_(0.0, 0.0, 0.0);
    uint local_3 = 0u;
    uint local_4 = 0u;
    uint local_5 = 0u;
    bool early = false;
    int3_ local_6 = int3_(0, 0, 0);
    int local_7 = 0;
    int local_8 = 0;
    int local_9 = 0;
    int3_ local_10 = int3_(0, 0, 0);
    int local_11 = 0;
    int local_12 = 0;
    int local_13 = 0;
    uint local_14 = 0u;
    uint local_15 = 0u;
    uint local_16 = 0u;
    uint local_17 = 0u;
    uint local_18 = 0u;
    uint local_19 = 0u;
    uint local_20 = 0u;
    uint local_21 = 0u;
    uint local_22 = 0u;
    uint local_23 = 0u;
    uint local_24 = 0u;
    uint local_25 = 0u;
    bool local_26 = false;
    uint local_27 = 0u;
    uint local_28 = 0u;
    uint local_29 = 0u;
    uint local_30 = 0u;
    uint local_31 = 0u;
    uint local_32 = 0u;
    uint local_33 = 0u;
    uint local_34 = 0u;
    uint local_35 = 0u;
    uint local_36 = 0u;
    uint local_37 = 0u;
    uint local_38 = 0u;
    uint local_39 = 0u;
    int3_ local_40 = int3_(0, 0, 0);
    int3_ local_41 = int3_(0, 0, 0);
    uint count_1 = _group_0_binding_2_cs.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    counter = 0u;
    uint base = (1u + (lane * 8u));
    early = false;
    local_6 = int3_(0, 0, 0);
    local_7 = 0;
    local_8 = 0;
    local_9 = 0;
    local_10 = int3_(0, 0, 0);
    local_11 = 0;
    local_12 = 0;
    local_13 = 0;
    local_14 = 0u;
    local_15 = 0u;
    local_16 = 0u;
    local_17 = 0u;
    local_18 = 0u;
    local_19 = 0u;
    local_20 = 0u;
    local_21 = 0u;
    local_22 = 0u;
    local_23 = 0u;
    local_24 = 0u;
    local_25 = 0u;
    local_26 = false;
    while(true) {
        early = ((lane & 1u) != 0u);
        bool _e66 = early;
        if (_e66) {
            uint _e67 = counter;
            local_27 = _e67;
            uint _e69 = local_27;
            local_14 = _e69;
            uint _e71 = local_14;
            counter = (_e71 + uint(1));
            uint _e75 = counter;
            local_28 = _e75;
            uint _e77 = local_28;
            local_15 = _e77;
            uint _e79 = local_15;
            local_7 = int(_e79);
            int _e82 = local_7;
            local_6.x = _e82;
            uint _e85 = counter;
            local_29 = _e85;
            uint _e87 = local_29;
            local_16 = _e87;
            uint _e89 = local_16;
            counter = (_e89 + uint(1));
            uint _e93 = counter;
            local_30 = _e93;
            uint _e95 = local_30;
            local_17 = _e95;
            uint _e97 = local_17;
            local_8 = int(_e97);
            int _e100 = local_8;
            local_6.y = _e100;
            uint _e102 = counter;
            local_31 = _e102;
            uint _e104 = local_31;
            local_18 = _e104;
            uint _e106 = local_18;
            counter = (_e106 + uint(1));
            uint _e110 = counter;
            local_32 = _e110;
            uint _e112 = local_32;
            local_19 = _e112;
            uint _e114 = local_19;
            local_9 = int(_e114);
            int _e117 = local_9;
            local_6.z = _e117;
            int3_ _e119 = local_6;
            local = _e119;
            local_26 = true;
            break;
        }
        uint _e122 = counter;
        local_33 = _e122;
        uint _e124 = local_33;
        counter = (_e124 + 3u);
        uint _e127 = counter;
        local_34 = _e127;
        uint _e129 = local_34;
        local_20 = _e129;
        uint _e131 = local_20;
        counter = (_e131 + uint(1));
        uint _e135 = counter;
        local_35 = _e135;
        uint _e137 = local_35;
        local_21 = _e137;
        uint _e139 = local_21;
        local_11 = int(_e139);
        int _e142 = local_11;
        local_10.x = _e142;
        uint _e145 = counter;
        local_36 = _e145;
        uint _e147 = local_36;
        local_22 = _e147;
        uint _e149 = local_22;
        counter = (_e149 + uint(1));
        uint _e153 = counter;
        local_37 = _e153;
        uint _e155 = local_37;
        local_23 = _e155;
        uint _e157 = local_23;
        local_12 = int(_e157);
        int _e160 = local_12;
        local_10.y = _e160;
        uint _e162 = counter;
        local_38 = _e162;
        uint _e164 = local_38;
        local_24 = _e164;
        uint _e166 = local_24;
        counter = (_e166 + uint(1));
        uint _e170 = counter;
        local_39 = _e170;
        uint _e172 = local_39;
        local_25 = _e172;
        uint _e174 = local_25;
        local_13 = int(_e174);
        int _e177 = local_13;
        local_10.z = _e177;
        int3_ _e179 = local_10;
        local = _e179;
        local_26 = true;
        break;
        break;
    }
    int3_ _e183 = local;
    _group_0_binding_1_cs[base] = _e183;
    int3_ _e186 = return3_partial();
    local_1 = uint((base + 1u));
    uint _e191 = local_1;
    _group_0_binding_1_cs[_e191] = _e186;
    uint3_ _e193 = return3_empty();
    empty = _e193;
    uint _e196 = empty.x;
    uint _e199 = empty.y;
    uint _e202 = empty.z;
    local_2 = uint((base + 3u));
    uint _e209 = local_2;
    _group_0_binding_1_cs[_e209] = int3_(int(_e196), int(_e199), int(_e202));
    float3_ _e211 = return3_reals();
    reals = _e211;
    float _e214 = reals.x;
    float _e217 = reals.y;
    float _e220 = reals.z;
    local_3 = uint((base + 4u));
    uint _e227 = local_3;
    _group_0_binding_1_cs[_e227] = int3_(int(_e214), int(_e217), int(_e220));
    int3_ _e231 = _group_0_binding_0_cs[lane];
    local_41 = _e231;
    int3_ _e233 = local_41;
    local_40 = _e233;
    int3_ _e235 = local_40;
    int3_ _e236 = return3_cycle(_e235);
    int3_ _e237 = return3_copy_int3_(_e236);
    local_4 = uint((base + 5u));
    uint _e242 = local_4;
    _group_0_binding_1_cs[_e242] = _e237;
    uint _e244 = counter;
    local_5 = uint((base + 6u));
    uint _e253 = local_5;
    _group_0_binding_1_cs[_e253] = int3_(int(_e244), 17, 19);
}

