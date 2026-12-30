#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct type_11 {
    uint value;
};
layout(std430) readonly buffer type_13_block_0Compute { float _group_0_binding_0_cs[][2][4]; };

layout(std430) buffer type_14_block_1Compute { float _group_0_binding_1_cs[][2]; };

layout(std140) uniform type_11_block_2Compute { type_11 _group_0_binding_2_cs; };


void main() {
    uvec3 blockIdx_1 = gl_WorkGroupID;
    uvec3 threadIdx_1 = gl_LocalInvocationID;
    uint input_1[2] = uint[2](0u, 0u);
    uint output_1[2] = uint[2](0u, 0u);
    uint cursor_1 = 0u;
    uint row_1[2] = uint[2](0u, 0u);
    float local_15[4] = float[4](0.0, 0.0, 0.0, 0.0);
    uint subscript_1 = 0u;
    uint local_16 = 0u;
    uint local_17 = 0u;
    uint local_18[2] = uint[2](0u, 0u);
    uint local_19 = 0u;
    uint local_20[2] = uint[2](0u, 0u);
    uint local_21 = 0u;
    uint local_22[2] = uint[2](0u, 0u);
    uint local_23 = 0u;
    uint local_24[2] = uint[2](0u, 0u);
    uint local_25 = 0u;
    uint local_26[2] = uint[2](0u, 0u);
    uint local_27 = 0u;
    uint local_28[2] = uint[2](0u, 0u);
    uint local_29 = 0u;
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
    local_15[0] = float(5);
    local_15[1] = float(11);
    local_15[2] = float(23);
    local_15[3] = float(31);
    subscript_1 = 1u;
    uint _e50 = subscript_1;
    subscript_1 = (_e50 + uint(1));
    float observed = local_15[_e50];
    uint base = (1u + (lane * 3u));
    uint _e61[2] = row_1;
    local_16 = uint(0);
    local_18 = _e61;
    uint _e72 = local_16;
    uint _e74 = local_18[1];
    local_18[1] = (_e74 + _e72);
    uint _e78 = local_18[0];
    local_19 = uint(_e78);
    uint _e82 = local_18[1];
    float _e88 = _group_0_binding_0_cs[uint(_e82)][uint(1u)][uint(3u)];
    float _e89 = local_15[2u];
    uint _e92[2] = output_1;
    local_20 = _e92;
    uint _e97 = local_20[1];
    local_20[1] = (_e97 + base);
    uint _e101 = local_20[0];
    local_21 = uint(_e101);
    uint _e105 = local_20[1];
    _group_0_binding_1_cs[uint(_e105)][uint(0)] = (_e88 + _e89);
    uint _e110[2] = row_1;
    local_17 = uint(0);
    local_22 = _e110;
    uint _e121 = local_17;
    uint _e123 = local_22[1];
    local_22[1] = (_e123 + _e121);
    uint _e127 = local_22[0];
    local_23 = uint(_e127);
    uint _e131 = local_22[1];
    float _e136 = _group_0_binding_0_cs[uint(_e131)][uint(1u)][uint(3u)];
    float _e137 = local_15[2u];
    uint _e139[2] = output_1;
    local_24 = _e139;
    uint _e144 = local_24[1];
    local_24[1] = (_e144 + base);
    uint _e148 = local_24[0];
    local_25 = uint(_e148);
    uint _e152 = local_24[1];
    _group_0_binding_1_cs[uint(_e152)][uint(1)] = (_e136 + _e137);
    uint _e156 = cursor_1;
    uint _e158[2] = output_1;
    local_26 = _e158;
    uint _e166 = local_26[1];
    local_26[1] = (_e166 + uint((base + 1u)));
    uint _e170 = local_26[0];
    local_27 = uint(_e170);
    uint _e174 = local_26[1];
    _group_0_binding_1_cs[uint(_e174)][uint(0)] = float(_e156);
    uint _e178 = subscript_1;
    uint _e181[2] = output_1;
    local_28 = _e181;
    uint _e189 = local_28[1];
    local_28[1] = (_e189 + uint((base + 1u)));
    uint _e193 = local_28[0];
    local_29 = uint(_e193);
    uint _e197 = local_28[1];
    _group_0_binding_1_cs[uint(_e197)][uint(1)] = (observed + float(_e178));
}

