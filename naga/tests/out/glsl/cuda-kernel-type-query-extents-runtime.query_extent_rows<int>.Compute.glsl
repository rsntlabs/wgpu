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
    uint row[2] = uint[2](0u, 0u);
    uint bytes = 0u;
    uint slice_bytes = 0u;
    uint outer = 0u;
    uint inner = 0u;
    uint local = 0u;
    uint local_1[2] = uint[2](0u, 0u);
    uint local_2 = 0u;
    uint local_3[2] = uint[2](0u, 0u);
    uint local_4 = 0u;
    uint local_5[2] = uint[2](0u, 0u);
    uint local_6 = 0u;
    uint local_7[2] = uint[2](0u, 0u);
    uint local_8 = 0u;
    uint local_9[2] = uint[2](0u, 0u);
    uint local_10 = 0u;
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
    row = _e25;
    uint _e32 = row[1];
    row[1] = (_e32 + _e26);
    bytes = 12u;
    slice_bytes = 12u;
    outer = 1u;
    inner = 1u;
    uint base = (1u + (lane * 3u));
    uint _e48[2] = row;
    local = uint(0);
    uint _e52 = outer;
    uint _e56 = inner;
    local_1 = _e48;
    uint _e63 = local;
    uint _e65 = local_1[1];
    local_1[1] = (_e65 + _e63);
    uint _e69 = local_1[0];
    local_2 = uint(_e69);
    uint _e73 = local_1[1];
    int _e80 = _group_0_binding_0_cs[uint(_e73)][uint((_e52 - 1u))][uint((_e56 - 1u))][uint(2)];
    int _e81 = sample_value(_e80);
    uint _e83[2] = output_;
    local_3 = _e83;
    uint _e88 = local_3[1];
    local_3[1] = (_e88 + base);
    uint _e92 = local_3[0];
    local_4 = uint(_e92);
    uint _e96 = local_3[1];
    _group_0_binding_1_cs[uint(_e96)][uint(0)] = _e81;
    uint _e101 = cursor;
    uint _e103[2] = output_;
    local_5 = _e103;
    uint _e108 = local_5[1];
    local_5[1] = (_e108 + base);
    uint _e112 = local_5[0];
    local_6 = uint(_e112);
    uint _e116 = local_5[1];
    _group_0_binding_1_cs[uint(_e116)][uint(1)] = int(_e101);
    uint _e120 = bytes;
    uint _e122[2] = output_;
    local_7 = _e122;
    uint _e130 = local_7[1];
    local_7[1] = (_e130 + uint((base + 1u)));
    uint _e134 = local_7[0];
    local_8 = uint(_e134);
    uint _e138 = local_7[1];
    _group_0_binding_1_cs[uint(_e138)][uint(0)] = int(_e120);
    uint _e142 = slice_bytes;
    uint _e144[2] = output_;
    local_9 = _e144;
    uint _e152 = local_9[1];
    local_9[1] = (_e152 + uint((base + 1u)));
    uint _e156 = local_9[0];
    local_10 = uint(_e156);
    uint _e160 = local_9[1];
    _group_0_binding_1_cs[uint(_e160)][uint(1)] = int(_e142);
}

