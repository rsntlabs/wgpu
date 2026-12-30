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
    short1_ local_22 = short1_(int16_t(0));
    local_22.x = int16_t(-(7));
    short1_ _e5 = local_22;
    return _e5;
}

i16vec2 vreturn16_pair() {
    i16vec2 local_23 = i16vec2(0);
    local_23.x = int16_t(-(32768));
    local_23.y = int16_t(32767);
    i16vec2 _e8 = local_23;
    return _e8;
}

i16vec4 vreturn16_four() {
    i16vec4 local_24 = i16vec4(0);
    local_24.x = int16_t(-(9));
    local_24.y = int16_t(0);
    local_24.z = int16_t(0);
    local_24.w = int16_t(0);
    i16vec4 _e11 = local_24;
    return _e11;
}

ushort1_ vreturn16_uone() {
    ushort1_ local_25 = ushort1_(uint16_t(0));
    local_25.x = uint16_t(65535);
    ushort1_ _e4 = local_25;
    return _e4;
}

u16vec2 vreturn16_upair() {
    u16vec2 local_26 = u16vec2(0u);
    local_26.x = uint16_t(65535);
    local_26.y = uint16_t(32768);
    u16vec2 _e7 = local_26;
    return _e7;
}

ushort3_ vreturn16_empty() {
    ushort3_ local_27 = ushort3_(uint16_t(0), uint16_t(0), uint16_t(0));
    local_27 = ushort3_(uint16_t(0), uint16_t(0), uint16_t(0));
    ushort3_ _e2 = local_27;
    return _e2;
}

u16vec4 vreturn16_ufour() {
    u16vec4 local_28 = u16vec4(0u);
    local_28.x = uint16_t(65535);
    local_28.y = uint16_t(32768);
    local_28.z = uint16_t(0);
    local_28.w = uint16_t(0);
    u16vec4 _e11 = local_28;
    return _e11;
}

short3_ vreturn16_copy_short3_(short3_ value) {
    short3_ value_1 = short3_(int16_t(0), int16_t(0), int16_t(0));
    short3_ local_29 = short3_(int16_t(0), int16_t(0), int16_t(0));
    value_1 = value;
    short3_ _e3 = value_1;
    local_29 = _e3;
    short3_ _e4 = local_29;
    return _e4;
}

