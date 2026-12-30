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
    uint lane = threadIdx.x;
    uint count = _group_0_binding_1_cs[uint(0)];
    {
        row = lane;
        bool loop_init = true;
        while(true) {
            if (!loop_init) {
                uint _e101 = row;
                row = (_e101 + 64u);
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
            uint _e28 = a;
            uint _e29 = b;
            uint _e47 = row;
            _group_0_binding_0_cs[uint((4u + (_e47 * 2u)))] = (((((_e28 & 65535u) + (_e29 & 65535u)) >> 1u) & 65535u) | ((((((_e28 >> 16u) & 65535u) + ((_e29 >> 16u) & 65535u)) >> 1u) & 65535u) << 16u));
            uint _e55 = a;
            uint _e56 = b;
            uint _e94 = row;
            _group_0_binding_0_cs[uint((5u + (_e94 * 2u)))] = (((((((_e55 & 255u) + (_e56 & 255u)) >> 1u) & 255u) | ((((((_e55 >> 8u) & 255u) + ((_e56 >> 8u) & 255u)) >> 1u) & 255u) << 8u)) | ((((((_e55 >> 16u) & 255u) + ((_e56 >> 16u) & 255u)) >> 1u) & 255u) << 16u)) | ((((((_e55 >> 24u) & 255u) + ((_e56 >> 24u) & 255u)) >> 1u) & 255u) << 24u));
        }
    }
    uint base = ((4u + (count * 2u)) + (lane * 13u));
    value = 1u;
    scale = 0u;
    bias = 0u;
    scale = 16909060u;
    bias = 2164195711u;
    uint _e121 = value;
    value = (_e121 + uint(1));
    uint _e125 = scale;
    uint _e127 = bias;
    uint _e128 = ((_e121 * _e125) ^ _e127);
    scale_1 = 0u;
    bias_1 = 0u;
    scale_1 = 50661129u;
    bias_1 = 4261576960u;
    uint _e137 = value;
    value = (_e137 + uint(1));
    uint _e141 = scale_1;
    uint _e143 = bias_1;
    uint _e144 = ((_e137 * _e141) ^ _e143);
    _group_0_binding_0_cs[base] = (((((_e128 & 65535u) + (_e144 & 65535u)) >> 1u) & 65535u) | ((((((_e128 >> 16u) & 65535u) + ((_e144 >> 16u) & 65535u)) >> 1u) & 65535u) << 16u));
    scale_2 = 0u;
    bias_2 = 0u;
    scale_2 = 16909060u;
    bias_2 = 2164195711u;
    uint _e172 = value;
    value = (_e172 + uint(1));
    uint _e176 = scale_2;
    uint _e178 = bias_2;
    uint _e179 = ((_e172 * _e176) ^ _e178);
    scale_3 = 0u;
    bias_3 = 0u;
    scale_3 = 50661129u;
    bias_3 = 4261576960u;
    uint _e188 = value;
    value = (_e188 + uint(1));
    uint _e192 = scale_3;
    uint _e194 = bias_3;
    uint _e195 = ((_e188 * _e192) ^ _e194);
    _group_0_binding_0_cs[uint((base + 1u))] = (((((((_e179 & 255u) + (_e195 & 255u)) >> 1u) & 255u) | ((((((_e179 >> 8u) & 255u) + ((_e195 >> 8u) & 255u)) >> 1u) & 255u) << 8u)) | ((((((_e179 >> 16u) & 255u) + ((_e195 >> 16u) & 255u)) >> 1u) & 255u) << 16u)) | ((((((_e179 >> 24u) & 255u) + ((_e195 >> 24u) & 255u)) >> 1u) & 255u) << 24u));
    uint _e237 = value;
    value = (_e237 + uint(1));
    uint _e258 = (((((_e237 & 65535u) + (1u & 65535u)) >> 1u) & 65535u) | ((((((_e237 >> 16u) & 65535u) + ((1u >> 16u) & 65535u)) >> 1u) & 65535u) << 16u));
    _group_0_binding_0_cs[uint((base + 2u))] = (((((_e258 & 65535u) + (1u & 65535u)) >> 1u) & 65535u) | ((((((_e258 >> 16u) & 65535u) + ((1u >> 16u) & 65535u)) >> 1u) & 65535u) << 16u));
    uint _e281 = value;
    _group_0_binding_0_cs[uint((base + 3u))] = _e281;
    if (((lane & 1u) == 0u)) {
        uint _e290 = value;
        value = (_e290 + uint(1));
        uint _e294 = value;
        value = (_e294 + uint(1));
        local = (((((((_e290 & 255u) + (_e294 & 255u)) >> 1u) & 255u) | ((((((_e290 >> 8u) & 255u) + ((_e294 >> 8u) & 255u)) >> 1u) & 255u) << 8u)) | ((((((_e290 >> 16u) & 255u) + ((_e294 >> 16u) & 255u)) >> 1u) & 255u) << 16u)) | ((((((_e290 >> 24u) & 255u) + ((_e294 >> 24u) & 255u)) >> 1u) & 255u) << 24u));
    } else {
        local = 0u;
    }
    uint _e338 = value;
    _group_0_binding_0_cs[uint((base + 4u))] = _e338;
    local_1 = false;
    if (false) {
        uint _e345 = value;
        value = (_e345 + uint(1));
        uint _e349 = value;
        value = (_e349 + uint(1));
        local_1 = ((((((_e345 & 65535u) + (_e349 & 65535u)) >> 1u) & 65535u) | ((((((_e345 >> 16u) & 65535u) + ((_e349 >> 16u) & 65535u)) >> 1u) & 65535u) << 16u)) != 0u);
    }
    local_2 = true;
    if (true) {
    } else {
        uint _e374 = value;
        value = (_e374 + uint(1));
        uint _e378 = value;
        value = (_e378 + uint(1));
        local_2 = ((((((((_e374 & 255u) + (_e378 & 255u)) >> 1u) & 255u) | ((((((_e374 >> 8u) & 255u) + ((_e378 >> 8u) & 255u)) >> 1u) & 255u) << 8u)) | ((((((_e374 >> 16u) & 255u) + ((_e378 >> 16u) & 255u)) >> 1u) & 255u) << 16u)) | ((((((_e374 >> 24u) & 255u) + ((_e378 >> 24u) & 255u)) >> 1u) & 255u) << 24u)) != 0u);
    }
    uint _e421 = value;
    value = (_e421 + uint(1));
    uint _e425 = value;
    value = (_e425 + uint(1));
    uint _e429 = value;
    _group_0_binding_0_cs[uint((base + 5u))] = _e429;
    index = 1u;
    uint _e436 = index;
    index = (_e436 + uint(1));
    uint _e441 = _group_0_binding_1_cs[_e436];
    uint _e442 = index;
    index = (_e442 + uint(1));
    uint _e447 = _group_0_binding_1_cs[_e442];
    _group_0_binding_0_cs[uint((base + 6u))] = (((((((_e441 & 255u) + (_e447 & 255u)) >> 1u) & 255u) | ((((((_e441 >> 8u) & 255u) + ((_e447 >> 8u) & 255u)) >> 1u) & 255u) << 8u)) | ((((((_e441 >> 16u) & 255u) + ((_e447 >> 16u) & 255u)) >> 1u) & 255u) << 16u)) | ((((((_e441 >> 24u) & 255u) + ((_e447 >> 24u) & 255u)) >> 1u) & 255u) << 24u));
    uint _e489 = index;
    _group_0_binding_0_cs[uint((base + 7u))] = _e489;
    _group_0_binding_0_cs[uint((base + 8u))] = (((((4294967295u & 65535u) + (4294967295u & 65535u)) >> 1u) & 65535u) | ((((((4294967295u >> 16u) & 65535u) + ((4294967295u >> 16u) & 65535u)) >> 1u) & 65535u) << 16u));
    _group_0_binding_0_cs[uint((base + 9u))] = (((((((4294967295u & 255u) + (0u & 255u)) >> 1u) & 255u) | ((((((4294967295u >> 8u) & 255u) + ((0u >> 8u) & 255u)) >> 1u) & 255u) << 8u)) | ((((((4294967295u >> 16u) & 255u) + ((0u >> 16u) & 255u)) >> 1u) & 255u) << 16u)) | ((((((4294967295u >> 24u) & 255u) + ((0u >> 24u) & 255u)) >> 1u) & 255u) << 24u));
    _group_0_binding_0_cs[uint((base + 10u))] = (((((4294967295u & 65535u) + (0u & 65535u)) >> 1u) & 65535u) | ((((((4294967295u >> 16u) & 65535u) + ((0u >> 16u) & 65535u)) >> 1u) & 65535u) << 16u));
    _group_0_binding_0_cs[uint((base + 11u))] = (((((((0u & 255u) + (16843009u & 255u)) >> 1u) & 255u) | ((((((0u >> 8u) & 255u) + ((16843009u >> 8u) & 255u)) >> 1u) & 255u) << 8u)) | ((((((0u >> 16u) & 255u) + ((16843009u >> 16u) & 255u)) >> 1u) & 255u) << 16u)) | ((((((0u >> 24u) & 255u) + ((16843009u >> 24u) & 255u)) >> 1u) & 255u) << 24u));
    _group_0_binding_0_cs[uint((base + 12u))] = (((((4294901761u & 65535u) + (131071u & 65535u)) >> 1u) & 65535u) | ((((((4294901761u >> 16u) & 65535u) + ((131071u >> 16u) & 65535u)) >> 1u) & 65535u) << 16u));
}

