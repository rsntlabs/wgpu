#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

layout(std430) buffer type_1_block_0Compute { uint _group_0_binding_0_cs[]; };

layout(std430) readonly buffer type_1_block_1Compute { uint _group_0_binding_1_cs[]; };


void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    uint row = 0u;
    uint a = 0u;
    uint b = 0u;
    uint base = 0u;
    uint value = 0u;
    uint local = 0u;
    bool local_1 = false;
    bool local_2 = false;
    uint index = 0u;
    uint scale = 0u;
    uint scale_1 = 0u;
    uint scale_2 = 0u;
    uint scale_3 = 0u;
    uint scale_4 = 0u;
    uint scale_5 = 0u;
    uint scale_6 = 0u;
    uint scale_7 = 0u;
    uint lane = threadIdx.x;
    uint count = _group_0_binding_1_cs[uint(0)];
    {
        row = lane;
        bool loop_init = true;
        while(true) {
            if (!loop_init) {
                uint _e86 = row;
                row = (_e86 + 4u);
            }
            loop_init = false;
            uint _e8 = row;
            if ((_e8 < count)) {
            } else {
                break;
            }
            uint _e10 = row;
            uint _e17 = _group_0_binding_1_cs[uint((1u + (_e10 * 2u)))];
            a = _e17;
            uint _e19 = row;
            uint _e26 = _group_0_binding_1_cs[uint((2u + (_e19 * 2u)))];
            b = _e26;
            uint _e28 = row;
            base = (4u + (_e28 * 4u));
            uint _e34 = a;
            int _e35 = int(_e34);
            uint _e36 = b;
            int _e37 = int(_e36);
            uint _e44 = base;
            _group_0_binding_0_cs[_e44] = uint(((_e35 & _e37) + ((_e35 ^ _e37) >> 1u)));
            uint _e47 = a;
            int _e48 = int(_e47);
            uint _e49 = b;
            int _e50 = int(_e49);
            uint _e57 = base;
            _group_0_binding_0_cs[uint((_e57 + 1u))] = uint(((_e48 | _e50) - ((_e48 ^ _e50) >> 1u)));
            uint _e62 = a;
            uint _e63 = b;
            uint _e69 = base;
            _group_0_binding_0_cs[uint((_e69 + 2u))] = ((_e62 & _e63) + ((_e62 ^ _e63) >> 1u));
            uint _e74 = a;
            uint _e75 = b;
            uint _e81 = base;
            _group_0_binding_0_cs[uint((_e81 + 3u))] = ((_e74 | _e75) - ((_e74 ^ _e75) >> 1u));
        }
    }
    uint base_1 = ((4u + (count * 4u)) + (lane * 10u));
    value = 1u;
    scale = 0u;
    scale = 3u;
    uint _e102 = value;
    value = (_e102 + uint(1));
    uint _e106 = scale;
    int _e108 = int((_e102 * _e106));
    scale_1 = 0u;
    scale_1 = 5u;
    uint _e113 = value;
    value = (_e113 + uint(1));
    uint _e117 = scale_1;
    int _e119 = int((_e113 * _e117));
    _group_0_binding_0_cs[base_1] = uint(((_e108 & _e119) + ((_e108 ^ _e119) >> 1u)));
    scale_2 = 0u;
    scale_2 = 3u;
    uint _e132 = value;
    value = (_e132 + uint(1));
    uint _e136 = scale_2;
    int _e138 = int((_e132 * _e136));
    scale_3 = 0u;
    scale_3 = 5u;
    uint _e143 = value;
    value = (_e143 + uint(1));
    uint _e147 = scale_3;
    int _e149 = int((_e143 * _e147));
    _group_0_binding_0_cs[uint((base_1 + 1u))] = uint(((_e138 | _e149) - ((_e138 ^ _e149) >> 1u)));
    scale_4 = 0u;
    scale_4 = 3u;
    uint _e164 = value;
    value = (_e164 + uint(1));
    uint _e168 = scale_4;
    uint _e169 = (_e164 * _e168);
    scale_5 = 0u;
    scale_5 = 5u;
    uint _e174 = value;
    value = (_e174 + uint(1));
    uint _e178 = scale_5;
    uint _e179 = (_e174 * _e178);
    _group_0_binding_0_cs[uint((base_1 + 2u))] = ((_e169 & _e179) + ((_e169 ^ _e179) >> 1u));
    scale_6 = 0u;
    scale_6 = 3u;
    uint _e193 = value;
    value = (_e193 + uint(1));
    uint _e197 = scale_6;
    uint _e198 = (_e193 * _e197);
    scale_7 = 0u;
    scale_7 = 5u;
    uint _e203 = value;
    value = (_e203 + uint(1));
    uint _e207 = scale_7;
    uint _e208 = (_e203 * _e207);
    _group_0_binding_0_cs[uint((base_1 + 3u))] = ((_e198 | _e208) - ((_e198 ^ _e208) >> 1u));
    if (((lane & 1u) == 0u)) {
        uint _e222 = value;
        value = (_e222 + uint(1));
        uint _e226 = value;
        value = (_e226 + uint(1));
        local = ((_e222 & _e226) + ((_e222 ^ _e226) >> 1u));
    } else {
        local = 0u;
    }
    uint _e238 = value;
    _group_0_binding_0_cs[uint((base_1 + 4u))] = _e238;
    local_1 = false;
    if (false) {
        uint _e245 = value;
        value = (_e245 + uint(1));
        int _e249 = int(_e245);
        uint _e250 = value;
        value = (_e250 + uint(1));
        int _e254 = int(_e250);
        local_1 = (((_e249 & _e254) + ((_e249 ^ _e254) >> 1u)) != 0);
    }
    local_2 = true;
    if (true) {
    } else {
        uint _e264 = value;
        value = (_e264 + uint(1));
        uint _e268 = value;
        value = (_e268 + uint(1));
        local_2 = (((_e264 | _e268) - ((_e264 ^ _e268) >> 1u)) != 0u);
    }
    uint _e279 = value;
    value = (_e279 + uint(1));
    uint _e283 = value;
    value = (_e283 + uint(1));
    uint _e287 = value;
    _group_0_binding_0_cs[uint((base_1 + 5u))] = _e287;
    index = 1u;
    uint _e294 = index;
    index = (_e294 + uint(1));
    uint _e299 = _group_0_binding_1_cs[_e294];
    uint _e300 = index;
    index = (_e300 + uint(1));
    uint _e305 = _group_0_binding_1_cs[_e300];
    _group_0_binding_0_cs[uint((base_1 + 6u))] = ((_e299 & _e305) + ((_e299 ^ _e305) >> 1u));
    uint _e315 = index;
    _group_0_binding_0_cs[uint((base_1 + 7u))] = _e315;
    int _e321 = -(1);
    _group_0_binding_0_cs[uint((base_1 + 8u))] = uint(((_e321 & 0) + ((_e321 ^ 0) >> 1u)));
    int _e334 = -(1);
    _group_0_binding_0_cs[uint((base_1 + 9u))] = uint(((_e334 | 0) - ((_e334 ^ 0) >> 1u)));
}

