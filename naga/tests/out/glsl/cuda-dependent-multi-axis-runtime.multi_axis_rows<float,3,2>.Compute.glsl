#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct type_17 {
    uint value;
};
layout(std430) readonly buffer type_19_block_0Compute { float _group_0_binding_0_cs[][2][3][2][3][3]; };

layout(std430) buffer type_20_block_1Compute { float _group_0_binding_1_cs[][2]; };

layout(std140) uniform type_17_block_2Compute { type_17 _group_0_binding_2_cs; };


void main() {
    uvec3 blockIdx_1 = gl_WorkGroupID;
    uvec3 threadIdx_1 = gl_LocalInvocationID;
    uint input_1[2] = uint[2](0u, 0u);
    uint output_1[2] = uint[2](0u, 0u);
    uint cursor_1 = 0u;
    uint bytes_1 = 0u;
    int local_18 = 0;
    uint rows_2[2] = uint[2](0u, 0u);
    uint local_19 = 0u;
    uint local_20 = 0u;
    uint local_21 = 0u;
    uint local_22 = 0u;
    uint local_23 = 0u;
    uint local_24 = 0u;
    float local_25 = 0.0;
    uint rows_3[2] = uint[2](0u, 0u);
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
    local_19 = 0u;
    local_20 = 0u;
    local_21 = 0u;
    local_22 = 0u;
    local_23 = 0u;
    local_24 = 0u;
    local_25 = 0.0;
    rows_2 = _e25;
    uint _e46 = rows_2[1];
    rows_2[1] = (_e46 + _e26);
    uint _e50[2] = rows_2;
    local_19 = uint(0);
    local_20 = uint(1);
    local_21 = uint((3 - 1));
    local_22 = uint((2 - 1));
    local_23 = uint((3 - 1));
    local_24 = uint(2);
    local_26 = _e50;
    uint _e76 = local_19;
    uint _e78 = local_26[1];
    local_26[1] = (_e78 + _e76);
    uint _e82 = local_26[0];
    local_27 = uint(_e82);
    uint _e86 = local_26[1];
    uint _e90 = local_20;
    uint _e92 = local_21;
    uint _e94 = local_22;
    uint _e96 = local_23;
    uint _e98 = local_24;
    float _e100 = _group_0_binding_0_cs[uint(_e86)][_e90][_e92][_e94][_e96][_e98];
    local_25 = _e100;
    float sample_ = local_25;
    uint base = (1u + (lane * 3u));
    bytes_1 = 432u;
    uint _e110[2] = output_1;
    local_28 = _e110;
    uint _e115 = local_28[1];
    local_28[1] = (_e115 + base);
    uint _e119 = local_28[0];
    local_29 = uint(_e119);
    uint _e123 = local_28[1];
    _group_0_binding_1_cs[uint(_e123)][uint(0)] = sample_;
    uint _e128 = cursor_1;
    uint _e130[2] = output_1;
    local_30 = _e130;
    uint _e135 = local_30[1];
    local_30[1] = (_e135 + base);
    uint _e139 = local_30[0];
    local_31 = uint(_e139);
    uint _e143 = local_30[1];
    _group_0_binding_1_cs[uint(_e143)][uint(1)] = float(_e128);
    uint _e147[2] = input_1;
    rows_3 = _e147;
    local_18 = ((10 * 3) + 2);
    int _e155 = local_18;
    uint _e157[2] = output_1;
    local_32 = _e157;
    uint _e165 = local_32[1];
    local_32[1] = (_e165 + uint((base + 1u)));
    uint _e169 = local_32[0];
    local_33 = uint(_e169);
    uint _e173 = local_32[1];
    _group_0_binding_1_cs[uint(_e173)][uint(0)] = float(_e155);
    uint _e177 = bytes_1;
    uint _e179[2] = output_1;
    local_34 = _e179;
    uint _e187 = local_34[1];
    local_34[1] = (_e187 + uint((base + 1u)));
    uint _e191 = local_34[0];
    local_35 = uint(_e191);
    uint _e195 = local_34[1];
    _group_0_binding_1_cs[uint(_e195)][uint(1)] = float(_e177);
}

