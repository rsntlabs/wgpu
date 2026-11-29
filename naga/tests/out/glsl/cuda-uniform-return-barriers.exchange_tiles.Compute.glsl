#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct type_2 {
    uint value;
};
layout(std430) readonly buffer type_1_block_0Compute { uint _group_0_binding_0_cs[]; };

layout(std430) buffer type_1_block_1Compute { uint _group_0_binding_1_cs[]; };

layout(std140) uniform type_2_block_2Compute { type_2 _group_0_binding_2_cs; };

layout(std140) uniform type_2_block_3Compute { type_2 _group_0_binding_3_cs; };

shared uint tile[4];

shared uint staged[4];


void synchronize(uint enabled) {
    if (!((enabled != 0u))) {
        return;
    }
    memoryBarrierBuffer();
    memoryBarrierShared();
    barrier();
    return;
}

void main() {
    if (gl_LocalInvocationID == uvec3(0u)) {
        tile = uint[4](0u, 0u, 0u, 0u);
        staged = uint[4](0u, 0u, 0u, 0u);
    }
    memoryBarrierShared();
    barrier();
    uvec3 blockIdx = gl_WorkGroupID;
    uvec3 threadIdx = gl_LocalInvocationID;
    uint local = 0u;
    uint neighbor = 0u;
    uint local_1 = 0u;
    uint tiles_1 = _group_0_binding_2_cs.value;
    uint enabled_2 = _group_0_binding_3_cs.value;
    if (!((enabled_2 != 0u))) {
        return;
    }
    if ((blockIdx.x >= tiles_1)) {
        return;
    }
    uint lane = threadIdx.x;
    uint base = (blockIdx.x * 4u);
    local = uint((base + lane));
    uint _e20 = local;
    uint _e23 = _group_0_binding_0_cs[_e20];
    tile[lane] = _e23;
    memoryBarrierBuffer();
    memoryBarrierShared();
    barrier();
    uint _e27 = (lane + 1u);
    uint _e31 = tile[(_e27 - 4u * (_e27 / 4u))];
    neighbor = _e31;
    uint _e33 = neighbor;
    staged[lane] = _e33;
    uint remaining = ((tiles_1 - blockIdx.x) - 1u);
    synchronize(remaining);
    if ((remaining != 0u)) {
        uint _e43 = (lane + 1u);
        uint _e47 = staged[(_e43 - 4u * (_e43 / 4u))];
        neighbor = _e47;
    }
    uint _e48 = neighbor;
    local_1 = uint(((4u + base) + lane));
    uint _e54 = local_1;
    _group_0_binding_1_cs[_e54] = _e48;
}

