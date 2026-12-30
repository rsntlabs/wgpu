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
    uvec3 blockIdx = gl_WorkGroupID;
    uvec3 threadIdx = gl_LocalInvocationID;
    uint input_[2] = uint[2](0u, 0u);
    uint output_[2] = uint[2](0u, 0u);
    uint cursor = 0u;
    uint rows[2] = uint[2](0u, 0u);
    uint local = 0u;
    uint local_1 = 0u;
    int local_2 = 0;
    uint rows_1[2] = uint[2](0u, 0u);
    uint lane = 0u;
    uint local_3 = 0u;
    uint local_4 = 0u;
    int local_5 = 0;
    uint local_6[2] = uint[2](0u, 0u);
    uint local_7 = 0u;
    uint local_8[2] = uint[2](0u, 0u);
    uint local_9 = 0u;
    uint local_10[2] = uint[2](0u, 0u);
    uint local_11 = 0u;
    uint local_12[2] = uint[2](0u, 0u);
    uint local_13 = 0u;
    uint local_14[2] = uint[2](0u, 0u);
    uint local_15 = 0u;
    uint local_16[2] = uint[2](0u, 0u);
    uint local_17 = 0u;
    uint local_18[2] = uint[2](0u, 0u);
    uint local_19 = 0u;
    input_ = uint[2](0u, 0u);
    input_[0] = 2u;
    input_[1] = 0u;
    output_ = uint[2](0u, 0u);
    output_[0] = 3u;
    output_[1] = 0u;
    uint count_2 = _group_0_binding_2_cs.value;
    uint lane_2 = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane_2 >= count_2)) {
        return;
    }
    uint row = (1u + (lane_2 * 3u));
    cursor = lane_2;
    uint _e29[2] = input_;
    local = 0u;
    local_1 = 0u;
    local_2 = 0;
    rows = _e29;
    uint _e38[2] = rows;
    uint _e39 = cursor;
    cursor = (_e39 + uint(1));
    local = uint(_e39);
    local_1 = uint(2);
    local_6 = _e38;
    uint _e49 = local;
    uint _e51 = local_6[1];
    local_6[1] = (_e51 + _e49);
    uint _e55 = local_6[0];
    local_7 = uint(_e55);
    uint _e59 = local_6[1];
    uint _e63 = local_1;
    int _e65 = _group_0_binding_0_cs[uint(_e59)][_e63];
    local_2 = _e65;
    int _e67 = local_2;
    uint _e71[2] = output_;
    local_8 = _e71;
    uint _e76 = local_8[1];
    local_8[1] = (_e76 + row);
    uint _e80 = local_8[0];
    local_9 = uint(_e80);
    uint _e84 = local_8[1];
    _group_0_binding_1_cs[uint(_e84)][uint(0)] = (_e67 + 7);
    uint _e89[2] = input_;
    lane = 0u;
    local_3 = 0u;
    local_4 = 0u;
    local_5 = 0;
    rows_1 = _e89;
    lane = lane_2;
    uint _e101[2] = rows_1;
    uint _e102 = lane;
    local_3 = _e102;
    local_4 = uint(1);
    local_10 = _e101;
    uint _e108 = local_3;
    uint _e110 = local_10[1];
    local_10[1] = (_e110 + _e108);
    uint _e114 = local_10[0];
    local_11 = uint(_e114);
    uint _e118 = local_10[1];
    uint _e121 = local_4;
    int _e123 = _group_0_binding_0_cs[uint(_e118)][_e121];
    local_5 = _e123;
    int _e125 = local_5;
    uint _e128[2] = output_;
    local_12 = _e128;
    uint _e133 = local_12[1];
    local_12[1] = (_e133 + row);
    uint _e137 = local_12[0];
    local_13 = uint(_e137);
    uint _e141 = local_12[1];
    _group_0_binding_1_cs[uint(_e141)][uint(1)] = (_e125 + 7);
    uint _e145[2] = input_;
    local_14 = _e145;
    uint _e150 = local_14[1];
    local_14[1] = (_e150 + lane_2);
    uint _e154 = local_14[0];
    local_15 = uint(_e154);
    uint _e158 = local_14[1];
    int _e162 = _group_0_binding_0_cs[uint(_e158)][uint(0)];
    uint _e163[2] = output_;
    local_16 = _e163;
    uint _e171 = local_16[1];
    local_16[1] = (_e171 + uint((row + 1u)));
    uint _e175 = local_16[0];
    local_17 = uint(_e175);
    uint _e179 = local_16[1];
    _group_0_binding_1_cs[uint(_e179)][uint(0)] = _e162;
    uint _e183 = cursor;
    uint _e185[2] = output_;
    local_18 = _e185;
    uint _e193 = local_18[1];
    local_18[1] = (_e193 + uint((row + 1u)));
    uint _e197 = local_18[0];
    local_19 = uint(_e197);
    uint _e201 = local_18[1];
    _group_0_binding_1_cs[uint(_e201)][uint(1)] = int(_e183);
}

