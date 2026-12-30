#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct type_2 {
    uint value;
};
layout(std430) buffer type_1_block_0Compute { uint _group_0_binding_0_cs[]; };

layout(std140) uniform type_2_block_1Compute { type_2 _group_0_binding_1_cs; };

layout(std140) uniform type_2_block_2Compute { type_2 _group_0_binding_2_cs; };


void synchronize() {
    memoryBarrierBuffer();
    memoryBarrierShared();
    barrier();
    return;
}

void rounds(uint count, uint mode) {
    uint iteration = 0u;
    {
        iteration = 0u;
        bool loop_init = true;
        while(true) {
            if (!loop_init) {
                uint _e8 = iteration;
                iteration = (_e8 + uint(1));
            }
            loop_init = false;
            uint _e4 = iteration;
            if ((_e4 < count)) {
            } else {
                break;
            }
            if ((mode != 0u)) {
                memoryBarrierBuffer();
                memoryBarrierShared();
                barrier();
            } else {
                memoryBarrierBuffer();
                memoryBarrierShared();
                barrier();
            }
        }
        return;
    }
}

uint finish(uint lane) {
    memoryBarrierBuffer();
    memoryBarrierShared();
    barrier();
    if (((lane & 1u) != 0u)) {
        return (lane + 100u);
    }
    return (lane + 200u);
}

void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    uvec3 blockIdx = gl_WorkGroupID;
    uint mode_2 = _group_0_binding_1_cs.value;
    uint count_2 = _group_0_binding_2_cs.value;
    uint lane_1 = threadIdx.x;
    uint base = (blockIdx.x * 12u);
    _group_0_binding_0_cs[uint((base + lane_1))] = (((blockIdx.x * 10u) + lane_1) + 1u);
    synchronize();
    uint _e23 = (lane_1 + 1u);
    uint next = _group_0_binding_0_cs[uint((base + (_e23 - 4u * (_e23 / 4u))))];
    synchronize();
    _group_0_binding_0_cs[uint((base + lane_1))] = (next + 10u);
    rounds(count_2, mode_2);
    uint _e36 = (lane_1 + 1u);
    uint _e42 = _group_0_binding_0_cs[uint((base + (_e36 - 4u * (_e36 / 4u))))];
    _group_0_binding_0_cs[uint(((base + 4u) + lane_1))] = _e42;
    uint _e48 = finish(lane_1);
    _group_0_binding_0_cs[uint(((base + 8u) + lane_1))] = _e48;
    synchronize();
}

