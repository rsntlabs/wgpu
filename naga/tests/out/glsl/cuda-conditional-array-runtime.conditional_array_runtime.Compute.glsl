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


void main() {
    uvec3 blockIdx = gl_WorkGroupID;
    uvec3 threadIdx = gl_LocalInvocationID;
    bool flag = false;
    uint a[4] = uint[4](0u, 0u, 0u, 0u);
    uint b[4] = uint[4](0u, 0u, 0u, 0u);
    uint c = 0u;
    uint local = 0u;
    uint local_1 = 0u;
    uint i = 0u;
    uint local_2 = 0u;
    uint local_3 = 0u;
    uint local_4 = 0u;
    uint local_5 = 0u;
    uint local_6 = 0u;
    uint next = 0u;
    uint local_7 = 0u;
    uint local_8 = 0u;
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
    uint local_21 = 0u;
    uint local_22 = 0u;
    uint local_23 = 0u;
    uint local_24 = 0u;
    uint local_25 = 0u;
    uint local_26 = 0u;
    uint local_27 = 0u;
    uint count_1 = _group_0_binding_2_cs.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    uint _e13 = _group_0_binding_0_cs[lane];
    bool seed = ((_e13 & 1u) != 0u);
    flag = seed;
    a[0] = 10u;
    a[1] = 11u;
    a[2] = 12u;
    a[3] = 13u;
    b[0] = 20u;
    b[1] = 21u;
    b[2] = 22u;
    b[3] = 23u;
    c = 0u;
    bool _e39 = flag;
    if (_e39) {
        uint _e40 = c;
        c = (_e40 + uint(1));
        local = 4u;
    } else {
        uint _e46 = c;
        c = (_e46 + 2u);
        local = 5u;
    }
    uint _e51 = c;
    c = (_e51 + uint(1));
    uint _e56 = local;
    switch(_e56) {
        case 4u: {
            local_22 = 4u;
            break;
        }
        default: {
            local_22 = 5u;
            break;
        }
    }
    uint _e62 = local_22;
    switch(_e62) {
        case 4u: {
            uint _e64 = a[_e51];
            local_23 = _e64;
            break;
        }
        default: {
            uint _e67 = b[_e51];
            local_23 = _e67;
            break;
        }
    }
    uint got = local_23;
    uint base = (4u + (lane * 20u));
    _group_0_binding_1_cs[base] = got;
    uint _e77 = c;
    local_1 = uint((base + 1u));
    uint _e82 = local_1;
    _group_0_binding_1_cs[_e82] = _e77;
    i = 0u;
    bool _e86 = flag;
    if (_e86) {
        local_2 = 4u;
    } else {
        local_2 = 5u;
    }
    uint _e91 = i;
    i = (_e91 + uint(1));
    uint _e95 = i;
    local_3 = uint((base + 17u));
    uint _e100 = local_3;
    _group_0_binding_1_cs[_e100] = _e95;
    bool _e102 = flag;
    flag = !(_e102);
    i = 3u;
    uint _e106 = (70u + lane);
    uint _e108 = local_2;
    switch(_e108) {
        case 4u: {
            local_24 = 4u;
            break;
        }
        default: {
            local_24 = 5u;
            break;
        }
    }
    uint _e114 = local_24;
    switch(_e114) {
        case 4u: {
            a[_e91] = _e106;
            break;
        }
        default: {
            b[_e91] = _e106;
            break;
        }
    }
    uint _e119 = a[0];
    local_4 = uint((base + 2u));
    uint _e124 = local_4;
    _group_0_binding_1_cs[_e124] = _e119;
    uint _e128 = b[0];
    local_5 = uint((base + 3u));
    uint _e133 = local_5;
    _group_0_binding_1_cs[_e133] = _e128;
    uint _e135 = i;
    local_6 = uint((base + 4u));
    uint _e140 = local_6;
    _group_0_binding_1_cs[_e140] = _e135;
    flag = seed;
    next = 1u;
    bool _e144 = flag;
    if (_e144) {
        local_7 = 4u;
    } else {
        local_7 = 5u;
    }
    bool _e149 = flag;
    flag = !(_e149);
    uint _e151 = next;
    next = (_e151 + uint(1));
    uint _e156 = local_7;
    switch(_e156) {
        case 4u: {
            local_25 = 4u;
            break;
        }
        default: {
            local_25 = 5u;
            break;
        }
    }
    uint _e162 = local_25;
    switch(_e162) {
        case 4u: {
            uint _e164 = a[_e151];
            local_26 = _e164;
            break;
        }
        default: {
            uint _e167 = b[_e151];
            local_26 = _e167;
            break;
        }
    }
    uint _e170 = local_26;
    uint _e172 = (_e170 + 5u);
    uint _e173 = local_25;
    switch(_e173) {
        case 4u: {
            a[_e151] = _e172;
            break;
        }
        default: {
            b[_e151] = _e172;
            break;
        }
    }
    uint _e176 = next;
    local_8 = uint((base + 18u));
    uint _e181 = local_8;
    _group_0_binding_1_cs[_e181] = _e176;
    bool _e183 = flag;
    local_9 = uint((base + 5u));
    uint _e189 = local_9;
    _group_0_binding_1_cs[_e189] = uint(_e183);
    uint _e193 = a[1];
    local_10 = uint((base + 6u));
    uint _e198 = local_10;
    _group_0_binding_1_cs[_e198] = _e193;
    uint _e202 = b[1];
    local_11 = uint((base + 7u));
    uint _e207 = local_11;
    _group_0_binding_1_cs[_e207] = _e202;
    flag = seed;
    c = 0u;
    uint _e211 = (90u + lane);
    bool _e212 = flag;
    if (_e212) {
        uint _e213 = c;
        c = (_e213 + uint(1));
        local_12 = 4u;
    } else {
        uint _e219 = c;
        c = (_e219 + 2u);
        local_12 = 5u;
    }
    uint _e224 = c;
    c = (_e224 + uint(1));
    uint _e229 = local_12;
    switch(_e229) {
        case 4u: {
            local_27 = 4u;
            break;
        }
        default: {
            local_27 = 5u;
            break;
        }
    }
    uint _e235 = local_27;
    switch(_e235) {
        case 4u: {
            a[_e224] = _e211;
            break;
        }
        default: {
            b[_e224] = _e211;
            break;
        }
    }
    uint _e238 = c;
    local_13 = uint((base + 8u));
    uint _e243 = local_13;
    _group_0_binding_1_cs[_e243] = _e238;
    uint _e247 = a[0];
    local_14 = uint((base + 9u));
    uint _e252 = local_14;
    _group_0_binding_1_cs[_e252] = _e247;
    uint _e256 = a[1];
    local_15 = uint((base + 10u));
    uint _e261 = local_15;
    _group_0_binding_1_cs[_e261] = _e256;
    uint _e265 = a[2];
    local_16 = uint((base + 11u));
    uint _e270 = local_16;
    _group_0_binding_1_cs[_e270] = _e265;
    uint _e274 = a[3];
    local_17 = uint((base + 12u));
    uint _e279 = local_17;
    _group_0_binding_1_cs[_e279] = _e274;
    uint _e283 = b[0];
    local_18 = uint((base + 13u));
    uint _e288 = local_18;
    _group_0_binding_1_cs[_e288] = _e283;
    uint _e292 = b[1];
    local_19 = uint((base + 14u));
    uint _e297 = local_19;
    _group_0_binding_1_cs[_e297] = _e292;
    uint _e301 = b[2];
    local_20 = uint((base + 15u));
    uint _e306 = local_20;
    _group_0_binding_1_cs[_e306] = _e301;
    uint _e310 = b[3];
    local_21 = uint((base + 16u));
    uint _e315 = local_21;
    _group_0_binding_1_cs[_e315] = _e310;
}

