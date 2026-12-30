#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 64, local_size_y = 1, local_size_z = 1) in;

struct type_5 {
    uint value;
};
layout(std430) buffer type_4_block_0Compute { int _group_0_binding_0_cs[]; };

layout(std430) readonly buffer type_4_block_1Compute { int _group_0_binding_1_cs[]; };

layout(std140) uniform type_5_block_2Compute { type_5 _group_0_binding_2_cs; };


int select_value(int value_1, bool choose_first) {
    int result = 0;
    if (choose_first) {
        result = (value_1 + 3);
    } else {
        result = (value_1 - 2);
    }
    int _e9 = result;
    return _e9;
}

float scaled(float value_2) {
    float result_1 = ((value_2 * 2.0) + 4.0);
    return result_1;
}

uint accumulate(uint limit) {
    uint sum = 0u;
    uint i = 0u;
    uint term = 0u;
    sum = 0u;
    {
        i = 0u;
        bool loop_init = true;
        while(true) {
            if (!loop_init) {
                uint _e24 = i;
                i = (_e24 + uint(1));
            }
            loop_init = false;
            uint _e5 = i;
            if ((_e5 < limit)) {
            } else {
                break;
            }
            uint _e7 = i;
            if (((_e7 - 2u * (_e7 / 2u)) == 0u)) {
                uint _e12 = i;
                term = (_e12 + 1u);
            } else {
                uint _e16 = i;
                term = (_e16 * 2u);
            }
            uint _e21 = term;
            uint _e22 = sum;
            sum = (_e22 + _e21);
        }
    }
    uint _e28 = sum;
    return _e28;
}

void main() {
    uvec3 blockIdx = gl_WorkGroupID;
    uvec3 threadIdx = gl_LocalInvocationID;
    uint base = 0u;
    int value = 0;
    int chosen = 0;
    float weighted = 0.0;
    bool negative = false;
    uint magnitude = 0u;
    int total = 0;
    int iteration = 0;
    int copied = 0;
    int descending = 0;
    int iteration_1 = 0;
    int staged = 0;
    int remaining = 0;
    int partial = 0;
    int next = 0;
    int shadow = 0;
    int shadow_1 = 0;
    uint n_1 = _group_0_binding_2_cs.value;
    uint i_1 = ((blockIdx.x * 64u) + threadIdx.x);
    if ((i_1 < n_1)) {
        base = (i_1 * 12u);
        int _e16 = _group_0_binding_1_cs[i_1];
        value = _e16;
        if (((i_1 - 2u * (i_1 / 2u)) == 0u)) {
            int _e22 = value;
            chosen = (_e22 + 7);
        } else {
            int _e26 = value;
            chosen = (_e26 - 4);
        }
        int _e31 = chosen;
        uint _e32 = base;
        _group_0_binding_0_cs[_e32] = _e31;
        int _e35 = value;
        int _e40 = select_value(_e35, ((i_1 - 3u * (i_1 / 3u)) == 0u));
        uint _e41 = base;
        _group_0_binding_0_cs[uint((_e41 + 1u))] = _e40;
        int _e46 = value;
        weighted = ((float(_e46) * 1.5) + 2.0);
        float _e53 = weighted;
        uint _e55 = base;
        _group_0_binding_0_cs[uint((_e55 + 2u))] = int(_e53);
        int _e60 = value;
        negative = (_e60 < 0);
        bool _e64 = negative;
        uint _e65 = base;
        _group_0_binding_0_cs[uint((_e65 + 3u))] = int(_e64);
        int _e71 = value;
        magnitude = uint((_e71 + 5));
        uint _e76 = magnitude;
        uint _e79 = base;
        _group_0_binding_0_cs[uint((_e79 + 4u))] = int((_e76 * 3u));
        uint _e87 = accumulate((i_1 - 5u * (i_1 / 5u)));
        uint _e88 = base;
        _group_0_binding_0_cs[uint((_e88 + 5u))] = int(_e87);
        total = 0;
        {
            iteration = 0;
            bool loop_init_1 = true;
            while(true) {
                if (!loop_init_1) {
                    int _e108 = iteration;
                    iteration = (_e108 + 1);
                }
                loop_init_1 = false;
                int _e98 = iteration;
                if ((_e98 < 3)) {
                } else {
                    break;
                }
                int _e101 = value;
                int _e102 = iteration;
                copied = (_e101 + _e102);
                int _e105 = copied;
                int _e106 = total;
                total = (_e106 + _e105);
            }
        }
        int _e111 = total;
        uint _e112 = base;
        _group_0_binding_0_cs[uint((_e112 + 6u))] = _e111;
        descending = 0;
        iteration_1 = 0;
        {
            bool loop_init_2 = true;
            while(true) {
                if (!loop_init_2) {
                    int _e131 = iteration_1;
                    iteration_1 = (_e131 + 1);
                }
                loop_init_2 = false;
                int _e121 = iteration_1;
                if ((_e121 < 3)) {
                } else {
                    break;
                }
                int _e124 = value;
                int _e125 = iteration_1;
                staged = (_e124 - _e125);
                int _e128 = staged;
                int _e129 = descending;
                descending = (_e129 + _e128);
            }
        }
        int _e134 = descending;
        uint _e135 = base;
        _group_0_binding_0_cs[uint((_e135 + 7u))] = _e134;
        remaining = 2;
        int _e142 = value;
        partial = _e142;
        while(true) {
            int _e144 = remaining;
            if ((_e144 > 0)) {
            } else {
                break;
            }
            {
                int _e147 = partial;
                int _e148 = remaining;
                next = (_e147 + _e148);
                int _e151 = next;
                partial = _e151;
                int _e152 = remaining;
                remaining = (_e152 - 1);
            }
        }
        int _e155 = partial;
        uint _e156 = base;
        _group_0_binding_0_cs[uint((_e156 + 8u))] = _e155;
        int _e161 = value;
        shadow = _e161;
        {
            int _e163 = value;
            shadow_1 = (_e163 + 10);
            int _e167 = shadow_1;
            uint _e168 = base;
            _group_0_binding_0_cs[uint((_e168 + 9u))] = _e167;
        }
        int _e173 = shadow;
        uint _e174 = base;
        _group_0_binding_0_cs[uint((_e174 + 10u))] = _e173;
        int _e179 = value;
        float _e181 = scaled(float(_e179));
        uint _e182 = base;
        _group_0_binding_0_cs[uint((_e182 + 11u))] = int(_e181);
    }
}

