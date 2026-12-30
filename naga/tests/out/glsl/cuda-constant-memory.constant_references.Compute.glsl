#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct Settings_cuda_record_0_ {
    uint scale;
    uint bias;
};
struct type_3 {
    uint value;
};
layout(std430) readonly buffer type_block_0Compute { uint _group_1_binding_0_cs; };

layout(std430) readonly buffer type_1_block_1Compute { uint _group_1_binding_1_cs[4]; };

layout(std430) readonly buffer Settings_cuda_record_0_block_2Compute { Settings_cuda_record_0_ _group_1_binding_2_cs; };

layout(std430) buffer type_2_block_3Compute { uint _group_0_binding_0_cs[]; };

layout(std430) readonly buffer type_2_block_4Compute { uint _group_0_binding_1_cs[]; };

layout(std140) uniform type_3_block_5Compute { type_3 _group_0_binding_2_cs; };


uint weighted_unsigned(uint input_2, uint index_1) {
    uint index_2 = 0u;
    uint local_16 = 0u;
    uint local_17 = 0u;
    uint _e4 = _group_1_binding_2_cs.scale;
    index_2 = 0u;
    local_16 = 0u;
    local_17 = 0u;
    index_2 = index_1;
    uint _e13 = index_2;
    local_16 = _e13;
    uint _e15 = local_16;
    uint _e18 = _group_1_binding_1_cs[_e15];
    local_17 = _e18;
    uint _e20 = local_17;
    uint _e23 = _group_1_binding_0_cs;
    return (((input_2 * _e4) + _e20) + _e23);
}

void main() {
    uvec3 blockIdx_1 = gl_WorkGroupID;
    uvec3 threadIdx_1 = gl_LocalInvocationID;
    uint output_1[2] = uint[2](0u, 0u);
    uint input_1[2] = uint[2](0u, 0u);
    Settings_cuda_record_0_ current = Settings_cuda_record_0_(0u, 0u);
    uint view[2] = uint[2](0u, 0u);
    uint local_6 = 0u;
    uint local_7 = 0u;
    uint values[2] = uint[2](0u, 0u);
    uint index = 0u;
    uint local_8 = 0u;
    uint local_9 = 0u;
    uint value_1[2] = uint[2](0u, 0u);
    uint local_10[2] = uint[2](0u, 0u);
    uint local_11 = 0u;
    uint local_12[2] = uint[2](0u, 0u);
    uint local_13 = 0u;
    uint local_14[2] = uint[2](0u, 0u);
    uint local_15 = 0u;
    output_1 = uint[2](0u, 0u);
    output_1[0] = 2u;
    output_1[1] = 0u;
    input_1 = uint[2](0u, 0u);
    input_1[0] = 3u;
    input_1[1] = 0u;
    uint count_2 = _group_0_binding_2_cs.value;
    uint index_3 = ((blockIdx_1.x * 4u) + threadIdx_1.x);
    if ((index_3 >= count_2)) {
        return;
    }
    Settings_cuda_record_0_ _e24 = _group_1_binding_2_cs;
    current = _e24;
    view = uint[2](0u, 0u);
    view[0] = 4u;
    view[1] = 0u;
    uint _e33[2] = input_1;
    uint _e35 = (index_3 + 1u);
    index = 0u;
    local_8 = 0u;
    local_9 = 0u;
    values = uint[2](0u, 0u);
    values[0] = 4u;
    values[1] = 0u;
    index = (_e35 - 4u * (_e35 / 4u));
    uint _e52[2] = values;
    uint _e53 = index;
    local_8 = _e53;
    local_10 = _e52;
    uint _e56 = local_8;
    uint _e58 = local_10[1];
    local_10[1] = (_e58 + _e56);
    uint _e62 = local_10[0];
    local_11 = uint(_e62);
    uint _e66 = local_10[1];
    uint _e70 = _group_1_binding_1_cs[uint(_e66)];
    local_9 = _e70;
    uint _e72 = local_9;
    local_12 = _e33;
    uint _e75 = local_12[1];
    local_12[1] = (_e75 + index_3);
    uint _e79 = local_12[0];
    local_13 = uint(_e79);
    uint _e83 = local_12[1];
    uint _e87 = _group_0_binding_1_cs[uint(_e83)];
    uint _e90 = _group_1_binding_0_cs;
    uint _e93 = current.scale;
    uint _e96 = current.bias;
    uint _e99[2] = view;
    value_1 = _e99;
    local_6 = 37u;
    uint _e103 = local_6;
    local_7 = 43u;
    uint _e107 = local_7;
    uint _e110[2] = output_1;
    local_14 = _e110;
    uint _e113 = local_14[1];
    local_14[1] = (_e113 + index_3);
    uint _e117 = local_14[0];
    local_15 = uint(_e117);
    uint _e121 = local_14[1];
    _group_0_binding_0_cs[uint(_e121)] = ((((((_e87 + _e72) + _e90) + _e93) + _e96) + _e103) + _e107);
}

