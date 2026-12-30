#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct type_13 {
    uint value;
};
layout(std430) readonly buffer type_11_block_0Compute { int _group_0_binding_0_cs[][8][1][3]; };

layout(std430) buffer type_12_block_1Compute { int _group_0_binding_1_cs[][2]; };

layout(std140) uniform type_13_block_2Compute { type_13 _group_0_binding_2_cs; };


void main() {
    uvec3 blockIdx = gl_WorkGroupID;
    uvec3 threadIdx = gl_LocalInvocationID;
    uint input_[2] = uint[2](0u, 0u);
    uint output_[2] = uint[2](0u, 0u);
    uint cursor = 0u;
    uint row[2] = uint[2](0u, 0u);
    uint bytes = 0u;
    uint slice_bytes = 0u;
    uint local = 0u;
    uint local_1 = 0u;
    uint local_2 = 0u;
    uint local_3[2] = uint[2](0u, 0u);
    uint local_4 = 0u;
    uint local_5[2] = uint[2](0u, 0u);
    uint local_6 = 0u;
    uint local_7[2] = uint[2](0u, 0u);
    uint local_8 = 0u;
    uint local_9[2] = uint[2](0u, 0u);
    uint local_10 = 0u;
    uint local_11[2] = uint[2](0u, 0u);
    uint local_12 = 0u;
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
    uint base = (1u + (lane * 3u));
    bytes = 96u;
    slice_bytes = 12u;
    uint _e44[2] = row;
    local = uint(0);
    local_1 = uint((((3 + 1) * 2) - 1));
    local_2 = uint(((3 - 2) - 1));
    local_3 = _e44;
    uint _e67 = local;
    uint _e69 = local_3[1];
    local_3[1] = (_e69 + _e67);
    uint _e73 = local_3[0];
    local_4 = uint(_e73);
    uint _e77 = local_3[1];
    uint _e81 = local_1;
    uint _e83 = local_2;
    int _e86 = _group_0_binding_0_cs[uint(_e77)][_e81][_e83][uint(2)];
    uint _e88[2] = output_;
    local_5 = _e88;
    uint _e93 = local_5[1];
    local_5[1] = (_e93 + base);
    uint _e97 = local_5[0];
    local_6 = uint(_e97);
    uint _e101 = local_5[1];
    _group_0_binding_1_cs[uint(_e101)][uint(0)] = _e86;
    uint _e106 = cursor;
    uint _e108[2] = output_;
    local_7 = _e108;
    uint _e113 = local_7[1];
    local_7[1] = (_e113 + base);
    uint _e117 = local_7[0];
    local_8 = uint(_e117);
    uint _e121 = local_7[1];
    _group_0_binding_1_cs[uint(_e121)][uint(1)] = int(_e106);
    uint _e125 = bytes;
    uint _e127[2] = output_;
    local_9 = _e127;
    uint _e135 = local_9[1];
    local_9[1] = (_e135 + uint((base + 1u)));
    uint _e139 = local_9[0];
    local_10 = uint(_e139);
    uint _e143 = local_9[1];
    _group_0_binding_1_cs[uint(_e143)][uint(0)] = int(_e125);
    uint _e147 = slice_bytes;
    uint _e149[2] = output_;
    local_11 = _e149;
    uint _e157 = local_11[1];
    local_11[1] = (_e157 + uint((base + 1u)));
    uint _e161 = local_11[0];
    local_12 = uint(_e161);
    uint _e165 = local_11[1];
    _group_0_binding_1_cs[uint(_e165)][uint(1)] = int(_e147);
}

