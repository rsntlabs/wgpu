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
                uint _e160 = row;
                row = (_e160 + 64u);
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
            uint _e50 = base;
            _group_0_binding_0_cs[_e50] = ((((_e34 & 65535u) + (_e35 & 65535u)) & 65535u) | (((((_e34 >> 16u) & 65535u) + ((_e35 >> 16u) & 65535u)) & 65535u) << 16u));
            uint _e53 = a;
            uint _e54 = b;
            uint _e87 = base;
            _group_0_binding_0_cs[uint((_e87 + 1u))] = ((((((_e53 & 255u) + (_e54 & 255u)) & 255u) | (((((_e53 >> 8u) & 255u) + ((_e54 >> 8u) & 255u)) & 255u) << 8u)) | (((((_e53 >> 16u) & 255u) + ((_e54 >> 16u) & 255u)) & 255u) << 16u)) | (((((_e53 >> 24u) & 255u) + ((_e54 >> 24u) & 255u)) & 255u) << 24u));
            uint _e92 = a;
            uint _e93 = b;
            uint _e111 = base;
            _group_0_binding_0_cs[uint((_e111 + 2u))] = (((((_e92 & 65535u) + 65536u) - (_e93 & 65535u)) & 65535u) | ((((((_e92 >> 16u) & 65535u) + 65536u) - ((_e93 >> 16u) & 65535u)) & 65535u) << 16u));
            uint _e116 = a;
            uint _e117 = b;
            uint _e155 = base;
            _group_0_binding_0_cs[uint((_e155 + 3u))] = (((((((_e116 & 255u) + 256u) - (_e117 & 255u)) & 255u) | ((((((_e116 >> 8u) & 255u) + 256u) - ((_e117 >> 8u) & 255u)) & 255u) << 8u)) | ((((((_e116 >> 16u) & 255u) + 256u) - ((_e117 >> 16u) & 255u)) & 255u) << 16u)) | ((((((_e116 >> 24u) & 255u) + 256u) - ((_e117 >> 24u) & 255u)) & 255u) << 24u));
        }
    }
    uint base_1 = ((4u + (count * 4u)) + (lane * 12u));
    value = 1u;
    scale = 0u;
    bias = 0u;
    scale = 16909060u;
    bias = 2164195711u;
    uint _e180 = value;
    value = (_e180 + uint(1));
    uint _e184 = scale;
    uint _e186 = bias;
    uint _e187 = ((_e180 * _e184) ^ _e186);
    scale_1 = 0u;
    bias_1 = 0u;
    scale_1 = 50661129u;
    bias_1 = 4261576960u;
    uint _e196 = value;
    value = (_e196 + uint(1));
    uint _e200 = scale_1;
    uint _e202 = bias_1;
    uint _e203 = ((_e196 * _e200) ^ _e202);
    _group_0_binding_0_cs[base_1] = ((((_e187 & 65535u) + (_e203 & 65535u)) & 65535u) | (((((_e187 >> 16u) & 65535u) + ((_e203 >> 16u) & 65535u)) & 65535u) << 16u));
    scale_2 = 0u;
    bias_2 = 0u;
    scale_2 = 16909060u;
    bias_2 = 2164195711u;
    uint _e228 = value;
    value = (_e228 + uint(1));
    uint _e232 = scale_2;
    uint _e234 = bias_2;
    uint _e235 = ((_e228 * _e232) ^ _e234);
    scale_3 = 0u;
    bias_3 = 0u;
    scale_3 = 50661129u;
    bias_3 = 4261576960u;
    uint _e244 = value;
    value = (_e244 + uint(1));
    uint _e248 = scale_3;
    uint _e250 = bias_3;
    uint _e251 = ((_e244 * _e248) ^ _e250);
    _group_0_binding_0_cs[uint((base_1 + 1u))] = ((((((_e235 & 255u) + (_e251 & 255u)) & 255u) | (((((_e235 >> 8u) & 255u) + ((_e251 >> 8u) & 255u)) & 255u) << 8u)) | (((((_e235 >> 16u) & 255u) + ((_e251 >> 16u) & 255u)) & 255u) << 16u)) | (((((_e235 >> 24u) & 255u) + ((_e251 >> 24u) & 255u)) & 255u) << 24u));
    scale_4 = 0u;
    bias_4 = 0u;
    scale_4 = 16909060u;
    bias_4 = 2164195711u;
    uint _e296 = value;
    value = (_e296 + uint(1));
    uint _e300 = scale_4;
    uint _e302 = bias_4;
    uint _e303 = ((_e296 * _e300) ^ _e302);
    scale_5 = 0u;
    bias_5 = 0u;
    scale_5 = 50661129u;
    bias_5 = 4261576960u;
    uint _e312 = value;
    value = (_e312 + uint(1));
    uint _e316 = scale_5;
    uint _e318 = bias_5;
    uint _e319 = ((_e312 * _e316) ^ _e318);
    _group_0_binding_0_cs[uint((base_1 + 2u))] = (((((_e303 & 65535u) + 65536u) - (_e319 & 65535u)) & 65535u) | ((((((_e303 >> 16u) & 65535u) + 65536u) - ((_e319 >> 16u) & 65535u)) & 65535u) << 16u));
    scale_6 = 0u;
    bias_6 = 0u;
    scale_6 = 16909060u;
    bias_6 = 2164195711u;
    uint _e349 = value;
    value = (_e349 + uint(1));
    uint _e353 = scale_6;
    uint _e355 = bias_6;
    uint _e356 = ((_e349 * _e353) ^ _e355);
    scale_7 = 0u;
    bias_7 = 0u;
    scale_7 = 50661129u;
    bias_7 = 4261576960u;
    uint _e365 = value;
    value = (_e365 + uint(1));
    uint _e369 = scale_7;
    uint _e371 = bias_7;
    uint _e372 = ((_e365 * _e369) ^ _e371);
    _group_0_binding_0_cs[uint((base_1 + 3u))] = (((((((_e356 & 255u) + 256u) - (_e372 & 255u)) & 255u) | ((((((_e356 >> 8u) & 255u) + 256u) - ((_e372 >> 8u) & 255u)) & 255u) << 8u)) | ((((((_e356 >> 16u) & 255u) + 256u) - ((_e372 >> 16u) & 255u)) & 255u) << 16u)) | ((((((_e356 >> 24u) & 255u) + 256u) - ((_e372 >> 24u) & 255u)) & 255u) << 24u));
    if (((lane & 1u) == 0u)) {
        uint _e418 = value;
        value = (_e418 + uint(1));
        uint _e422 = value;
        value = (_e422 + uint(1));
        local = ((((_e418 & 65535u) + (_e422 & 65535u)) & 65535u) | (((((_e418 >> 16u) & 65535u) + ((_e422 >> 16u) & 65535u)) & 65535u) << 16u));
    } else {
        local = 0u;
    }
    uint _e443 = value;
    _group_0_binding_0_cs[uint((base_1 + 4u))] = _e443;
    local_1 = false;
    if (false) {
        uint _e450 = value;
        value = (_e450 + uint(1));
        uint _e454 = value;
        value = (_e454 + uint(1));
        local_1 = ((((((_e450 & 65535u) + 65536u) - (_e454 & 65535u)) & 65535u) | ((((((_e450 >> 16u) & 65535u) + 65536u) - ((_e454 >> 16u) & 65535u)) & 65535u) << 16u)) != 0u);
    }
    local_2 = true;
    if (true) {
    } else {
        uint _e479 = value;
        value = (_e479 + uint(1));
        uint _e483 = value;
        value = (_e483 + uint(1));
        local_2 = (((((((_e479 & 255u) + (_e483 & 255u)) & 255u) | (((((_e479 >> 8u) & 255u) + ((_e483 >> 8u) & 255u)) & 255u) << 8u)) | (((((_e479 >> 16u) & 255u) + ((_e483 >> 16u) & 255u)) & 255u) << 16u)) | (((((_e479 >> 24u) & 255u) + ((_e483 >> 24u) & 255u)) & 255u) << 24u)) != 0u);
    }
    uint _e521 = value;
    value = (_e521 + uint(1));
    uint _e525 = value;
    value = (_e525 + uint(1));
    uint _e529 = value;
    _group_0_binding_0_cs[uint((base_1 + 5u))] = _e529;
    index = 1u;
    uint _e536 = index;
    index = (_e536 + uint(1));
    uint _e541 = _group_0_binding_1_cs[_e536];
    uint _e542 = index;
    index = (_e542 + uint(1));
    uint _e547 = _group_0_binding_1_cs[_e542];
    _group_0_binding_0_cs[uint((base_1 + 6u))] = (((((((_e541 & 255u) + 256u) - (_e547 & 255u)) & 255u) | ((((((_e541 >> 8u) & 255u) + 256u) - ((_e547 >> 8u) & 255u)) & 255u) << 8u)) | ((((((_e541 >> 16u) & 255u) + 256u) - ((_e547 >> 16u) & 255u)) & 255u) << 16u)) | ((((((_e541 >> 24u) & 255u) + 256u) - ((_e547 >> 24u) & 255u)) & 255u) << 24u));
    uint _e589 = index;
    _group_0_binding_0_cs[uint((base_1 + 7u))] = _e589;
    _group_0_binding_0_cs[uint((base_1 + 8u))] = ((((4294967295u & 65535u) + (65537u & 65535u)) & 65535u) | (((((4294967295u >> 16u) & 65535u) + ((65537u >> 16u) & 65535u)) & 65535u) << 16u));
    _group_0_binding_0_cs[uint((base_1 + 9u))] = ((((((4294967295u & 255u) + (16843009u & 255u)) & 255u) | (((((4294967295u >> 8u) & 255u) + ((16843009u >> 8u) & 255u)) & 255u) << 8u)) | (((((4294967295u >> 16u) & 255u) + ((16843009u >> 16u) & 255u)) & 255u) << 16u)) | (((((4294967295u >> 24u) & 255u) + ((16843009u >> 24u) & 255u)) & 255u) << 24u));
    _group_0_binding_0_cs[uint((base_1 + 10u))] = (((((0u & 65535u) + 65536u) - (65537u & 65535u)) & 65535u) | ((((((0u >> 16u) & 65535u) + 65536u) - ((65537u >> 16u) & 65535u)) & 65535u) << 16u));
    _group_0_binding_0_cs[uint((base_1 + 11u))] = (((((((0u & 255u) + 256u) - (16843009u & 255u)) & 255u) | ((((((0u >> 8u) & 255u) + 256u) - ((16843009u >> 8u) & 255u)) & 255u) << 8u)) | ((((((0u >> 16u) & 255u) + 256u) - ((16843009u >> 16u) & 255u)) & 255u) << 16u)) | ((((((0u >> 24u) & 255u) + 256u) - ((16843009u >> 24u) & 255u)) & 255u) << 24u));
}

