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
    uint local_2 = 0u;
    uint cursor = 0u;
    uint local_3 = 0u;
    int3_ local_4 = int3_(0, 0, 0);
    uint3_ words = uint3_(0u, 0u, 0u);
    uint3_ local_5 = uint3_(0u, 0u, 0u);
    float3_ floats = float3_(0.0, 0.0, 0.0);
    float3_ local_6 = float3_(0.0, 0.0, 0.0);
    float3_ empty = float3_(0.0, 0.0, 0.0);
    float3_ local_7 = float3_(0.0, 0.0, 0.0);
    uint local_8 = 0u;
    int3_ local_9 = int3_(0, 0, 0);
    int3_ local_10 = int3_(0, 0, 0);
    int3_ local_11 = int3_(0, 0, 0);
    uint count_1 = _group_0_binding_2_cs.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    int3_ _e13 = _group_0_binding_0_cs[lane];
    local_11 = _e13;
    int3_ _e15 = local_11;
    local_10 = _e15;
    int3_ _e17 = local_10;
    value = _e17;
    int _e20 = value.z;
    local.x = _e20;
    int _e24 = value.x;
    local.y = _e24;
    int _e27 = value.y;
    local.z = _e27;
    int3_ _e29 = local;
    value = _e29;
    uint base = (1u + (lane * 6u));
    int3_ _e34 = value;
    _group_0_binding_1_cs[base] = _e34;
    int seed = _group_0_binding_0_cs[lane].x;
    local_1.x = (seed + 30);
    local_1.y = 0;
    local_1.z = 0;
    int3_ _e48 = local_1;
    value = _e48;
    int3_ _e49 = value;
    local_2 = uint((base + 1u));
    uint _e54 = local_2;
    _group_0_binding_1_cs[_e54] = _e49;
    cursor = 0u;
    uint _e58 = cursor;
    cursor = (_e58 + uint(1));
    uint _e62 = cursor;
    local_4.x = int(_e62);
    uint _e66 = cursor;
    cursor = (_e66 + uint(1));
    uint _e70 = cursor;
    local_4.y = int(_e70);
    uint _e73 = cursor;
    cursor = (_e73 + uint(1));
    uint _e77 = cursor;
    local_4.z = int(_e77);
    int3_ _e80 = local_4;
    uint _e81 = cursor;
    cursor = (_e81 + uint(1));
    local_3 = uint((base + _e81));
    uint _e88 = local_3;
    _group_0_binding_1_cs[_e88] = _e80;
    words.x = 9u;
    words.y = 8u;
    words.z = 7u;
    local_5.x = uint(seed);
    local_5.y = (uint(seed) + 1u);
    local_5.z = (uint(seed) + 2u);
    uint3_ _e108 = local_5;
    words = _e108;
    floats.x = 9.0;
    floats.y = 8.0;
    floats.z = 7.0;
    local_6 = float3_(0.0, 0.0, 0.0);
    float3_ _e118 = local_6;
    floats = _e118;
    float3_ _e119 = floats;
    empty = _e119;
    local_7.x = 1.0;
    local_7.y = 2.0;
    local_7.z = 0.0;
    float3_ _e128 = local_7;
    floats = _e128;
    uint _e129 = cursor;
    local_9.x = int(_e129);
    uint _e134 = words.z;
    local_9.y = int(_e134);
    float _e139 = floats.z;
    float _e140 = empty.x;
    float _e143 = empty.y;
    float _e146 = empty.z;
    local_9.z = int((((_e139 + _e140) + _e143) + _e146));
    int3_ _e150 = local_9;
    local_8 = uint((base + 4u));
    uint _e155 = local_8;
    _group_0_binding_1_cs[_e155] = _e150;
}

