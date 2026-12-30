#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

layout(std430) readonly buffer type_1_block_0Compute { int _group_0_binding_0_cs[]; };

layout(std430) buffer type_3_block_1Compute { uint _group_0_binding_1_cs[]; };


void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    int state = 0;
    int index = 0;
    int header = 0;
    int header_1 = 0;
    int header_2 = 0;
    int pass = 0;
    int selected = 0;
    int selected_1 = 0;
    int read = 0;
    uint lane = threadIdx.x;
    uint base = (4u + (lane * 16u));
    int seed = _group_0_binding_0_cs[lane];
    int other = _group_0_binding_0_cs[uint((lane + 4u))];
    state = (int(lane) + 1);
    if ((seed > 0)) {
        int _e20 = state;
        state = (_e20 + 10);
    } else {
        int _e23 = state;
        state = (_e23 + 20);
    }
    int _e26 = state;
    _group_0_binding_1_cs[base] = uint(_e26);
    int _e30 = state;
    state = (_e30 + 1);
    if (false) {
        int _e34 = state;
        state = (_e34 + 99);
    } else {
        int _e37 = state;
        _group_0_binding_1_cs[uint((base + 1u))] = uint(_e37);
    }
    index = 0;
    int _e45 = index;
    index = (_e45 + 1);
    int _e48 = state;
    state = (_e48 + 2);
    if ((seed < other)) {
        int _e52 = state;
        state = (_e52 + 3);
    } else {
        int _e55 = state;
        state = (_e55 + 5);
    }
    int _e58 = index;
    _group_0_binding_1_cs[uint((base + 2u))] = uint(_e58);
    int _e64 = state;
    _group_0_binding_1_cs[uint((base + 3u))] = uint(_e64);
    if ((seed < other)) {
        _group_0_binding_1_cs[uint((base + 4u))] = uint((seed + 100));
    } else {
        _group_0_binding_1_cs[uint((base + 4u))] = uint((other + 200));
    }
    if (true) {
        _group_0_binding_1_cs[uint((base + 5u))] = uint((seed + 300));
    }
    int _e93 = state;
    if ((_e93 > 0)) {
        int _e96 = state;
        state = (_e96 + 7);
    }
    int _e99 = state;
    _group_0_binding_1_cs[uint((base + 6u))] = uint(_e99);
    header = 50;
    if ((seed > 0)) {
        _group_0_binding_1_cs[uint((base + 7u))] = uint((seed + 400));
    } else {
        header_1 = other;
        int _e117 = header_1;
        if ((_e117 > 0)) {
            int _e120 = header_1;
            _group_0_binding_1_cs[uint((base + 7u))] = uint((_e120 + 500));
        } else {
            int _e128 = header_1;
            _group_0_binding_1_cs[uint((base + 7u))] = uint((_e128 + 600));
        }
    }
    int _e136 = header;
    _group_0_binding_1_cs[uint((base + 8u))] = uint(_e136);
    if (true) {
        {
            header_2 = 9;
            int _e145 = header_2;
            int _e146 = state;
            state = (_e146 + _e145);
        }
        _group_0_binding_1_cs[uint((base + 9u))] = uint((seed + 20));
    }
    int _e155 = state;
    _group_0_binding_1_cs[uint((base + 10u))] = uint(_e155);
    {
        pass = 0;
        bool loop_init = true;
        while(true) {
            if (!loop_init) {
                int _e181 = pass;
                pass = (_e181 + 1);
            }
            loop_init = false;
            int _e163 = pass;
            if ((_e163 < 4)) {
            } else {
                break;
            }
            int _e166 = pass;
            selected = _e166;
            int _e168 = selected;
            if ((_e168 == 1)) {
                continue;
            }
            int _e171 = pass;
            selected_1 = _e171;
            int _e173 = selected_1;
            if ((_e173 == 3)) {
                break;
            }
            int _e176 = pass;
            int _e179 = state;
            state = (_e179 + (_e176 + 1));
        }
    }
    int _e184 = state;
    _group_0_binding_1_cs[uint((base + 11u))] = uint(_e184);
    int _e190 = state;
    state = (_e190 + 1);
    if (true) {
        int _e194 = state;
        _group_0_binding_1_cs[uint((base + 12u))] = uint(_e194);
    }
    read = 0;
    int _e202 = read;
    read = (_e202 + 1);
    int saved = _group_0_binding_0_cs[uint((lane + uint(_e202)))];
    if ((saved > 0)) {
        int _e212 = read;
        _group_0_binding_1_cs[uint((base + 13u))] = uint((_e212 + 100));
    } else {
        int _e220 = read;
        _group_0_binding_1_cs[uint((base + 13u))] = uint((_e220 + 200));
    }
    int _e228 = state;
    _group_0_binding_1_cs[uint((base + 14u))] = uint(_e228);
    int _e234 = index;
    _group_0_binding_1_cs[uint((base + 15u))] = uint(_e234);
}

