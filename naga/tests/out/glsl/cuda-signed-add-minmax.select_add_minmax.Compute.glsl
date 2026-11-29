#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct type_4 {
    uint value;
};
layout(std430) readonly buffer type_2_block_0Compute { int _group_0_binding_0_cs[]; };

layout(std430) buffer type_3_block_1Compute { uint _group_0_binding_1_cs[]; };

layout(std140) uniform type_4_block_2Compute { type_4 _group_0_binding_2_cs; };


int maximum(int a, int b, int c) {
    uint _e3 = uint(a);
    uint _e4 = uint(b);
    uint _e8 = ((_e3 & 65535u) + (_e4 & 65535u));
    return max(int(((((((_e3 >> 16u) + (_e4 >> 16u)) + (_e8 >> 16u)) & 65535u) << 16u) | (_e8 & 65535u))), c);
}

int minimum(int a_1, int b_1, int c_1) {
    uint _e3 = uint(a_1);
    uint _e4 = uint(b_1);
    uint _e8 = ((_e3 & 65535u) + (_e4 & 65535u));
    return min(int(((((((_e3 >> 16u) + (_e4 >> 16u)) + (_e8 >> 16u)) & 65535u) << 16u) | (_e8 & 65535u))), c_1);
}

void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    uvec3 blockIdx = gl_WorkGroupID;
    uint local = 0u;
    uint local_1 = 0u;
    uint local_2 = 0u;
    uint local_3 = 0u;
    uint local_4 = 0u;
    uint local_5 = 0u;
    uint counter = 0u;
    uint local_6 = 0u;
    int local_7 = 0;
    int local_8 = 0;
    int local_9 = 0;
    uint local_10 = 0u;
    uint local_11 = 0u;
    int local_12 = 0;
    int local_13 = 0;
    int local_14 = 0;
    uint local_15 = 0u;
    uint cursor = 0u;
    uint local_16 = 0u;
    uint local_17 = 0u;
    uint local_18 = 0u;
    uint local_19 = 0u;
    uint local_20 = 0u;
    uint local_21 = 0u;
    uint local_22 = 0u;
    uint local_23 = 0u;
    bool local_24 = false;
    uint count_1 = _group_0_binding_2_cs.value;
    uint index = (threadIdx.x + (blockIdx.x * 4u));
    if ((index >= count_1)) {
        return;
    }
    uint base = (4u + (index * 16u));
    local = uint((index * 3u));
    uint _e19 = local;
    int a_2 = _group_0_binding_0_cs[_e19];
    local_1 = uint(((index * 3u) + 1u));
    uint _e29 = local_1;
    int b_2 = _group_0_binding_0_cs[_e29];
    local_2 = uint(((index * 3u) + 2u));
    uint _e38 = local_2;
    int c_2 = _group_0_binding_0_cs[_e38];
    uint _e41 = uint(a_2);
    uint _e42 = uint(b_2);
    uint _e46 = ((_e41 & 65535u) + (_e42 & 65535u));
    _group_0_binding_1_cs[base] = uint(max(int(((((((_e41 >> 16u) + (_e42 >> 16u)) + (_e46 >> 16u)) & 65535u) << 16u) | (_e46 & 65535u))), c_2));
    uint _e62 = uint(a_2);
    uint _e63 = uint(b_2);
    uint _e67 = ((_e62 & 65535u) + (_e63 & 65535u));
    local_3 = uint((base + 1u));
    uint _e85 = local_3;
    _group_0_binding_1_cs[_e85] = uint(min(int(((((((_e62 >> 16u) + (_e63 >> 16u)) + (_e67 >> 16u)) & 65535u) << 16u) | (_e67 & 65535u))), c_2));
    int _e87 = maximum(a_2, b_2, c_2);
    local_4 = uint((base + 2u));
    uint _e93 = local_4;
    _group_0_binding_1_cs[_e93] = uint(_e87);
    int _e95 = minimum(a_2, b_2, c_2);
    local_5 = uint((base + 3u));
    uint _e101 = local_5;
    _group_0_binding_1_cs[_e101] = uint(_e95);
    counter = 0u;
    uint _e105 = counter;
    counter = (_e105 + uint(1));
    local_7 = ((int(_e105) * 3) - 11);
    int _e115 = local_7;
    uint _e118 = counter;
    counter = (_e118 + uint(1));
    local_8 = (-(2) - (int(_e118) * 2));
    int _e127 = local_8;
    uint _e128 = counter;
    counter = (_e128 + uint(1));
    local_9 = ((int(_e128) * 5) - 12);
    int _e138 = local_9;
    uint _e139 = uint(_e115);
    uint _e140 = uint(_e127);
    uint _e144 = ((_e139 & 65535u) + (_e140 & 65535u));
    local_6 = uint((base + 4u));
    uint _e162 = local_6;
    _group_0_binding_1_cs[_e162] = uint(max(int(((((((_e139 >> 16u) + (_e140 >> 16u)) + (_e144 >> 16u)) & 65535u) << 16u) | (_e144 & 65535u))), _e138));
    uint _e164 = counter;
    local_10 = uint((base + 6u));
    uint _e169 = local_10;
    _group_0_binding_1_cs[_e169] = _e164;
    counter = 0u;
    uint _e172 = counter;
    counter = (_e172 + uint(1));
    local_12 = ((int(_e172) * 3) - 11);
    int _e182 = local_12;
    uint _e185 = counter;
    counter = (_e185 + uint(1));
    local_13 = (-(2) - (int(_e185) * 2));
    int _e194 = local_13;
    uint _e195 = counter;
    counter = (_e195 + uint(1));
    local_14 = ((int(_e195) * 5) - 12);
    int _e205 = local_14;
    uint _e206 = uint(_e182);
    uint _e207 = uint(_e194);
    uint _e211 = ((_e206 & 65535u) + (_e207 & 65535u));
    local_11 = uint((base + 5u));
    uint _e229 = local_11;
    _group_0_binding_1_cs[_e229] = uint(min(int(((((((_e206 >> 16u) + (_e207 >> 16u)) + (_e211 >> 16u)) & 65535u) << 16u) | (_e211 & 65535u))), _e205));
    uint _e231 = counter;
    local_15 = uint((base + 7u));
    uint _e236 = local_15;
    _group_0_binding_1_cs[_e236] = _e231;
    cursor = (index * 3u);
    uint _e241 = cursor;
    cursor = (_e241 + uint(1));
    int _e246 = _group_0_binding_0_cs[_e241];
    uint _e247 = cursor;
    cursor = (_e247 + uint(1));
    int _e252 = _group_0_binding_0_cs[_e247];
    uint _e253 = cursor;
    cursor = (_e253 + uint(1));
    int _e258 = _group_0_binding_0_cs[_e253];
    uint _e259 = uint(_e246);
    uint _e260 = uint(_e252);
    uint _e264 = ((_e259 & 65535u) + (_e260 & 65535u));
    local_16 = uint((base + 8u));
    uint _e282 = local_16;
    _group_0_binding_1_cs[_e282] = uint(max(int(((((((_e259 >> 16u) + (_e260 >> 16u)) + (_e264 >> 16u)) & 65535u) << 16u) | (_e264 & 65535u))), _e258));
    cursor = (index * 3u);
    uint _e286 = cursor;
    cursor = (_e286 + uint(1));
    int _e291 = _group_0_binding_0_cs[_e286];
    uint _e292 = cursor;
    cursor = (_e292 + uint(1));
    int _e297 = _group_0_binding_0_cs[_e292];
    uint _e298 = cursor;
    cursor = (_e298 + uint(1));
    int _e303 = _group_0_binding_0_cs[_e298];
    uint _e304 = uint(_e291);
    uint _e305 = uint(_e297);
    uint _e309 = ((_e304 & 65535u) + (_e305 & 65535u));
    local_17 = uint((base + 9u));
    uint _e327 = local_17;
    _group_0_binding_1_cs[_e327] = uint(min(int(((((((_e304 >> 16u) + (_e305 >> 16u)) + (_e309 >> 16u)) & 65535u) << 16u) | (_e309 & 65535u))), _e303));
    uint _e329 = cursor;
    local_18 = uint((base + 10u));
    uint _e334 = local_18;
    _group_0_binding_1_cs[_e334] = _e329;
    uint _e337 = uint(2147483647);
    uint _e339 = uint(1);
    uint _e343 = ((_e337 & 65535u) + (_e339 & 65535u));
    local_19 = uint((base + 12u));
    uint _e362 = local_19;
    _group_0_binding_1_cs[_e362] = uint(max(int(((((((_e337 >> 16u) + (_e339 >> 16u)) + (_e343 >> 16u)) & 65535u) << 16u) | (_e343 & 65535u))), 0));
    uint _e365 = uint(2147483647);
    uint _e367 = uint(1);
    uint _e371 = ((_e365 & 65535u) + (_e367 & 65535u));
    local_20 = uint((base + 13u));
    uint _e390 = local_20;
    _group_0_binding_1_cs[_e390] = uint(min(int(((((((_e365 >> 16u) + (_e367 >> 16u)) + (_e371 >> 16u)) & 65535u) << 16u) | (_e371 & 65535u))), 0));
    uint _e398 = uint((-(2147483647) - 1));
    uint _e399 = uint(-(1));
    uint _e403 = ((_e398 & 65535u) + (_e399 & 65535u));
    local_21 = uint((base + 14u));
    uint _e422 = local_21;
    _group_0_binding_1_cs[_e422] = uint(max(int(((((((_e398 >> 16u) + (_e399 >> 16u)) + (_e403 >> 16u)) & 65535u) << 16u) | (_e403 & 65535u))), 0));
    uint _e430 = uint((-(2147483647) - 1));
    uint _e431 = uint(-(1));
    uint _e435 = ((_e430 & 65535u) + (_e431 & 65535u));
    local_22 = uint((base + 15u));
    uint _e454 = local_22;
    _group_0_binding_1_cs[_e454] = uint(min(int(((((((_e430 >> 16u) + (_e431 >> 16u)) + (_e435 >> 16u)) & 65535u) << 16u) | (_e435 & 65535u))), 0));
    uint _e458 = uint(-(1));
    uint _e460 = uint(3);
    uint _e464 = ((_e458 & 65535u) + (_e460 & 65535u));
    bool _e479 = (min(int(((((((_e458 >> 16u) + (_e460 >> 16u)) + (_e464 >> 16u)) & 65535u) << 16u) | (_e464 & 65535u))), 7) == 2);
    local_24 = _e479;
    if (_e479) {
        uint _e483 = uint(-(1));
        uint _e485 = uint(3);
        uint _e489 = ((_e483 & 65535u) + (_e485 & 65535u));
        local_24 = (max(int(((((((_e483 >> 16u) + (_e485 >> 16u)) + (_e489 >> 16u)) & 65535u) << 16u) | (_e489 & 65535u))), 7) == 7);
    }
    bool _e505 = local_24;
    local_23 = uint((base + 11u));
    uint _e511 = local_23;
    _group_0_binding_1_cs[_e511] = uint(_e505);
}

