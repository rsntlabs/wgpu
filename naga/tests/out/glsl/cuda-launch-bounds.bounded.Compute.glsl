#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 2, local_size_y = 3, local_size_z = 2) in;

struct type_3 {
    uint value;
};
uvec3 threadIdx_2 = uvec3(0u);

uvec3 blockIdx_2 = uvec3(0u);

layout(std430) buffer type_2_block_0Compute { uint _group_0_binding_0_cs[]; };

layout(std430) readonly buffer type_2_block_1Compute { uint _group_0_binding_1_cs[]; };

layout(std140) uniform type_3_block_2Compute { type_3 _group_0_binding_2_cs; };


uint shifted_7u(uint value) {
    return ((value * 3u) + 7u);
}

void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    uvec3 blockIdx = gl_WorkGroupID;
    uint output_[2] = uint[2](0u, 0u);
    uint input_[2] = uint[2](0u, 0u);
    uint output_1[2] = uint[2](0u, 0u);
    uint input_1[2] = uint[2](0u, 0u);
    uint count = 0u;
    uint block_size = 0u;
    uint local_index = 0u;
    uint index = 0u;
    uint offset = 0u;
    uint local = 0u;
    uint local_1 = 0u;
    uint local_2 = 0u;
    uint local_3 = 0u;
    uint local_4 = 0u;
    uint local_5 = 0u;
    uint local_6[2] = uint[2](0u, 0u);
    uint local_7 = 0u;
    uint local_8[2] = uint[2](0u, 0u);
    uint local_9 = 0u;
    uint local_10[2] = uint[2](0u, 0u);
    uint local_11 = 0u;
    uint local_12[2] = uint[2](0u, 0u);
    uint local_13 = 0u;
    uint local_14[2] = uint[2](0u, 0u);
    uint local_15 = 0u;
    output_ = uint[2](0u, 0u);
    output_[0] = 2u;
    output_[1] = 0u;
    input_ = uint[2](0u, 0u);
    input_[0] = 3u;
    input_[1] = 0u;
    uint count_4 = _group_0_binding_2_cs.value;
    threadIdx_2 = threadIdx;
    blockIdx_2 = blockIdx;
    uint _e20[2] = output_;
    uint _e22[2] = input_;
    count = 0u;
    block_size = 0u;
    local_index = 0u;
    index = 0u;
    offset = 0u;
    local = 0u;
    local_1 = 0u;
    local_2 = 0u;
    local_3 = 0u;
    local_4 = 0u;
    local_5 = 0u;
    output_1 = _e20;
    input_1 = _e22;
    count = count_4;
    block_size = ((2u * 3u) * 2u);
    uvec3 _e55 = threadIdx_2;
    uvec3 _e58 = threadIdx_2;
    uvec3 _e61 = threadIdx_2;
    local_index = (_e55.x + (2u * (_e58.y + (3u * _e61.z))));
    uvec3 _e71 = blockIdx_2;
    uint _e73 = block_size;
    uint _e75 = local_index;
    index = ((_e71.x * _e73) + _e75);
    uint _e78 = index;
    uint _e79 = count;
    if ((_e78 < _e79)) {
        uint _e81 = index;
        offset = (_e81 * 4u);
        uint _e86[2] = input_1;
        uint _e87 = index;
        local_1 = _e87;
        local_6 = _e86;
        uint _e90 = local_1;
        uint _e92 = local_6[1];
        local_6[1] = (_e92 + _e90);
        uint _e96 = local_6[0];
        local_7 = uint(_e96);
        uint _e100 = local_6[1];
        uint _e104 = _group_0_binding_1_cs[uint(_e100)];
        local_5 = _e104;
        uint _e106 = local_5;
        uint _e107 = shifted_7u(_e106);
        uint _e109[2] = output_1;
        uint _e110 = offset;
        local = _e110;
        local_8 = _e109;
        uint _e113 = local;
        uint _e115 = local_8[1];
        local_8[1] = (_e115 + _e113);
        uint _e119 = local_8[0];
        local_9 = uint(_e119);
        uint _e123 = local_8[1];
        _group_0_binding_0_cs[uint(_e123)] = _e107;
        uint _e127 = block_size;
        uint _e128[2] = output_1;
        uint _e129 = offset;
        local_2 = uint((_e129 + 1u));
        local_10 = _e128;
        uint _e135 = local_2;
        uint _e137 = local_10[1];
        local_10[1] = (_e137 + _e135);
        uint _e141 = local_10[0];
        local_11 = uint(_e141);
        uint _e145 = local_10[1];
        _group_0_binding_0_cs[uint(_e145)] = _e127;
        uint _e148 = local_index;
        uint _e149[2] = output_1;
        uint _e150 = offset;
        local_3 = uint((_e150 + 2u));
        local_12 = _e149;
        uint _e156 = local_3;
        uint _e158 = local_12[1];
        local_12[1] = (_e158 + _e156);
        uint _e162 = local_12[0];
        local_13 = uint(_e162);
        uint _e166 = local_12[1];
        _group_0_binding_0_cs[uint(_e166)] = _e148;
        uvec3 _e170 = blockIdx_2;
        uint _e172[2] = output_1;
        uint _e173 = offset;
        local_4 = uint((_e173 + 3u));
        local_14 = _e172;
        uint _e179 = local_4;
        uint _e181 = local_14[1];
        local_14[1] = (_e181 + _e179);
        uint _e185 = local_14[0];
        local_15 = uint(_e185);
        uint _e189 = local_14[1];
        _group_0_binding_0_cs[uint(_e189)] = _e170.x;
    }
}

