#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

shared uint helper_values[4];

layout(std430) buffer type_2_block_0Compute { uint _group_0_binding_0_cs[]; };

shared uint fixed_values[4];


void initialize(uint index, uint value) {
    helper_values[index] = value;
    return;
}

void main() {
    if (gl_LocalInvocationID == uvec3(0u)) {
        helper_values = uint[4](0u, 0u, 0u, 0u);
        fixed_values = uint[4](0u, 0u, 0u, 0u);
    }
    memoryBarrierShared();
    barrier();
    uvec3 threadIdx = gl_LocalInvocationID;
    uvec3 blockIdx = gl_WorkGroupID;
    uint output_[2] = uint[2](0u, 0u);
    uint neighbor = 0u;
    uint pointer[2] = uint[2](0u, 0u);
    uint local[2] = uint[2](0u, 0u);
    uint local_1 = 0u;
    uint local_2[2] = uint[2](0u, 0u);
    uint local_3 = 0u;
    uint local_4[2] = uint[2](0u, 0u);
    uint local_5 = 0u;
    output_ = uint[2](0u, 0u);
    output_[0] = 2u;
    output_[1] = 0u;
    uint lane = threadIdx.x;
    uint base = (blockIdx.x * 8u);
    initialize(lane, (((blockIdx.x * 10u) + lane) + 1u));
    fixed_values[lane] = (100u + lane);
    memoryBarrierBuffer();
    memoryBarrierShared();
    barrier();
    {
        uint _e23 = (lane + 1u);
        neighbor = (_e23 - 4u * (_e23 / 4u));
        uint _e27 = neighbor;
        uint _e31 = helper_values[_e27];
        uint _e32 = fixed_values[lane];
        uint _e35[2] = output_;
        local = _e35;
        uint _e40 = local[1];
        local[1] = (_e40 + uint((base + lane)));
        uint _e44 = local[0];
        local_1 = uint(_e44);
        uint _e48 = local[1];
        _group_0_binding_0_cs[uint(_e48)] = (_e31 + _e32);
    }
    memoryBarrierBuffer();
    memoryBarrierShared();
    barrier();
    pointer = uint[2](0u, 0u);
    pointer[0] = 3u;
    pointer[1] = 0u;
    uint _e59[2] = pointer;
    local_2 = _e59;
    uint _e62 = local_2[1];
    local_2[1] = (_e62 + lane);
    uint _e66 = local_2[0];
    local_3 = uint(_e66);
    uint _e70 = local_2[1];
    uint _e71 = uint(_e70);
    uint _e74 = helper_values[_e71];
    helper_values[_e71] = (_e74 + uint(1));
    uint _e81 = helper_values[lane];
    uint _e82[2] = output_;
    local_4 = _e82;
    uint _e89 = local_4[1];
    local_4[1] = (_e89 + uint(((base + 4u) + lane)));
    uint _e93 = local_4[0];
    local_5 = uint(_e93);
    uint _e97 = local_4[1];
    _group_0_binding_0_cs[uint(_e97)] = _e81;
}

