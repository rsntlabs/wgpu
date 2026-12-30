#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct type_13 {
    uint value;
};
layout(std430) readonly buffer type_15_block_0Compute { float _group_0_binding_0_cs[][2][4][3]; };

layout(std430) buffer type_16_block_1Compute { float _group_0_binding_1_cs[][2]; };

layout(std140) uniform type_13_block_2Compute { type_13 _group_0_binding_2_cs; };


void main() {
    uvec3 blockIdx_1 = gl_WorkGroupID;
    uvec3 threadIdx_1 = gl_LocalInvocationID;
    uint input_1[2] = uint[2](0u, 0u);
    uint output_1[2] = uint[2](0u, 0u);
    uint cursor_1 = 0u;
    uint bytes_1 = 0u;
    int local_16 = 0;
    uint rows_2[2] = uint[2](0u, 0u);
    uint local_17 = 0u;
    uint local_18 = 0u;
    uint local_19 = 0u;
    uint local_20 = 0u;
    float local_21 = 0.0;
    uint rows_3[2] = uint[2](0u, 0u);
    uint local_22[2] = uint[2](0u, 0u);
    uint local_23 = 0u;
    uint local_24[2] = uint[2](0u, 0u);
    uint local_25 = 0u;
    uint local_26[2] = uint[2](0u, 0u);
    uint local_27 = 0u;
    uint local_28[2] = uint[2](0u, 0u);
    uint local_29 = 0u;
    uint local_30[2] = uint[2](0u, 0u);
    uint local_31 = 0u;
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
    local_17 = 0u;
    local_18 = 0u;
    local_19 = 0u;
    local_20 = 0u;
    local_21 = 0.0;
    rows_2 = _e25;
    uint _e42 = rows_2[1];
    rows_2[1] = (_e42 + _e26);
    uint _e46[2] = rows_2;
    local_17 = uint(0);
    local_18 = uint(1);
    local_19 = uint((4 - 1));
    local_20 = uint(2);
    local_22 = _e46;
    uint _e62 = local_17;
    uint _e64 = local_22[1];
    local_22[1] = (_e64 + _e62);
    uint _e68 = local_22[0];
    local_23 = uint(_e68);
    uint _e72 = local_22[1];
    uint _e76 = local_18;
    uint _e78 = local_19;
    uint _e80 = local_20;
    float _e82 = _group_0_binding_0_cs[uint(_e72)][_e76][_e78][_e80];
    local_21 = _e82;
    float sample_ = local_21;
    uint base = (1u + (lane * 3u));
    bytes_1 = 96u;
    uint _e92[2] = output_1;
    local_24 = _e92;
    uint _e97 = local_24[1];
    local_24[1] = (_e97 + base);
    uint _e101 = local_24[0];
    local_25 = uint(_e101);
    uint _e105 = local_24[1];
    _group_0_binding_1_cs[uint(_e105)][uint(0)] = sample_;
    uint _e110 = cursor_1;
    uint _e112[2] = output_1;
    local_26 = _e112;
    uint _e117 = local_26[1];
    local_26[1] = (_e117 + base);
    uint _e121 = local_26[0];
    local_27 = uint(_e121);
    uint _e125 = local_26[1];
    _group_0_binding_1_cs[uint(_e125)][uint(1)] = float(_e110);
    uint _e129[2] = input_1;
    rows_3 = _e129;
    local_16 = 4;
    int _e133 = local_16;
    uint _e135[2] = output_1;
    local_28 = _e135;
    uint _e143 = local_28[1];
    local_28[1] = (_e143 + uint((base + 1u)));
    uint _e147 = local_28[0];
    local_29 = uint(_e147);
    uint _e151 = local_28[1];
    _group_0_binding_1_cs[uint(_e151)][uint(0)] = float(_e133);
    uint _e155 = bytes_1;
    uint _e157[2] = output_1;
    local_30 = _e157;
    uint _e165 = local_30[1];
    local_30[1] = (_e165 + uint((base + 1u)));
    uint _e169 = local_30[0];
    local_31 = uint(_e169);
    uint _e173 = local_30[1];
    _group_0_binding_1_cs[uint(_e173)][uint(1)] = float(_e155);
}

