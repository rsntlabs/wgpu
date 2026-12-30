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
                uint _e280 = row;
                row = (_e280 + 64u);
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
            uint _e73 = base;
            _group_0_binding_0_cs[_e73] = ((uint((min(max(((int(((_e34 & 65535u) ^ 32768u)) - 32768) + (int(((_e35 & 65535u) ^ 32768u)) - 32768)), -32768), 32767) + 65536)) & 65535u) | ((uint((min(max(((int((((_e34 >> 16u) & 65535u) ^ 32768u)) - 32768) + (int((((_e35 >> 16u) & 65535u) ^ 32768u)) - 32768)), -32768), 32767) + 65536)) & 65535u) << 16u));
            uint _e76 = a;
            uint _e77 = b;
            uint _e151 = base;
            _group_0_binding_0_cs[uint((_e151 + 1u))] = ((((uint((min(max(((int(((_e76 & 255u) ^ 128u)) - 128) + (int(((_e77 & 255u) ^ 128u)) - 128)), -128), 127) + 256)) & 255u) | ((uint((min(max(((int((((_e76 >> 8u) & 255u) ^ 128u)) - 128) + (int((((_e77 >> 8u) & 255u) ^ 128u)) - 128)), -128), 127) + 256)) & 255u) << 8u)) | ((uint((min(max(((int((((_e76 >> 16u) & 255u) ^ 128u)) - 128) + (int((((_e77 >> 16u) & 255u) ^ 128u)) - 128)), -128), 127) + 256)) & 255u) << 16u)) | ((uint((min(max(((int((((_e76 >> 24u) & 255u) ^ 128u)) - 128) + (int((((_e77 >> 24u) & 255u) ^ 128u)) - 128)), -128), 127) + 256)) & 255u) << 24u));
            uint _e156 = a;
            uint _e157 = b;
            uint _e195 = base;
            _group_0_binding_0_cs[uint((_e195 + 2u))] = ((uint((min(max(((int(((_e156 & 65535u) ^ 32768u)) - 32768) - (int(((_e157 & 65535u) ^ 32768u)) - 32768)), -32768), 32767) + 65536)) & 65535u) | ((uint((min(max(((int((((_e156 >> 16u) & 65535u) ^ 32768u)) - 32768) - (int((((_e157 >> 16u) & 65535u) ^ 32768u)) - 32768)), -32768), 32767) + 65536)) & 65535u) << 16u));
            uint _e200 = a;
            uint _e201 = b;
            uint _e275 = base;
            _group_0_binding_0_cs[uint((_e275 + 3u))] = ((((uint((min(max(((int(((_e200 & 255u) ^ 128u)) - 128) - (int(((_e201 & 255u) ^ 128u)) - 128)), -128), 127) + 256)) & 255u) | ((uint((min(max(((int((((_e200 >> 8u) & 255u) ^ 128u)) - 128) - (int((((_e201 >> 8u) & 255u) ^ 128u)) - 128)), -128), 127) + 256)) & 255u) << 8u)) | ((uint((min(max(((int((((_e200 >> 16u) & 255u) ^ 128u)) - 128) - (int((((_e201 >> 16u) & 255u) ^ 128u)) - 128)), -128), 127) + 256)) & 255u) << 16u)) | ((uint((min(max(((int((((_e200 >> 24u) & 255u) ^ 128u)) - 128) - (int((((_e201 >> 24u) & 255u) ^ 128u)) - 128)), -128), 127) + 256)) & 255u) << 24u));
        }
    }
    uint base_1 = ((4u + (count * 4u)) + (lane * 12u));
    value = 1u;
    scale = 0u;
    bias = 0u;
    scale = 16909060u;
    bias = 2164195711u;
    uint _e300 = value;
    value = (_e300 + uint(1));
    uint _e304 = scale;
    uint _e306 = bias;
    uint _e307 = ((_e300 * _e304) ^ _e306);
    scale_1 = 0u;
    bias_1 = 0u;
    scale_1 = 50661129u;
    bias_1 = 4261576960u;
    uint _e316 = value;
    value = (_e316 + uint(1));
    uint _e320 = scale_1;
    uint _e322 = bias_1;
    uint _e323 = ((_e316 * _e320) ^ _e322);
    _group_0_binding_0_cs[base_1] = ((uint((min(max(((int(((_e307 & 65535u) ^ 32768u)) - 32768) + (int(((_e323 & 65535u) ^ 32768u)) - 32768)), -32768), 32767) + 65536)) & 65535u) | ((uint((min(max(((int((((_e307 >> 16u) & 65535u) ^ 32768u)) - 32768) + (int((((_e323 >> 16u) & 65535u) ^ 32768u)) - 32768)), -32768), 32767) + 65536)) & 65535u) << 16u));
    scale_2 = 0u;
    bias_2 = 0u;
    scale_2 = 16909060u;
    bias_2 = 2164195711u;
    uint _e371 = value;
    value = (_e371 + uint(1));
    uint _e375 = scale_2;
    uint _e377 = bias_2;
    uint _e378 = ((_e371 * _e375) ^ _e377);
    scale_3 = 0u;
    bias_3 = 0u;
    scale_3 = 50661129u;
    bias_3 = 4261576960u;
    uint _e387 = value;
    value = (_e387 + uint(1));
    uint _e391 = scale_3;
    uint _e393 = bias_3;
    uint _e394 = ((_e387 * _e391) ^ _e393);
    _group_0_binding_0_cs[uint((base_1 + 1u))] = ((((uint((min(max(((int(((_e378 & 255u) ^ 128u)) - 128) + (int(((_e394 & 255u) ^ 128u)) - 128)), -128), 127) + 256)) & 255u) | ((uint((min(max(((int((((_e378 >> 8u) & 255u) ^ 128u)) - 128) + (int((((_e394 >> 8u) & 255u) ^ 128u)) - 128)), -128), 127) + 256)) & 255u) << 8u)) | ((uint((min(max(((int((((_e378 >> 16u) & 255u) ^ 128u)) - 128) + (int((((_e394 >> 16u) & 255u) ^ 128u)) - 128)), -128), 127) + 256)) & 255u) << 16u)) | ((uint((min(max(((int((((_e378 >> 24u) & 255u) ^ 128u)) - 128) + (int((((_e394 >> 24u) & 255u) ^ 128u)) - 128)), -128), 127) + 256)) & 255u) << 24u));
    scale_4 = 0u;
    bias_4 = 0u;
    scale_4 = 16909060u;
    bias_4 = 2164195711u;
    uint _e480 = value;
    value = (_e480 + uint(1));
    uint _e484 = scale_4;
    uint _e486 = bias_4;
    uint _e487 = ((_e480 * _e484) ^ _e486);
    scale_5 = 0u;
    bias_5 = 0u;
    scale_5 = 50661129u;
    bias_5 = 4261576960u;
    uint _e496 = value;
    value = (_e496 + uint(1));
    uint _e500 = scale_5;
    uint _e502 = bias_5;
    uint _e503 = ((_e496 * _e500) ^ _e502);
    _group_0_binding_0_cs[uint((base_1 + 2u))] = ((uint((min(max(((int(((_e487 & 65535u) ^ 32768u)) - 32768) - (int(((_e503 & 65535u) ^ 32768u)) - 32768)), -32768), 32767) + 65536)) & 65535u) | ((uint((min(max(((int((((_e487 >> 16u) & 65535u) ^ 32768u)) - 32768) - (int((((_e503 >> 16u) & 65535u) ^ 32768u)) - 32768)), -32768), 32767) + 65536)) & 65535u) << 16u));
    scale_6 = 0u;
    bias_6 = 0u;
    scale_6 = 16909060u;
    bias_6 = 2164195711u;
    uint _e553 = value;
    value = (_e553 + uint(1));
    uint _e557 = scale_6;
    uint _e559 = bias_6;
    uint _e560 = ((_e553 * _e557) ^ _e559);
    scale_7 = 0u;
    bias_7 = 0u;
    scale_7 = 50661129u;
    bias_7 = 4261576960u;
    uint _e569 = value;
    value = (_e569 + uint(1));
    uint _e573 = scale_7;
    uint _e575 = bias_7;
    uint _e576 = ((_e569 * _e573) ^ _e575);
    _group_0_binding_0_cs[uint((base_1 + 3u))] = ((((uint((min(max(((int(((_e560 & 255u) ^ 128u)) - 128) - (int(((_e576 & 255u) ^ 128u)) - 128)), -128), 127) + 256)) & 255u) | ((uint((min(max(((int((((_e560 >> 8u) & 255u) ^ 128u)) - 128) - (int((((_e576 >> 8u) & 255u) ^ 128u)) - 128)), -128), 127) + 256)) & 255u) << 8u)) | ((uint((min(max(((int((((_e560 >> 16u) & 255u) ^ 128u)) - 128) - (int((((_e576 >> 16u) & 255u) ^ 128u)) - 128)), -128), 127) + 256)) & 255u) << 16u)) | ((uint((min(max(((int((((_e560 >> 24u) & 255u) ^ 128u)) - 128) - (int((((_e576 >> 24u) & 255u) ^ 128u)) - 128)), -128), 127) + 256)) & 255u) << 24u));
    if (((lane & 1u) == 0u)) {
        uint _e658 = value;
        value = (_e658 + uint(1));
        uint _e662 = value;
        value = (_e662 + uint(1));
        local = ((uint((min(max(((int(((_e658 & 65535u) ^ 32768u)) - 32768) + (int(((_e662 & 65535u) ^ 32768u)) - 32768)), -32768), 32767) + 65536)) & 65535u) | ((uint((min(max(((int((((_e658 >> 16u) & 65535u) ^ 32768u)) - 32768) + (int((((_e662 >> 16u) & 65535u) ^ 32768u)) - 32768)), -32768), 32767) + 65536)) & 65535u) << 16u));
    } else {
        local = 0u;
    }
    uint _e706 = value;
    _group_0_binding_0_cs[uint((base_1 + 4u))] = _e706;
    local_1 = false;
    if (false) {
        uint _e713 = value;
        value = (_e713 + uint(1));
        uint _e717 = value;
        value = (_e717 + uint(1));
        local_1 = (((uint((min(max(((int(((_e713 & 65535u) ^ 32768u)) - 32768) - (int(((_e717 & 65535u) ^ 32768u)) - 32768)), -32768), 32767) + 65536)) & 65535u) | ((uint((min(max(((int((((_e713 >> 16u) & 65535u) ^ 32768u)) - 32768) - (int((((_e717 >> 16u) & 65535u) ^ 32768u)) - 32768)), -32768), 32767) + 65536)) & 65535u) << 16u)) != 0u);
    }
    local_2 = true;
    if (true) {
    } else {
        uint _e762 = value;
        value = (_e762 + uint(1));
        uint _e766 = value;
        value = (_e766 + uint(1));
        local_2 = (((((uint((min(max(((int(((_e762 & 255u) ^ 128u)) - 128) + (int(((_e766 & 255u) ^ 128u)) - 128)), -128), 127) + 256)) & 255u) | ((uint((min(max(((int((((_e762 >> 8u) & 255u) ^ 128u)) - 128) + (int((((_e766 >> 8u) & 255u) ^ 128u)) - 128)), -128), 127) + 256)) & 255u) << 8u)) | ((uint((min(max(((int((((_e762 >> 16u) & 255u) ^ 128u)) - 128) + (int((((_e766 >> 16u) & 255u) ^ 128u)) - 128)), -128), 127) + 256)) & 255u) << 16u)) | ((uint((min(max(((int((((_e762 >> 24u) & 255u) ^ 128u)) - 128) + (int((((_e766 >> 24u) & 255u) ^ 128u)) - 128)), -128), 127) + 256)) & 255u) << 24u)) != 0u);
    }
    uint _e845 = value;
    value = (_e845 + uint(1));
    uint _e849 = value;
    value = (_e849 + uint(1));
    uint _e853 = value;
    _group_0_binding_0_cs[uint((base_1 + 5u))] = _e853;
    index = 1u;
    uint _e860 = index;
    index = (_e860 + uint(1));
    uint _e865 = _group_0_binding_1_cs[_e860];
    uint _e866 = index;
    index = (_e866 + uint(1));
    uint _e871 = _group_0_binding_1_cs[_e866];
    _group_0_binding_0_cs[uint((base_1 + 6u))] = ((((uint((min(max(((int(((_e865 & 255u) ^ 128u)) - 128) - (int(((_e871 & 255u) ^ 128u)) - 128)), -128), 127) + 256)) & 255u) | ((uint((min(max(((int((((_e865 >> 8u) & 255u) ^ 128u)) - 128) - (int((((_e871 >> 8u) & 255u) ^ 128u)) - 128)), -128), 127) + 256)) & 255u) << 8u)) | ((uint((min(max(((int((((_e865 >> 16u) & 255u) ^ 128u)) - 128) - (int((((_e871 >> 16u) & 255u) ^ 128u)) - 128)), -128), 127) + 256)) & 255u) << 16u)) | ((uint((min(max(((int((((_e865 >> 24u) & 255u) ^ 128u)) - 128) - (int((((_e871 >> 24u) & 255u) ^ 128u)) - 128)), -128), 127) + 256)) & 255u) << 24u));
    uint _e949 = index;
    _group_0_binding_0_cs[uint((base_1 + 7u))] = _e949;
    _group_0_binding_0_cs[uint((base_1 + 8u))] = ((uint((min(max(((int(((2147450879u & 65535u) ^ 32768u)) - 32768) + (int(((65537u & 65535u) ^ 32768u)) - 32768)), -32768), 32767) + 65536)) & 65535u) | ((uint((min(max(((int((((2147450879u >> 16u) & 65535u) ^ 32768u)) - 32768) + (int((((65537u >> 16u) & 65535u) ^ 32768u)) - 32768)), -32768), 32767) + 65536)) & 65535u) << 16u));
    _group_0_binding_0_cs[uint((base_1 + 9u))] = ((((uint((min(max(((int(((2139062143u & 255u) ^ 128u)) - 128) + (int(((16843009u & 255u) ^ 128u)) - 128)), -128), 127) + 256)) & 255u) | ((uint((min(max(((int((((2139062143u >> 8u) & 255u) ^ 128u)) - 128) + (int((((16843009u >> 8u) & 255u) ^ 128u)) - 128)), -128), 127) + 256)) & 255u) << 8u)) | ((uint((min(max(((int((((2139062143u >> 16u) & 255u) ^ 128u)) - 128) + (int((((16843009u >> 16u) & 255u) ^ 128u)) - 128)), -128), 127) + 256)) & 255u) << 16u)) | ((uint((min(max(((int((((2139062143u >> 24u) & 255u) ^ 128u)) - 128) + (int((((16843009u >> 24u) & 255u) ^ 128u)) - 128)), -128), 127) + 256)) & 255u) << 24u));
    _group_0_binding_0_cs[uint((base_1 + 10u))] = ((uint((min(max(((int(((2147516416u & 65535u) ^ 32768u)) - 32768) - (int(((65537u & 65535u) ^ 32768u)) - 32768)), -32768), 32767) + 65536)) & 65535u) | ((uint((min(max(((int((((2147516416u >> 16u) & 65535u) ^ 32768u)) - 32768) - (int((((65537u >> 16u) & 65535u) ^ 32768u)) - 32768)), -32768), 32767) + 65536)) & 65535u) << 16u));
    _group_0_binding_0_cs[uint((base_1 + 11u))] = ((((uint((min(max(((int(((2155905152u & 255u) ^ 128u)) - 128) - (int(((16843009u & 255u) ^ 128u)) - 128)), -128), 127) + 256)) & 255u) | ((uint((min(max(((int((((2155905152u >> 8u) & 255u) ^ 128u)) - 128) - (int((((16843009u >> 8u) & 255u) ^ 128u)) - 128)), -128), 127) + 256)) & 255u) << 8u)) | ((uint((min(max(((int((((2155905152u >> 16u) & 255u) ^ 128u)) - 128) - (int((((16843009u >> 16u) & 255u) ^ 128u)) - 128)), -128), 127) + 256)) & 255u) << 16u)) | ((uint((min(max(((int((((2155905152u >> 24u) & 255u) ^ 128u)) - 128) - (int((((16843009u >> 24u) & 255u) ^ 128u)) - 128)), -128), 127) + 256)) & 255u) << 24u));
}

