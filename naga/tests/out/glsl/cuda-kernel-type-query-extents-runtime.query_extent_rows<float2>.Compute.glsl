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
    uint row_1[2] = uint[2](0u, 0u);
    uint bytes_1 = 0u;
    uint slice_bytes_1 = 0u;
    uint outer_1 = 0u;
    uint inner_1 = 0u;
    uint local_11 = 0u;
    uint local_12[2] = uint[2](0u, 0u);
    uint local_13 = 0u;
    uint local_14[2] = uint[2](0u, 0u);
    uint local_15 = 0u;
    uint local_16[2] = uint[2](0u, 0u);
    uint local_17 = 0u;
    uint local_18[2] = uint[2](0u, 0u);
    uint local_19 = 0u;
    uint local_20[2] = uint[2](0u, 0u);
    uint local_21 = 0u;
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
    bytes_1 = 96u;
    slice_bytes_1 = 48u;
    outer_1 = 2u;
    inner_1 = 2u;
    uint base = (1u + (lane * 3u));
    uint _e48[2] = row_1;
    local_11 = uint(0);
    uint _e52 = outer_1;
    uint _e56 = inner_1;
    local_12 = _e48;
    uint _e63 = local_11;
    uint _e65 = local_12[1];
    local_12[1] = (_e65 + _e63);
    uint _e69 = local_12[0];
    local_13 = uint(_e69);
    uint _e73 = local_12[1];
    vec2 _e80 = _group_0_binding_0_cs[uint(_e73)][uint((_e52 - 1u))][uint((_e56 - 1u))][uint(2)];
    int _e81 = sample_value_1(_e80);
    uint _e83[2] = output_1;
    local_14 = _e83;
    uint _e88 = local_14[1];
    local_14[1] = (_e88 + base);
    uint _e92 = local_14[0];
    local_15 = uint(_e92);
    uint _e96 = local_14[1];
    _group_0_binding_1_cs[uint(_e96)][uint(0)] = _e81;
    uint _e101 = cursor_1;
    uint _e103[2] = output_1;
    local_16 = _e103;
    uint _e108 = local_16[1];
    local_16[1] = (_e108 + base);
    uint _e112 = local_16[0];
    local_17 = uint(_e112);
    uint _e116 = local_16[1];
    _group_0_binding_1_cs[uint(_e116)][uint(1)] = int(_e101);
    uint _e120 = bytes_1;
    uint _e122[2] = output_1;
    local_18 = _e122;
    uint _e130 = local_18[1];
    local_18[1] = (_e130 + uint((base + 1u)));
    uint _e134 = local_18[0];
    local_19 = uint(_e134);
    uint _e138 = local_18[1];
    _group_0_binding_1_cs[uint(_e138)][uint(0)] = int(_e120);
    uint _e142 = slice_bytes_1;
    uint _e144[2] = output_1;
    local_20 = _e144;
    uint _e152 = local_20[1];
    local_20[1] = (_e152 + uint((base + 1u)));
    uint _e156 = local_20[0];
    local_21 = uint(_e156);
    uint _e160 = local_20[1];
    _group_0_binding_1_cs[uint(_e160)][uint(1)] = int(_e142);
}

