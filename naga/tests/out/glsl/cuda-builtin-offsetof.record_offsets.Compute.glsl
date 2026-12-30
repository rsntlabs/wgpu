#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

layout(std430) buffer type_2_block_0Compute { uint _group_0_binding_0_cs[]; };


void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    int counter = 0;
    uint First = 0u;
    uint Second = 0u;
    uint Third = 0u;
    uint Pair = 0u;
    uint Triple = 0u;
    uint Quad = 0u;
    uint Tail = 0u;
    uint Items = 0u;
    uint ArrayTail = 0u;
    uint LocalSecond = 0u;
    uint lane = threadIdx.x;
    uint base = (4u + (lane * 12u));
    counter = 7;
    First = 0u;
    Second = 4u;
    Third = 8u;
    Pair = 8u;
    Triple = 16u;
    Quad = 32u;
    Tail = 48u;
    Items = 4u;
    ArrayTail = 16u;
    LocalSecond = 4u;
    uint _e28 = First;
    _group_0_binding_0_cs[base] = _e28;
    uint _e31 = Second;
    _group_0_binding_0_cs[uint((base + 1u))] = _e31;
    uint _e36 = Third;
    _group_0_binding_0_cs[uint((base + 2u))] = _e36;
    uint _e41 = Pair;
    _group_0_binding_0_cs[uint((base + 3u))] = _e41;
    uint _e46 = Triple;
    _group_0_binding_0_cs[uint((base + 4u))] = _e46;
    uint _e51 = Quad;
    _group_0_binding_0_cs[uint((base + 5u))] = _e51;
    uint _e56 = Tail;
    _group_0_binding_0_cs[uint((base + 6u))] = _e56;
    uint _e61 = Items;
    _group_0_binding_0_cs[uint((base + 7u))] = _e61;
    uint _e66 = ArrayTail;
    _group_0_binding_0_cs[uint((base + 8u))] = _e66;
    uint _e71 = LocalSecond;
    _group_0_binding_0_cs[uint((base + 9u))] = _e71;
    int _e76 = counter;
    _group_0_binding_0_cs[uint((base + 10u))] = uint(_e76);
    _group_0_binding_0_cs[uint((base + 11u))] = lane;
}

