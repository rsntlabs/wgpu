#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

layout(std430) buffer type_1_block_0Compute { int _group_0_binding_0_cs[]; };

layout(std430) readonly buffer type_1_block_1Compute { int _group_0_binding_1_cs[]; };


void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    int value = 0;
    int index = 0;
    uint local = 0u;
    uint local_1 = 0u;
    int turn = 0;
    int Count = 0;
    int array[3] = int[3](0, 0, 0);
    int step_ = 0;
    int previous = 0;
    int step_1 = 0;
    int previous_1 = 0;
    int local_2 = 0;
    uint lane = threadIdx.x;
    uint base = (4u + (lane * 8u));
    value = (int(lane) + 1);
    int _e10 = value;
    value = (_e10 + 1);
    int _e13 = value;
    value = (_e13 + 1);
    int _e16 = value;
    value = (_e16 + 1);
    int _e19 = value;
    _group_0_binding_0_cs[base] = _e19;
    bool choose = ((lane & 1u) == 0u);
    if (choose) {
        step_ = 0;
        previous = 0;
        step_ = 3;
        int _e32 = value;
        previous = _e32;
        int _e34 = step_;
        int _e35 = value;
        value = (_e35 + _e34);
    } else {
        step_1 = 0;
        previous_1 = 0;
        step_1 = 7;
        int _e43 = value;
        previous_1 = _e43;
        int _e45 = step_1;
        int _e46 = value;
        value = (_e46 + _e45);
    }
    int _e48 = value;
    _group_0_binding_0_cs[uint((base + 1u))] = _e48;
    int _e53 = value;
    value = (_e53 + 1);
    int _e56 = value;
    value = (_e56 + 1);
    int _e59 = value;
    _group_0_binding_0_cs[uint((base + 2u))] = _e59;
    index = 0;
    int _e66 = index;
    index = (_e66 + 1);
    local = uint(_e66);
    int _e71 = index;
    index = (_e71 + 1);
    local_1 = uint(_e71);
    int _e76 = index;
    _group_0_binding_0_cs[uint((base + 3u))] = _e76;
    int _e85 = _group_0_binding_1_cs[uint(0)];
    _group_0_binding_0_cs[uint((base + 4u))] = _e85;
    local_2 = 0;
    int _e92 = value;
    local_2 = _e92;
    int _e94 = local_2;
    value = (_e94 + 1);
    int _e97 = value;
    _group_0_binding_0_cs[uint((base + 5u))] = _e97;
    {
        turn = 0;
        bool loop_init = true;
        while(true) {
            if (!loop_init) {
                int _e110 = turn;
                turn = (_e110 + 1);
            }
            loop_init = false;
            int _e104 = turn;
            if ((_e104 < 2)) {
            } else {
                break;
            }
            int _e107 = value;
            value = (_e107 + 1);
        }
    }
    int _e113 = value;
    _group_0_binding_0_cs[uint((base + 6u))] = _e113;
    Count = 3;
    array = int[3](0, 0, 0);
    int _e124 = array[2];
    _group_0_binding_0_cs[uint((base + 7u))] = _e124;
}

