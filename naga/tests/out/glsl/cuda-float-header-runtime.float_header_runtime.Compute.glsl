#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct type_4 {
    uint value;
};
layout(std430) readonly buffer type_3_block_0Compute { uint _group_0_binding_0_cs[]; };

layout(std430) buffer type_3_block_1Compute { uint _group_0_binding_1_cs[]; };

layout(std140) uniform type_4_block_2Compute { type_4 _group_0_binding_2_cs; };


uint float_limit_kind(int value) {
    return 1u;
}

uint float_limit_kind_1(float value_1) {
    return 2u;
}

void main() {
    uvec3 blockIdx = gl_WorkGroupID;
    uvec3 threadIdx = gl_LocalInvocationID;
    uint local = 0u;
    uint local_1 = 0u;
    uint local_2 = 0u;
    uint local_3 = 0u;
    uint local_4 = 0u;
    uint local_5 = 0u;
    uint local_6 = 0u;
    uint local_7 = 0u;
    uint local_8 = 0u;
    uint local_9 = 0u;
    uint local_10 = 0u;
    uint count_1 = _group_0_binding_2_cs.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    uint base = (4u + (lane * 16u));
    _group_0_binding_1_cs[base] = floatBitsToUint(3.4028235e38);
    local = uint((base + 1u));
    uint _e25 = local;
    _group_0_binding_1_cs[_e25] = floatBitsToUint(1.1754944e-38);
    local_1 = uint((base + 2u));
    uint _e33 = local_1;
    _group_0_binding_1_cs[_e33] = floatBitsToUint(1.1920929e-7);
    local_2 = uint((base + 3u));
    uint _e41 = local_2;
    _group_0_binding_1_cs[_e41] = uint(2);
    local_3 = uint((base + 4u));
    uint _e49 = local_3;
    _group_0_binding_1_cs[_e49] = uint(24);
    local_4 = uint((base + 5u));
    uint _e57 = local_4;
    _group_0_binding_1_cs[_e57] = uint(6);
    local_5 = uint((base + 6u));
    uint _e65 = local_5;
    _group_0_binding_1_cs[_e65] = uint(9);
    local_6 = uint((base + 7u));
    uint _e74 = local_6;
    _group_0_binding_1_cs[_e74] = uint(-(125));
    local_7 = uint((base + 8u));
    uint _e82 = local_7;
    _group_0_binding_1_cs[_e82] = uint(128);
    uint _e86 = float_limit_kind(-(125));
    local_8 = uint((base + 9u));
    uint _e91 = local_8;
    _group_0_binding_1_cs[_e91] = _e86;
    uint _e94 = float_limit_kind_1(1e-45);
    local_9 = uint((base + 10u));
    uint _e99 = local_9;
    _group_0_binding_1_cs[_e99] = _e94;
    uint _e103 = _group_0_binding_0_cs[lane];
    local_10 = uint((base + 11u));
    uint _e112 = local_10;
    _group_0_binding_1_cs[_e112] = uint((uintBitsToFloat(_e103) >= 1.1754944e-38));
}

