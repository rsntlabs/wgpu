#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 64, local_size_y = 1, local_size_z = 1) in;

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
    uint bias = 0u;
    uint scale_1 = 0u;
    uint bias_1 = 0u;
    uint scale_2 = 0u;
    uint bias_2 = 0u;
    uint scale_3 = 0u;
    uint bias_3 = 0u;
    uint scale_4 = 0u;
    uint bias_4 = 0u;
    uint scale_5 = 0u;
    uint bias_5 = 0u;
    uint scale_6 = 0u;
    uint bias_6 = 0u;
    uint scale_7 = 0u;
    uint bias_7 = 0u;
    uint lane = threadIdx.x;
    uint count = _group_0_binding_1_cs[uint(0)];
    {
        row = lane;
        bool loop_init = true;
        while(true) {
            if (!loop_init) {
                uint _e252 = row;
                row = (_e252 + 64u);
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
            uint _e35 = b;
            int _e47 = ((int(((_e34 & 65535u) ^ 32768u)) - 32768) + (int(((_e35 & 65535u) ^ 32768u)) - 32768));
            int _e71 = ((int((((_e34 >> 16u) & 65535u) ^ 32768u)) - 32768) + (int((((_e35 >> 16u) & 65535u) ^ 32768u)) - 32768));
            uint _e81 = base;
            _group_0_binding_0_cs[_e81] = ((uint((((_e47 + ((_e47 < 0) ? -1 : 1)) / 2) + 65536)) & 65535u) | ((uint((((_e71 + ((_e71 < 0) ? -1 : 1)) / 2) + 65536)) & 65535u) << 16u));
            uint _e84 = a;
            uint _e85 = b;
            int _e97 = ((int(((_e84 & 255u) ^ 128u)) - 128) + (int(((_e85 & 255u) ^ 128u)) - 128));
            int _e121 = ((int((((_e84 >> 8u) & 255u) ^ 128u)) - 128) + (int((((_e85 >> 8u) & 255u) ^ 128u)) - 128));
            int _e142 = ((int((((_e84 >> 16u) & 255u) ^ 128u)) - 128) + (int((((_e85 >> 16u) & 255u) ^ 128u)) - 128));
            int _e163 = ((int((((_e84 >> 24u) & 255u) ^ 128u)) - 128) + (int((((_e85 >> 24u) & 255u) ^ 128u)) - 128));
            uint _e173 = base;
            _group_0_binding_0_cs[uint((_e173 + 1u))] = ((((uint((((_e97 + ((_e97 < 0) ? -1 : 1)) / 2) + 256)) & 255u) | ((uint((((_e121 + ((_e121 < 0) ? -1 : 1)) / 2) + 256)) & 255u) << 8u)) | ((uint((((_e142 + ((_e142 < 0) ? -1 : 1)) / 2) + 256)) & 255u) << 16u)) | ((uint((((_e163 + ((_e163 < 0) ? -1 : 1)) / 2) + 256)) & 255u) << 24u));
            uint _e178 = a;
            uint _e179 = b;
            uint _e199 = base;
            _group_0_binding_0_cs[uint((_e199 + 2u))] = ((((((_e178 & 65535u) + (_e179 & 65535u)) + 1u) >> 1u) & 65535u) | (((((((_e178 >> 16u) & 65535u) + ((_e179 >> 16u) & 65535u)) + 1u) >> 1u) & 65535u) << 16u));
            uint _e204 = a;
            uint _e205 = b;
            uint _e247 = base;
            _group_0_binding_0_cs[uint((_e247 + 3u))] = ((((((((_e204 & 255u) + (_e205 & 255u)) + 1u) >> 1u) & 255u) | (((((((_e204 >> 8u) & 255u) + ((_e205 >> 8u) & 255u)) + 1u) >> 1u) & 255u) << 8u)) | (((((((_e204 >> 16u) & 255u) + ((_e205 >> 16u) & 255u)) + 1u) >> 1u) & 255u) << 16u)) | (((((((_e204 >> 24u) & 255u) + ((_e205 >> 24u) & 255u)) + 1u) >> 1u) & 255u) << 24u));
        }
    }
    uint base_1 = ((4u + (count * 4u)) + (lane * 12u));
    value = 1u;
    scale = 0u;
    bias = 0u;
    scale = 16909060u;
    bias = 2164195711u;
    uint _e272 = value;
    value = (_e272 + uint(1));
    uint _e276 = scale;
    uint _e278 = bias;
    uint _e279 = ((_e272 * _e276) ^ _e278);
    scale_1 = 0u;
    bias_1 = 0u;
    scale_1 = 50661129u;
    bias_1 = 4261576960u;
    uint _e288 = value;
    value = (_e288 + uint(1));
    uint _e292 = scale_1;
    uint _e294 = bias_1;
    uint _e295 = ((_e288 * _e292) ^ _e294);
    int _e307 = ((int(((_e279 & 65535u) ^ 32768u)) - 32768) + (int(((_e295 & 65535u) ^ 32768u)) - 32768));
    int _e331 = ((int((((_e279 >> 16u) & 65535u) ^ 32768u)) - 32768) + (int((((_e295 >> 16u) & 65535u) ^ 32768u)) - 32768));
    _group_0_binding_0_cs[base_1] = ((uint((((_e307 + ((_e307 < 0) ? -1 : 1)) / 2) + 65536)) & 65535u) | ((uint((((_e331 + ((_e331 < 0) ? -1 : 1)) / 2) + 65536)) & 65535u) << 16u));
    scale_2 = 0u;
    bias_2 = 0u;
    scale_2 = 16909060u;
    bias_2 = 2164195711u;
    uint _e351 = value;
    value = (_e351 + uint(1));
    uint _e355 = scale_2;
    uint _e357 = bias_2;
    uint _e358 = ((_e351 * _e355) ^ _e357);
    scale_3 = 0u;
    bias_3 = 0u;
    scale_3 = 50661129u;
    bias_3 = 4261576960u;
    uint _e367 = value;
    value = (_e367 + uint(1));
    uint _e371 = scale_3;
    uint _e373 = bias_3;
    uint _e374 = ((_e367 * _e371) ^ _e373);
    int _e386 = ((int(((_e358 & 255u) ^ 128u)) - 128) + (int(((_e374 & 255u) ^ 128u)) - 128));
    int _e410 = ((int((((_e358 >> 8u) & 255u) ^ 128u)) - 128) + (int((((_e374 >> 8u) & 255u) ^ 128u)) - 128));
    int _e431 = ((int((((_e358 >> 16u) & 255u) ^ 128u)) - 128) + (int((((_e374 >> 16u) & 255u) ^ 128u)) - 128));
    int _e452 = ((int((((_e358 >> 24u) & 255u) ^ 128u)) - 128) + (int((((_e374 >> 24u) & 255u) ^ 128u)) - 128));
    _group_0_binding_0_cs[uint((base_1 + 1u))] = ((((uint((((_e386 + ((_e386 < 0) ? -1 : 1)) / 2) + 256)) & 255u) | ((uint((((_e410 + ((_e410 < 0) ? -1 : 1)) / 2) + 256)) & 255u) << 8u)) | ((uint((((_e431 + ((_e431 < 0) ? -1 : 1)) / 2) + 256)) & 255u) << 16u)) | ((uint((((_e452 + ((_e452 < 0) ? -1 : 1)) / 2) + 256)) & 255u) << 24u));
    scale_4 = 0u;
    bias_4 = 0u;
    scale_4 = 16909060u;
    bias_4 = 2164195711u;
    uint _e474 = value;
    value = (_e474 + uint(1));
    uint _e478 = scale_4;
    uint _e480 = bias_4;
    uint _e481 = ((_e474 * _e478) ^ _e480);
    scale_5 = 0u;
    bias_5 = 0u;
    scale_5 = 50661129u;
    bias_5 = 4261576960u;
    uint _e490 = value;
    value = (_e490 + uint(1));
    uint _e494 = scale_5;
    uint _e496 = bias_5;
    uint _e497 = ((_e490 * _e494) ^ _e496);
    _group_0_binding_0_cs[uint((base_1 + 2u))] = ((((((_e481 & 65535u) + (_e497 & 65535u)) + 1u) >> 1u) & 65535u) | (((((((_e481 >> 16u) & 65535u) + ((_e497 >> 16u) & 65535u)) + 1u) >> 1u) & 65535u) << 16u));
    scale_6 = 0u;
    bias_6 = 0u;
    scale_6 = 16909060u;
    bias_6 = 2164195711u;
    uint _e529 = value;
    value = (_e529 + uint(1));
    uint _e533 = scale_6;
    uint _e535 = bias_6;
    uint _e536 = ((_e529 * _e533) ^ _e535);
    scale_7 = 0u;
    bias_7 = 0u;
    scale_7 = 50661129u;
    bias_7 = 4261576960u;
    uint _e545 = value;
    value = (_e545 + uint(1));
    uint _e549 = scale_7;
    uint _e551 = bias_7;
    uint _e552 = ((_e545 * _e549) ^ _e551);
    _group_0_binding_0_cs[uint((base_1 + 3u))] = ((((((((_e536 & 255u) + (_e552 & 255u)) + 1u) >> 1u) & 255u) | (((((((_e536 >> 8u) & 255u) + ((_e552 >> 8u) & 255u)) + 1u) >> 1u) & 255u) << 8u)) | (((((((_e536 >> 16u) & 255u) + ((_e552 >> 16u) & 255u)) + 1u) >> 1u) & 255u) << 16u)) | (((((((_e536 >> 24u) & 255u) + ((_e552 >> 24u) & 255u)) + 1u) >> 1u) & 255u) << 24u));
    if (((lane & 1u) == 0u)) {
        uint _e602 = value;
        value = (_e602 + uint(1));
        uint _e606 = value;
        value = (_e606 + uint(1));
        int _e621 = ((int(((_e602 & 65535u) ^ 32768u)) - 32768) + (int(((_e606 & 65535u) ^ 32768u)) - 32768));
        int _e645 = ((int((((_e602 >> 16u) & 65535u) ^ 32768u)) - 32768) + (int((((_e606 >> 16u) & 65535u) ^ 32768u)) - 32768));
        local = ((uint((((_e621 + ((_e621 < 0) ? -1 : 1)) / 2) + 65536)) & 65535u) | ((uint((((_e645 + ((_e645 < 0) ? -1 : 1)) / 2) + 65536)) & 65535u) << 16u));
    } else {
        local = 0u;
    }
    uint _e658 = value;
    _group_0_binding_0_cs[uint((base_1 + 4u))] = _e658;
    local_1 = false;
    if (false) {
        uint _e665 = value;
        value = (_e665 + uint(1));
        uint _e669 = value;
        value = (_e669 + uint(1));
        local_1 = (((((((_e665 & 65535u) + (_e669 & 65535u)) + 1u) >> 1u) & 65535u) | (((((((_e665 >> 16u) & 65535u) + ((_e669 >> 16u) & 65535u)) + 1u) >> 1u) & 65535u) << 16u)) != 0u);
    }
    local_2 = true;
    if (true) {
    } else {
        uint _e696 = value;
        value = (_e696 + uint(1));
        uint _e700 = value;
        value = (_e700 + uint(1));
        int _e715 = ((int(((_e696 & 255u) ^ 128u)) - 128) + (int(((_e700 & 255u) ^ 128u)) - 128));
        int _e739 = ((int((((_e696 >> 8u) & 255u) ^ 128u)) - 128) + (int((((_e700 >> 8u) & 255u) ^ 128u)) - 128));
        int _e760 = ((int((((_e696 >> 16u) & 255u) ^ 128u)) - 128) + (int((((_e700 >> 16u) & 255u) ^ 128u)) - 128));
        int _e781 = ((int((((_e696 >> 24u) & 255u) ^ 128u)) - 128) + (int((((_e700 >> 24u) & 255u) ^ 128u)) - 128));
        local_2 = (((((uint((((_e715 + ((_e715 < 0) ? -1 : 1)) / 2) + 256)) & 255u) | ((uint((((_e739 + ((_e739 < 0) ? -1 : 1)) / 2) + 256)) & 255u) << 8u)) | ((uint((((_e760 + ((_e760 < 0) ? -1 : 1)) / 2) + 256)) & 255u) << 16u)) | ((uint((((_e781 + ((_e781 < 0) ? -1 : 1)) / 2) + 256)) & 255u) << 24u)) != 0u);
    }
    uint _e793 = value;
    value = (_e793 + uint(1));
    uint _e797 = value;
    value = (_e797 + uint(1));
    uint _e801 = value;
    _group_0_binding_0_cs[uint((base_1 + 5u))] = _e801;
    index = 1u;
    uint _e808 = index;
    index = (_e808 + uint(1));
    uint _e813 = _group_0_binding_1_cs[_e808];
    uint _e814 = index;
    index = (_e814 + uint(1));
    uint _e819 = _group_0_binding_1_cs[_e814];
    _group_0_binding_0_cs[uint((base_1 + 6u))] = ((((((((_e813 & 255u) + (_e819 & 255u)) + 1u) >> 1u) & 255u) | (((((((_e813 >> 8u) & 255u) + ((_e819 >> 8u) & 255u)) + 1u) >> 1u) & 255u) << 8u)) | (((((((_e813 >> 16u) & 255u) + ((_e819 >> 16u) & 255u)) + 1u) >> 1u) & 255u) << 16u)) | (((((((_e813 >> 24u) & 255u) + ((_e819 >> 24u) & 255u)) + 1u) >> 1u) & 255u) << 24u));
    uint _e865 = index;
    _group_0_binding_0_cs[uint((base_1 + 7u))] = _e865;
    int _e883 = ((int(((4294967295u & 65535u) ^ 32768u)) - 32768) + (int(((0u & 65535u) ^ 32768u)) - 32768));
    int _e907 = ((int((((4294967295u >> 16u) & 65535u) ^ 32768u)) - 32768) + (int((((0u >> 16u) & 65535u) ^ 32768u)) - 32768));
    _group_0_binding_0_cs[uint((base_1 + 8u))] = ((uint((((_e883 + ((_e883 < 0) ? -1 : 1)) / 2) + 65536)) & 65535u) | ((uint((((_e907 + ((_e907 < 0) ? -1 : 1)) / 2) + 65536)) & 65535u) << 16u));
    int _e934 = ((int(((4261281277u & 255u) ^ 128u)) - 128) + (int(((0u & 255u) ^ 128u)) - 128));
    int _e958 = ((int((((4261281277u >> 8u) & 255u) ^ 128u)) - 128) + (int((((0u >> 8u) & 255u) ^ 128u)) - 128));
    int _e979 = ((int((((4261281277u >> 16u) & 255u) ^ 128u)) - 128) + (int((((0u >> 16u) & 255u) ^ 128u)) - 128));
    int _e1000 = ((int((((4261281277u >> 24u) & 255u) ^ 128u)) - 128) + (int((((0u >> 24u) & 255u) ^ 128u)) - 128));
    _group_0_binding_0_cs[uint((base_1 + 9u))] = ((((uint((((_e934 + ((_e934 < 0) ? -1 : 1)) / 2) + 256)) & 255u) | ((uint((((_e958 + ((_e958 < 0) ? -1 : 1)) / 2) + 256)) & 255u) << 8u)) | ((uint((((_e979 + ((_e979 < 0) ? -1 : 1)) / 2) + 256)) & 255u) << 16u)) | ((uint((((_e1000 + ((_e1000 < 0) ? -1 : 1)) / 2) + 256)) & 255u) << 24u));
    _group_0_binding_0_cs[uint((base_1 + 10u))] = ((((((4294967295u & 65535u) + (0u & 65535u)) + 1u) >> 1u) & 65535u) | (((((((4294967295u >> 16u) & 65535u) + ((0u >> 16u) & 65535u)) + 1u) >> 1u) & 65535u) << 16u));
    _group_0_binding_0_cs[uint((base_1 + 11u))] = ((((((((4294967295u & 255u) + (4294967295u & 255u)) + 1u) >> 1u) & 255u) | (((((((4294967295u >> 8u) & 255u) + ((4294967295u >> 8u) & 255u)) + 1u) >> 1u) & 255u) << 8u)) | (((((((4294967295u >> 16u) & 255u) + ((4294967295u >> 16u) & 255u)) + 1u) >> 1u) & 255u) << 16u)) | (((((((4294967295u >> 24u) & 255u) + ((4294967295u >> 24u) & 255u)) + 1u) >> 1u) & 255u) << 24u));
}

