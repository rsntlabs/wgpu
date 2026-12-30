ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);

uint _naga_fabsf(uint input_bits)
{
    uint _e2 = (input_bits & 2147483647u);
    return ((_e2 > 2139095040u) ? 2143289344u : _e2);
}

uint naga_mod(uint lhs, uint rhs) {
    return lhs % (rhs == 0u ? 1u : rhs);
}

[numthreads(4, 1, 1)]
void inferred_conditions(uint3 threadIdx : SV_GroupThreadID, uint3 blockIdx : SV_GroupID)
{
    int cursor = (int)0;
    int header = (int)0;
    int state = (int)0;
    int fixed = (int)0;
    int pass_ = (int)0;
    bool skip = (bool)0;
    bool stop = (bool)0;
    int nested = (int)0;
    float fraction = (float)0;
    int mutable_copy = (int)0;

    uint lane = (threadIdx.x + (blockIdx.x * 4u));
    if ((lane >= 4u)) {
        return;
    }
    uint base = (4u + (lane * 13u));
    cursor = int(0);
    int _e15 = cursor;
    cursor = asint(asuint(_e15) + asuint(int(1)));
    int selected = asint(input.Load(uint((lane + uint(_e15)))*4));
    if ((selected != int(0))) {
        output.Store(base*4, asuint(uint(asint(asuint(selected) + asuint(int(100))))));
    } else {
        output.Store(base*4, asuint(uint(asint(asuint(selected) + asuint(int(200))))));
    }
    int _e36 = cursor;
    output.Store(uint((base + 1u))*4, asuint(uint(_e36)));
    header = int(50);
    int header_1 = asint(input.Load(lane*4));
    if ((header_1 != int(0))) {
        output.Store(uint((base + 2u))*4, asuint(uint(asint(asuint(header_1) + asuint(int(300))))));
    } else {
        output.Store(uint((base + 2u))*4, asuint(uint(asint(asuint(header_1) + asuint(int(400))))));
    }
    int _e63 = header;
    output.Store(uint((base + 3u))*4, asuint(uint(_e63)));
    int seed = asint(input.Load(uint((lane + 4u))*4));
    bool ready = (seed > int(0));
    if (ready) {
        output.Store(uint((base + 4u))*4, asuint(uint(asint(asuint(seed) + asuint(int(500))))));
    } else {
        output.Store(uint((base + 4u))*4, asuint(uint(asint(asuint(seed) + asuint(int(600))))));
    }
    state = int(0);
    int _e92 = cursor;
    cursor = asint(asuint(_e92) + asuint(int(1)));
    uint mode = naga_mod(lane, 3u);
    switch(mode) {
        case 0u: {
            int _e97 = state;
            state = asint(asuint(_e97) + asuint(int(10)));
            break;
        }
        case 1u: {
            int _e100 = state;
            state = asint(asuint(_e100) + asuint(int(20)));
            int _e103 = state;
            state = asint(asuint(_e103) + asuint(int(30)));
            break;
        }
        default: {
            int _e106 = state;
            state = asint(asuint(_e106) + asuint(int(30)));
            break;
        }
    }
    int _e109 = state;
    output.Store(uint((base + 5u))*4, asuint(uint(_e109)));
    fixed = int(2);
    int _e117 = fixed;
    switch(_e117) {
        case 2: {
            int _e118 = state;
            state = asint(asuint(_e118) + asuint(int(7)));
            break;
        }
        default: {
            break;
        }
    }
    {
        pass_ = int(0);
        uint2 loop_bound = uint2(4294967295u, 4294967295u);
        bool loop_init = true;
        while(true) {
            if (all(loop_bound == uint2(0u, 0u))) { break; }
            loop_bound -= uint2(loop_bound.y == 0u, 1u);
            if (!loop_init) {
                int _e141 = pass_;
                pass_ = asint(asuint(_e141) + asuint(int(1)));
            }
            loop_init = false;
            int _e123 = pass_;
            if ((_e123 < int(4))) {
            } else {
                break;
            }
            int _e126 = pass_;
            skip = (_e126 == int(1));
            bool _e130 = skip;
            if (_e130) {
                continue;
            }
            int _e131 = pass_;
            stop = (_e131 == int(3));
            bool _e135 = stop;
            if (_e135) {
                break;
            }
            int _e136 = pass_;
            int _e139 = state;
            state = asint(asuint(_e139) + asuint(asint(asuint(_e136) + asuint(int(1)))));
        }
    }
    int _e144 = state;
    output.Store(uint((base + 6u))*4, asuint(uint(_e144)));
    int nested_1 = asint(input.Load(lane*4));
    if ((nested_1 != int(0))) {
        {
            nested = int(9);
            int _e156 = nested;
            int _e157 = state;
            state = asint(asuint(_e157) + asuint(_e156));
        }
        output.Store(uint((base + 7u))*4, asuint(uint(asint(asuint(nested_1) + asuint(int(700))))));
    } else {
        output.Store(uint((base + 7u))*4, asuint(800u));
    }
    int _e171 = state;
    output.Store(uint((base + 8u))*4, asuint(uint(_e171)));
    fraction = 0.5;
    float _e179 = fraction;
    const uint _e181 = _naga_fabsf(asuint(_e179));
    if ((_e181 != 0u)) {
        int _e184 = state;
        state = asint(asuint(_e184) + asuint(int(1)));
    }
    int _e187 = state;
    output.Store(uint((base + 9u))*4, asuint(uint(_e187)));
    int _e194 = asint(input.Load(lane*4));
    if ((_e194 != int(0))) {
        int _e197 = state;
        state = asint(asuint(_e197) + asuint(int(1)));
    }
    int _e200 = state;
    output.Store(uint((base + 10u))*4, asuint(uint(_e200)));
    int _e206 = cursor;
    output.Store(uint((base + 11u))*4, asuint(uint(_e206)));
    int original = asint(input.Load(lane*4));
    mutable_copy = original;
    int _e215 = mutable_copy;
    if ((_e215 != int(0))) {
        int _e218 = mutable_copy;
        mutable_copy = asint(asuint(_e218) + asuint(int(1)));
        int _e221 = mutable_copy;
        output.Store(uint((base + 12u))*4, asuint(uint(asint(asuint(_e221) + asuint(int(900))))));
    } else {
        mutable_copy = int(3);
        int _e230 = mutable_copy;
        output.Store(uint((base + 12u))*4, asuint(uint(asint(asuint(_e230) + asuint(int(900))))));
    }
}
