#version 450 core
#extension GL_ARB_compute_shader : require
#extension GL_ARB_shader_storage_buffer_object : require
#extension GL_EXT_shader_explicit_arithmetic_types_int16 : require
layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct short1_ {
    int16_t x;
};
struct ushort1_ {
    uint16_t x;
};
struct ushort3_ {
    uint16_t x;
    uint16_t y;
    uint16_t z;
};
struct short3_ {
    int16_t x;
    int16_t y;
    int16_t z;
};
struct type_10 {
    uint value;
};
layout(std430) readonly buffer type_8_block_0Compute { short3_ _group_0_binding_0_cs[]; };

layout(std430) buffer type_8_block_1Compute { short3_ _group_0_binding_1_cs[]; };

layout(std430) buffer type_9_block_2Compute { uint _group_0_binding_2_cs[]; };

layout(std140) uniform type_10_block_3Compute { type_10 _group_0_binding_3_cs; };


short1_ vreturn16_one() {
    short1_ local_51 = short1_(int16_t(0));
    local_51.x = int16_t(-(7));
    short1_ _e5 = local_51;
    return _e5;
}

i16vec2 vreturn16_pair() {
    i16vec2 local_52 = i16vec2(0);
    local_52.x = int16_t(-(32768));
    local_52.y = int16_t(32767);
    i16vec2 _e8 = local_52;
    return _e8;
}

i16vec4 vreturn16_four() {
    i16vec4 local_53 = i16vec4(0);
    local_53.x = int16_t(-(9));
    local_53.y = int16_t(0);
    local_53.z = int16_t(0);
    local_53.w = int16_t(0);
    i16vec4 _e11 = local_53;
    return _e11;
}

ushort1_ vreturn16_uone() {
    ushort1_ local_54 = ushort1_(uint16_t(0));
    local_54.x = uint16_t(65535);
    ushort1_ _e4 = local_54;
    return _e4;
}

u16vec2 vreturn16_upair() {
    u16vec2 local_55 = u16vec2(0u);
    local_55.x = uint16_t(65535);
    local_55.y = uint16_t(32768);
    u16vec2 _e7 = local_55;
    return _e7;
}

ushort3_ vreturn16_empty() {
    ushort3_ local_56 = ushort3_(uint16_t(0), uint16_t(0), uint16_t(0));
    local_56 = ushort3_(uint16_t(0), uint16_t(0), uint16_t(0));
    ushort3_ _e2 = local_56;
    return _e2;
}

u16vec4 vreturn16_ufour() {
    u16vec4 local_57 = u16vec4(0u);
    local_57.x = uint16_t(65535);
    local_57.y = uint16_t(32768);
    local_57.z = uint16_t(0);
    local_57.w = uint16_t(0);
    u16vec4 _e11 = local_57;
    return _e11;
}

short3_ vreturn16_copy_short3_(short3_ value) {
    short3_ value_1 = short3_(int16_t(0), int16_t(0), int16_t(0));
    short3_ local_58 = short3_(int16_t(0), int16_t(0), int16_t(0));
    value_1 = value;
    short3_ _e3 = value_1;
    local_58 = _e3;
    short3_ _e4 = local_58;
    return _e4;
}

