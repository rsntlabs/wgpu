#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct type_3 {
    uint value;
};
layout(std140) uniform type_3_block_0Compute { type_3 _group_0_binding_0_cs; };

layout(std140) uniform type_3_block_1Compute { type_3 _group_0_binding_1_cs; };

layout(std430) buffer type_4_block_2Compute { uint _group_0_binding_2_cs[]; };


int flag_overload(bool value) {
    int local_1 = 0;
    if (value) {
        local_1 = 31;
    } else {
        local_1 = 17;
    }
    int _e6 = local_1;
    return _e6;
}

void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    bool enabled = false;
    int local = 0;
    uint _e3 = _group_0_binding_0_cs.value;
    enabled = ((_e3 & 255u) != 0u);
    uint _e11 = _group_0_binding_1_cs.value;
    bool frozen_1 = ((_e11 & 255u) != 0u);
    uint index = (4u + (threadIdx.x * 8u));
    bool original = enabled;
    bool _e22 = enabled;
    _group_0_binding_2_cs[index] = uint(_e22);
    bool _e26 = enabled;
    int _e27 = flag_overload(_e26);
    _group_0_binding_2_cs[uint((index + 1u))] = uint(_e27);
    bool _e33 = enabled;
    enabled = !(_e33);
    bool _e35 = enabled;
    _group_0_binding_2_cs[uint((index + 2u))] = uint(_e35);
    bool _e41 = enabled;
    int _e42 = flag_overload(_e41);
    _group_0_binding_2_cs[uint((index + 3u))] = uint(_e42);
    _group_0_binding_2_cs[uint((index + 4u))] = uint(frozen_1);
    local = 0;
    if (frozen_1) {
        local = 7;
    } else {
        local = 9;
    }
    int _e60 = local;
    _group_0_binding_2_cs[uint((index + 5u))] = uint(_e60);
    int _e66 = flag_overload(original);
    _group_0_binding_2_cs[uint((index + 6u))] = uint(_e66);
    bool _e72 = enabled;
    _group_0_binding_2_cs[uint((index + 7u))] = uint((int(_e72) != int(frozen_1)));
}

