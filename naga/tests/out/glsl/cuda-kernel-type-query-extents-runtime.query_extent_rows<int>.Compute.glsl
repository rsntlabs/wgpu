#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct type_12 {
    uint value;
};
layout(std430) readonly buffer type_10_block_0Compute { int _group_0_binding_0_cs[][1][1][3]; };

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
    uvec3 blockIdx = gl_WorkGroupID;
    uvec3 threadIdx = gl_LocalInvocationID;
    uint input_[2] = uint[2](0u, 0u);
    uint output_[2] = uint[2](0u, 0u);
    uint cursor = 0u;
    uint local[2] = uint[2](0u, 0u);
    uint row[2] = uint[2](0u, 0u);
    uint bytes = 0u;
    uint slice_bytes = 0u;
    uint outer = 0u;
    uint inner = 0u;
    uint local_1[2] = uint[2](0u, 0u);
    uint local_2[2] = uint[2](0u, 0u);
    uint local_3 = 0u;
    uint local_4 = 0u;
    uint local_5 = 0u;
    uint local_6[2] = uint[2](0u, 0u);
    uint local_7[2] = uint[2](0u, 0u);
    uint local_8 = 0u;
    uint local_9[2] = uint[2](0u, 0u);
    uint local_10 = 0u;
    uint local_11[2] = uint[2](0u, 0u);
    uint local_12 = 0u;
    uint local_13 = 0u;
    uint local_14[2] = uint[2](0u, 0u);
    uint local_15 = 0u;
    uint local_16 = 0u;
    uint local_17[2] = uint[2](0u, 0u);
    uint local_18 = 0u;
    uint local_19 = 0u;
    uint local_20[2] = uint[2](0u, 0u);
    uint local_21 = 0u;
    uint local_22 = 0u;
    uint local_23[2] = uint[2](0u, 0u);
    uint local_24 = 0u;
    uint local_25 = 0u;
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
    local = _e25;
    uint _e27 = cursor;
    cursor = (_e27 + uint(1));
    uint _e31[2] = local;
    row = _e31;
    uint _e34 = row[1];
    row[1] = (_e34 + _e27);
    bytes = 12u;
    slice_bytes = 12u;
    outer = 1u;
    inner = 1u;
    uint base = (1u + (lane * 3u));
    uint _e50[2] = row;
    local_2 = _e50;
    local_3 = uint(0);
    uint _e55 = outer;
    local_4 = uint((_e55 - 1u));
    uint _e60 = inner;
    local_5 = uint((_e60 - 1u));
    uint _e67[2] = local_2;
    local_11 = _e67;
    uint _e69 = local_3;
    uint _e71 = local_11[1];
    local_11[1] = (_e71 + _e69);
    uint _e75 = local_11[0];
    local_12 = uint(_e75);
    uint _e79 = local_11[1];
    local_13 = uint(_e79);
    uint _e82 = local_13;
    uint _e85 = local_4;
    uint _e87 = local_5;
    int _e90 = _group_0_binding_0_cs[_e82][_e85][_e87][uint(2)];
    int _e91 = sample_value(_e90);
    uint _e93[2] = output_;
    local_1 = _e93;
    uint _e97[2] = local_1;
    local_14 = _e97;
    uint _e100 = local_14[1];
    local_14[1] = (_e100 + base);
    uint _e104 = local_14[0];
    local_15 = uint(_e104);
    uint _e108 = local_14[1];
    local_16 = uint(_e108);
    uint _e111 = local_16;
    _group_0_binding_1_cs[_e111][uint(0)] = _e91;
    uint _e115 = cursor;
    uint _e117[2] = output_;
    local_6 = _e117;
    uint _e121[2] = local_6;
    local_17 = _e121;
    uint _e124 = local_17[1];
    local_17[1] = (_e124 + base);
    uint _e128 = local_17[0];
    local_18 = uint(_e128);
    uint _e132 = local_17[1];
    local_19 = uint(_e132);
    uint _e135 = local_19;
    _group_0_binding_1_cs[_e135][uint(1)] = int(_e115);
    uint _e138 = bytes;
    uint _e140[2] = output_;
    local_7 = _e140;
    local_8 = uint((base + 1u));
    uint _e148[2] = local_7;
    local_20 = _e148;
    uint _e150 = local_8;
    uint _e152 = local_20[1];
    local_20[1] = (_e152 + _e150);
    uint _e156 = local_20[0];
    local_21 = uint(_e156);
    uint _e160 = local_20[1];
    local_22 = uint(_e160);
    uint _e163 = local_22;
    _group_0_binding_1_cs[_e163][uint(0)] = int(_e138);
    uint _e166 = slice_bytes;
    uint _e168[2] = output_;
    local_9 = _e168;
    local_10 = uint((base + 1u));
    uint _e176[2] = local_9;
    local_23 = _e176;
    uint _e178 = local_10;
    uint _e180 = local_23[1];
    local_23[1] = (_e180 + _e178);
    uint _e184 = local_23[0];
    local_24 = uint(_e184);
    uint _e188 = local_23[1];
    local_25 = uint(_e188);
    uint _e191 = local_25;
    _group_0_binding_1_cs[_e191][uint(1)] = int(_e166);
}