void main() {
    uvec3 blockIdx = gl_WorkGroupID;
    uvec3 threadIdx = gl_LocalInvocationID;
    uint counter = 0u;
    short3_ local = short3_(int16_t(0), int16_t(0), int16_t(0));
    short1_ one = short1_(int16_t(0));
    i16vec2 pair = i16vec2(0);
    i16vec4 four = i16vec4(0);
    ushort3_ empty = ushort3_(uint16_t(0), uint16_t(0), uint16_t(0));
    ushort1_ uone = ushort1_(uint16_t(0));
    u16vec2 upair = u16vec2(0u);
    u16vec4 ufour = u16vec4(0u);
    bool early = false;
    short3_ local_1 = short3_(int16_t(0), int16_t(0), int16_t(0));
    int16_t local_2 = int16_t(0);
    int16_t local_3 = int16_t(0);
    int16_t local_4 = int16_t(0);
    short3_ local_5 = short3_(int16_t(0), int16_t(0), int16_t(0));
    int16_t local_6 = int16_t(0);
    int16_t local_7 = int16_t(0);
    int16_t local_8 = int16_t(0);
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
    uint count_1 = _group_0_binding_3_cs.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    uint base = (1u + (lane * 8u));
    counter = 0u;
    early = false;
    local_1 = short3_(int16_t(0), int16_t(0), int16_t(0));
    local_2 = int16_t(0);
    local_3 = int16_t(0);
    local_4 = int16_t(0);
    local_5 = short3_(int16_t(0), int16_t(0), int16_t(0));
    local_6 = int16_t(0);
    local_7 = int16_t(0);
    local_8 = int16_t(0);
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
            local_2 = int16_t(_e75);
            int16_t _e78 = local_2;
            local_1.x = _e78;
            uint _e81 = counter;
            local_11 = _e81;
            uint _e83 = local_11;
            counter = (_e83 + uint(1));
            uint _e87 = counter;
            local_12 = _e87;
            uint _e89 = local_12;
            local_3 = int16_t(_e89);
            int16_t _e92 = local_3;
            local_1.y = _e92;
            uint _e94 = counter;
            local_13 = _e94;
            uint _e96 = local_13;
            counter = (_e96 + uint(1));
            uint _e100 = counter;
            local_14 = _e100;
            uint _e102 = local_14;
            local_4 = int16_t(_e102);
            int16_t _e105 = local_4;
            local_1.z = _e105;
            short3_ _e107 = local_1;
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
        local_6 = int16_t(_e121);
        int16_t _e124 = local_6;
        local_5.x = _e124;
        uint _e127 = counter;
        local_17 = _e127;
        uint _e129 = local_17;
        counter = (_e129 + uint(1));
        uint _e133 = counter;
        local_18 = _e133;
        uint _e135 = local_18;
        local_7 = int16_t(_e135);
        int16_t _e138 = local_7;
        local_5.y = _e138;
        uint _e140 = counter;
        local_19 = _e140;
        uint _e142 = local_19;
        counter = (_e142 + uint(1));
        uint _e146 = counter;
        local_20 = _e146;
        uint _e148 = local_20;
        local_8 = int16_t(_e148);
        int16_t _e151 = local_8;
        local_5.z = _e151;
        short3_ _e153 = local_5;
        local = _e153;
        local_21 = true;
        break;
        break;
    }
    short3_ _e157 = local;
    _group_0_binding_1_cs[base] = _e157;
    short3_ _e162 = _group_0_binding_0_cs[lane];
    short3_ _e163 = vreturn16_copy_short3_(_e162);
    _group_0_binding_1_cs[uint((base + 1u))] = _e163;
    short1_ _e168 = vreturn16_one();
    one = _e168;
    i16vec2 _e170 = vreturn16_pair();
    pair = _e170;
    i16vec4 _e172 = vreturn16_four();
    four = _e172;
    ushort3_ _e174 = vreturn16_empty();
    empty = _e174;
    int16_t _e177 = one.x;
    int16_t _e179 = pair.x;
    int16_t _e181 = pair.y;
    _group_0_binding_1_cs[uint((base + 3u))] = short3_(_e177, _e179, _e181);
    int16_t _e188 = four.x;
    int16_t _e190 = four.y;
    int16_t _e192 = four.z;
    _group_0_binding_1_cs[uint((base + 4u))] = short3_(_e188, _e190, _e192);
    int16_t _e199 = four.w;
    uint _e200 = counter;
    _group_0_binding_1_cs[uint((base + 5u))] = short3_(_e199, int16_t(_e200), int16_t(0));
    uint16_t _e210 = empty.x;
    uint16_t _e213 = empty.y;
    uint16_t _e216 = empty.z;
    _group_0_binding_1_cs[uint((base + 6u))] = short3_(int16_t(_e210), int16_t(_e213), int16_t(_e216));
    ushort1_ _e223 = vreturn16_uone();
    uone = _e223;
    u16vec2 _e225 = vreturn16_upair();
    upair = _e225;
    u16vec4 _e227 = vreturn16_ufour();
    ufour = _e227;
    uint offset = (4u + (lane * 12u));
    uint16_t _e234 = uone.x;
    _group_0_binding_2_cs[offset] = uint(_e234);
    uint16_t _e239 = upair.x;
    _group_0_binding_2_cs[uint((offset + 1u))] = uint(_e239);
    uint16_t _e246 = upair.y;
    _group_0_binding_2_cs[uint((offset + 2u))] = uint(_e246);
    uint16_t _e253 = ufour.x;
    _group_0_binding_2_cs[uint((offset + 3u))] = uint(_e253);
    uint16_t _e260 = ufour.y;
    _group_0_binding_2_cs[uint((offset + 4u))] = uint(_e260);
    uint16_t _e267 = ufour.z;
    _group_0_binding_2_cs[uint((offset + 5u))] = uint(_e267);
    uint16_t _e274 = ufour.w;
    _group_0_binding_2_cs[uint((offset + 6u))] = uint(_e274);
    int16_t _e281 = one.x;
    _group_0_binding_2_cs[uint((offset + 7u))] = uint(int(_e281));
    int16_t _e289 = pair.x;
    _group_0_binding_2_cs[uint((offset + 8u))] = uint(int(_e289));
    uint _e296 = counter;
    _group_0_binding_2_cs[uint((offset + 9u))] = _e296;
}

