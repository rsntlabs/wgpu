#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct int3_ {
    int x;
    int y;
    int z;
};
struct type_3 {
    uint value;
};
struct uint3_ {
    uint x;
    uint y;
    uint z;
};
struct float3_ {
    float x;
    float y;
    float z;
};
layout(std430) readonly buffer type_1_block_0Compute { int3_ _group_0_binding_0_cs[]; };

layout(std430) buffer type_1_block_1Compute { int3_ _group_0_binding_1_cs[]; };

layout(std140) uniform type_3_block_2Compute { type_3 _group_0_binding_2_cs; };


void main() {
    uvec3 blockIdx = gl_WorkGroupID;
    uvec3 threadIdx = gl_LocalInvocationID;
    int3_ value = int3_(0, 0, 0);
    int3_ local = int3_(0, 0, 0);
    int3_ local_1 = int3_(0, 0, 0);
    uint cursor = 0u;
    int3_ local_2 = int3_(0, 0, 0);
    uint3_ words = uint3_(0u, 0u, 0u);
    uint3_ local_3 = uint3_(0u, 0u, 0u);
    float3_ floats = float3_(0.0, 0.0, 0.0);
    float3_ local_4 = float3_(0.0, 0.0, 0.0);
    float3_ empty = float3_(0.0, 0.0, 0.0);
    float3_ local_5 = float3_(0.0, 0.0, 0.0);
    int3_ local_6 = int3_(0, 0, 0);
    uint count_1 = _group_0_binding_2_cs.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    int3_ _e13 = _group_0_binding_0_cs[lane];
    value = _e13;
    int _e16 = value.z;
    local.x = _e16;
    int _e20 = value.x;
    local.y = _e20;
    int _e23 = value.y;
    local.z = _e23;
    int3_ _e25 = local;
    value = _e25;
    uint base = (1u + (lane * 6u));
    int3_ _e30 = value;
    _group_0_binding_1_cs[base] = _e30;
    int seed = _group_0_binding_0_cs[lane].x;
    local_1.x = (seed + 30);
    local_1.y = 0;
    local_1.z = 0;
    int3_ _e44 = local_1;
    value = _e44;
    int3_ _e45 = value;
    _group_0_binding_1_cs[uint((base + 1u))] = _e45;
    cursor = 0u;
    uint _e52 = cursor;
    cursor = (_e52 + uint(1));
    uint _e56 = cursor;
    local_2.x = int(_e56);
    uint _e60 = cursor;
    cursor = (_e60 + uint(1));
    uint _e64 = cursor;
    local_2.y = int(_e64);
    uint _e67 = cursor;
    cursor = (_e67 + uint(1));
    uint _e71 = cursor;
    local_2.z = int(_e71);
    int3_ _e74 = local_2;
    uint _e75 = cursor;
    cursor = (_e75 + uint(1));
    _group_0_binding_1_cs[uint((base + _e75))] = _e74;
    words.x = 9u;
    words.y = 8u;
    words.z = 7u;
    local_3.x = uint(seed);
    local_3.y = (uint(seed) + 1u);
    local_3.z = (uint(seed) + 2u);
    uint3_ _e100 = local_3;
    words = _e100;
    floats.x = 9.0;
    floats.y = 8.0;
    floats.z = 7.0;
    local_4 = float3_(0.0, 0.0, 0.0);
    float3_ _e110 = local_4;
    floats = _e110;
    float3_ _e111 = floats;
    empty = _e111;
    local_5.x = 1.0;
    local_5.y = 2.0;
    local_5.z = 0.0;
    float3_ _e120 = local_5;
    floats = _e120;
    uint _e121 = cursor;
    local_6.x = int(_e121);
    uint _e126 = words.z;
    local_6.y = int(_e126);
    float _e131 = floats.z;
    float _e132 = empty.x;
    float _e135 = empty.y;
    float _e138 = empty.z;
    local_6.z = int((((_e131 + _e132) + _e135) + _e138));
    int3_ _e142 = local_6;
    _group_0_binding_1_cs[uint((base + 4u))] = _e142;
}

