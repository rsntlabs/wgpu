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


void consume(int value_1) {
    if ((value_1 < 0)) {
        return;
    } else {
        return;
    }
}

int pair_add(int left_1, int right_1) {
    return (left_1 + right_1);
}

void main() {
    uvec3 blockIdx = gl_WorkGroupID;
    uvec3 threadIdx = gl_LocalInvocationID;
    uint base = 0u;
    int value = 0;
    bool choose = false;
    int x = 0;
    int sequenced = 0;
    int target = 0;
    int rhs = 0;
    int middle = 0;
    int selected = 0;
    int local = 0;
    int left = 0;
    int right = 0;
    int identity = 0;
    uint position = 0u;
    int effect = 0;
    int total = 0;
    int iteration = 0;
    int current = 0;
    int ticks = 0;
    int passes = 0;
    int argument = 0;
    int first = 0;
    int second = 0;
    uint n_1 = _group_0_binding_2_cs.value;
    uint i = ((blockIdx.x * 64u) + threadIdx.x);
    if ((i < n_1)) {
        base = (i * 12u);
        int _e16 = _group_0_binding_1_cs[i];
        value = _e16;
        choose = ((i - 2u * (i / 2u)) == 0u);
        int _e23 = value;
        x = _e23;
        int _e25 = x;
        x = (_e25 + 2);
        int _e28 = x;
        x = (_e28 * 3);
        int _e31 = x;
        sequenced = (_e31 - 1);
        int _e35 = sequenced;
        uint _e36 = base;
        _group_0_binding_0_cs[_e36] = _e35;
        int _e39 = x;
        uint _e40 = base;
        _group_0_binding_0_cs[uint((_e40 + 1u))] = _e39;
        target = 0;
        int _e47 = value;
        target = _e47;
        int _e48 = target;
        target = (_e48 + 4);
        int _e51 = target;
        uint _e52 = base;
        _group_0_binding_0_cs[uint((_e52 + 2u))] = _e51;
        int _e57 = value;
        target = (_e57 + 1);
        int _e60 = target;
        rhs = (_e60 + 3);
        int _e64 = rhs;
        int _e67 = target;
        uint _e69 = base;
        _group_0_binding_0_cs[uint((_e69 + 3u))] = ((_e64 * 10) + _e67);
        middle = 0;
        bool _e76 = choose;
        if (_e76) {
            int _e77 = value;
            middle = (_e77 + 2);
            int _e80 = middle;
            local = (_e80 + 3);
        } else {
            int _e84 = value;
            local = (_e84 - 2);
        }
        int _e89 = local;
        selected = _e89;
        int _e91 = selected;
        int _e94 = middle;
        uint _e96 = base;
        _group_0_binding_0_cs[uint((_e96 + 4u))] = ((_e91 * 10) + _e94);
        int _e101 = value;
        left = _e101;
        int _e103 = value;
        right = (_e103 + 10);
        int _e107 = value;
        consume(_e107);
        bool _e108 = choose;
        if (_e108) {
            int _e109 = left;
            left = (_e109 + 3);
        } else {
            int _e112 = right;
            right = (_e112 + 3);
        }
        int _e115 = left;
        int _e118 = right;
        uint _e120 = base;
        _group_0_binding_0_cs[uint((_e120 + 5u))] = ((_e115 * 100) + _e118);
        int _e125 = value;
        identity = _e125;
        int _e127 = identity;
        identity = (_e127 + 1);
        consume(_e127);
        int _e130 = identity;
        identity = (_e130 + 1);
        int _e133 = identity;
        uint _e134 = base;
        _group_0_binding_0_cs[uint((_e134 + 6u))] = _e133;
        uint _e139 = base;
        position = (_e139 + 4u);
        uint _e143 = position;
        position = (_e143 + 2u);
        int _e146 = value;
        uint _e151 = position;
        position = (_e151 + uint(1));
        uint _e155 = position;
        _group_0_binding_0_cs[_e155] = ((_e146 * 2) + 2);
        int _e157 = value;
        effect = _e157;
        int _e159 = effect;
        effect = (_e159 + 1);
        consume(_e159);
        int _e162 = effect;
        effect = (_e162 + 1);
        consume(_e162);
        int _e165 = effect;
        effect = (_e165 + 1);
        consume(_e165);
        int _e168 = effect;
        effect = (_e168 + 1);
        consume(_e168);
        int _e171 = effect;
        uint _e172 = base;
        _group_0_binding_0_cs[uint((_e172 + 8u))] = _e171;
        total = 0;
        {
            iteration = 0;
            int _e181 = value;
            current = _e181;
            bool loop_init = true;
            while(true) {
                if (!loop_init) {
                    int _e192 = iteration;
                    iteration = (_e192 + 1);
                    int _e195 = current;
                    current = (_e195 + 2);
                }
                loop_init = false;
                int _e183 = iteration;
                if ((_e183 < 4)) {
                } else {
                    break;
                }
                int _e186 = iteration;
                if ((_e186 != 1)) {
                    int _e189 = current;
                    int _e190 = total;
                    total = (_e190 + _e189);
                } else {
                    continue;
                }
            }
        }
        int _e198 = total;
        uint _e199 = base;
        _group_0_binding_0_cs[uint((_e199 + 9u))] = _e198;
        int _e204 = value;
        ticks = _e204;
        passes = 0;
        {
            int _e208 = value;
            ticks = (_e208 + 1);
            passes = 0;
            bool loop_init_1 = true;
            while(true) {
                if (!loop_init_1) {
                    int _e218 = ticks;
                    ticks = (_e218 + 2);
                }
                loop_init_1 = false;
                int _e212 = passes;
                passes = (_e212 + 1);
                int _e215 = passes;
                if ((_e215 < 4)) {
                } else {
                    break;
                }
            }
        }
        int _e221 = ticks;
        int _e224 = passes;
        uint _e226 = base;
        _group_0_binding_0_cs[uint((_e226 + 10u))] = ((_e221 * 10) + _e224);
        int _e231 = value;
        argument = _e231;
        int _e233 = argument;
        argument = (_e233 + 1);
        int _e236 = argument;
        int _e238 = pair_add(_e236, 2);
        first = _e238;
        int _e240 = first;
        int _e242 = pair_add(_e240, 3);
        second = _e242;
        int _e244 = second;
        int _e247 = argument;
        uint _e249 = base;
        _group_0_binding_0_cs[uint((_e249 + 11u))] = ((_e244 * 10) + _e247);
    }
}

