#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct type_14 {
    uint value;
};
const int Padding = 2;
const bool Enabled = true;
const uint Fallback = 1u;

layout(std430) readonly buffer type_12_block_0Compute { int _group_0_binding_0_cs[][2][1][3]; };

layout(std430) buffer type_13_block_1Compute { int _group_0_binding_1_cs[][2]; };

layout(std140) uniform type_14_block_2Compute { type_14 _group_0_binding_2_cs; };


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
    bytes = 24u;
    slice_bytes = 12u;
    outer = 2u;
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
    uint _e82[2] = output_;
    local_3 = _e82;
    uint _e87 = local_3[1];
    local_3[1] = (_e87 + base);
    uint _e91 = local_3[0];
    local_4 = uint(_e91);
    uint _e95 = local_3[1];
    _group_0_binding_1_cs[uint(_e95)][uint(0)] = _e80;
    uint _e100 = cursor;
    uint _e102[2] = output_;
    local_5 = _e102;
    uint _e107 = local_5[1];
    local_5[1] = (_e107 + base);
    uint _e111 = local_5[0];
    local_6 = uint(_e111);
    uint _e115 = local_5[1];
    _group_0_binding_1_cs[uint(_e115)][uint(1)] = int(_e100);
    uint _e119 = bytes;
    uint _e121[2] = output_;
    local_7 = _e121;
    uint _e129 = local_7[1];
    local_7[1] = (_e129 + uint((base + 1u)));
    uint _e133 = local_7[0];
    local_8 = uint(_e133);
    uint _e137 = local_7[1];
    _group_0_binding_1_cs[uint(_e137)][uint(0)] = int(_e119);
    uint _e141 = slice_bytes;
    uint _e143[2] = output_;
    local_9 = _e143;
    uint _e151 = local_9[1];
    local_9[1] = (_e151 + uint((base + 1u)));
    uint _e155 = local_9[0];
    local_10 = uint(_e155);
    uint _e159 = local_9[1];
    _group_0_binding_1_cs[uint(_e159)][uint(1)] = int(_e141);
}

