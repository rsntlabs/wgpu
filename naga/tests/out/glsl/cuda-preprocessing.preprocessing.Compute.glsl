#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 2, local_size_y = 1, local_size_z = 1) in;

struct Packet_cuda_record_0_ {
    uint first;
    uint second;
};
layout(std430) buffer type_1_block_0Compute { uint _group_0_binding_0_cs[]; };


uint later(uint value) {
    return (value + 5u);
}

void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    uint local = 0u;
    Packet_cuda_record_0_ original = Packet_cuda_record_0_(0u, 0u);
    Packet_cuda_record_0_ copied = Packet_cuda_record_0_(0u, 0u);
    uint SELF = 0u;
    uint LEFT = 0u;
    uint RIGHT = 0u;
    uint counter = 0u;
    Packet_cuda_record_0_ ordered = Packet_cuda_record_0_(0u, 0u);
    uint values[3] = uint[3](0u, 0u, 0u);
    uint index = 0u;
    uint lane = threadIdx.x;
    if ((lane >= 2u)) {
        return;
    }
    uint start = (lane * 24u);
    _group_0_binding_0_cs[uint((start + 0u))] = 7u;
    _group_0_binding_0_cs[uint((start + 1u))] = 11u;
    _group_0_binding_0_cs[uint((start + 2u))] = 22u;
    _group_0_binding_0_cs[uint((start + 3u))] = (2u + (3u * 4u));
    _group_0_binding_0_cs[uint((start + 4u))] = (2u + 3u);
    local = 2u;
    uint _e40 = local;
    _group_0_binding_0_cs[uint((start + 5u))] = (3u << _e40);
    uint _e47 = later(lane);
    _group_0_binding_0_cs[uint((start + 6u))] = _e47;
    original.first = (lane + 1u);
    original.second = (lane + 2u);
    Packet_cuda_record_0_ _e59 = original;
    copied = _e59;
    uint _e62 = copied.first;
    _group_0_binding_0_cs[uint((start + 7u))] = _e62;
    uint _e68 = copied.second;
    _group_0_binding_0_cs[uint((start + 8u))] = _e68;
    SELF = 17u;
    LEFT = 19u;
    RIGHT = 23u;
    uint _e79 = SELF;
    _group_0_binding_0_cs[uint((start + 9u))] = _e79;
    uint _e84 = LEFT;
    _group_0_binding_0_cs[uint((start + 10u))] = _e84;
    uint _e89 = RIGHT;
    _group_0_binding_0_cs[uint((start + 11u))] = _e89;
    counter = 0u;
    uint _e96 = counter;
    counter = (_e96 + uint(1));
    uint _e100 = counter;
    ordered.first = _e100;
    uint _e104 = counter;
    counter = (_e104 + uint(1));
    uint _e108 = counter;
    ordered.second = _e108;
    uint _e110 = ordered.first;
    _group_0_binding_0_cs[uint((start + 12u))] = _e110;
    uint _e116 = ordered.second;
    _group_0_binding_0_cs[uint((start + 13u))] = _e116;
    uint _e121 = counter;
    _group_0_binding_0_cs[uint((start + 14u))] = _e121;
    _group_0_binding_0_cs[uint((start + 15u))] = 31u;
    values[0] = 2u;
    values[1] = 4u;
    values[2] = 6u;
    uint _e139 = values[lane];
    _group_0_binding_0_cs[uint((start + 16u))] = _e139;
    index = 0u;
    uint _e146 = index;
    index = (_e146 + uint(1));
    uint _e151 = values[_e146];
    _group_0_binding_0_cs[uint((start + 17u))] = _e151;
    uint _e156 = index;
    _group_0_binding_0_cs[uint((start + 18u))] = _e156;
    _group_0_binding_0_cs[uint((start + 19u))] = uint(true);
    _group_0_binding_0_cs[uint((start + 20u))] = 61u;
    _group_0_binding_0_cs[uint((start + 21u))] = lane;
    _group_0_binding_0_cs[uint((start + 22u))] = floatBitsToUint(-(0.0));
    _group_0_binding_0_cs[uint((start + 23u))] = 4294967295u;
}

