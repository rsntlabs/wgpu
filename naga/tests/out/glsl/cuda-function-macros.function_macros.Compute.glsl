#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 2, local_size_y = 1, local_size_z = 1) in;

struct Pair_cuda_record_0_ {
    uint first;
    uint second;
};
layout(std430) buffer type_1_block_0Compute { uint _group_0_binding_0_cs[]; };


uint advance(uint value) {
    return (value + 3u);
}

void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    Pair_cuda_record_0_ pair = Pair_cuda_record_0_(0u, 0u);
    uint values[3] = uint[3](0u, 0u, 0u);
    uvec2 vector = uvec2(0u);
    uint counter = 0u;
    uint local = 0u;
    uint declared = 0u;
    uint lane = threadIdx.x;
    if ((lane >= 2u)) {
        return;
    }
    uint start = (lane * 24u);
    pair.first = 11u;
    pair.second = 13u;
    values[0] = 2u;
    values[1] = 3u;
    values[2] = 5u;
    vector = uvec2(17u, 19u);
    counter = 0u;
    _group_0_binding_0_cs[start] = 7u;
    _group_0_binding_0_cs[uint((start + 1u))] = 11u;
    _group_0_binding_0_cs[uint((start + 2u))] = (2u + 3u);
    _group_0_binding_0_cs[uint((start + 3u))] = ((1u + 2u) * 3u);
    _group_0_binding_0_cs[uint((start + 4u))] = (5u + 6u);
    _group_0_binding_0_cs[uint((start + 5u))] = (7u + 8u);
    uint _e63 = pair.first;
    _group_0_binding_0_cs[uint((start + 6u))] = _e63;
    uint _e69 = pair.second;
    _group_0_binding_0_cs[uint((start + 7u))] = _e69;
    _group_0_binding_0_cs[uint((start + 8u))] = uint(3);
    uint _e81 = values[lane];
    _group_0_binding_0_cs[uint((start + 9u))] = _e81;
    uint _e87 = vector.x;
    _group_0_binding_0_cs[uint((start + 10u))] = _e87;
    uint _e93 = vector.y;
    _group_0_binding_0_cs[uint((start + 11u))] = _e93;
    uint _e98 = counter;
    counter = (_e98 + uint(1));
    uint _e102 = counter;
    counter = (_e102 + uint(1));
    _group_0_binding_0_cs[uint((start + 12u))] = _e102;
    uint _e110 = counter;
    _group_0_binding_0_cs[uint((start + 13u))] = _e110;
    _group_0_binding_0_cs[uint((start + 14u))] = 19u;
    uint _e120 = counter;
    _group_0_binding_0_cs[uint((start + 15u))] = _e120;
    values[0] = 23u;
    uint _e128 = values[0];
    _group_0_binding_0_cs[uint((start + 16u))] = _e128;
    uint _e135 = values[0];
    _group_0_binding_0_cs[uint((start + 17u))] = _e135;
    if ((lane == 0u)) {
        local = 29u;
    } else {
        local = 31u;
    }
    uint _e147 = local;
    _group_0_binding_0_cs[uint((start + 18u))] = _e147;
    uint _e152 = advance(lane);
    _group_0_binding_0_cs[uint((start + 19u))] = _e152;
    declared = 37u;
    uint _e159 = declared;
    _group_0_binding_0_cs[uint((start + 20u))] = _e159;
    _group_0_binding_0_cs[uint((start + 21u))] = floatBitsToUint(-(0.0));
    _group_0_binding_0_cs[uint((start + 22u))] = 4294967295u;
    _group_0_binding_0_cs[uint((start + 23u))] = (41u + lane);
}

