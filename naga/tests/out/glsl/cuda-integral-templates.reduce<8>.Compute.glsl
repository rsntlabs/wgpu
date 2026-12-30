#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

layout(std430) buffer type_1_block_0Compute { uint _group_0_binding_0_cs[]; };

layout(std430) readonly buffer type_1_block_1Compute { uint _group_0_binding_1_cs[]; };

shared uint values_1[8];


uint adjusted_4_(uint value) {
    return (value + uint(4));
}

uint adjusted_8_(uint value_1) {
    return (value_1 + uint(8));
}

void main() {
    if (gl_LocalInvocationID == uvec3(0u)) {
        values_1 = uint[8](0u, 0u, 0u, 0u, 0u, 0u, 0u, 0u);
    }
    memoryBarrierShared();
    barrier();
    uvec3 threadIdx_1 = gl_LocalInvocationID;
    uvec3 blockIdx_1 = gl_WorkGroupID;
    uint stride_1 = 0u;
    uint lane = threadIdx_1.x;
    uint base = (blockIdx_1.x * 4u);
    uint _e10 = _group_0_binding_1_cs[uint((base + lane))];
    values_1[lane] = _e10;
    memoryBarrierBuffer();
    memoryBarrierShared();
    barrier();
    {
        stride_1 = 2u;
        bool loop_init = true;
        while(true) {
            if (!loop_init) {
                uint _e27 = stride_1;
                stride_1 = (_e27 >> 1u);
            }
            loop_init = false;
            uint _e15 = stride_1;
            if ((_e15 > 0u)) {
            } else {
                break;
            }
            uint _e18 = stride_1;
            if ((lane < _e18)) {
                uint _e20 = stride_1;
                uint _e23 = values_1[(lane + _e20)];
                uint _e25 = values_1[lane];
                values_1[lane] = (_e25 + _e23);
            }
            memoryBarrierBuffer();
            memoryBarrierShared();
            barrier();
        }
    }
    uint _e32 = values_1[0];
    uint _e33 = adjusted_8_(_e32);
    _group_0_binding_0_cs[uint((base + lane))] = _e33;
}

