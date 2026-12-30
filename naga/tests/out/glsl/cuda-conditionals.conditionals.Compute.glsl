#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 64, local_size_y = 1, local_size_z = 1) in;

struct type_3 {
    uint value;
};
layout(std430) buffer type_1_block_0Compute { int _group_0_binding_0_cs[]; };

layout(std430) readonly buffer type_1_block_1Compute { int _group_0_binding_1_cs[]; };

layout(std430) readonly buffer type_1_block_2Compute { int _group_0_binding_2_cs[]; };

layout(std140) uniform type_3_block_3Compute { type_3 _group_0_binding_3_cs; };

shared int shared_values[64];


int shifted(int value_1) {
    return (value_1 + 10);
}

void discard_(int value_2) {
    int value_3 = 0;
    value_3 = value_2;
    int _e3 = value_3;
    value_3 = (_e3 + 1);
    return;
}

int pair(int x, int y) {
    return ((x * 10) + y);
}

void main() {
    if (gl_LocalInvocationID == uvec3(0u)) {
        shared_values = int[64](0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
    }
    memoryBarrierShared();
    barrier();
    uvec3 blockIdx = gl_WorkGroupID;
    uvec3 threadIdx = gl_LocalInvocationID;
    uint base = 0u;
    bool choose_a = false;
    int local = 0;
    int a = 0;
    int b = 0;
    int local_1 = 0;
    int index_a = 0;
    int index_b = 0;
    uint local_2 = 0u;
    uint local_3 = 0u;
    int local_4 = 0;
    int local_5 = 0;
    int c = 0;
    int local_6 = 0;
    int condition = 0;
    uint lane = 0u;
    int local_value = 0;
    float local_7 = 0.0;
    uint local_8 = 0u;
    bool local_9 = false;
    int local_10 = 0;
    uint local_11 = 0u;
    int shift_value = 0;
    int local_12 = 0;
    int value = 0;
    int other = 0;
    int local_13 = 0;
    int count = 0;
    int left = 0;
    int right = 0;
    uint n_1 = _group_0_binding_3_cs.value;
    uint i = ((blockIdx.x * 64u) + threadIdx.x);
    if ((i < n_1)) {
        base = (i * 25u);
        choose_a = ((i - 2u * (i / 2u)) == 0u);
        bool _e19 = choose_a;
        if (_e19) {
            int _e22 = _group_0_binding_1_cs[i];
            local = _e22;
        } else {
            int _e26 = _group_0_binding_2_cs[i];
            local = _e26;
        }
        int _e29 = local;
        uint _e30 = base;
        _group_0_binding_0_cs[_e30] = _e29;
        a = 3;
        b = 5;
        bool _e37 = choose_a;
        if (_e37) {
            int _e38 = a;
            a = (_e38 + 1);
            int _e41 = shifted(_e38);
            local_1 = _e41;
        } else {
            int _e43 = b;
            b = (_e43 + 1);
            int _e46 = shifted(_e43);
            local_1 = _e46;
        }
        int _e49 = local_1;
        uint _e50 = base;
        _group_0_binding_0_cs[uint((_e50 + 1u))] = _e49;
        int _e55 = a;
        int _e58 = b;
        uint _e60 = base;
        _group_0_binding_0_cs[uint((_e60 + 2u))] = ((_e55 * 10) + _e58);
        bool _e65 = choose_a;
        if (_e65) {
            int _e66 = a;
            a = (_e66 + 1);
            discard_(_e66);
        } else {
            int _e69 = b;
            b = (_e69 + 1);
            discard_(_e69);
        }
        int _e72 = a;
        int _e75 = b;
        uint _e77 = base;
        _group_0_binding_0_cs[uint((_e77 + 3u))] = ((_e72 * 10) + _e75);
        index_a = 0;
        index_b = 0;
        bool _e86 = choose_a;
        if (_e86) {
            int _e87 = index_a;
            index_a = (_e87 + 1);
            local_2 = uint(_e87);
        } else {
            int _e92 = index_b;
            index_b = (_e92 + 1);
            local_3 = uint(_e92);
        }
        int _e97 = index_a;
        int _e100 = index_b;
        uint _e102 = base;
        _group_0_binding_0_cs[uint((_e102 + 4u))] = ((_e97 * 10) + _e100);
        a = 3;
        b = 5;
        bool _e109 = choose_a;
        if (_e109) {
            a = 7;
        } else {
            b = 7;
        }
        int _e112 = a;
        int _e115 = b;
        uint _e117 = base;
        _group_0_binding_0_cs[uint((_e117 + 5u))] = ((_e112 * 10) + _e115);
        bool _e122 = choose_a;
        if (_e122) {
            int _e123 = a;
            a = (_e123 + 2);
        } else {
            int _e126 = b;
            b = (_e126 + 2);
        }
        int _e129 = a;
        int _e132 = b;
        uint _e134 = base;
        _group_0_binding_0_cs[uint((_e134 + 6u))] = ((_e129 * 10) + _e132);
        bool _e139 = choose_a;
        if (_e139) {
            int _e140 = a;
            a = (_e140 + 1);
            int _e143 = a;
            local_4 = _e143;
        } else {
            int _e145 = b;
            b = (_e145 + 1);
            int _e148 = b;
            local_4 = _e148;
        }
        int _e151 = local_4;
        uint _e152 = base;
        _group_0_binding_0_cs[uint((_e152 + 7u))] = _e151;
        bool _e157 = choose_a;
        if (_e157) {
            int _e158 = a;
            a = (_e158 + 1);
            local_5 = _e158;
        } else {
            int _e162 = b;
            b = (_e162 + 1);
            local_5 = _e162;
        }
        int _e167 = local_5;
        uint _e168 = base;
        _group_0_binding_0_cs[uint((_e168 + 8u))] = _e167;
        int _e173 = a;
        int _e176 = b;
        uint _e178 = base;
        _group_0_binding_0_cs[uint((_e178 + 9u))] = ((_e173 * 100) + _e176);
        bool _e183 = choose_a;
        c = int(_e183);
        b = 7;
        int _e187 = c;
        if ((_e187 != 0)) {
            c = 0;
            int _e191 = c;
            c = (_e191 + 1);
            local_6 = _e191;
        } else {
            b = 0;
            int _e196 = b;
            b = (_e196 + 1);
            local_6 = _e196;
        }
        int _e201 = local_6;
        uint _e202 = base;
        _group_0_binding_0_cs[uint((_e202 + 10u))] = _e201;
        int _e207 = c;
        int _e210 = b;
        uint _e212 = base;
        _group_0_binding_0_cs[uint((_e212 + 11u))] = ((_e207 * 10) + _e210);
        condition = 0;
        a = 2;
        b = 4;
        condition = 1;
        int _e222 = condition;
        int _e223 = condition;
        if ((_e223 != 0)) {
            a = _e222;
        } else {
            b = _e222;
        }
        int _e226 = a;
        int _e229 = b;
        uint _e231 = base;
        _group_0_binding_0_cs[uint((_e231 + 12u))] = ((_e226 * 10) + _e229);
        a = 2;
        b = 4;
        c = 6;
        bool _e239 = choose_a;
        if (_e239) {
            if (((i - 4u * (i / 4u)) == 0u)) {
                int _e244 = a;
                a = (_e244 + 3);
            } else {
                int _e247 = b;
                b = (_e247 + 3);
            }
        } else {
            int _e250 = c;
            c = (_e250 + 3);
        }
        int _e253 = a;
        int _e256 = b;
        int _e260 = c;
        uint _e262 = base;
        _group_0_binding_0_cs[uint((_e262 + 13u))] = (((_e253 * 100) + (_e256 * 10)) + _e260);
        lane = threadIdx.x;
        uint _e269 = lane;
        shared_values[_e269] = 20;
        local_value = 10;
        bool _e275 = choose_a;
        if (_e275) {
            int _e276 = local_value;
            local_value = (_e276 + 5);
        } else {
            uint _e279 = lane;
            int _e281 = shared_values[_e279];
            shared_values[_e279] = (_e281 + 5);
        }
        int _e284 = local_value;
        uint _e287 = lane;
        int _e289 = shared_values[_e287];
        uint _e291 = base;
        _group_0_binding_0_cs[uint((_e291 + 14u))] = ((_e284 * 100) + _e289);
        bool _e296 = choose_a;
        if (_e296) {
            uint _e297 = lane;
            shared_values[_e297] = 30;
        } else {
            uint _e300 = base;
            _group_0_binding_0_cs[uint((_e300 + 15u))] = 30;
        }
        uint _e306 = lane;
        int _e308 = shared_values[_e306];
        uint _e309 = base;
        _group_0_binding_0_cs[uint((_e309 + 16u))] = _e308;
        bool _e314 = choose_a;
        if (_e314) {
            local_7 = 1.5;
        } else {
            local_7 = float(3);
        }
        float _e321 = local_7;
        uint _e322 = base;
        _group_0_binding_0_cs[uint((_e322 + 17u))] = int(_e321);
        bool _e328 = choose_a;
        if (_e328) {
            local_8 = uint(-(1));
        } else {
            local_8 = 2u;
        }
        uint _e336 = local_8;
        uint _e337 = base;
        _group_0_binding_0_cs[uint((_e337 + 18u))] = int(_e336);
        bool _e343 = choose_a;
        if (_e343) {
            local_9 = true;
        } else {
            local_9 = false;
        }
        bool _e349 = local_9;
        uint _e350 = base;
        _group_0_binding_0_cs[uint((_e350 + 19u))] = int(_e349);
        bool _e356 = choose_a;
        if (_e356) {
            local_10 = int(true);
        } else {
            local_10 = 2;
        }
        int _e363 = local_10;
        uint _e364 = base;
        _group_0_binding_0_cs[uint((_e364 + 20u))] = _e363;
        bool _e369 = choose_a;
        if (_e369) {
            local_11 = 4u;
        } else {
            local_11 = 8u;
        }
        uint _e375 = local_11;
        uint _e376 = base;
        _group_0_binding_0_cs[uint((_e376 + 21u))] = int(_e375);
        a = 3;
        shift_value = 2;
        bool _e385 = choose_a;
        if (_e385) {
            int _e386 = shift_value;
            local_12 = _e386;
        } else {
            int _e388 = a;
            local_12 = _e388;
        }
        int _e391 = local_12;
        shift_value = 1;
        int _e393 = shift_value;
        uint _e396 = base;
        _group_0_binding_0_cs[uint((_e396 + 22u))] = (_e391 << uint(_e393));
        value = 3;
        other = 7;
        bool _e405 = choose_a;
        if (_e405) {
            int _e406 = value;
            local_13 = _e406;
        } else {
            int _e408 = other;
            local_13 = _e408;
        }
        int _e411 = local_13;
        int _e412 = value;
        value = (_e412 + 1);
        int _e415 = pair(_e411, _e412);
        uint _e416 = base;
        _group_0_binding_0_cs[uint((_e416 + 23u))] = _e415;
        count = 0;
        left = 0;
        right = 0;
        {
            bool loop_init = true;
            while(true) {
                if (!loop_init) {
                    bool _e436 = choose_a;
                    if (_e436) {
                        int _e437 = left;
                        left = (_e437 + 1);
                    } else {
                        int _e440 = right;
                        right = (_e440 + 1);
                    }
                }
                loop_init = false;
                int _e427 = count;
                if ((_e427 < 3)) {
                } else {
                    break;
                }
                int _e430 = count;
                count = (_e430 + 1);
                int _e433 = count;
                if ((_e433 == 2)) {
                    continue;
                }
            }
        }
        int _e443 = left;
        int _e446 = right;
        int _e450 = count;
        uint _e452 = base;
        _group_0_binding_0_cs[uint((_e452 + 24u))] = (((_e443 * 100) + (_e446 * 10)) + _e450);
    }
}

