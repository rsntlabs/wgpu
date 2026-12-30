#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 8, local_size_y = 1, local_size_z = 1) in;

struct float3_ {
    float x;
    float y;
    float z;
};
layout(std430) buffer type_1_block_0Compute { float _group_0_binding_0_cs[]; };

shared float3_ values[8];

shared float3_ broadcast;


float3_ shift(float3_ value) {
    float3_ value_1 = float3_(0.0, 0.0, 0.0);
    value_1 = value;
    float _e4 = value_1.x;
    value_1.x = (_e4 + 1.0);
    float _e9 = value_1.z;
    float _e10 = value_1.y;
    value_1.y = (_e9 - _e10);
    float3_ _e12 = value_1;
    return _e12;
}

void main() {
    if (gl_LocalInvocationID == uvec3(0u)) {
        values = float3_[8](float3_(0.0, 0.0, 0.0), float3_(0.0, 0.0, 0.0), float3_(0.0, 0.0, 0.0), float3_(0.0, 0.0, 0.0), float3_(0.0, 0.0, 0.0), float3_(0.0, 0.0, 0.0), float3_(0.0, 0.0, 0.0), float3_(0.0, 0.0, 0.0));
        broadcast = float3_(0.0, 0.0, 0.0);
    }
    memoryBarrierShared();
    barrier();
    uvec3 threadIdx = gl_LocalInvocationID;
    uvec3 blockIdx = gl_WorkGroupID;
    float3_ copied = float3_(0.0, 0.0, 0.0);
    int offset = 0;
    uint lane = threadIdx.x;
    uint group = blockIdx.x;
    float base = float(((group * 16u) + lane));
    values[lane] = float3_((base + 0.5), (-(base) - 1.25), (base + 2.5));
    if ((lane == 0u)) {
        broadcast = float3_((float(group) + 0.25), (float(group) + 0.5), (float(group) + 0.75));
    }
    memoryBarrierBuffer();
    memoryBarrierShared();
    barrier();
    uint _e32 = (lane + 1u);
    uint next = (_e32 - 8u * (_e32 / 8u));
    float3_ _e36 = values[next];
    float3_ _e37 = shift(_e36);
    copied = _e37;
    {
        offset = 1;
        int _e41 = offset;
        float _e43 = copied.x;
        copied.x = (_e43 + float(_e41));
    }
    memoryBarrierBuffer();
    memoryBarrierShared();
    barrier();
    bool choose_shared = ((lane & 1u) != 0u);
    float _e52 = broadcast.x;
    if (choose_shared) {
        float _e55 = values[lane].y;
        values[lane].y = (_e55 + _e52);
    } else {
        float _e58 = copied.y;
        copied.y = (_e58 + _e52);
    }
    float _e61 = copied.x;
    values[lane].z = _e61;
    uint row = (((group * 8u) + lane) * 9u);
    float _e70 = copied.x;
    _group_0_binding_0_cs[row] = _e70;
    float _e74 = copied.y;
    _group_0_binding_0_cs[uint((row + 1u))] = _e74;
    float _e80 = copied.z;
    _group_0_binding_0_cs[uint((row + 2u))] = _e80;
    memoryBarrierBuffer();
    memoryBarrierShared();
    barrier();
    float _e87 = values[next].x;
    _group_0_binding_0_cs[uint((row + 3u))] = _e87;
    float _e94 = values[next].y;
    _group_0_binding_0_cs[uint((row + 4u))] = _e94;
    float _e101 = values[next].z;
    _group_0_binding_0_cs[uint((row + 5u))] = _e101;
    float _e107 = broadcast.x;
    _group_0_binding_0_cs[uint((row + 6u))] = _e107;
    float _e113 = broadcast.y;
    _group_0_binding_0_cs[uint((row + 7u))] = _e113;
    float _e119 = broadcast.z;
    _group_0_binding_0_cs[uint((row + 8u))] = _e119;
}

