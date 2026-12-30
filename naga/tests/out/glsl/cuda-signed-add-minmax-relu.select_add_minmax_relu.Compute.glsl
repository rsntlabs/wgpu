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
    return max(max(int(((((((_e3 >> 16u) + (_e4 >> 16u)) + (_e8 >> 16u)) & 65535u) << 16u) | (_e8 & 65535u))), c), 0);
}

int minimum(int a_1, int b_1, int c_1) {
    uint _e3 = uint(a_1);
    uint _e4 = uint(b_1);
    uint _e8 = ((_e3 & 65535u) + (_e4 & 65535u));
    return max(min(int(((((((_e3 >> 16u) + (_e4 >> 16u)) + (_e8 >> 16u)) & 65535u) << 16u) | (_e8 & 65535u))), c_1), 0);
}

void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    uvec3 blockIdx = gl_WorkGroupID;
    uint counter = 0u;
    uint cursor = 0u;
    bool local = false;
    uint count_1 = _group_0_binding_2_cs.value;
    uint index = (threadIdx.x + (blockIdx.x * 4u));
    if ((index >= count_1)) {
        return;
    }
    uint base = (4u + (index * 20u));
    int a_2 = _group_0_binding_0_cs[uint((index * 3u))];
    int b_2 = _group_0_binding_0_cs[uint(((index * 3u) + 1u))];
    int c_2 = _group_0_binding_0_cs[uint(((index * 3u) + 2u))];
    uint _e35 = uint(a_2);
    uint _e36 = uint(b_2);
    uint _e40 = ((_e35 & 65535u) + (_e36 & 65535u));
    _group_0_binding_1_cs[base] = uint(max(max(int(((((((_e35 >> 16u) + (_e36 >> 16u)) + (_e40 >> 16u)) & 65535u) << 16u) | (_e40 & 65535u))), c_2), 0));
    uint _e58 = uint(a_2);
    uint _e59 = uint(b_2);
    uint _e63 = ((_e58 & 65535u) + (_e59 & 65535u));
    _group_0_binding_1_cs[uint((base + 1u))] = uint(max(min(int(((((((_e58 >> 16u) + (_e59 >> 16u)) + (_e63 >> 16u)) & 65535u) << 16u) | (_e63 & 65535u))), c_2), 0));
    int _e83 = maximum(a_2, b_2, c_2);
    _group_0_binding_1_cs[uint((base + 2u))] = uint(_e83);
    int _e89 = minimum(a_2, b_2, c_2);
    _group_0_binding_1_cs[uint((base + 3u))] = uint(_e89);
    counter = 0u;
    uint _e97 = counter;
    counter = (_e97 + uint(1));
    uint _e106 = counter;
    counter = (_e106 + uint(1));
    uint _e115 = counter;
    counter = (_e115 + uint(1));
    uint _e124 = uint(((int(_e97) * 3) + 1));
    uint _e125 = uint((10 - (int(_e106) * 2)));
    uint _e129 = ((_e124 & 65535u) + (_e125 & 65535u));
    _group_0_binding_1_cs[uint((base + 4u))] = uint(max(max(int(((((((_e124 >> 16u) + (_e125 >> 16u)) + (_e129 >> 16u)) & 65535u) << 16u) | (_e129 & 65535u))), ((int(_e115) * 5) + 2)), 0));
    uint _e149 = counter;
    _group_0_binding_1_cs[uint((base + 6u))] = _e149;
    counter = 0u;
    uint _e155 = counter;
    counter = (_e155 + uint(1));
    uint _e164 = counter;
    counter = (_e164 + uint(1));
    uint _e173 = counter;
    counter = (_e173 + uint(1));
    uint _e182 = uint(((int(_e155) * 3) + 1));
    uint _e183 = uint((10 - (int(_e164) * 2)));
    uint _e187 = ((_e182 & 65535u) + (_e183 & 65535u));
    _group_0_binding_1_cs[uint((base + 5u))] = uint(max(min(int(((((((_e182 >> 16u) + (_e183 >> 16u)) + (_e187 >> 16u)) & 65535u) << 16u) | (_e187 & 65535u))), ((int(_e173) * 5) + 2)), 0));
    uint _e207 = counter;
    _group_0_binding_1_cs[uint((base + 7u))] = _e207;
    cursor = (index * 3u);
    uint _e215 = cursor;
    cursor = (_e215 + uint(1));
    int _e220 = _group_0_binding_0_cs[_e215];
    uint _e221 = cursor;
    cursor = (_e221 + uint(1));
    int _e226 = _group_0_binding_0_cs[_e221];
    uint _e227 = cursor;
    cursor = (_e227 + uint(1));
    int _e232 = _group_0_binding_0_cs[_e227];
    uint _e233 = uint(_e220);
    uint _e234 = uint(_e226);
    uint _e238 = ((_e233 & 65535u) + (_e234 & 65535u));
    _group_0_binding_1_cs[uint((base + 8u))] = uint(max(max(int(((((((_e233 >> 16u) + (_e234 >> 16u)) + (_e238 >> 16u)) & 65535u) << 16u) | (_e238 & 65535u))), _e232), 0));
    cursor = (index * 3u);
    uint _e260 = cursor;
    cursor = (_e260 + uint(1));
    int _e265 = _group_0_binding_0_cs[_e260];
    uint _e266 = cursor;
    cursor = (_e266 + uint(1));
    int _e271 = _group_0_binding_0_cs[_e266];
    uint _e272 = cursor;
    cursor = (_e272 + uint(1));
    int _e277 = _group_0_binding_0_cs[_e272];
    uint _e278 = uint(_e265);
    uint _e279 = uint(_e271);
    uint _e283 = ((_e278 & 65535u) + (_e279 & 65535u));
    _group_0_binding_1_cs[uint((base + 9u))] = uint(max(min(int(((((((_e278 >> 16u) + (_e279 >> 16u)) + (_e283 >> 16u)) & 65535u) << 16u) | (_e283 & 65535u))), _e277), 0));
    uint _e303 = cursor;
    _group_0_binding_1_cs[uint((base + 10u))] = _e303;
    uint _e309 = uint(2147483647);
    uint _e311 = uint(1);
    uint _e315 = ((_e309 & 65535u) + (_e311 & 65535u));
    _group_0_binding_1_cs[uint((base + 12u))] = uint(max(max(int(((((((_e309 >> 16u) + (_e311 >> 16u)) + (_e315 >> 16u)) & 65535u) << 16u) | (_e315 & 65535u))), 0), 0));
    uint _e337 = uint(2147483647);
    uint _e339 = uint(1);
    uint _e343 = ((_e337 & 65535u) + (_e339 & 65535u));
    _group_0_binding_1_cs[uint((base + 13u))] = uint(max(min(int(((((((_e337 >> 16u) + (_e339 >> 16u)) + (_e343 >> 16u)) & 65535u) << 16u) | (_e343 & 65535u))), 0), 0));
    uint _e370 = uint((-(2147483647) - 1));
    uint _e371 = uint(-(1));
    uint _e375 = ((_e370 & 65535u) + (_e371 & 65535u));
    _group_0_binding_1_cs[uint((base + 14u))] = uint(max(max(int(((((((_e370 >> 16u) + (_e371 >> 16u)) + (_e375 >> 16u)) & 65535u) << 16u) | (_e375 & 65535u))), 0), 0));
    uint _e402 = uint((-(2147483647) - 1));
    uint _e403 = uint(-(1));
    uint _e407 = ((_e402 & 65535u) + (_e403 & 65535u));
    _group_0_binding_1_cs[uint((base + 15u))] = uint(max(min(int(((((((_e402 >> 16u) + (_e403 >> 16u)) + (_e407 >> 16u)) & 65535u) << 16u) | (_e407 & 65535u))), 0), 0));
    uint _e431 = uint(3);
    uint _e432 = uint(-(2));
    uint _e436 = ((_e431 & 65535u) + (_e432 & 65535u));
    _group_0_binding_1_cs[uint((base + 16u))] = uint(max(min(int(((((((_e431 >> 16u) + (_e432 >> 16u)) + (_e436 >> 16u)) & 65535u) << 16u) | (_e436 & 65535u))), 9), 0));
    uint _e461 = uint(-(3));
    uint _e463 = uint(2);
    uint _e467 = ((_e461 & 65535u) + (_e463 & 65535u));
    _group_0_binding_1_cs[uint((base + 17u))] = uint(max(max(int(((((((_e461 >> 16u) + (_e463 >> 16u)) + (_e467 >> 16u)) & 65535u) << 16u) | (_e467 & 65535u))), -(9)), 0));
    uint _e491 = uint(-(3));
    uint _e493 = uint(2);
    uint _e497 = ((_e491 & 65535u) + (_e493 & 65535u));
    _group_0_binding_1_cs[uint((base + 18u))] = uint(max(min(int(((((((_e491 >> 16u) + (_e493 >> 16u)) + (_e497 >> 16u)) & 65535u) << 16u) | (_e497 & 65535u))), -(9)), 0));
    uint _e525 = uint((-(2147483647) - 1));
    uint _e526 = uint((-(2147483647) - 1));
    uint _e530 = ((_e525 & 65535u) + (_e526 & 65535u));
    _group_0_binding_1_cs[uint((base + 19u))] = uint(max(max(int(((((((_e525 >> 16u) + (_e526 >> 16u)) + (_e530 >> 16u)) & 65535u) << 16u) | (_e530 & 65535u))), 1), 0));
    uint _e553 = uint(-(1));
    uint _e555 = uint(3);
    uint _e559 = ((_e553 & 65535u) + (_e555 & 65535u));
    bool _e576 = (max(min(int(((((((_e553 >> 16u) + (_e555 >> 16u)) + (_e559 >> 16u)) & 65535u) << 16u) | (_e559 & 65535u))), 7), 0) == 2);
    local = _e576;
    if (_e576) {
        uint _e580 = uint(-(1));
        uint _e582 = uint(3);
        uint _e586 = ((_e580 & 65535u) + (_e582 & 65535u));
        local = (max(max(int(((((((_e580 >> 16u) + (_e582 >> 16u)) + (_e586 >> 16u)) & 65535u) << 16u) | (_e586 & 65535u))), 7), 0) == 7);
    }
    bool _e604 = local;
    _group_0_binding_1_cs[uint((base + 11u))] = uint(_e604);
}

