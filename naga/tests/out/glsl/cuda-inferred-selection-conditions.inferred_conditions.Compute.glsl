#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

layout(std430) readonly buffer type_1_block_0Compute { int _group_0_binding_0_cs[]; };

layout(std430) buffer type_3_block_1Compute { uint _group_0_binding_1_cs[]; };


uint _naga_fabsf(uint input_bits) {
    uint _e2 = (input_bits & 2147483647u);
    return ((_e2 > 2139095040u) ? 2143289344u : _e2);
}

void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    uvec3 blockIdx = gl_WorkGroupID;
    int cursor = 0;
    int header = 0;
    int state = 0;
    int fixed_ = 0;
    int pass = 0;
    bool skip = false;
    bool stop = false;
    int nested = 0;
    float fraction = 0.0;
    int mutable_copy = 0;
    uint lane = (threadIdx.x + (blockIdx.x * 4u));
    if ((lane >= 4u)) {
        return;
    }
    uint base = (4u + (lane * 13u));
    cursor = 0;
    int _e15 = cursor;
    cursor = (_e15 + 1);
    int selected = _group_0_binding_0_cs[uint((lane + uint(_e15)))];
    if ((selected != 0)) {
        _group_0_binding_1_cs[base] = uint((selected + 100));
    } else {
        _group_0_binding_1_cs[base] = uint((selected + 200));
    }
    int _e36 = cursor;
    _group_0_binding_1_cs[uint((base + 1u))] = uint(_e36);
    header = 50;
    int header_1 = _group_0_binding_0_cs[lane];
    if ((header_1 != 0)) {
        _group_0_binding_1_cs[uint((base + 2u))] = uint((header_1 + 300));
    } else {
        _group_0_binding_1_cs[uint((base + 2u))] = uint((header_1 + 400));
    }
    int _e63 = header;
    _group_0_binding_1_cs[uint((base + 3u))] = uint(_e63);
    int seed = _group_0_binding_0_cs[uint((lane + 4u))];
    bool ready = (seed > 0);
    if (ready) {
        _group_0_binding_1_cs[uint((base + 4u))] = uint((seed + 500));
    } else {
        _group_0_binding_1_cs[uint((base + 4u))] = uint((seed + 600));
    }
    state = 0;
    int _e92 = cursor;
    cursor = (_e92 + 1);
    uint mode = (lane - 3u * (lane / 3u));
    switch(mode) {
        case 0u: {
            int _e97 = state;
            state = (_e97 + 10);
            break;
        }
        case 1u: {
            int _e100 = state;
            state = (_e100 + 20);
            int _e103 = state;
            state = (_e103 + 30);
            break;
        }
        default: {
            int _e106 = state;
            state = (_e106 + 30);
            break;
        }
    }
    int _e109 = state;
    _group_0_binding_1_cs[uint((base + 5u))] = uint(_e109);
    fixed_ = 2;
    int _e117 = fixed_;
    switch(_e117) {
        case 2: {
            int _e118 = state;
            state = (_e118 + 7);
            break;
        }
        default: {
            break;
        }
    }
    {
        pass = 0;
        bool loop_init = true;
        while(true) {
            if (!loop_init) {
                int _e141 = pass;
                pass = (_e141 + 1);
            }
            loop_init = false;
            int _e123 = pass;
            if ((_e123 < 4)) {
            } else {
                break;
            }
            int _e126 = pass;
            skip = (_e126 == 1);
            bool _e130 = skip;
            if (_e130) {
                continue;
            }
            int _e131 = pass;
            stop = (_e131 == 3);
            bool _e135 = stop;
            if (_e135) {
                break;
            }
            int _e136 = pass;
            int _e139 = state;
            state = (_e139 + (_e136 + 1));
        }
    }
    int _e144 = state;
    _group_0_binding_1_cs[uint((base + 6u))] = uint(_e144);
    int nested_1 = _group_0_binding_0_cs[lane];
    if ((nested_1 != 0)) {
        {
            nested = 9;
            int _e156 = nested;
            int _e157 = state;
            state = (_e157 + _e156);
        }
        _group_0_binding_1_cs[uint((base + 7u))] = uint((nested_1 + 700));
    } else {
        _group_0_binding_1_cs[uint((base + 7u))] = 800u;
    }
    int _e171 = state;
    _group_0_binding_1_cs[uint((base + 8u))] = uint(_e171);
    fraction = 0.5;
    float _e179 = fraction;
    uint _e181 = _naga_fabsf(floatBitsToUint(_e179));
    if ((_e181 != 0u)) {
        int _e184 = state;
        state = (_e184 + 1);
    }
    int _e187 = state;
    _group_0_binding_1_cs[uint((base + 9u))] = uint(_e187);
    int _e194 = _group_0_binding_0_cs[lane];
    if ((_e194 != 0)) {
        int _e197 = state;
        state = (_e197 + 1);
    }
    int _e200 = state;
    _group_0_binding_1_cs[uint((base + 10u))] = uint(_e200);
    int _e206 = cursor;
    _group_0_binding_1_cs[uint((base + 11u))] = uint(_e206);
    int original = _group_0_binding_0_cs[lane];
    mutable_copy = original;
    int _e215 = mutable_copy;
    if ((_e215 != 0)) {
        int _e218 = mutable_copy;
        mutable_copy = (_e218 + 1);
        int _e221 = mutable_copy;
        _group_0_binding_1_cs[uint((base + 12u))] = uint((_e221 + 900));
    } else {
        mutable_copy = 3;
        int _e230 = mutable_copy;
        _group_0_binding_1_cs[uint((base + 12u))] = uint((_e230 + 900));
    }
}

