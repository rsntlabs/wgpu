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
    uvec3 threadIdx_1 = gl_LocalInvocationID;
    uvec3 blockIdx_1 = gl_WorkGroupID;
    uint output_2[2] = uint[2](0u, 0u);
    uint input_2[2] = uint[2](0u, 0u);
    uint output_3[2] = uint[2](0u, 0u);
    uint input_3[2] = uint[2](0u, 0u);
    uint count_1 = 0u;
    uint block_size_1 = 0u;
    uint local_index_1 = 0u;
    uint index_1 = 0u;
    uint offset_1 = 0u;
    uint local_16 = 0u;
    uint local_17 = 0u;
    uint local_18 = 0u;
    uint local_19 = 0u;
    uint local_20 = 0u;
    uint local_21 = 0u;
    uint local_22[2] = uint[2](0u, 0u);
    uint local_23 = 0u;
    uint local_24[2] = uint[2](0u, 0u);
    uint local_25 = 0u;
    uint local_26[2] = uint[2](0u, 0u);
    uint local_27 = 0u;
    uint local_28[2] = uint[2](0u, 0u);
    uint local_29 = 0u;
    uint local_30[2] = uint[2](0u, 0u);
    uint local_31 = 0u;
    output_2 = uint[2](0u, 0u);
    output_2[0] = 2u;
    output_2[1] = 0u;
    input_2 = uint[2](0u, 0u);
    input_2[0] = 3u;
    input_2[1] = 0u;
    uint count_4 = _group_0_binding_2_cs.value;
    threadIdx_2 = threadIdx_1;
    blockIdx_2 = blockIdx_1;
    uint _e20[2] = output_2;
    uint _e22[2] = input_2;
    count_1 = 0u;
    block_size_1 = 0u;
    local_index_1 = 0u;
    index_1 = 0u;
    offset_1 = 0u;
    local_16 = 0u;
    local_17 = 0u;
    local_18 = 0u;
    local_19 = 0u;
    local_20 = 0u;
    local_21 = 0u;
    output_3 = _e20;
    input_3 = _e22;
    count_1 = count_4;
    block_size_1 = ((2u * 3u) * 2u);
    uvec3 _e55 = threadIdx_2;
    uvec3 _e58 = threadIdx_2;
    uvec3 _e61 = threadIdx_2;
    local_index_1 = (_e55.x + (2u * (_e58.y + (3u * _e61.z))));
    uvec3 _e71 = blockIdx_2;
    uint _e73 = block_size_1;
    uint _e75 = local_index_1;
    index_1 = ((_e71.x * _e73) + _e75);
    uint _e78 = index_1;
    uint _e79 = count_1;
    if ((_e78 < _e79)) {
        uint _e81 = index_1;
        offset_1 = (_e81 * 4u);
        uint _e86[2] = input_3;
        uint _e87 = index_1;
        local_17 = _e87;
        local_22 = _e86;
        uint _e90 = local_17;
        uint _e92 = local_22[1];
        local_22[1] = (_e92 + _e90);
        uint _e96 = local_22[0];
        local_23 = uint(_e96);
        uint _e100 = local_22[1];
        uint _e104 = _group_0_binding_1_cs[uint(_e100)];
        local_21 = _e104;
        uint _e106 = local_21;
        uint _e107 = shifted_7u(_e106);
        uint _e109[2] = output_3;
        uint _e110 = offset_1;
        local_16 = _e110;
        local_24 = _e109;
        uint _e113 = local_16;
        uint _e115 = local_24[1];
        local_24[1] = (_e115 + _e113);
        uint _e119 = local_24[0];
        local_25 = uint(_e119);
        uint _e123 = local_24[1];
        _group_0_binding_0_cs[uint(_e123)] = _e107;
        uint _e127 = block_size_1;
        uint _e128[2] = output_3;
        uint _e129 = offset_1;
        local_18 = uint((_e129 + 1u));
        local_26 = _e128;
        uint _e135 = local_18;
        uint _e137 = local_26[1];
        local_26[1] = (_e137 + _e135);
        uint _e141 = local_26[0];
        local_27 = uint(_e141);
        uint _e145 = local_26[1];
        _group_0_binding_0_cs[uint(_e145)] = _e127;
        uint _e148 = local_index_1;
        uint _e149[2] = output_3;
        uint _e150 = offset_1;
        local_19 = uint((_e150 + 2u));
        local_28 = _e149;
        uint _e156 = local_19;
        uint _e158 = local_28[1];
        local_28[1] = (_e158 + _e156);
        uint _e162 = local_28[0];
        local_29 = uint(_e162);
        uint _e166 = local_28[1];
        _group_0_binding_0_cs[uint(_e166)] = _e148;
        uvec3 _e170 = blockIdx_2;
        uint _e172[2] = output_3;
        uint _e173 = offset_1;
        local_20 = uint((_e173 + 3u));
        local_30 = _e172;
        uint _e179 = local_20;
        uint _e181 = local_30[1];
        local_30[1] = (_e181 + _e179);
        uint _e185 = local_30[0];
        local_31 = uint(_e185);
        uint _e189 = local_30[1];
        _group_0_binding_0_cs[uint(_e189)] = _e170.x;
    }
}

