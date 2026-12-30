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

layout(std430) readonly buffer type_16_block_0Compute { float _group_0_binding_0_cs[][5][4][3]; };

layout(std430) buffer type_17_block_1Compute { float _group_0_binding_1_cs[][2]; };

layout(std140) uniform type_14_block_2Compute { type_14 _group_0_binding_2_cs; };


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
    bytes_1 = 240u;
    slice_bytes_1 = 48u;
    outer_1 = 5u;
    inner_1 = 4u;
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
    float _e80 = _group_0_binding_0_cs[uint(_e73)][uint((_e52 - 1u))][uint((_e56 - 1u))][uint(2)];
    uint _e82[2] = output_1;
    local_14 = _e82;
    uint _e87 = local_14[1];
    local_14[1] = (_e87 + base);
    uint _e91 = local_14[0];
    local_15 = uint(_e91);
    uint _e95 = local_14[1];
    _group_0_binding_1_cs[uint(_e95)][uint(0)] = _e80;
    uint _e100 = cursor_1;
    uint _e102[2] = output_1;
    local_16 = _e102;
    uint _e107 = local_16[1];
    local_16[1] = (_e107 + base);
    uint _e111 = local_16[0];
    local_17 = uint(_e111);
    uint _e115 = local_16[1];
    _group_0_binding_1_cs[uint(_e115)][uint(1)] = float(_e100);
    uint _e119 = bytes_1;
    uint _e121[2] = output_1;
    local_18 = _e121;
    uint _e129 = local_18[1];
    local_18[1] = (_e129 + uint((base + 1u)));
    uint _e133 = local_18[0];
    local_19 = uint(_e133);
    uint _e137 = local_18[1];
    _group_0_binding_1_cs[uint(_e137)][uint(0)] = float(_e119);
    uint _e141 = slice_bytes_1;
    uint _e143[2] = output_1;
    local_20 = _e143;
    uint _e151 = local_20[1];
    local_20[1] = (_e151 + uint((base + 1u)));
    uint _e155 = local_20[0];
    local_21 = uint(_e155);
    uint _e159 = local_20[1];
    _group_0_binding_1_cs[uint(_e159)][uint(1)] = float(_e141);
}

