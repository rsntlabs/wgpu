#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

layout(std430) buffer type_2_block_0Compute { uint _group_0_binding_0_cs[]; };


void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    int pair = 0;
    uint MiddleStart = 0u;
    uint LeafStart = 0u;
    uint First = 0u;
    uint Pair = 0u;
    uint Tail = 0u;
    uint Last = 0u;
    uint End = 0u;
    uint LocalPair = 0u;
    uint LeafPair = 0u;
    uint Sum = 0u;
    uint lane = threadIdx.x;
    uint base = (4u + (lane * 12u));
    pair = 7;
    MiddleStart = 16u;
    LeafStart = 32u;
    First = 32u;
    Pair = 40u;
    Tail = 48u;
    Last = 64u;
    End = 80u;
    LocalPair = 56u;
    LeafPair = 8u;
    Sum = 40u;
    uint _e28 = MiddleStart;
    _group_0_binding_0_cs[base] = _e28;
    uint _e31 = LeafStart;
    _group_0_binding_0_cs[uint((base + 1u))] = _e31;
    uint _e36 = First;
    _group_0_binding_0_cs[uint((base + 2u))] = _e36;
    uint _e41 = Pair;
    _group_0_binding_0_cs[uint((base + 3u))] = _e41;
    uint _e46 = Tail;
    _group_0_binding_0_cs[uint((base + 4u))] = _e46;
    uint _e51 = Last;
    _group_0_binding_0_cs[uint((base + 5u))] = _e51;
    uint _e56 = End;
    _group_0_binding_0_cs[uint((base + 6u))] = _e56;
    uint _e61 = LocalPair;
    _group_0_binding_0_cs[uint((base + 7u))] = _e61;
    uint _e66 = LeafPair;
    _group_0_binding_0_cs[uint((base + 8u))] = _e66;
    uint _e71 = Sum;
    _group_0_binding_0_cs[uint((base + 9u))] = _e71;
    int _e76 = pair;
    _group_0_binding_0_cs[uint((base + 10u))] = uint(_e76);
    _group_0_binding_0_cs[uint((base + 11u))] = lane;
}

