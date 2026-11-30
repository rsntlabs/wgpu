#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct type_12 {
    uint value;
};
layout(std430) readonly buffer type_14_block_0Compute { vec2 _group_0_binding_0_cs[][2][2][3]; };

layout(std430) buffer type_11_block_1Compute { int _group_0_binding_1_cs[][2]; };

layout(std140) uniform type_12_block_2Compute { type_12 _group_0_binding_2_cs; };


int sample_value(int value) {
    return value;
}

int sample_value_1(vec2 value_1) {
    vec2 value_2 = vec2(0.0);
    value_2 = value_1;
    float _e4 = value_2.x;
    float _e5 = value_2.y;
    return int((_e4 + _e5));
}

void main() {
    uvec3 blockIdx_1 = gl_WorkGroupID;
    uvec3 threadIdx_1 = gl_LocalInvocationID;
    uint input_1[2] = uint[2](0u, 0u);
    uint output_1[2] = uint[2](0u, 0u);
    uint cursor_1 = 0u;
    uint local_26[2] = uint[2](0u, 0u);
    uint row_1[2] = uint[2](0u, 0u);
    uint bytes_1 = 0u;
    uint slice_bytes_1 = 0u;
    uint outer_1 = 0u;
    uint inner_1 = 0u;
    uint local_27[2] = uint[2](0u, 0u);
    uint local_28[2] = uint[2](0u, 0u);
    uint local_29 = 0u;
    uint local_30 = 0u;
    uint local_31 = 0u;
    uint local_32[2] = uint[2](0u, 0u);
    uint local_33[2] = uint[2](0u, 0u);
    uint local_34 = 0u;
    uint local_35[2] = uint[2](0u, 0u);
    uint local_36 = 0u;
    vec2 local_37 = vec2(0.0);
    uint local_38[2] = uint[2](0u, 0u);
    uint local_39 = 0u;
    uint local_40 = 0u;
    vec2 local_41 = vec2(0.0);
    uint local_42[2] = uint[2](0u, 0u);
    uint local_43 = 0u;
    uint local_44 = 0u;
    uint local_45[2] = uint[2](0u, 0u);
    uint local_46 = 0u;
    uint local_47 = 0u;
    uint local_48[2] = uint[2](0u, 0u);
    uint local_49 = 0u;
    uint local_50 = 0u;
    uint local_51[2] = uint[2](0u, 0u);
    uint local_52 = 0u;
    uint local_53 = 0u;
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
    local_26 = _e25;
    uint _e27 = cursor_1;
    cursor_1 = (_e27 + uint(1));
    uint _e31[2] = local_26;
    row_1 = _e31;
    uint _e34 = row_1[1];
    row_1[1] = (_e34 + _e27);
    bytes_1 = 96u;
    slice_bytes_1 = 48u;
    outer_1 = 2u;
    inner_1 = 2u;
    uint base = (1u + (lane * 3u));
    uint _e50[2] = row_1;
    local_28 = _e50;
    local_29 = uint(0);
    uint _e55 = outer_1;
    local_30 = uint((_e55 - 1u));
    uint _e60 = inner_1;
    local_31 = uint((_e60 - 1u));
    uint _e67[2] = local_28;
    local_38 = _e67;
    uint _e69 = local_29;
    uint _e71 = local_38[1];
    local_38[1] = (_e71 + _e69);
    uint _e75 = local_38[0];
    local_39 = uint(_e75);
    uint _e79 = local_38[1];
    local_40 = uint(_e79);
    uint _e82 = local_40;
    uint _e85 = local_30;
    uint _e87 = local_31;
    vec2 _e90 = _group_0_binding_0_cs[_e82][_e85][_e87][uint(2)];
    local_41 = _e90;
    vec2 _e92 = local_41;
    local_37 = _e92;
    vec2 _e94 = local_37;
    int _e95 = sample_value_1(_e94);
    uint _e97[2] = output_1;
    local_27 = _e97;
    uint _e101[2] = local_27;
    local_42 = _e101;
    uint _e104 = local_42[1];
    local_42[1] = (_e104 + base);
    uint _e108 = local_42[0];
    local_43 = uint(_e108);
    uint _e112 = local_42[1];
    local_44 = uint(_e112);
    uint _e115 = local_44;
    _group_0_binding_1_cs[_e115][uint(0)] = _e95;
    uint _e119 = cursor_1;
    uint _e121[2] = output_1;
    local_32 = _e121;
    uint _e125[2] = local_32;
    local_45 = _e125;
    uint _e128 = local_45[1];
    local_45[1] = (_e128 + base);
    uint _e132 = local_45[0];
    local_46 = uint(_e132);
    uint _e136 = local_45[1];
    local_47 = uint(_e136);
    uint _e139 = local_47;
    _group_0_binding_1_cs[_e139][uint(1)] = int(_e119);
    uint _e142 = bytes_1;
    uint _e144[2] = output_1;
    local_33 = _e144;
    local_34 = uint((base + 1u));
    uint _e152[2] = local_33;
    local_48 = _e152;
    uint _e154 = local_34;
    uint _e156 = local_48[1];
    local_48[1] = (_e156 + _e154);
    uint _e160 = local_48[0];
    local_49 = uint(_e160);
    uint _e164 = local_48[1];
    local_50 = uint(_e164);
    uint _e167 = local_50;
    _group_0_binding_1_cs[_e167][uint(0)] = int(_e142);
    uint _e170 = slice_bytes_1;
    uint _e172[2] = output_1;
    local_35 = _e172;
    local_36 = uint((base + 1u));
    uint _e180[2] = local_35;
    local_51 = _e180;
    uint _e182 = local_36;
    uint _e184 = local_51[1];
    local_51[1] = (_e184 + _e182);
    uint _e188 = local_51[0];
    local_52 = uint(_e188);
    uint _e192 = local_51[1];
    local_53 = uint(_e192);
    uint _e195 = local_53;
    _group_0_binding_1_cs[_e195][uint(1)] = int(_e170);
}

