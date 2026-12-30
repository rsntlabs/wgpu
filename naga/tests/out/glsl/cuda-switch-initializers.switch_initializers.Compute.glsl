#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

layout(std430) readonly buffer type_1_block_0Compute { int _group_0_binding_0_cs[]; };

layout(std430) buffer type_3_block_1Compute { uint _group_0_binding_1_cs[]; };


void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    int state = 0;
    int bias = 0;
    int key = 0;
    int key_1 = 0;
    int One = 0;
    int pass = 0;
    int selected = 0;
    int counter = 0;
    int inner = 0;
    uint lane = threadIdx.x;
    uint base = (4u + (lane * 16u));
    int seed = _group_0_binding_0_cs[lane];
    state = (int(lane) + 1);
    switch(seed) {
        case 0: {
            int _e13 = state;
            state = (_e13 + 1);
            break;
        }
        default: {
            int _e16 = state;
            state = (_e16 + 2);
            break;
        }
    }
    int _e19 = state;
    _group_0_binding_1_cs[base] = uint(_e19);
    int _e23 = state;
    state = (_e23 + 1);
    switch(seed) {
        case 0: {
            int _e26 = state;
            state = (_e26 + 10);
            break;
        }
        case 1: {
            int _e29 = state;
            state = (_e29 + 20);
            int _e32 = state;
            state = (_e32 + 30);
            break;
        }
        case 2: {
            int _e35 = state;
            state = (_e35 + 30);
            break;
        }
        default: {
            int _e38 = state;
            state = (_e38 + 40);
            break;
        }
    }
    int _e41 = state;
    _group_0_binding_1_cs[uint((base + 1u))] = uint(_e41);
    bias = 5;
    switch(seed) {
        case 0: {
            int _e49 = bias;
            _group_0_binding_1_cs[uint((base + 2u))] = uint(_e49);
            break;
        }
        case 1: {
            int _e55 = bias;
            _group_0_binding_1_cs[uint((base + 2u))] = uint((_e55 + seed));
            break;
        }
        default: {
            int _e62 = bias;
            _group_0_binding_1_cs[uint((base + 2u))] = uint((_e62 + seed));
            break;
        }
    }
    int key_2 = (seed + 1);
    switch(key_2) {
        case 1: {
            int _e71 = state;
            state = (_e71 + 3);
            break;
        }
        default: {
            int _e74 = state;
            state = (_e74 + 4);
            break;
        }
    }
    int _e77 = state;
    _group_0_binding_1_cs[uint((base + 3u))] = uint(_e77);
    int _e83 = state;
    do {
        int _e84 = state;
        state = (_e84 + 7);
    } while(false);
    int _e87 = state;
    _group_0_binding_1_cs[uint((base + 4u))] = uint(_e87);
    key = 99;
    switch(seed) {
        case 0: {
            _group_0_binding_1_cs[uint((base + 5u))] = uint((seed + 10));
            break;
        }
        default: {
            _group_0_binding_1_cs[uint((base + 5u))] = uint((seed + 20));
            break;
        }
    }
    int _e109 = key;
    _group_0_binding_1_cs[uint((base + 6u))] = uint(_e109);
    do {
        {
            {
                key_1 = 9;
                int _e117 = key_1;
                int _e118 = state;
                state = (_e118 + _e117);
            }
            _group_0_binding_1_cs[uint((base + 7u))] = uint((seed + 30));
        }
    } while(false);
    int _e127 = state;
    _group_0_binding_1_cs[uint((base + 8u))] = uint(_e127);
    One = 1;
    switch(seed) {
        case 1: {
            int _e135 = state;
            state = (_e135 + 1);
            break;
        }
        default: {
            int _e138 = state;
            state = (_e138 + 2);
            break;
        }
    }
    int _e141 = state;
    _group_0_binding_1_cs[uint((base + 9u))] = uint(_e141);
    {
        pass = 0;
        bool loop_init = true;
        while(true) {
            if (!loop_init) {
                int _e164 = pass;
                pass = (_e164 + 1);
            }
            loop_init = false;
            int _e149 = pass;
            if ((_e149 < 4)) {
            } else {
                break;
            }
            int _e152 = pass;
            selected = _e152;
            int _e154 = selected;
            switch(_e154) {
                case 1: {
                    continue;
                }
                case 2: {
                    int _e155 = state;
                    state = (_e155 + 10);
                    break;
                }
                default: {
                    int _e158 = state;
                    state = (_e158 + 1);
                    break;
                }
            }
            int _e161 = state;
            state = (_e161 + 2);
        }
    }
    int _e167 = state;
    _group_0_binding_1_cs[uint((base + 10u))] = uint(_e167);
    counter = 0;
    int _e175 = counter;
    counter = (_e175 + 1);
    int _e178 = state;
    state = (_e178 + 2);
    do {
        int _e181 = state;
        state = (_e181 + 3);
    } while(false);
    int _e184 = counter;
    _group_0_binding_1_cs[uint((base + 11u))] = uint(_e184);
    int _e190 = state;
    _group_0_binding_1_cs[uint((base + 12u))] = uint(_e190);
    switch(seed) {
        case 0: {
            inner = (seed + 1);
            int _e199 = inner;
            do {
                int _e200 = inner;
                int _e201 = state;
                state = (_e201 + _e200);
            } while(false);
            break;
        }
        default: {
            int _e203 = state;
            state = (_e203 + 4);
            break;
        }
    }
    int _e206 = state;
    _group_0_binding_1_cs[uint((base + 13u))] = uint(_e206);
    _group_0_binding_1_cs[uint((base + 14u))] = uint(seed);
    int _e217 = counter;
    _group_0_binding_1_cs[uint((base + 15u))] = uint(_e217);
}

