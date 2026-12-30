#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

layout(std430) buffer type_2_block_0Compute { uint _group_0_binding_0_cs[]; };


void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    int cursor = 0;
    uint LeafValue = 0u;
    uint GridFirst = 0u;
    uint GridLast = 0u;
    uint Row = 0u;
    uint LeafObject = 0u;
    uint Hex = 0u;
    uint Octal = 0u;
    uint WideZero = 0u;
    uint Pair = 0u;
    uint Quad = 0u;
    uint Triple = 0u;
    uint lane = threadIdx.x;
    uint base = (4u + (lane * 12u));
    cursor = 7;
    LeafValue = 32u;
    GridFirst = 40u;
    GridLast = 56u;
    Row = 48u;
    LeafObject = 20u;
    Hex = 32u;
    Octal = 56u;
    WideZero = 8u;
    Pair = 16u;
    Quad = 48u;
    Triple = 76u;
    uint _e30 = LeafValue;
    _group_0_binding_0_cs[base] = _e30;
    uint _e33 = GridFirst;
    _group_0_binding_0_cs[uint((base + 1u))] = _e33;
    uint _e38 = GridLast;
    _group_0_binding_0_cs[uint((base + 2u))] = _e38;
    uint _e43 = Row;
    _group_0_binding_0_cs[uint((base + 3u))] = _e43;
    uint _e48 = LeafObject;
    _group_0_binding_0_cs[uint((base + 4u))] = _e48;
    uint _e53 = Hex;
    _group_0_binding_0_cs[uint((base + 5u))] = _e53;
    uint _e58 = Octal;
    _group_0_binding_0_cs[uint((base + 6u))] = _e58;
    uint _e63 = WideZero;
    _group_0_binding_0_cs[uint((base + 7u))] = _e63;
    uint _e68 = Pair;
    _group_0_binding_0_cs[uint((base + 8u))] = _e68;
    uint _e73 = Quad;
    _group_0_binding_0_cs[uint((base + 9u))] = _e73;
    uint _e78 = Triple;
    _group_0_binding_0_cs[uint((base + 10u))] = _e78;
    int _e83 = cursor;
    _group_0_binding_0_cs[uint((base + 11u))] = (uint(_e83) + lane);
}

