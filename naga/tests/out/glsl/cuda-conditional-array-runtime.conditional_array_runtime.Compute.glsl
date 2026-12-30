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
    uint i = 0u;
    uint local_1 = 0u;
    uint next = 0u;
    uint local_2 = 0u;
    uint local_3 = 0u;
    uint local_4 = 0u;
    uint local_5 = 0u;
    uint local_6 = 0u;
    uint local_7 = 0u;
    uint local_8 = 0u;
    uint local_9 = 0u;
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
            local_4 = 4u;
            break;
        }
        default: {
            local_4 = 5u;
            break;
        }
    }
    uint _e62 = local_4;
    switch(_e62) {
        case 4u: {
            uint _e64 = a[_e51];
            local_5 = _e64;
            break;
        }
        default: {
            uint _e67 = b[_e51];
            local_5 = _e67;
            break;
        }
    }
    uint got = local_5;
    uint base = (4u + (lane * 20u));
    _group_0_binding_1_cs[base] = got;
    uint _e77 = c;
    _group_0_binding_1_cs[uint((base + 1u))] = _e77;
    i = 0u;
    bool _e84 = flag;
    if (_e84) {
        local_1 = 4u;
    } else {
        local_1 = 5u;
    }
    uint _e89 = i;
    i = (_e89 + uint(1));
    uint _e93 = i;
    _group_0_binding_1_cs[uint((base + 17u))] = _e93;
    bool _e98 = flag;
    flag = !(_e98);
    i = 3u;
    uint _e102 = (70u + lane);
    uint _e104 = local_1;
    switch(_e104) {
        case 4u: {
            local_6 = 4u;
            break;
        }
        default: {
            local_6 = 5u;
            break;
        }
    }
    uint _e110 = local_6;
    switch(_e110) {
        case 4u: {
            a[_e89] = _e102;
            break;
        }
        default: {
            b[_e89] = _e102;
            break;
        }
    }
    uint _e115 = a[0];
    _group_0_binding_1_cs[uint((base + 2u))] = _e115;
    uint _e122 = b[0];
    _group_0_binding_1_cs[uint((base + 3u))] = _e122;
    uint _e127 = i;
    _group_0_binding_1_cs[uint((base + 4u))] = _e127;
    flag = seed;
    next = 1u;
    bool _e134 = flag;
    if (_e134) {
        local_2 = 4u;
    } else {
        local_2 = 5u;
    }
    bool _e139 = flag;
    flag = !(_e139);
    uint _e141 = next;
    next = (_e141 + uint(1));
    uint _e146 = local_2;
    switch(_e146) {
        case 4u: {
            local_7 = 4u;
            break;
        }
        default: {
            local_7 = 5u;
            break;
        }
    }
    uint _e152 = local_7;
    switch(_e152) {
        case 4u: {
            uint _e154 = a[_e141];
            local_8 = _e154;
            break;
        }
        default: {
            uint _e157 = b[_e141];
            local_8 = _e157;
            break;
        }
    }
    uint _e160 = local_8;
    uint _e162 = (_e160 + 5u);
    uint _e163 = local_7;
    switch(_e163) {
        case 4u: {
            a[_e141] = _e162;
            break;
        }
        default: {
            b[_e141] = _e162;
            break;
        }
    }
    uint _e166 = next;
    _group_0_binding_1_cs[uint((base + 18u))] = _e166;
    bool _e171 = flag;
    _group_0_binding_1_cs[uint((base + 5u))] = uint(_e171);
    uint _e179 = a[1];
    _group_0_binding_1_cs[uint((base + 6u))] = _e179;
    uint _e186 = b[1];
    _group_0_binding_1_cs[uint((base + 7u))] = _e186;
    flag = seed;
    c = 0u;
    uint _e193 = (90u + lane);
    bool _e194 = flag;
    if (_e194) {
        uint _e195 = c;
        c = (_e195 + uint(1));
        local_3 = 4u;
    } else {
        uint _e201 = c;
        c = (_e201 + 2u);
        local_3 = 5u;
    }
    uint _e206 = c;
    c = (_e206 + uint(1));
    uint _e211 = local_3;
    switch(_e211) {
        case 4u: {
            local_9 = 4u;
            break;
        }
        default: {
            local_9 = 5u;
            break;
        }
    }
    uint _e217 = local_9;
    switch(_e217) {
        case 4u: {
            a[_e206] = _e193;
            break;
        }
        default: {
            b[_e206] = _e193;
            break;
        }
    }
    uint _e220 = c;
    _group_0_binding_1_cs[uint((base + 8u))] = _e220;
    uint _e227 = a[0];
    _group_0_binding_1_cs[uint((base + 9u))] = _e227;
    uint _e234 = a[1];
    _group_0_binding_1_cs[uint((base + 10u))] = _e234;
    uint _e241 = a[2];
    _group_0_binding_1_cs[uint((base + 11u))] = _e241;
    uint _e248 = a[3];
    _group_0_binding_1_cs[uint((base + 12u))] = _e248;
    uint _e255 = b[0];
    _group_0_binding_1_cs[uint((base + 13u))] = _e255;
    uint _e262 = b[1];
    _group_0_binding_1_cs[uint((base + 14u))] = _e262;
    uint _e269 = b[2];
    _group_0_binding_1_cs[uint((base + 15u))] = _e269;
    uint _e276 = b[3];
    _group_0_binding_1_cs[uint((base + 16u))] = _e276;
}

