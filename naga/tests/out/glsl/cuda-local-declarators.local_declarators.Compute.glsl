#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 64, local_size_y = 1, local_size_z = 1) in;

struct type_3 {
    uint value;
};
layout(std430) buffer type_1_block_0Compute { int _group_0_binding_0_cs[]; };

layout(std430) readonly buffer type_1_block_1Compute { int _group_0_binding_1_cs[]; };

layout(std140) uniform type_3_block_2Compute { type_3 _group_0_binding_2_cs; };


int cached_type(int value_1) {
    int next = (value_1 + 1);
    int result = (next * 2);
    return result;
}

int pair_add(int left, int right) {
    return (left + right);
}

void main() {
    uvec3 blockIdx = gl_WorkGroupID;
    uvec3 threadIdx = gl_LocalInvocationID;
    uint base = 0u;
    int value = 0;
    int first = 0;
    int second = 0;
    int third = 0;
    int omitted = 0;
    int initialized = 0;
    int final = 0;
    int fixed_ = 0;
    int fixed_next = 0;
    int alias_first = 0;
    int alias_next = 0;
    bool positive = false;
    bool same = false;
    bool local = false;
    float low = 0.0;
    float high = 0.0;
    uint start = 0u;
    uint finish = 0u;
    int outside = 0;
    int outside_1 = 0;
    int derived = 0;
    int total = 0;
    int iteration = 0;
    int seed = 0;
    int term = 0;
    int copied = 0;
    int from_call = 0;
    int from_prior = 0;
    uint n_1 = _group_0_binding_2_cs.value;
    uint i = ((blockIdx.x * 64u) + threadIdx.x);
    if ((i < n_1)) {
        base = (i * 12u);
        int _e16 = _group_0_binding_1_cs[i];
        value = _e16;
        int _e18 = value;
        value = (_e18 + 1);
        first = _e18;
        int _e22 = value;
        value = (_e22 + 1);
        second = _e22;
        int _e26 = value;
        third = _e26;
        int _e28 = first;
        int _e31 = second;
        int _e35 = third;
        uint _e37 = base;
        _group_0_binding_0_cs[_e37] = (((_e28 * 100) + (_e31 * 10)) + _e35);
        int _e40 = value;
        uint _e41 = base;
        _group_0_binding_0_cs[uint((_e41 + 1u))] = _e40;
        int _e46 = value;
        initialized = (_e46 + 3);
        int _e50 = initialized;
        omitted = (_e50 + 2);
        int _e54 = omitted;
        int _e55 = initialized;
        final = (_e54 + _e55);
        int _e58 = final;
        uint _e59 = base;
        _group_0_binding_0_cs[uint((_e59 + 2u))] = _e58;
        int _e64 = value;
        fixed_ = (_e64 + 1);
        int _e68 = fixed_;
        fixed_next = (_e68 + 2);
        int _e72 = fixed_next;
        uint _e73 = base;
        _group_0_binding_0_cs[uint((_e73 + 3u))] = _e72;
        int _e78 = value;
        alias_first = (_e78 + 4);
        int _e82 = alias_first;
        alias_next = (_e82 + 1);
        int _e86 = alias_next;
        uint _e87 = base;
        _group_0_binding_0_cs[uint((_e87 + 4u))] = _e86;
        int _e92 = value;
        positive = (_e92 > 0);
        bool _e96 = positive;
        local = _e96;
        if (_e96) {
            int _e99 = _group_0_binding_1_cs[i];
            int _e102 = value;
            local = (_e102 == (_e99 + 2));
        }
        bool _e104 = local;
        same = _e104;
        bool _e106 = same;
        uint _e107 = base;
        _group_0_binding_0_cs[uint((_e107 + 5u))] = int(_e106);
        int _e113 = value;
        low = (float(_e113) * 0.5);
        float _e118 = low;
        high = (_e118 + 1.5);
        float _e122 = high;
        uint _e126 = base;
        _group_0_binding_0_cs[uint((_e126 + 6u))] = int((_e122 * 2.0));
        start = (i - 5u * (i / 5u));
        uint _e134 = start;
        finish = (_e134 + 3u);
        uint _e138 = finish;
        uint _e139 = base;
        _group_0_binding_0_cs[uint((_e139 + 7u))] = int(_e138);
        int _e145 = value;
        int _e146 = cached_type(_e145);
        uint _e147 = base;
        _group_0_binding_0_cs[uint((_e147 + 8u))] = _e146;
        int _e152 = value;
        outside = _e152;
        {
            int _e154 = value;
            outside_1 = (_e154 + 5);
            int _e158 = outside_1;
            derived = (_e158 + 2);
            int _e162 = derived;
            uint _e163 = base;
            _group_0_binding_0_cs[uint((_e163 + 9u))] = _e162;
        }
        total = 0;
        {
            iteration = 0;
            int _e172 = value;
            seed = _e172;
            bool loop_init = true;
            while(true) {
                if (!loop_init) {
                    int _e189 = iteration;
                    iteration = (_e189 + 1);
                }
                loop_init = false;
                int _e174 = iteration;
                if ((_e174 < 4)) {
                } else {
                    break;
                }
                int _e177 = iteration;
                if ((_e177 == 1)) {
                    continue;
                }
                int _e180 = seed;
                int _e181 = iteration;
                term = (_e180 + _e181);
                int _e184 = term;
                copied = _e184;
                int _e186 = copied;
                int _e187 = total;
                total = (_e187 + _e186);
            }
        }
        int _e192 = total;
        uint _e193 = base;
        _group_0_binding_0_cs[uint((_e193 + 10u))] = _e192;
        int _e198 = value;
        int _e200 = pair_add(_e198, 2);
        from_call = _e200;
        int _e202 = from_call;
        int _e204 = pair_add(_e202, 3);
        from_prior = _e204;
        int _e206 = from_prior;
        int _e207 = outside;
        uint _e209 = base;
        _group_0_binding_0_cs[uint((_e209 + 11u))] = (_e206 + _e207);
    }
}

