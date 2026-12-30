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
    uint accumulator = 0u;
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
    uint lane = threadIdx.x;
    uint count = _group_0_binding_1_cs[uint(0)];
    {
        row = lane;
        bool loop_init = true;
        while(true) {
            if (!loop_init) {
                uint _e99 = row;
                row = (_e99 + 4u);
            }
            loop_init = false;
            uint _e8 = row;
            if ((_e8 < count)) {
            } else {
                break;
            }
            uint _e10 = row;
            uint _e17 = _group_0_binding_1_cs[uint((1u + (_e10 * 3u)))];
            a = _e17;
            uint _e19 = row;
            uint _e26 = _group_0_binding_1_cs[uint((2u + (_e19 * 3u)))];
            b = _e26;
            uint _e28 = row;
            uint _e35 = _group_0_binding_1_cs[uint((3u + (_e28 * 3u)))];
            accumulator = _e35;
            uint _e37 = a;
            uint _e39 = b;
            uint _e41 = accumulator;
            uint _e44 = (uint(int(_e37)) ^ 2147483648u);
            uint _e46 = (uint(int(_e39)) ^ 2147483648u);
            uint _e49 = (max(_e44, _e46) - min(_e44, _e46));
            uint _e53 = ((_e49 & 65535u) + (_e41 & 65535u));
            uint _e64 = row;
            _group_0_binding_0_cs[uint((4u + (_e64 * 2u)))] = ((((((_e49 >> 16u) + (_e41 >> 16u)) + (_e53 >> 16u)) & 65535u) << 16u) | (_e53 & 65535u));
            uint _e72 = a;
            uint _e73 = b;
            uint _e74 = accumulator;
            uint _e77 = (max(_e72, _e73) - min(_e72, _e73));
            uint _e81 = ((_e77 & 65535u) + (_e74 & 65535u));
            uint _e92 = row;
            _group_0_binding_0_cs[uint((5u + (_e92 * 2u)))] = ((((((_e77 >> 16u) + (_e74 >> 16u)) + (_e81 >> 16u)) & 65535u) << 16u) | (_e81 & 65535u));
        }
    }
    uint base = ((4u + (count * 2u)) + (lane * 10u));
    value = 1u;
    scale = 0u;
    scale = 3u;
    uint _e115 = value;
    value = (_e115 + uint(1));
    uint _e119 = scale;
    scale_1 = 0u;
    scale_1 = 5u;
    uint _e126 = value;
    value = (_e126 + uint(1));
    uint _e130 = scale_1;
    scale_2 = 0u;
    scale_2 = 7u;
    uint _e137 = value;
    value = (_e137 + uint(1));
    uint _e141 = scale_2;
    uint _e145 = uint(-(int((_e137 * _e141))));
    uint _e148 = (uint(int((_e115 * _e119))) ^ 2147483648u);
    uint _e150 = (uint(int((_e126 * _e130))) ^ 2147483648u);
    uint _e153 = (max(_e148, _e150) - min(_e148, _e150));
    uint _e157 = ((_e153 & 65535u) + (_e145 & 65535u));
    _group_0_binding_0_cs[base] = ((((((_e153 >> 16u) + (_e145 >> 16u)) + (_e157 >> 16u)) & 65535u) << 16u) | (_e157 & 65535u));
    scale_3 = 0u;
    scale_3 = 3u;
    uint _e174 = value;
    value = (_e174 + uint(1));
    uint _e178 = scale_3;
    uint _e179 = (_e174 * _e178);
    scale_4 = 0u;
    scale_4 = 5u;
    uint _e184 = value;
    value = (_e184 + uint(1));
    uint _e188 = scale_4;
    uint _e189 = (_e184 * _e188);
    scale_5 = 0u;
    scale_5 = 7u;
    uint _e194 = value;
    value = (_e194 + uint(1));
    uint _e198 = scale_5;
    uint _e202 = uint(-(int((_e194 * _e198))));
    uint _e205 = (max(_e179, _e189) - min(_e179, _e189));
    uint _e209 = ((_e205 & 65535u) + (_e202 & 65535u));
    _group_0_binding_0_cs[uint((base + 1u))] = ((((((_e205 >> 16u) + (_e202 >> 16u)) + (_e209 >> 16u)) & 65535u) << 16u) | (_e209 & 65535u));
    if (((lane & 1u) == 0u)) {
        uint _e228 = value;
        value = (_e228 + uint(1));
        uint _e233 = value;
        value = (_e233 + uint(1));
        uint _e238 = value;
        value = (_e238 + uint(1));
        uint _e244 = (uint(int(_e228)) ^ 2147483648u);
        uint _e246 = (uint(int(_e233)) ^ 2147483648u);
        uint _e249 = (max(_e244, _e246) - min(_e244, _e246));
        uint _e253 = ((_e249 & 65535u) + (_e238 & 65535u));
        local = ((((((_e249 >> 16u) + (_e238 >> 16u)) + (_e253 >> 16u)) & 65535u) << 16u) | (_e253 & 65535u));
    } else {
        local = 0u;
    }
    uint _e267 = value;
    _group_0_binding_0_cs[uint((base + 2u))] = _e267;
    local_1 = false;
    if (false) {
        uint _e274 = value;
        value = (_e274 + uint(1));
        uint _e279 = value;
        value = (_e279 + uint(1));
        uint _e284 = value;
        value = (_e284 + uint(1));
        uint _e290 = (uint(int(_e274)) ^ 2147483648u);
        uint _e292 = (uint(int(_e279)) ^ 2147483648u);
        uint _e295 = (max(_e290, _e292) - min(_e290, _e292));
        uint _e299 = ((_e295 & 65535u) + (_e284 & 65535u));
        local_1 = (((((((_e295 >> 16u) + (_e284 >> 16u)) + (_e299 >> 16u)) & 65535u) << 16u) | (_e299 & 65535u)) != 0u);
    }
    local_2 = true;
    if (true) {
    } else {
        uint _e314 = value;
        value = (_e314 + uint(1));
        uint _e318 = value;
        value = (_e318 + uint(1));
        uint _e322 = value;
        value = (_e322 + uint(1));
        uint _e328 = (max(_e314, _e318) - min(_e314, _e318));
        uint _e332 = ((_e328 & 65535u) + (_e322 & 65535u));
        local_2 = (((((((_e328 >> 16u) + (_e322 >> 16u)) + (_e332 >> 16u)) & 65535u) << 16u) | (_e332 & 65535u)) != 0u);
    }
    uint _e345 = value;
    value = (_e345 + uint(1));
    uint _e349 = value;
    value = (_e349 + uint(1));
    uint _e353 = value;
    value = (_e353 + uint(1));
    uint _e357 = value;
    _group_0_binding_0_cs[uint((base + 3u))] = _e357;
    index = 1u;
    uint _e364 = index;
    index = (_e364 + uint(1));
    uint _e369 = _group_0_binding_1_cs[_e364];
    uint _e370 = index;
    index = (_e370 + uint(1));
    uint _e375 = _group_0_binding_1_cs[_e370];
    uint _e376 = index;
    index = (_e376 + uint(1));
    uint _e381 = _group_0_binding_1_cs[_e376];
    uint _e384 = (max(_e369, _e375) - min(_e369, _e375));
    uint _e388 = ((_e384 & 65535u) + (_e381 & 65535u));
    _group_0_binding_0_cs[uint((base + 4u))] = ((((((_e384 >> 16u) + (_e381 >> 16u)) + (_e388 >> 16u)) & 65535u) << 16u) | (_e388 & 65535u));
    uint _e403 = index;
    _group_0_binding_0_cs[uint((base + 5u))] = _e403;
    uint _e414 = (uint((-(2147483647) - 1)) ^ 2147483648u);
    uint _e417 = (uint(2147483647) ^ 2147483648u);
    uint _e420 = (max(_e414, _e417) - min(_e414, _e417));
    uint _e425 = ((_e420 & 65535u) + (1u & 65535u));
    _group_0_binding_0_cs[uint((base + 6u))] = ((((((_e420 >> 16u) + (1u >> 16u)) + (_e425 >> 16u)) & 65535u) << 16u) | (_e425 & 65535u));
    uint _e444 = (uint(-(1)) ^ 2147483648u);
    uint _e447 = (uint(0) ^ 2147483648u);
    uint _e450 = (max(_e444, _e447) - min(_e444, _e447));
    uint _e455 = ((_e450 & 65535u) + (4294967295u & 65535u));
    _group_0_binding_0_cs[uint((base + 7u))] = ((((((_e450 >> 16u) + (4294967295u >> 16u)) + (_e455 >> 16u)) & 65535u) << 16u) | (_e455 & 65535u));
    uint _e474 = (max(0u, 4294967295u) - min(0u, 4294967295u));
    uint _e479 = ((_e474 & 65535u) + (4294967295u & 65535u));
    _group_0_binding_0_cs[uint((base + 8u))] = ((((((_e474 >> 16u) + (4294967295u >> 16u)) + (_e479 >> 16u)) & 65535u) << 16u) | (_e479 & 65535u));
    uint _e500 = (uint(int(4294967295u)) ^ 2147483648u);
    uint _e502 = (uint(int(0u)) ^ 2147483648u);
    uint _e505 = (max(_e500, _e502) - min(_e500, _e502));
    uint _e510 = ((_e505 & 65535u) + (0u & 65535u));
    _group_0_binding_0_cs[uint((base + 9u))] = ((((((_e505 >> 16u) + (0u >> 16u)) + (_e510 >> 16u)) & 65535u) << 16u) | (_e510 & 65535u));
}

