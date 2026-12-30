#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

layout(std430) buffer type_1_block_0Compute { int _group_0_binding_0_cs[]; };


void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    int value = 0;
    int index = 0;
    uint local = 0u;
    uint local_1 = 0u;
    int Count = 0;
    int array[3] = int[3](0, 0, 0);
    uint lane = threadIdx.x;
    uint base = (4u + (lane * 6u));
    value = int(lane);
    int _e8 = value;
    value = (_e8 + 1);
    int _e11 = value;
    value = (_e11 + 1);
    int _e14 = value;
    _group_0_binding_0_cs[base] = _e14;
    int _e17 = value;
    value = (_e17 + 1);
    int _e20 = value;
    value = (_e20 + 1);
    int _e23 = value;
    _group_0_binding_0_cs[uint((base + 1u))] = _e23;
    if (((lane & 1u) == 0u)) {
        int _e32 = value;
        value = (_e32 + 3);
    } else {
        int _e35 = value;
        value = (_e35 + 7);
    }
    int _e38 = value;
    _group_0_binding_0_cs[uint((base + 2u))] = _e38;
    int _e43 = value;
    value = (_e43 + 1);
    int _e46 = value;
    value = (_e46 + 1);
    int _e49 = value;
    _group_0_binding_0_cs[uint((base + 3u))] = _e49;
    index = 0;
    int _e56 = index;
    index = (_e56 + 1);
    local = uint(_e56);
    int _e61 = index;
    index = (_e61 + 1);
    local_1 = uint(_e61);
    int _e66 = index;
    _group_0_binding_0_cs[uint((base + 4u))] = _e66;
    Count = 3;
    array = int[3](0, 0, 0);
    int _e77 = array[2];
    _group_0_binding_0_cs[uint((base + 5u))] = _e77;
}

