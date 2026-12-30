#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct type_17 {
    uint value;
};
layout(std430) readonly buffer type_15_block_0Compute { int _group_0_binding_0_cs[][2][2][3][2][3]; };

layout(std430) buffer type_16_block_1Compute { int _group_0_binding_1_cs[][2]; };

layout(std140) uniform type_17_block_2Compute { type_17 _group_0_binding_2_cs; };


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
    uint local_5 = 0u;
    uint local_6 = 0u;
    int local_7 = 0;
    uint rows_1[2] = uint[2](0u, 0u);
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
    local_5 = 0u;
    local_6 = 0u;
    local_7 = 0;
    rows = _e25;
    uint _e46 = rows[1];
    rows[1] = (_e46 + _e26);
    uint _e50[2] = rows;
    local_1 = uint(0);
    local_2 = uint(1);
    local_3 = uint((2 - 1));
    local_4 = uint((3 - 1));
    local_5 = uint((2 - 1));
    local_6 = uint(2);
    local_8 = _e50;
    uint _e76 = local_1;
    uint _e78 = local_8[1];
    local_8[1] = (_e78 + _e76);
    uint _e82 = local_8[0];
    local_9 = uint(_e82);
    uint _e86 = local_8[1];
    uint _e90 = local_2;
    uint _e92 = local_3;
    uint _e94 = local_4;
    uint _e96 = local_5;
    uint _e98 = local_6;
    int _e100 = _group_0_binding_0_cs[uint(_e86)][_e90][_e92][_e94][_e96][_e98];
    local_7 = _e100;
    int sample_ = local_7;
    uint base = (1u + (lane * 3u));
    bytes = 288u;
    uint _e110[2] = output_;
    local_10 = _e110;
    uint _e115 = local_10[1];
    local_10[1] = (_e115 + base);
    uint _e119 = local_10[0];
    local_11 = uint(_e119);
    uint _e123 = local_10[1];
    _group_0_binding_1_cs[uint(_e123)][uint(0)] = sample_;
    uint _e128 = cursor;
    uint _e130[2] = output_;
    local_12 = _e130;
    uint _e135 = local_12[1];
    local_12[1] = (_e135 + base);
    uint _e139 = local_12[0];
    local_13 = uint(_e139);
    uint _e143 = local_12[1];
    _group_0_binding_1_cs[uint(_e143)][uint(1)] = int(_e128);
    uint _e147[2] = input_;
    rows_1 = _e147;
    local = ((10 * 2) + 3);
    int _e155 = local;
    uint _e156[2] = output_;
    local_14 = _e156;
    uint _e164 = local_14[1];
    local_14[1] = (_e164 + uint((base + 1u)));
    uint _e168 = local_14[0];
    local_15 = uint(_e168);
    uint _e172 = local_14[1];
    _group_0_binding_1_cs[uint(_e172)][uint(0)] = _e155;
    uint _e176 = bytes;
    uint _e178[2] = output_;
    local_16 = _e178;
    uint _e186 = local_16[1];
    local_16[1] = (_e186 + uint((base + 1u)));
    uint _e190 = local_16[0];
    local_17 = uint(_e190);
    uint _e194 = local_16[1];
    _group_0_binding_1_cs[uint(_e194)][uint(1)] = int(_e176);
}

