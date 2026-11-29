#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct type_4 {
    uint value;
};
layout(std430) readonly buffer type_2_block_0Compute { int _group_0_binding_0_cs[]; };

layout(std430) buffer type_3_block_1Compute { uint _group_0_binding_1_cs[]; };

layout(std140) uniform type_4_block_2Compute { type_4 _group_0_binding_2_cs; };


int maximum(int a, int b, int c) {
    return max(max(max(a, b), c), 0);
}

int minimum(int a_1, int b_1, int c_1) {
    return max(min(min(a_1, b_1), c_1), 0);
}

void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    uvec3 blockIdx = gl_WorkGroupID;
    uint local = 0u;
    uint local_1 = 0u;
    uint local_2 = 0u;
    uint local_3 = 0u;
    uint local_4 = 0u;
    uint local_5 = 0u;
    uint counter = 0u;
    uint local_6 = 0u;
    int local_7 = 0;
    int local_8 = 0;
    int local_9 = 0;
    uint local_10 = 0u;
    uint local_11 = 0u;
    int local_12 = 0;
    int local_13 = 0;
    int local_14 = 0;
    uint local_15 = 0u;
    uint cursor = 0u;
    uint local_16 = 0u;
    uint local_17 = 0u;
    uint local_18 = 0u;
    uint local_19 = 0u;
    bool local_20 = false;
    uint count_1 = _group_0_binding_2_cs.value;
    uint index = (threadIdx.x + (blockIdx.x * 4u));
    if ((index >= count_1)) {
        return;
    }
    uint base = (4u + (index * 12u));
    local = uint((index * 3u));
    uint _e19 = local;
    int a_2 = _group_0_binding_0_cs[_e19];
    local_1 = uint(((index * 3u) + 1u));
    uint _e29 = local_1;
    int b_2 = _group_0_binding_0_cs[_e29];
    local_2 = uint(((index * 3u) + 2u));
    uint _e38 = local_2;
    int c_2 = _group_0_binding_0_cs[_e38];
    _group_0_binding_1_cs[base] = uint(max(max(max(a_2, b_2), c_2), 0));
    local_3 = uint((base + 1u));
    uint _e57 = local_3;
    _group_0_binding_1_cs[_e57] = uint(max(min(min(a_2, b_2), c_2), 0));
    int _e59 = maximum(a_2, b_2, c_2);
    local_4 = uint((base + 2u));
    uint _e65 = local_4;
    _group_0_binding_1_cs[_e65] = uint(_e59);
    int _e67 = minimum(a_2, b_2, c_2);
    local_5 = uint((base + 3u));
    uint _e73 = local_5;
    _group_0_binding_1_cs[_e73] = uint(_e67);
    counter = 0u;
    uint _e77 = counter;
    counter = (_e77 + uint(1));
    local_7 = ((int(_e77) * 3) + 1);
    int _e87 = local_7;
    uint _e88 = counter;
    counter = (_e88 + uint(1));
    local_8 = (10 - (int(_e88) * 2));
    int _e98 = local_8;
    uint _e99 = counter;
    counter = (_e99 + uint(1));
    local_9 = ((int(_e99) * 5) + 2);
    int _e109 = local_9;
    local_6 = uint((base + 4u));
    uint _e119 = local_6;
    _group_0_binding_1_cs[_e119] = uint(max(max(max(_e87, _e98), _e109), 0));
    uint _e121 = counter;
    local_10 = uint((base + 6u));
    uint _e126 = local_10;
    _group_0_binding_1_cs[_e126] = _e121;
    counter = 0u;
    uint _e129 = counter;
    counter = (_e129 + uint(1));
    local_12 = ((int(_e129) * 3) + 1);
    int _e139 = local_12;
    uint _e140 = counter;
    counter = (_e140 + uint(1));
    local_13 = (10 - (int(_e140) * 2));
    int _e150 = local_13;
    uint _e151 = counter;
    counter = (_e151 + uint(1));
    local_14 = ((int(_e151) * 5) + 2);
    int _e161 = local_14;
    local_11 = uint((base + 5u));
    uint _e171 = local_11;
    _group_0_binding_1_cs[_e171] = uint(max(min(min(_e139, _e150), _e161), 0));
    uint _e173 = counter;
    local_15 = uint((base + 7u));
    uint _e178 = local_15;
    _group_0_binding_1_cs[_e178] = _e173;
    cursor = (index * 3u);
    uint _e183 = cursor;
    cursor = (_e183 + uint(1));
    int _e188 = _group_0_binding_0_cs[_e183];
    uint _e189 = cursor;
    cursor = (_e189 + uint(1));
    int _e194 = _group_0_binding_0_cs[_e189];
    uint _e195 = cursor;
    cursor = (_e195 + uint(1));
    int _e200 = _group_0_binding_0_cs[_e195];
    local_16 = uint((base + 8u));
    uint _e210 = local_16;
    _group_0_binding_1_cs[_e210] = uint(max(max(max(_e188, _e194), _e200), 0));
    cursor = (index * 3u);
    uint _e214 = cursor;
    cursor = (_e214 + uint(1));
    int _e219 = _group_0_binding_0_cs[_e214];
    uint _e220 = cursor;
    cursor = (_e220 + uint(1));
    int _e225 = _group_0_binding_0_cs[_e220];
    uint _e226 = cursor;
    cursor = (_e226 + uint(1));
    int _e231 = _group_0_binding_0_cs[_e226];
    local_17 = uint((base + 9u));
    uint _e241 = local_17;
    _group_0_binding_1_cs[_e241] = uint(max(min(min(_e219, _e225), _e231), 0));
    uint _e243 = cursor;
    local_18 = uint((base + 10u));
    uint _e248 = local_18;
    _group_0_binding_1_cs[_e248] = _e243;
    bool _e259 = (max(min(min(-(1), 3), 7), 0) == 0);
    local_20 = _e259;
    if (_e259) {
        local_20 = (max(max(max(-(1), 3), 7), 0) == 7);
    }
    bool _e271 = local_20;
    local_19 = uint((base + 11u));
    uint _e277 = local_19;
    _group_0_binding_1_cs[_e277] = uint(_e271);
}

