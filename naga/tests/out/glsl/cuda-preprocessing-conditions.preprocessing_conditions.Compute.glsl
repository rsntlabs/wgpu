#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 2, local_size_y = 1, local_size_z = 1) in;

layout(std430) buffer type_1_block_0Compute { uint _group_0_binding_0_cs[]; };


uint later(uint value) {
    return (value + 73u);
}

void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    uint counter = 0u;
    uint lane = threadIdx.x;
    if ((lane >= 2u)) {
        return;
    }
    uint start = (lane * 24u);
    _group_0_binding_0_cs[start] = 7u;
    _group_0_binding_0_cs[uint((start + 1u))] = 11u;
    _group_0_binding_0_cs[uint((start + 2u))] = 13u;
    _group_0_binding_0_cs[uint((start + 3u))] = 17u;
    _group_0_binding_0_cs[uint((start + 4u))] = 19u;
    _group_0_binding_0_cs[uint((start + 5u))] = 23u;
    _group_0_binding_0_cs[uint((start + 6u))] = 29u;
    _group_0_binding_0_cs[uint((start + 7u))] = 31u;
    _group_0_binding_0_cs[uint((start + 8u))] = 37u;
    _group_0_binding_0_cs[uint((start + 9u))] = 41u;
    _group_0_binding_0_cs[uint((start + 10u))] = 43u;
    _group_0_binding_0_cs[uint((start + 11u))] = 47u;
    _group_0_binding_0_cs[uint((start + 12u))] = 53u;
    _group_0_binding_0_cs[uint((start + 13u))] = 59u;
    _group_0_binding_0_cs[uint((start + 14u))] = 61u;
    _group_0_binding_0_cs[uint((start + 15u))] = 67u;
    _group_0_binding_0_cs[uint((start + 16u))] = 71u;
    uint _e89 = later(lane);
    _group_0_binding_0_cs[uint((start + 17u))] = _e89;
    counter = 0u;
    uint _e96 = counter;
    counter = (_e96 + uint(1));
    _group_0_binding_0_cs[uint((start + 18u))] = _e96;
    uint _e104 = counter;
    _group_0_binding_0_cs[uint((start + 19u))] = _e104;
    _group_0_binding_0_cs[uint((start + 20u))] = uint(true);
    _group_0_binding_0_cs[uint((start + 21u))] = lane;
    _group_0_binding_0_cs[uint((start + 22u))] = floatBitsToUint(-(0.0));
    _group_0_binding_0_cs[uint((start + 23u))] = 4294967295u;
}

