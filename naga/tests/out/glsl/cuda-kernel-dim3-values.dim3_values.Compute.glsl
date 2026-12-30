#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct dim3_ {
    uint x;
    uint y;
    uint z;
};
struct uint3_ {
    uint x;
    uint y;
    uint z;
};
struct type_2 {
    dim3_ value;
};
layout(std430) buffer type_1_block_0Compute { uint _group_0_binding_0_cs[]; };

layout(std140) uniform type_2_block_1Compute { type_2 _group_0_binding_1_cs; };

layout(std140) uniform type_2_block_2Compute { type_2 _group_0_binding_2_cs; };


uint kind(dim3_ param) {
    return 11u;
}

uint kind_1(uint3_ param_1) {
    return 22u;
}

void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    uvec3 blockIdx = gl_WorkGroupID;
    dim3_ shape = dim3_(0u, 0u, 0u);
    dim3_ fixed_ = dim3_(0u, 0u, 0u);
    dim3_ original = dim3_(0u, 0u, 0u);
    uint3_ packed_ = uint3_(0u, 0u, 0u);
    dim3_ restored = dim3_(0u, 0u, 0u);
    dim3_ local = dim3_(0u, 0u, 0u);
    dim3_ partial = dim3_(0u, 0u, 0u);
    uint lane = 0u;
    dim3_ _e4 = _group_0_binding_1_cs.value;
    shape = _e4;
    dim3_ _e8 = _group_0_binding_2_cs.value;
    fixed_ = _e8;
    uint lane_1 = (threadIdx.x + (blockIdx.x * 4u));
    if ((lane_1 >= 4u)) {
        return;
    }
    uint base = (4u + (lane_1 * 14u));
    dim3_ _e21 = shape;
    original = _e21;
    dim3_ _e23 = original;
    packed_ = uint3_(_e23.x, _e23.y, _e23.z);
    uint3_ _e29 = packed_;
    restored = dim3_(_e29.x, _e29.y, _e29.z);
    lane = 0u;
    lane = lane_1;
    uint _e38 = lane;
    uint _e40 = shape.x;
    shape.x = (_e40 + _e38);
    uint _e44 = shape.y;
    shape.y = (_e44 + 2u);
    uint _e49 = shape.x;
    uint _e51 = shape.y;
    shape = dim3_(_e49, _e51, 1u);
    local = dim3_(1u, 1u, 1u);
    partial = dim3_(2u, 1u, 1u);
    uint _e65 = original.x;
    _group_0_binding_0_cs[base] = _e65;
    uint _e69 = original.y;
    _group_0_binding_0_cs[uint((base + 1u))] = _e69;
    uint _e75 = original.z;
    _group_0_binding_0_cs[uint((base + 2u))] = _e75;
    uint _e81 = shape.x;
    _group_0_binding_0_cs[uint((base + 3u))] = _e81;
    uint _e87 = shape.y;
    _group_0_binding_0_cs[uint((base + 4u))] = _e87;
    uint _e93 = shape.z;
    _group_0_binding_0_cs[uint((base + 5u))] = _e93;
    uint _e100 = local.x;
    uint _e101 = local.y;
    uint _e104 = local.z;
    _group_0_binding_0_cs[uint((base + 6u))] = ((_e100 + _e101) + _e104);
    uint _e111 = fixed_.x;
    _group_0_binding_0_cs[uint((base + 7u))] = _e111;
    uint _e117 = fixed_.y;
    _group_0_binding_0_cs[uint((base + 8u))] = _e117;
    uint _e123 = fixed_.z;
    _group_0_binding_0_cs[uint((base + 9u))] = _e123;
    dim3_ _e128 = shape;
    uint _e129 = kind(_e128);
    uint3_ _e130 = packed_;
    uint _e131 = kind_1(_e130);
    _group_0_binding_0_cs[uint((base + 10u))] = (_e129 + _e131);
    uint _e139 = restored.x;
    uint _e140 = restored.y;
    uint _e143 = restored.z;
    _group_0_binding_0_cs[uint((base + 11u))] = ((_e139 ^ _e140) ^ _e143);
    _group_0_binding_0_cs[uint((base + 12u))] = 4u;
    uint _e156 = partial.y;
    uint _e157 = partial.z;
    _group_0_binding_0_cs[uint((base + 13u))] = (_e156 + _e157);
}

