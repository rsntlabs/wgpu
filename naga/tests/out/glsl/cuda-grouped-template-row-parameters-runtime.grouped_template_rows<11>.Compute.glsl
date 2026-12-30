#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct type_6 {
    uint value;
};
layout(std430) readonly buffer type_4_block_0Compute { int _group_0_binding_0_cs[][3]; };

layout(std430) buffer type_5_block_1Compute { int _group_0_binding_1_cs[][2]; };

layout(std140) uniform type_6_block_2Compute { type_6 _group_0_binding_2_cs; };


void main() {
    uvec3 blockIdx_1 = gl_WorkGroupID;
    uvec3 threadIdx_1 = gl_LocalInvocationID;
    uint input_1[2] = uint[2](0u, 0u);
    uint output_1[2] = uint[2](0u, 0u);
    uint cursor_1 = 0u;
    uint rows_2[2] = uint[2](0u, 0u);
    uint local_20 = 0u;
    uint local_21 = 0u;
    int local_22 = 0;
    uint rows_3[2] = uint[2](0u, 0u);
    uint lane_1 = 0u;
    uint local_23 = 0u;
    uint local_24 = 0u;
    int local_25 = 0;
    uint local_26[2] = uint[2](0u, 0u);
    uint local_27 = 0u;
    uint local_28[2] = uint[2](0u, 0u);
    uint local_29 = 0u;
    uint local_30[2] = uint[2](0u, 0u);
    uint local_31 = 0u;
    uint local_32[2] = uint[2](0u, 0u);
    uint local_33 = 0u;
    uint local_34[2] = uint[2](0u, 0u);
    uint local_35 = 0u;
    uint local_36[2] = uint[2](0u, 0u);
    uint local_37 = 0u;
    uint local_38[2] = uint[2](0u, 0u);
    uint local_39 = 0u;
    input_1 = uint[2](0u, 0u);
    input_1[0] = 2u;
    input_1[1] = 0u;
    output_1 = uint[2](0u, 0u);
    output_1[0] = 3u;
    output_1[1] = 0u;
    uint count_2 = _group_0_binding_2_cs.value;
    uint lane_2 = ((blockIdx_1.x * 4u) + threadIdx_1.x);
    if ((lane_2 >= count_2)) {
        return;
    }
    uint row = (1u + (lane_2 * 3u));
    cursor_1 = lane_2;
    uint _e29[2] = input_1;
    local_20 = 0u;
    local_21 = 0u;
    local_22 = 0;
    rows_2 = _e29;
    uint _e38[2] = rows_2;
    uint _e39 = cursor_1;
    cursor_1 = (_e39 + uint(1));
    local_20 = uint(_e39);
    local_21 = uint(2);
    local_26 = _e38;
    uint _e49 = local_20;
    uint _e51 = local_26[1];
    local_26[1] = (_e51 + _e49);
    uint _e55 = local_26[0];
    local_27 = uint(_e55);
    uint _e59 = local_26[1];
    uint _e63 = local_21;
    int _e65 = _group_0_binding_0_cs[uint(_e59)][_e63];
    local_22 = _e65;
    int _e67 = local_22;
    uint _e71[2] = output_1;
    local_28 = _e71;
    uint _e76 = local_28[1];
    local_28[1] = (_e76 + row);
    uint _e80 = local_28[0];
    local_29 = uint(_e80);
    uint _e84 = local_28[1];
    _group_0_binding_1_cs[uint(_e84)][uint(0)] = (_e67 + 11);
    uint _e89[2] = input_1;
    lane_1 = 0u;
    local_23 = 0u;
    local_24 = 0u;
    local_25 = 0;
    rows_3 = _e89;
    lane_1 = lane_2;
    uint _e101[2] = rows_3;
    uint _e102 = lane_1;
    local_23 = _e102;
    local_24 = uint(1);
    local_30 = _e101;
    uint _e108 = local_23;
    uint _e110 = local_30[1];
    local_30[1] = (_e110 + _e108);
    uint _e114 = local_30[0];
    local_31 = uint(_e114);
    uint _e118 = local_30[1];
    uint _e121 = local_24;
    int _e123 = _group_0_binding_0_cs[uint(_e118)][_e121];
    local_25 = _e123;
    int _e125 = local_25;
    uint _e128[2] = output_1;
    local_32 = _e128;
    uint _e133 = local_32[1];
    local_32[1] = (_e133 + row);
    uint _e137 = local_32[0];
    local_33 = uint(_e137);
    uint _e141 = local_32[1];
    _group_0_binding_1_cs[uint(_e141)][uint(1)] = (_e125 + 11);
    uint _e145[2] = input_1;
    local_34 = _e145;
    uint _e150 = local_34[1];
    local_34[1] = (_e150 + lane_2);
    uint _e154 = local_34[0];
    local_35 = uint(_e154);
    uint _e158 = local_34[1];
    int _e162 = _group_0_binding_0_cs[uint(_e158)][uint(0)];
    uint _e163[2] = output_1;
    local_36 = _e163;
    uint _e171 = local_36[1];
    local_36[1] = (_e171 + uint((row + 1u)));
    uint _e175 = local_36[0];
    local_37 = uint(_e175);
    uint _e179 = local_36[1];
    _group_0_binding_1_cs[uint(_e179)][uint(0)] = _e162;
    uint _e183 = cursor_1;
    uint _e185[2] = output_1;
    local_38 = _e185;
    uint _e193 = local_38[1];
    local_38[1] = (_e193 + uint((row + 1u)));
    uint _e197 = local_38[0];
    local_39 = uint(_e197);
    uint _e201 = local_38[1];
    _group_0_binding_1_cs[uint(_e201)][uint(1)] = int(_e183);
}

