#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct type_13 {
    uint value;
};
layout(std430) readonly buffer type_11_block_0Compute { int _group_0_binding_0_cs[][2][3][3]; };

layout(std430) buffer type_12_block_1Compute { int _group_0_binding_1_cs[][2]; };

layout(std140) uniform type_13_block_2Compute { type_13 _group_0_binding_2_cs; };


void main() {
    uvec3 blockIdx = gl_WorkGroupID;
    uvec3 threadIdx = gl_LocalInvocationID;
    uint input_[2] = uint[2](0u, 0u);
    uint output_[2] = uint[2](0u, 0u);
    uint cursor = 0u;
    uint bytes = 0u;
    int local = 0;
    uint rows[2] = uint[2](0u, 0u);
    uint local_1 = 0u;
    uint local_2 = 0u;
    uint local_3 = 0u;
    uint local_4 = 0u;
    int local_5 = 0;
    uint rows_1[2] = uint[2](0u, 0u);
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
    input_ = uint[2](0u, 0u);
    input_[0] = 2u;
    input_[1] = 0u;
    output_ = uint[2](0u, 0u);
    output_[0] = 3u;
    output_[1] = 0u;
    uint count_2 = _group_0_binding_2_cs.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_2)) {
        return;
    }
    cursor = lane;
    uint _e25[2] = input_;
    uint _e26 = cursor;
    cursor = (_e26 + uint(1));
    local_1 = 0u;
    local_2 = 0u;
    local_3 = 0u;
    local_4 = 0u;
    local_5 = 0;
    rows = _e25;
    uint _e42 = rows[1];
    rows[1] = (_e42 + _e26);
    uint _e46[2] = rows;
    local_1 = uint(0);
    local_2 = uint(1);
    local_3 = uint((3 - 1));
    local_4 = uint(2);
    local_6 = _e46;
    uint _e62 = local_1;
    uint _e64 = local_6[1];
    local_6[1] = (_e64 + _e62);
    uint _e68 = local_6[0];
    local_7 = uint(_e68);
    uint _e72 = local_6[1];
    uint _e76 = local_2;
    uint _e78 = local_3;
    uint _e80 = local_4;
    int _e82 = _group_0_binding_0_cs[uint(_e72)][_e76][_e78][_e80];
    local_5 = _e82;
    int sample_ = local_5;
    uint base = (1u + (lane * 3u));
    bytes = 72u;
    uint _e92[2] = output_;
    local_8 = _e92;
    uint _e97 = local_8[1];
    local_8[1] = (_e97 + base);
    uint _e101 = local_8[0];
    local_9 = uint(_e101);
    uint _e105 = local_8[1];
    _group_0_binding_1_cs[uint(_e105)][uint(0)] = sample_;
    uint _e110 = cursor;
    uint _e112[2] = output_;
    local_10 = _e112;
    uint _e117 = local_10[1];
    local_10[1] = (_e117 + base);
    uint _e121 = local_10[0];
    local_11 = uint(_e121);
    uint _e125 = local_10[1];
    _group_0_binding_1_cs[uint(_e125)][uint(1)] = int(_e110);
    uint _e129[2] = input_;
    rows_1 = _e129;
    local = 3;
    int _e133 = local;
    uint _e134[2] = output_;
    local_12 = _e134;
    uint _e142 = local_12[1];
    local_12[1] = (_e142 + uint((base + 1u)));
    uint _e146 = local_12[0];
    local_13 = uint(_e146);
    uint _e150 = local_12[1];
    _group_0_binding_1_cs[uint(_e150)][uint(0)] = _e133;
    uint _e154 = bytes;
    uint _e156[2] = output_;
    local_14 = _e156;
    uint _e164 = local_14[1];
    local_14[1] = (_e164 + uint((base + 1u)));
    uint _e168 = local_14[0];
    local_15 = uint(_e168);
    uint _e172 = local_14[1];
    _group_0_binding_1_cs[uint(_e172)][uint(1)] = int(_e154);
}

