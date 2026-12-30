#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct type_11 {
    uint value;
};
layout(std430) readonly buffer type_10_block_0Compute { uint _group_0_binding_0_cs[]; };

layout(std430) buffer type_10_block_1Compute { uint _group_0_binding_1_cs[]; };

layout(std140) uniform type_11_block_2Compute { type_11 _group_0_binding_2_cs; };


ivec4 vector_return_partial() {
    ivec4 local_29 = ivec4(0);
    local_29.x = 7;
    local_29.y = 0;
    local_29.z = 0;
    local_29.w = 0;
    ivec4 _e9 = local_29;
    return _e9;
}

uvec2 vector_return_empty() {
    uvec2 local_30 = uvec2(0u);
    local_30 = uvec2(0u);
    uvec2 _e2 = local_30;
    return _e2;
}

uvec4 vector_return_words() {
    uvec4 local_31 = uvec4(0u);
    local_31.x = 11u;
    local_31.y = 13u;
    local_31.z = 17u;
    local_31.w = 19u;
    uvec4 _e9 = local_31;
    return _e9;
}

vec2 vector_return_reals() {
    vec2 local_32 = vec2(0.0);
    local_32.x = float(1);
    local_32.y = float(2);
    vec2 _e7 = local_32;
    return _e7;
}

vec4 vector_return_real_partial() {
    vec4 local_33 = vec4(0.0);
    local_33.x = 3.0;
    local_33.y = 4.0;
    local_33.z = 0.0;
    local_33.w = 0.0;
    vec4 _e9 = local_33;
    return _e9;
}

ivec2 vector_return_copy_int2_(ivec2 value) {
    ivec2 value_1 = ivec2(0);
    ivec2 local_34 = ivec2(0);
    value_1 = value;
    ivec2 _e3 = value_1;
    local_34 = _e3;
    ivec2 _e4 = local_34;
    return _e4;
}

