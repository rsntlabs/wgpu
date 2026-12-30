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
    uint counter = 0u;
    uint cursor = 0u;
    bool local = false;
    uint count_1 = _group_0_binding_2_cs.value;
    uint index = (threadIdx.x + (blockIdx.x * 4u));
    if ((index >= count_1)) {
        return;
    }
    uint base = (4u + (index * 16u));
    int a_2 = _group_0_binding_0_cs[uint((index * 3u))];
    int b_2 = _group_0_binding_0_cs[uint(((index * 3u) + 1u))];
    int c_2 = _group_0_binding_0_cs[uint(((index * 3u) + 2u))];
    uint _e35 = uint(a_2);
    uint _e36 = uint(b_2);
    uint _e40 = ((_e35 & 65535u) + (_e36 & 65535u));
    _group_0_binding_1_cs[base] = uint(max(int(((((((_e35 >> 16u) + (_e36 >> 16u)) + (_e40 >> 16u)) & 65535u) << 16u) | (_e40 & 65535u))), c_2));
    uint _e56 = uint(a_2);
    uint _e57 = uint(b_2);
    uint _e61 = ((_e56 & 65535u) + (_e57 & 65535u));
    _group_0_binding_1_cs[uint((base + 1u))] = uint(min(int(((((((_e56 >> 16u) + (_e57 >> 16u)) + (_e61 >> 16u)) & 65535u) << 16u) | (_e61 & 65535u))), c_2));
    int _e79 = maximum(a_2, b_2, c_2);
    _group_0_binding_1_cs[uint((base + 2u))] = uint(_e79);
    int _e85 = minimum(a_2, b_2, c_2);
    _group_0_binding_1_cs[uint((base + 3u))] = uint(_e85);
    counter = 0u;
    uint _e93 = counter;
    counter = (_e93 + uint(1));
    uint _e104 = counter;
    counter = (_e104 + uint(1));
    uint _e112 = counter;
    counter = (_e112 + uint(1));
    uint _e121 = uint(((int(_e93) * 3) - 11));
    uint _e122 = uint((-(2) - (int(_e104) * 2)));
    uint _e126 = ((_e121 & 65535u) + (_e122 & 65535u));
    _group_0_binding_1_cs[uint((base + 4u))] = uint(max(int(((((((_e121 >> 16u) + (_e122 >> 16u)) + (_e126 >> 16u)) & 65535u) << 16u) | (_e126 & 65535u))), ((int(_e112) * 5) - 12)));
    uint _e144 = counter;
    _group_0_binding_1_cs[uint((base + 6u))] = _e144;
    counter = 0u;
    uint _e150 = counter;
    counter = (_e150 + uint(1));
    uint _e161 = counter;
    counter = (_e161 + uint(1));
    uint _e169 = counter;
    counter = (_e169 + uint(1));
    uint _e178 = uint(((int(_e150) * 3) - 11));
    uint _e179 = uint((-(2) - (int(_e161) * 2)));
    uint _e183 = ((_e178 & 65535u) + (_e179 & 65535u));
    _group_0_binding_1_cs[uint((base + 5u))] = uint(min(int(((((((_e178 >> 16u) + (_e179 >> 16u)) + (_e183 >> 16u)) & 65535u) << 16u) | (_e183 & 65535u))), ((int(_e169) * 5) - 12)));
    uint _e201 = counter;
    _group_0_binding_1_cs[uint((base + 7u))] = _e201;
    cursor = (index * 3u);
    uint _e209 = cursor;
    cursor = (_e209 + uint(1));
    int _e214 = _group_0_binding_0_cs[_e209];
    uint _e215 = cursor;
    cursor = (_e215 + uint(1));
    int _e220 = _group_0_binding_0_cs[_e215];
    uint _e221 = cursor;
    cursor = (_e221 + uint(1));
    int _e226 = _group_0_binding_0_cs[_e221];
    uint _e227 = uint(_e214);
    uint _e228 = uint(_e220);
    uint _e232 = ((_e227 & 65535u) + (_e228 & 65535u));
    _group_0_binding_1_cs[uint((base + 8u))] = uint(max(int(((((((_e227 >> 16u) + (_e228 >> 16u)) + (_e232 >> 16u)) & 65535u) << 16u) | (_e232 & 65535u))), _e226));
    cursor = (index * 3u);
    uint _e252 = cursor;
    cursor = (_e252 + uint(1));
    int _e257 = _group_0_binding_0_cs[_e252];
    uint _e258 = cursor;
    cursor = (_e258 + uint(1));
    int _e263 = _group_0_binding_0_cs[_e258];
    uint _e264 = cursor;
    cursor = (_e264 + uint(1));
    int _e269 = _group_0_binding_0_cs[_e264];
    uint _e270 = uint(_e257);
    uint _e271 = uint(_e263);
    uint _e275 = ((_e270 & 65535u) + (_e271 & 65535u));
    _group_0_binding_1_cs[uint((base + 9u))] = uint(min(int(((((((_e270 >> 16u) + (_e271 >> 16u)) + (_e275 >> 16u)) & 65535u) << 16u) | (_e275 & 65535u))), _e269));
    uint _e293 = cursor;
    _group_0_binding_1_cs[uint((base + 10u))] = _e293;
    uint _e299 = uint(2147483647);
    uint _e301 = uint(1);
    uint _e305 = ((_e299 & 65535u) + (_e301 & 65535u));
    _group_0_binding_1_cs[uint((base + 12u))] = uint(max(int(((((((_e299 >> 16u) + (_e301 >> 16u)) + (_e305 >> 16u)) & 65535u) << 16u) | (_e305 & 65535u))), 0));
    uint _e325 = uint(2147483647);
    uint _e327 = uint(1);
    uint _e331 = ((_e325 & 65535u) + (_e327 & 65535u));
    _group_0_binding_1_cs[uint((base + 13u))] = uint(min(int(((((((_e325 >> 16u) + (_e327 >> 16u)) + (_e331 >> 16u)) & 65535u) << 16u) | (_e331 & 65535u))), 0));
    uint _e356 = uint((-(2147483647) - 1));
    uint _e357 = uint(-(1));
    uint _e361 = ((_e356 & 65535u) + (_e357 & 65535u));
    _group_0_binding_1_cs[uint((base + 14u))] = uint(max(int(((((((_e356 >> 16u) + (_e357 >> 16u)) + (_e361 >> 16u)) & 65535u) << 16u) | (_e361 & 65535u))), 0));
    uint _e386 = uint((-(2147483647) - 1));
    uint _e387 = uint(-(1));
    uint _e391 = ((_e386 & 65535u) + (_e387 & 65535u));
    _group_0_binding_1_cs[uint((base + 15u))] = uint(min(int(((((((_e386 >> 16u) + (_e387 >> 16u)) + (_e391 >> 16u)) & 65535u) << 16u) | (_e391 & 65535u))), 0));
    uint _e412 = uint(-(1));
    uint _e414 = uint(3);
    uint _e418 = ((_e412 & 65535u) + (_e414 & 65535u));
    bool _e433 = (min(int(((((((_e412 >> 16u) + (_e414 >> 16u)) + (_e418 >> 16u)) & 65535u) << 16u) | (_e418 & 65535u))), 7) == 2);
    local = _e433;
    if (_e433) {
        uint _e437 = uint(-(1));
        uint _e439 = uint(3);
        uint _e443 = ((_e437 & 65535u) + (_e439 & 65535u));
        local = (max(int(((((((_e437 >> 16u) + (_e439 >> 16u)) + (_e443 >> 16u)) & 65535u) << 16u) | (_e443 & 65535u))), 7) == 7);
    }
    bool _e459 = local;
    _group_0_binding_1_cs[uint((base + 11u))] = uint(_e459);
}