void main() {
    uvec3 blockIdx = gl_WorkGroupID;
    uvec3 threadIdx = gl_LocalInvocationID;
    uint counter = 0u;
    short3_ local = short3_(int16_t(0), int16_t(0), int16_t(0));
    uint local_1 = 0u;
    short1_ one = short1_(int16_t(0));
    i16vec2 pair = i16vec2(0);
    i16vec4 four = i16vec4(0);
    ushort3_ empty = ushort3_(uint16_t(0), uint16_t(0), uint16_t(0));
    uint local_2 = 0u;
    uint local_3 = 0u;
    uint local_4 = 0u;
    uint local_5 = 0u;
    ushort1_ uone = ushort1_(uint16_t(0));
    u16vec2 upair = u16vec2(0u);
    u16vec4 ufour = u16vec4(0u);
    uint local_6 = 0u;
    uint local_7 = 0u;
    uint local_8 = 0u;
    uint local_9 = 0u;
    uint local_10 = 0u;
    uint local_11 = 0u;
    uint local_12 = 0u;
    uint local_13 = 0u;
    uint local_14 = 0u;
    bool early = false;
    short3_ local_15 = short3_(int16_t(0), int16_t(0), int16_t(0));
    int16_t local_16 = int16_t(0);
    int16_t local_17 = int16_t(0);
    int16_t local_18 = int16_t(0);
    short3_ local_19 = short3_(int16_t(0), int16_t(0), int16_t(0));
    int16_t local_20 = int16_t(0);
    int16_t local_21 = int16_t(0);
    int16_t local_22 = int16_t(0);
    uint local_23 = 0u;
    uint local_24 = 0u;
    uint local_25 = 0u;
    uint local_26 = 0u;
    uint local_27 = 0u;
    uint local_28 = 0u;
    uint local_29 = 0u;
    uint local_30 = 0u;
    uint local_31 = 0u;
    uint local_32 = 0u;
    uint local_33 = 0u;
    uint local_34 = 0u;
    bool local_35 = false;
    uint local_36 = 0u;
    uint local_37 = 0u;
    uint local_38 = 0u;
    uint local_39 = 0u;
    uint local_40 = 0u;
    uint local_41 = 0u;
    uint local_42 = 0u;
    uint local_43 = 0u;
    uint local_44 = 0u;
    uint local_45 = 0u;
    uint local_46 = 0u;
    uint local_47 = 0u;
    uint local_48 = 0u;
    short3_ local_49 = short3_(int16_t(0), int16_t(0), int16_t(0));
    short3_ local_50 = short3_(int16_t(0), int16_t(0), int16_t(0));
    uint count_1 = _group_0_binding_3_cs.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    uint base = (1u + (lane * 8u));
    counter = 0u;
    early = false;
    local_15 = short3_(int16_t(0), int16_t(0), int16_t(0));
    local_16 = int16_t(0);
    local_17 = int16_t(0);
    local_18 = int16_t(0);
    local_19 = short3_(int16_t(0), int16_t(0), int16_t(0));
    local_20 = int16_t(0);
    local_21 = int16_t(0);
    local_22 = int16_t(0);
    local_23 = 0u;
    local_24 = 0u;
    local_25 = 0u;
    local_26 = 0u;
    local_27 = 0u;
    local_28 = 0u;
    local_29 = 0u;
    local_30 = 0u;
    local_31 = 0u;
    local_32 = 0u;
    local_33 = 0u;
    local_34 = 0u;
    local_35 = false;
    while(true) {
        early = ((lane & 1u) != 0u);
        bool _e66 = early;
        if (_e66) {
            uint _e67 = counter;
            local_36 = _e67;
            uint _e69 = local_36;
            local_23 = _e69;
            uint _e71 = local_23;
            counter = (_e71 + uint(1));
            uint _e75 = counter;
            local_37 = _e75;
            uint _e77 = local_37;
            local_24 = _e77;
            uint _e79 = local_24;
            local_16 = int16_t(_e79);
            int16_t _e82 = local_16;
            local_15.x = _e82;
            uint _e85 = counter;
            local_38 = _e85;
            uint _e87 = local_38;
            local_25 = _e87;
            uint _e89 = local_25;
            counter = (_e89 + uint(1));
            uint _e93 = counter;
            local_39 = _e93;
            uint _e95 = local_39;
            local_26 = _e95;
            uint _e97 = local_26;
            local_17 = int16_t(_e97);
            int16_t _e100 = local_17;
            local_15.y = _e100;
            uint _e102 = counter;
            local_40 = _e102;
            uint _e104 = local_40;
            local_27 = _e104;
            uint _e106 = local_27;
            counter = (_e106 + uint(1));
            uint _e110 = counter;
            local_41 = _e110;
            uint _e112 = local_41;
            local_28 = _e112;
            uint _e114 = local_28;
            local_18 = int16_t(_e114);
            int16_t _e117 = local_18;
            local_15.z = _e117;
            short3_ _e119 = local_15;
            local = _e119;
            local_35 = true;
            break;
        }
        uint _e122 = counter;
        local_42 = _e122;
        uint _e124 = local_42;
        counter = (_e124 + 3u);
        uint _e127 = counter;
        local_43 = _e127;
        uint _e129 = local_43;
        local_29 = _e129;
        uint _e131 = local_29;
        counter = (_e131 + uint(1));
        uint _e135 = counter;
        local_44 = _e135;
        uint _e137 = local_44;
        local_30 = _e137;
        uint _e139 = local_30;
        local_20 = int16_t(_e139);
        int16_t _e142 = local_20;
        local_19.x = _e142;
        uint _e145 = counter;
        local_45 = _e145;
        uint _e147 = local_45;
        local_31 = _e147;
        uint _e149 = local_31;
        counter = (_e149 + uint(1));
        uint _e153 = counter;
        local_46 = _e153;
        uint _e155 = local_46;
        local_32 = _e155;
        uint _e157 = local_32;
        local_21 = int16_t(_e157);
        int16_t _e160 = local_21;
        local_19.y = _e160;
        uint _e162 = counter;
        local_47 = _e162;
        uint _e164 = local_47;
        local_33 = _e164;
        uint _e166 = local_33;
        counter = (_e166 + uint(1));
        uint _e170 = counter;
        local_48 = _e170;
        uint _e172 = local_48;
        local_34 = _e172;
        uint _e174 = local_34;
        local_22 = int16_t(_e174);
        int16_t _e177 = local_22;
        local_19.z = _e177;
        short3_ _e179 = local_19;
        local = _e179;
        local_35 = true;
        break;
        break;
    }
    short3_ _e183 = local;
    _group_0_binding_1_cs[base] = _e183;
    short3_ _e188 = _group_0_binding_0_cs[lane];
    local_50 = _e188;
    short3_ _e190 = local_50;
    local_49 = _e190;
    short3_ _e192 = local_49;
    short3_ _e193 = vreturn16_copy_short3_(_e192);
    local_1 = uint((base + 1u));
    uint _e198 = local_1;
    _group_0_binding_1_cs[_e198] = _e193;
    short1_ _e200 = vreturn16_one();
    one = _e200;
    i16vec2 _e202 = vreturn16_pair();
    pair = _e202;
    i16vec4 _e204 = vreturn16_four();
    four = _e204;
    ushort3_ _e206 = vreturn16_empty();
    empty = _e206;
    int16_t _e209 = one.x;
    int16_t _e211 = pair.x;
    int16_t _e213 = pair.y;
    local_2 = uint((base + 3u));
    uint _e219 = local_2;
    _group_0_binding_1_cs[_e219] = short3_(_e209, _e211, _e213);
    int16_t _e222 = four.x;
    int16_t _e224 = four.y;
    int16_t _e226 = four.z;
    local_3 = uint((base + 4u));
    uint _e232 = local_3;
    _group_0_binding_1_cs[_e232] = short3_(_e222, _e224, _e226);
    int16_t _e235 = four.w;
    uint _e236 = counter;
    local_4 = uint((base + 5u));
    uint _e245 = local_4;
    _group_0_binding_1_cs[_e245] = short3_(_e235, int16_t(_e236), int16_t(0));
    uint16_t _e248 = empty.x;
    uint16_t _e251 = empty.y;
    uint16_t _e254 = empty.z;
    local_5 = uint((base + 6u));
    uint _e261 = local_5;
    _group_0_binding_1_cs[_e261] = short3_(int16_t(_e248), int16_t(_e251), int16_t(_e254));
    ushort1_ _e263 = vreturn16_uone();
    uone = _e263;
    u16vec2 _e265 = vreturn16_upair();
    upair = _e265;
    u16vec4 _e267 = vreturn16_ufour();
    ufour = _e267;
    uint offset = (4u + (lane * 12u));
    uint16_t _e274 = uone.x;
    _group_0_binding_2_cs[offset] = uint(_e274);
    uint16_t _e279 = upair.x;
    local_6 = uint((offset + 1u));
    uint _e285 = local_6;
    _group_0_binding_2_cs[_e285] = uint(_e279);
    uint16_t _e288 = upair.y;
    local_7 = uint((offset + 2u));
    uint _e294 = local_7;
    _group_0_binding_2_cs[_e294] = uint(_e288);
    uint16_t _e297 = ufour.x;
    local_8 = uint((offset + 3u));
    uint _e303 = local_8;
    _group_0_binding_2_cs[_e303] = uint(_e297);
    uint16_t _e306 = ufour.y;
    local_9 = uint((offset + 4u));
    uint _e312 = local_9;
    _group_0_binding_2_cs[_e312] = uint(_e306);
    uint16_t _e315 = ufour.z;
    local_10 = uint((offset + 5u));
    uint _e321 = local_10;
    _group_0_binding_2_cs[_e321] = uint(_e315);
    uint16_t _e324 = ufour.w;
    local_11 = uint((offset + 6u));
    uint _e330 = local_11;
    _group_0_binding_2_cs[_e330] = uint(_e324);
    int16_t _e333 = one.x;
    local_12 = uint((offset + 7u));
    uint _e340 = local_12;
    _group_0_binding_2_cs[_e340] = uint(int(_e333));
    int16_t _e343 = pair.x;
    local_13 = uint((offset + 8u));
    uint _e350 = local_13;
    _group_0_binding_2_cs[_e350] = uint(int(_e343));
    uint _e352 = counter;
    local_14 = uint((offset + 9u));
    uint _e357 = local_14;
    _group_0_binding_2_cs[_e357] = _e352;
}