void main() {
    uvec3 blockIdx = gl_WorkGroupID;
    uvec3 threadIdx = gl_LocalInvocationID;
    uint counter = 0u;
    ivec2 pair = ivec2(0);
    ivec2 local = ivec2(0);
    ivec4 four = ivec4(0);
    ivec4 partial = ivec4(0);
    uvec2 empty = uvec2(0u);
    uvec4 words = uvec4(0u);
    vec2 reals = vec2(0.0);
    vec4 real_partial = vec4(0.0);
    ivec2 original = ivec2(0);
    ivec2 copied = ivec2(0);
    bool early = false;
    ivec2 local_1 = ivec2(0);
    int local_2 = 0;
    int local_3 = 0;
    ivec2 local_4 = ivec2(0);
    int local_5 = 0;
    int local_6 = 0;
    uint local_7 = 0u;
    uint local_8 = 0u;
    uint local_9 = 0u;
    uint local_10 = 0u;
    uint local_11 = 0u;
    uint local_12 = 0u;
    uint local_13 = 0u;
    uint local_14 = 0u;
    bool local_15 = false;
    ivec4 local_16 = ivec4(0);
    int local_17 = 0;
    int local_18 = 0;
    int local_19 = 0;
    int local_20 = 0;
    uint local_21 = 0u;
    uint local_22 = 0u;
    uint local_23 = 0u;
    uint local_24 = 0u;
    uint local_25 = 0u;
    uint local_26 = 0u;
    uint local_27 = 0u;
    uint local_28 = 0u;
    uint count_1 = _group_0_binding_2_cs.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    uint seed = _group_0_binding_0_cs[lane];
    counter = 0u;
    early = false;
    local_1 = ivec2(0);
    local_2 = 0;
    local_3 = 0;
    local_4 = ivec2(0);
    local_5 = 0;
    local_6 = 0;
    local_7 = 0u;
    local_8 = 0u;
    local_9 = 0u;
    local_10 = 0u;
    local_11 = 0u;
    local_12 = 0u;
    local_13 = 0u;
    local_14 = 0u;
    local_15 = false;
    while(true) {
        early = ((seed & 1u) != 0u);
        bool _e53 = early;
        if (_e53) {
            uint _e54 = counter;
            local_7 = _e54;
            uint _e56 = local_7;
            counter = (_e56 + uint(1));
            uint _e60 = counter;
            local_8 = _e60;
            uint _e62 = local_8;
            local_2 = int(_e62);
            int _e65 = local_2;
            local_1.x = _e65;
            uint _e68 = counter;
            local_9 = _e68;
            uint _e70 = local_9;
            counter = (_e70 + uint(1));
            uint _e74 = counter;
            local_10 = _e74;
            uint _e76 = local_10;
            local_3 = int(_e76);
            int _e79 = local_3;
            local_1.y = _e79;
            ivec2 _e81 = local_1;
            local = _e81;
            local_15 = true;
            break;
        }
        uint _e84 = counter;
        counter = (_e84 + 3u);
        uint _e87 = counter;
        local_11 = _e87;
        uint _e89 = local_11;
        counter = (_e89 + uint(1));
        uint _e93 = counter;
        local_12 = _e93;
        uint _e95 = local_12;
        local_5 = int(_e95);
        int _e98 = local_5;
        local_4.x = _e98;
        uint _e101 = counter;
        local_13 = _e101;
        uint _e103 = local_13;
        counter = (_e103 + uint(1));
        uint _e107 = counter;
        local_14 = _e107;
        uint _e109 = local_14;
        local_6 = int(_e109);
        int _e112 = local_6;
        local_4.y = _e112;
        ivec2 _e114 = local_4;
        local = _e114;
        local_15 = true;
        break;
        break;
    }
    ivec2 _e118 = local;
    pair = _e118;
    local_16 = ivec4(0);
    local_17 = 0;
    local_18 = 0;
    local_19 = 0;
    local_20 = 0;
    local_21 = 0u;
    local_22 = 0u;
    local_23 = 0u;
    local_24 = 0u;
    local_25 = 0u;
    local_26 = 0u;
    local_27 = 0u;
    local_28 = 0u;
    uint _e146 = counter;
    local_21 = _e146;
    uint _e148 = local_21;
    counter = (_e148 + uint(1));
    uint _e152 = counter;
    local_22 = _e152;
    uint _e154 = local_22;
    local_17 = int(_e154);
    int _e157 = local_17;
    local_16.x = _e157;
    uint _e160 = counter;
    local_23 = _e160;
    uint _e162 = local_23;
    counter = (_e162 + uint(1));
    uint _e166 = counter;
    local_24 = _e166;
    uint _e168 = local_24;
    local_18 = int(_e168);
    int _e171 = local_18;
    local_16.y = _e171;
    uint _e173 = counter;
    local_25 = _e173;
    uint _e175 = local_25;
    counter = (_e175 + uint(1));
    uint _e179 = counter;
    local_26 = _e179;
    uint _e181 = local_26;
    local_19 = int(_e181);
    int _e184 = local_19;
    local_16.z = _e184;
    uint _e186 = counter;
    local_27 = _e186;
    uint _e188 = local_27;
    counter = (_e188 + uint(1));
    uint _e192 = counter;
    local_28 = _e192;
    uint _e194 = local_28;
    local_20 = int(_e194);
    int _e197 = local_20;
    local_16.w = _e197;
    ivec4 _e199 = local_16;
    four = _e199;
    ivec4 _e201 = vector_return_partial();
    partial = _e201;
    uvec2 _e203 = vector_return_empty();
    empty = _e203;
    uvec4 _e205 = vector_return_words();
    words = _e205;
    vec2 _e207 = vector_return_reals();
    reals = _e207;
    vec4 _e209 = vector_return_real_partial();
    real_partial = _e209;
    original.x = int(seed);
    original.y = int((seed + 1u));
    ivec2 _e218 = original;
    ivec2 _e219 = vector_return_copy_int2_(_e218);
    copied = _e219;
    uint base = (4u + (lane * 28u));
    int _e226 = pair.x;
    _group_0_binding_1_cs[base] = uint(_e226);
    int _e231 = pair.y;
    _group_0_binding_1_cs[uint((base + 1u))] = uint(_e231);
    int _e238 = four.x;
    _group_0_binding_1_cs[uint((base + 2u))] = uint(_e238);
    int _e245 = four.y;
    _group_0_binding_1_cs[uint((base + 3u))] = uint(_e245);
    int _e252 = four.z;
    _group_0_binding_1_cs[uint((base + 4u))] = uint(_e252);
    int _e259 = four.w;
    _group_0_binding_1_cs[uint((base + 5u))] = uint(_e259);
    uint _e265 = counter;
    _group_0_binding_1_cs[uint((base + 6u))] = _e265;
    int _e271 = partial.x;
    _group_0_binding_1_cs[uint((base + 7u))] = uint(_e271);
    int _e278 = partial.y;
    _group_0_binding_1_cs[uint((base + 8u))] = uint(_e278);
    int _e285 = partial.z;
    _group_0_binding_1_cs[uint((base + 9u))] = uint(_e285);
    int _e292 = partial.w;
    _group_0_binding_1_cs[uint((base + 10u))] = uint(_e292);
    uint _e299 = empty.x;
    _group_0_binding_1_cs[uint((base + 11u))] = _e299;
    uint _e305 = empty.y;
    _group_0_binding_1_cs[uint((base + 12u))] = _e305;
    float _e311 = reals.x;
    _group_0_binding_1_cs[uint((base + 13u))] = uint(_e311);
    float _e318 = reals.y;
    _group_0_binding_1_cs[uint((base + 14u))] = uint(_e318);
    float _e325 = real_partial.x;
    _group_0_binding_1_cs[uint((base + 15u))] = uint(_e325);
    float _e332 = real_partial.y;
    _group_0_binding_1_cs[uint((base + 16u))] = uint(_e332);
    float _e339 = real_partial.z;
    _group_0_binding_1_cs[uint((base + 17u))] = uint(_e339);
    float _e346 = real_partial.w;
    _group_0_binding_1_cs[uint((base + 18u))] = uint(_e346);
    uint _e353 = words.x;
    _group_0_binding_1_cs[uint((base + 19u))] = _e353;
    uint _e359 = words.y;
    _group_0_binding_1_cs[uint((base + 20u))] = _e359;
    uint _e365 = words.z;
    _group_0_binding_1_cs[uint((base + 21u))] = _e365;
    uint _e371 = words.w;
    _group_0_binding_1_cs[uint((base + 22u))] = _e371;
    int _e377 = copied.x;
    _group_0_binding_1_cs[uint((base + 23u))] = uint(_e377);
    int _e384 = copied.y;
    _group_0_binding_1_cs[uint((base + 24u))] = uint(_e384);
}

