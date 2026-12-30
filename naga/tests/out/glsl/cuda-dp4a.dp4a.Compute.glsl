#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

layout(std430) buffer type_1_block_0Compute { uint _group_0_binding_0_cs[]; };

layout(std430) readonly buffer type_1_block_1Compute { uint _group_0_binding_1_cs[]; };


void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    uint row = 0u;
    uint at = 0u;
    uint a = 0u;
    uint b = 0u;
    uint accumulator = 0u;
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
    uint lane = threadIdx.x;
    uint count = _group_0_binding_1_cs[uint(0)];
    {
        row = lane;
        bool loop_init = true;
        while(true) {
            if (!loop_init) {
                uint _e94 = row;
                row = (_e94 + 4u);
            }
            loop_init = false;
            uint _e8 = row;
            if ((_e8 < count)) {
            } else {
                break;
            }
            uint _e10 = row;
            at = (1u + (_e10 * 3u));
            uint _e16 = at;
            uint _e18 = _group_0_binding_1_cs[_e16];
            a = _e18;
            uint _e20 = at;
            uint _e25 = _group_0_binding_1_cs[uint((_e20 + 1u))];
            b = _e25;
            uint _e27 = at;
            uint _e32 = _group_0_binding_1_cs[uint((_e27 + 2u))];
            accumulator = _e32;
            uint _e34 = a;
            uint _e36 = b;
            uint _e38 = accumulator;
            uint _e40 = uint(int(_e34));
            uint _e41 = uint(int(_e36));
            uint _e43 = uint((bitfieldExtract(int(_e40), 0, 8) * bitfieldExtract(int(_e41), 0, 8) + bitfieldExtract(int(_e40), 8, 8) * bitfieldExtract(int(_e41), 8, 8) + bitfieldExtract(int(_e40), 16, 8) * bitfieldExtract(int(_e41), 16, 8) + bitfieldExtract(int(_e40), 24, 8) * bitfieldExtract(int(_e41), 24, 8)));
            uint _e44 = uint(int(_e38));
            uint _e48 = ((_e43 & 65535u) + (_e44 & 65535u));
            uint _e61 = row;
            _group_0_binding_0_cs[uint((4u + (_e61 * 2u)))] = uint(int(((((((_e43 >> 16u) + (_e44 >> 16u)) + (_e48 >> 16u)) & 65535u) << 16u) | (_e48 & 65535u))));
            uint _e69 = a;
            uint _e70 = b;
            uint _e71 = accumulator;
            uint _e72 = (bitfieldExtract((_e69), 0, 8) * bitfieldExtract((_e70), 0, 8) + bitfieldExtract((_e69), 8, 8) * bitfieldExtract((_e70), 8, 8) + bitfieldExtract((_e69), 16, 8) * bitfieldExtract((_e70), 16, 8) + bitfieldExtract((_e69), 24, 8) * bitfieldExtract((_e70), 24, 8));
            uint _e76 = ((_e72 & 65535u) + (_e71 & 65535u));
            uint _e87 = row;
            _group_0_binding_0_cs[uint((5u + (_e87 * 2u)))] = ((((((_e72 >> 16u) + (_e71 >> 16u)) + (_e76 >> 16u)) & 65535u) << 16u) | (_e76 & 65535u));
        }
    }
    uint base = ((4u + (count * 2u)) + (lane * 10u));
    value = 1u;
    scale = 0u;
    bias = 0u;
    scale = 16909060u;
    bias = 2164195711u;
    uint _e114 = value;
    value = (_e114 + uint(1));
    uint _e118 = scale;
    uint _e120 = bias;
    uint _e121 = ((_e114 * _e118) ^ _e120);
    scale_1 = 0u;
    bias_1 = 0u;
    scale_1 = 50661129u;
    bias_1 = 4261576960u;
    uint _e130 = value;
    value = (_e130 + uint(1));
    uint _e134 = scale_1;
    uint _e136 = bias_1;
    uint _e137 = ((_e130 * _e134) ^ _e136);
    scale_2 = 0u;
    bias_2 = 0u;
    scale_2 = 17u;
    bias_2 = 0u;
    uint _e146 = value;
    value = (_e146 + uint(1));
    uint _e150 = scale_2;
    uint _e152 = bias_2;
    uint _e156 = uint(-(int(((_e146 * _e150) ^ _e152))));
    uint _e157 = (bitfieldExtract((_e121), 0, 8) * bitfieldExtract((_e137), 0, 8) + bitfieldExtract((_e121), 8, 8) * bitfieldExtract((_e137), 8, 8) + bitfieldExtract((_e121), 16, 8) * bitfieldExtract((_e137), 16, 8) + bitfieldExtract((_e121), 24, 8) * bitfieldExtract((_e137), 24, 8));
    uint _e161 = ((_e157 & 65535u) + (_e156 & 65535u));
    _group_0_binding_0_cs[base] = ((((((_e157 >> 16u) + (_e156 >> 16u)) + (_e161 >> 16u)) & 65535u) << 16u) | (_e161 & 65535u));
    scale_3 = 0u;
    bias_3 = 0u;
    scale_3 = 16909060u;
    bias_3 = 2164195711u;
    uint _e182 = value;
    value = (_e182 + uint(1));
    uint _e186 = scale_3;
    uint _e188 = bias_3;
    scale_4 = 0u;
    bias_4 = 0u;
    scale_4 = 50661129u;
    bias_4 = 4261576960u;
    uint _e199 = value;
    value = (_e199 + uint(1));
    uint _e203 = scale_4;
    uint _e205 = bias_4;
    scale_5 = 0u;
    bias_5 = 0u;
    scale_5 = 17u;
    bias_5 = 0u;
    uint _e216 = value;
    value = (_e216 + uint(1));
    uint _e220 = scale_5;
    uint _e222 = bias_5;
    uint _e226 = uint(int(((_e182 * _e186) ^ _e188)));
    uint _e227 = uint(int(((_e199 * _e203) ^ _e205)));
    uint _e229 = uint((bitfieldExtract(int(_e226), 0, 8) * bitfieldExtract(int(_e227), 0, 8) + bitfieldExtract(int(_e226), 8, 8) * bitfieldExtract(int(_e227), 8, 8) + bitfieldExtract(int(_e226), 16, 8) * bitfieldExtract(int(_e227), 16, 8) + bitfieldExtract(int(_e226), 24, 8) * bitfieldExtract(int(_e227), 24, 8)));
    uint _e230 = uint(-(int(((_e216 * _e220) ^ _e222))));
    uint _e234 = ((_e229 & 65535u) + (_e230 & 65535u));
    _group_0_binding_0_cs[uint((base + 1u))] = uint(int(((((((_e229 >> 16u) + (_e230 >> 16u)) + (_e234 >> 16u)) & 65535u) << 16u) | (_e234 & 65535u))));
    if (((lane & 1u) == 0u)) {
        uint _e255 = value;
        value = (_e255 + uint(1));
        uint _e259 = value;
        value = (_e259 + uint(1));
        uint _e263 = value;
        value = (_e263 + uint(1));
        uint _e267 = (bitfieldExtract((_e255), 0, 8) * bitfieldExtract((_e259), 0, 8) + bitfieldExtract((_e255), 8, 8) * bitfieldExtract((_e259), 8, 8) + bitfieldExtract((_e255), 16, 8) * bitfieldExtract((_e259), 16, 8) + bitfieldExtract((_e255), 24, 8) * bitfieldExtract((_e259), 24, 8));
        uint _e271 = ((_e267 & 65535u) + (_e263 & 65535u));
        local = ((((((_e267 >> 16u) + (_e263 >> 16u)) + (_e271 >> 16u)) & 65535u) << 16u) | (_e271 & 65535u));
    } else {
        local = 0u;
    }
    uint _e285 = value;
    _group_0_binding_0_cs[uint((base + 2u))] = _e285;
    local_1 = false;
    if (false) {
        uint _e292 = value;
        value = (_e292 + uint(1));
        uint _e296 = value;
        value = (_e296 + uint(1));
        uint _e300 = value;
        value = (_e300 + uint(1));
        uint _e304 = (bitfieldExtract((_e292), 0, 8) * bitfieldExtract((_e296), 0, 8) + bitfieldExtract((_e292), 8, 8) * bitfieldExtract((_e296), 8, 8) + bitfieldExtract((_e292), 16, 8) * bitfieldExtract((_e296), 16, 8) + bitfieldExtract((_e292), 24, 8) * bitfieldExtract((_e296), 24, 8));
        uint _e308 = ((_e304 & 65535u) + (_e300 & 65535u));
        local_1 = (((((((_e304 >> 16u) + (_e300 >> 16u)) + (_e308 >> 16u)) & 65535u) << 16u) | (_e308 & 65535u)) != 0u);
    }
    local_2 = true;
    if (true) {
    } else {
        uint _e323 = value;
        value = (_e323 + uint(1));
        uint _e327 = value;
        value = (_e327 + uint(1));
        uint _e331 = value;
        value = (_e331 + uint(1));
        uint _e335 = (bitfieldExtract((_e323), 0, 8) * bitfieldExtract((_e327), 0, 8) + bitfieldExtract((_e323), 8, 8) * bitfieldExtract((_e327), 8, 8) + bitfieldExtract((_e323), 16, 8) * bitfieldExtract((_e327), 16, 8) + bitfieldExtract((_e323), 24, 8) * bitfieldExtract((_e327), 24, 8));
        uint _e339 = ((_e335 & 65535u) + (_e331 & 65535u));
        local_2 = (((((((_e335 >> 16u) + (_e331 >> 16u)) + (_e339 >> 16u)) & 65535u) << 16u) | (_e339 & 65535u)) != 0u);
    }
    uint _e352 = value;
    value = (_e352 + uint(1));
    uint _e356 = value;
    value = (_e356 + uint(1));
    uint _e360 = value;
    value = (_e360 + uint(1));
    uint _e364 = value;
    _group_0_binding_0_cs[uint((base + 3u))] = _e364;
    index = 1u;
    uint _e371 = index;
    index = (_e371 + uint(1));
    uint _e376 = _group_0_binding_1_cs[_e371];
    uint _e377 = index;
    index = (_e377 + uint(1));
    uint _e382 = _group_0_binding_1_cs[_e377];
    uint _e383 = index;
    index = (_e383 + uint(1));
    uint _e388 = _group_0_binding_1_cs[_e383];
    uint _e389 = (bitfieldExtract((_e376), 0, 8) * bitfieldExtract((_e382), 0, 8) + bitfieldExtract((_e376), 8, 8) * bitfieldExtract((_e382), 8, 8) + bitfieldExtract((_e376), 16, 8) * bitfieldExtract((_e382), 16, 8) + bitfieldExtract((_e376), 24, 8) * bitfieldExtract((_e382), 24, 8));
    uint _e393 = ((_e389 & 65535u) + (_e388 & 65535u));
    _group_0_binding_0_cs[uint((base + 4u))] = ((((((_e389 >> 16u) + (_e388 >> 16u)) + (_e393 >> 16u)) & 65535u) << 16u) | (_e393 & 65535u));
    uint _e408 = index;
    _group_0_binding_0_cs[uint((base + 5u))] = _e408;
    uint _e415 = (bitfieldExtract((4294967295u), 0, 8) * bitfieldExtract((4294967295u), 0, 8) + bitfieldExtract((4294967295u), 8, 8) * bitfieldExtract((4294967295u), 8, 8) + bitfieldExtract((4294967295u), 16, 8) * bitfieldExtract((4294967295u), 16, 8) + bitfieldExtract((4294967295u), 24, 8) * bitfieldExtract((4294967295u), 24, 8));
    uint _e420 = ((_e415 & 65535u) + (4294967295u & 65535u));
    _group_0_binding_0_cs[uint((base + 6u))] = ((((((_e415 >> 16u) + (4294967295u >> 16u)) + (_e420 >> 16u)) & 65535u) << 16u) | (_e420 & 65535u));
    uint _e439 = uint(int(2155905152u));
    uint _e440 = uint(int(2155905152u));
    uint _e442 = uint((bitfieldExtract(int(_e439), 0, 8) * bitfieldExtract(int(_e440), 0, 8) + bitfieldExtract(int(_e439), 8, 8) * bitfieldExtract(int(_e440), 8, 8) + bitfieldExtract(int(_e439), 16, 8) * bitfieldExtract(int(_e440), 16, 8) + bitfieldExtract(int(_e439), 24, 8) * bitfieldExtract(int(_e440), 24, 8)));
    uint _e444 = uint(2147483647);
    uint _e448 = ((_e442 & 65535u) + (_e444 & 65535u));
    _group_0_binding_0_cs[uint((base + 7u))] = uint(int(((((((_e442 >> 16u) + (_e444 >> 16u)) + (_e448 >> 16u)) & 65535u) << 16u) | (_e448 & 65535u))));
    uint _e473 = uint(int(2155905152u));
    uint _e474 = uint(int(2139062143u));
    uint _e476 = uint((bitfieldExtract(int(_e473), 0, 8) * bitfieldExtract(int(_e474), 0, 8) + bitfieldExtract(int(_e473), 8, 8) * bitfieldExtract(int(_e474), 8, 8) + bitfieldExtract(int(_e473), 16, 8) * bitfieldExtract(int(_e474), 16, 8) + bitfieldExtract(int(_e473), 24, 8) * bitfieldExtract(int(_e474), 24, 8)));
    uint _e477 = uint((-(2147483647) - 1));
    uint _e481 = ((_e476 & 65535u) + (_e477 & 65535u));
    _group_0_binding_0_cs[uint((base + 8u))] = uint(int(((((((_e476 >> 16u) + (_e477 >> 16u)) + (_e481 >> 16u)) & 65535u) << 16u) | (_e481 & 65535u))));
    uint _e500 = (bitfieldExtract((16843009u), 0, 8) * bitfieldExtract((16843009u), 0, 8) + bitfieldExtract((16843009u), 8, 8) * bitfieldExtract((16843009u), 8, 8) + bitfieldExtract((16843009u), 16, 8) * bitfieldExtract((16843009u), 16, 8) + bitfieldExtract((16843009u), 24, 8) * bitfieldExtract((16843009u), 24, 8));
    uint _e505 = ((_e500 & 65535u) + (65535u & 65535u));
    _group_0_binding_0_cs[uint((base + 9u))] = ((((((_e500 >> 16u) + (65535u >> 16u)) + (_e505 >> 16u)) & 65535u) << 16u) | (_e505 & 65535u));
}

