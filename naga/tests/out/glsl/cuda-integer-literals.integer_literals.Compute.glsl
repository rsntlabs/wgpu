#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 64, local_size_y = 1, local_size_z = 1) in;

struct type_2 {
    uint value;
};
layout(std430) buffer type_1_block_0Compute { uint _group_0_binding_0_cs[]; };

layout(std430) readonly buffer type_1_block_1Compute { uint _group_0_binding_1_cs[]; };

layout(std140) uniform type_2_block_2Compute { type_2 _group_0_binding_2_cs; };

shared uint shared_values[64];


void main() {
    if (gl_LocalInvocationID == uvec3(0u)) {
        shared_values = uint[64](0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u);
    }
    memoryBarrierShared();
    barrier();
    uvec3 blockIdx = gl_WorkGroupID;
    uvec3 threadIdx = gl_LocalInvocationID;
    uint value = 0u;
    uint shift = 0u;
    uint base = 0u;
    uint n_1 = _group_0_binding_2_cs.value;
    uint i = ((blockIdx.x * 64u) + threadIdx.x);
    if ((i < n_1)) {
        uint _e13 = _group_0_binding_1_cs[i];
        value = _e13;
        uint _e15 = value;
        shift = (_e15 & 3u);
        base = (i * 18u);
        uint _e22 = value;
        shared_values[threadIdx.x] = (_e22 ^ uint(255));
        uint _e31 = shared_values[threadIdx.x];
        uint _e32 = base;
        _group_0_binding_0_cs[_e32] = _e31;
        uint _e35 = value;
        uint _e39 = base;
        _group_0_binding_0_cs[uint((_e39 + 1u))] = (_e35 & uint(255));
        uint _e44 = value;
        uint _e47 = base;
        _group_0_binding_0_cs[uint((_e47 + 2u))] = (_e44 & 240u);
        uint _e52 = value;
        uint _e55 = base;
        _group_0_binding_0_cs[uint((_e55 + 3u))] = (_e52 + 1000u);
        uint _e60 = shift;
        uint _e63 = base;
        _group_0_binding_0_cs[uint((_e63 + 4u))] = (2147483648u >> _e60);
        uint _e70 = shift;
        uint _e72 = base;
        _group_0_binding_0_cs[uint((_e72 + 5u))] = uint((int(2147483648u) >> _e70));
        uint _e78 = value;
        uint _e81 = base;
        _group_0_binding_0_cs[uint((_e81 + 6u))] = (4294967295u ^ _e78);
        uint _e86 = value;
        uint _e89 = base;
        _group_0_binding_0_cs[uint((_e89 + 7u))] = uint((_e86 < 2147483648u));
        uint _e95 = value;
        uint _e99 = base;
        _group_0_binding_0_cs[uint((_e99 + 8u))] = uint((int(_e95) < 2147483647));
        uint _e105 = shift;
        uint _e108 = base;
        _group_0_binding_0_cs[uint((_e108 + 9u))] = (2147483648u >> _e105);
        uint _e113 = value;
        uint _e116 = base;
        _group_0_binding_0_cs[uint((_e116 + 10u))] = (255u + _e113);
        uint _e121 = value;
        uint _e128 = base;
        _group_0_binding_0_cs[uint((_e128 + 11u))] = (((_e121 + 10u) + 8u) + 10u);
        uint _e133 = value;
        uint _e137 = base;
        _group_0_binding_0_cs[uint((_e137 + 12u))] = (_e133 + uint(15));
        uint _e142 = value;
        uint _e145 = base;
        _group_0_binding_0_cs[uint((_e145 + 13u))] = (4294967295u - _e142);
        uint _e150 = value;
        uint _e153 = base;
        _group_0_binding_0_cs[uint((_e153 + 14u))] = (3735928559u ^ _e150);
        uint _e160 = value;
        uint _e163 = base;
        _group_0_binding_0_cs[uint((_e163 + 15u))] = uint((~(2147483647) < int(_e160)));
        uint _e169 = value;
        uint _e176 = base;
        _group_0_binding_0_cs[uint((_e176 + 16u))] = ((_e169 + uint(30)) + uint(2));
        uint _e181 = value;
        uint _e188 = base;
        _group_0_binding_0_cs[uint((_e188 + 17u))] = ((_e181 + uint(30)) - uint(2));
    }
}

