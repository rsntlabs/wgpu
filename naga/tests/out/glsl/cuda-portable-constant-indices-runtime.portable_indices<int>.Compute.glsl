#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct type_11 {
    uint value;
};
layout(std430) readonly buffer type_9_block_0Compute { int _group_0_binding_0_cs[][2][4]; };

layout(std430) buffer type_10_block_1Compute { int _group_0_binding_1_cs[][2]; };

layout(std140) uniform type_11_block_2Compute { type_11 _group_0_binding_2_cs; };


void main() {
    uvec3 blockIdx = gl_WorkGroupID;
    uvec3 threadIdx = gl_LocalInvocationID;
    uint input_[2] = uint[2](0u, 0u);
    uint output_[2] = uint[2](0u, 0u);
    uint cursor = 0u;
    uint row[2] = uint[2](0u, 0u);
    int local[4] = int[4](0, 0, 0, 0);
    uint subscript = 0u;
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
    uint local_13[2] = uint[2](0u, 0u);
    uint local_14 = 0u;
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
    local[0] = 5;
    local[1] = 11;
    local[2] = 23;
    local[3] = 31;
    subscript = 1u;
    uint _e46 = subscript;
    subscript = (_e46 + uint(1));
    int observed = local[_e46];
    uint base = (1u + (lane * 3u));
    uint _e57[2] = row;
    local_1 = uint(0);
    local_3 = _e57;
    uint _e68 = local_1;
    uint _e70 = local_3[1];
    local_3[1] = (_e70 + _e68);
    uint _e74 = local_3[0];
    local_4 = uint(_e74);
    uint _e78 = local_3[1];
    int _e84 = _group_0_binding_0_cs[uint(_e78)][uint(1u)][uint(3u)];
    int _e85 = local[2u];
    uint _e88[2] = output_;
    local_5 = _e88;
    uint _e93 = local_5[1];
    local_5[1] = (_e93 + base);
    uint _e97 = local_5[0];
    local_6 = uint(_e97);
    uint _e101 = local_5[1];
    _group_0_binding_1_cs[uint(_e101)][uint(0)] = (_e84 + _e85);
    uint _e106[2] = row;
    local_2 = uint(0);
    local_7 = _e106;
    uint _e117 = local_2;
    uint _e119 = local_7[1];
    local_7[1] = (_e119 + _e117);
    uint _e123 = local_7[0];
    local_8 = uint(_e123);
    uint _e127 = local_7[1];
    int _e132 = _group_0_binding_0_cs[uint(_e127)][uint(1u)][uint(3u)];
    int _e133 = local[2u];
    uint _e135[2] = output_;
    local_9 = _e135;
    uint _e140 = local_9[1];
    local_9[1] = (_e140 + base);
    uint _e144 = local_9[0];
    local_10 = uint(_e144);
    uint _e148 = local_9[1];
    _group_0_binding_1_cs[uint(_e148)][uint(1)] = (_e132 + _e133);
    uint _e152 = cursor;
    uint _e154[2] = output_;
    local_11 = _e154;
    uint _e162 = local_11[1];
    local_11[1] = (_e162 + uint((base + 1u)));
    uint _e166 = local_11[0];
    local_12 = uint(_e166);
    uint _e170 = local_11[1];
    _group_0_binding_1_cs[uint(_e170)][uint(0)] = int(_e152);
    uint _e174 = subscript;
    uint _e177[2] = output_;
    local_13 = _e177;
    uint _e185 = local_13[1];
    local_13[1] = (_e185 + uint((base + 1u)));
    uint _e189 = local_13[0];
    local_14 = uint(_e189);
    uint _e193 = local_13[1];
    _group_0_binding_1_cs[uint(_e193)][uint(1)] = (observed + int(_e174));
}

