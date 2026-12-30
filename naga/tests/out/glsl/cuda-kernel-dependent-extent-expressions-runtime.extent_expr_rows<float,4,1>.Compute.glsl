#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct type_13 {
    uint value;
};
layout(std430) readonly buffer type_15_block_0Compute { float _group_0_binding_0_cs[][5][3][3]; };

layout(std430) buffer type_16_block_1Compute { float _group_0_binding_1_cs[][2]; };

layout(std140) uniform type_13_block_2Compute { type_13 _group_0_binding_2_cs; };


void main() {
    uvec3 blockIdx_1 = gl_WorkGroupID;
    uvec3 threadIdx_1 = gl_LocalInvocationID;
    uint input_1[2] = uint[2](0u, 0u);
    uint output_1[2] = uint[2](0u, 0u);
    uint cursor_1 = 0u;
    uint row_1[2] = uint[2](0u, 0u);
    uint bytes_1 = 0u;
    uint slice_bytes_1 = 0u;
    uint local_13 = 0u;
    uint local_14 = 0u;
    uint local_15 = 0u;
    uint local_16[2] = uint[2](0u, 0u);
    uint local_17 = 0u;
    uint local_18[2] = uint[2](0u, 0u);
    uint local_19 = 0u;
    uint local_20[2] = uint[2](0u, 0u);
    uint local_21 = 0u;
    uint local_22[2] = uint[2](0u, 0u);
    uint local_23 = 0u;
    uint local_24[2] = uint[2](0u, 0u);
    uint local_25 = 0u;
    input_1 = uint[2](0u, 0u);
    input_1[0] = 2u;
    input_1[1] = 0u;
    output_1 = uint[2](0u, 0u);
    output_1[0] = 3u;
    output_1[1] = 0u;
    uint count_2 = _group_0_binding_2_cs.value;
    uint lane = ((blockIdx_1.x * 4u) + threadIdx_1.x);
    if ((lane >= count_2)) {
        return;
    }
    cursor_1 = lane;
    uint _e25[2] = input_1;
    uint _e26 = cursor_1;
    cursor_1 = (_e26 + uint(1));
    row_1 = _e25;
    uint _e32 = row_1[1];
    row_1[1] = (_e32 + _e26);
    uint base = (1u + (lane * 3u));
    bytes_1 = 180u;
    slice_bytes_1 = 36u;
    uint _e44[2] = row_1;
    local_13 = uint(0);
    local_14 = uint((((4 + 1) * 1) - 1));
    local_15 = uint(((4 - 1) - 1));
    local_16 = _e44;
    uint _e67 = local_13;
    uint _e69 = local_16[1];
    local_16[1] = (_e69 + _e67);
    uint _e73 = local_16[0];
    local_17 = uint(_e73);
    uint _e77 = local_16[1];
    uint _e81 = local_14;
    uint _e83 = local_15;
    float _e86 = _group_0_binding_0_cs[uint(_e77)][_e81][_e83][uint(2)];
    uint _e88[2] = output_1;
    local_18 = _e88;
    uint _e93 = local_18[1];
    local_18[1] = (_e93 + base);
    uint _e97 = local_18[0];
    local_19 = uint(_e97);
    uint _e101 = local_18[1];
    _group_0_binding_1_cs[uint(_e101)][uint(0)] = _e86;
    uint _e106 = cursor_1;
    uint _e108[2] = output_1;
    local_20 = _e108;
    uint _e113 = local_20[1];
    local_20[1] = (_e113 + base);
    uint _e117 = local_20[0];
    local_21 = uint(_e117);
    uint _e121 = local_20[1];
    _group_0_binding_1_cs[uint(_e121)][uint(1)] = float(_e106);
    uint _e125 = bytes_1;
    uint _e127[2] = output_1;
    local_22 = _e127;
    uint _e135 = local_22[1];
    local_22[1] = (_e135 + uint((base + 1u)));
    uint _e139 = local_22[0];
    local_23 = uint(_e139);
    uint _e143 = local_22[1];
    _group_0_binding_1_cs[uint(_e143)][uint(0)] = float(_e125);
    uint _e147 = slice_bytes_1;
    uint _e149[2] = output_1;
    local_24 = _e149;
    uint _e157 = local_24[1];
    local_24[1] = (_e157 + uint((base + 1u)));
    uint _e161 = local_24[0];
    local_25 = uint(_e161);
    uint _e165 = local_24[1];
    _group_0_binding_1_cs[uint(_e165)][uint(1)] = float(_e147);
}

