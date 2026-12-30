struct type_5 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

RWByteAddressBuffer out_ : register(u0);
ByteAddressBuffer input : register(t1);
cbuffer n : register(b2) { type_5 n; }

int select_value(int value_1, bool choose_first)
{
    int result = (int)0;

    if (choose_first) {
        result = asint(asuint(value_1) + asuint(int(3)));
    } else {
        result = asint(asuint(value_1) - asuint(int(2)));
    }
    int _e9 = result;
    return _e9;
}

float scaled(float value_2)
{
    float result_1 = ((value_2 * 2.0) + 4.0);
    return result_1;
}

uint naga_mod(uint lhs, uint rhs) {
    return lhs % (rhs == 0u ? 1u : rhs);
}

uint accumulate(uint limit)
{
    uint sum = (uint)0;
    uint i = (uint)0;
    uint term = (uint)0;

    sum = 0u;
    {
        i = 0u;
        uint2 loop_bound = uint2(4294967295u, 4294967295u);
        bool loop_init = true;
        while(true) {
            if (all(loop_bound == uint2(0u, 0u))) { break; }
            loop_bound -= uint2(loop_bound.y == 0u, 1u);
            if (!loop_init) {
                uint _e24 = i;
                i = (_e24 + uint(int(1)));
            }
            loop_init = false;
            uint _e5 = i;
            if ((_e5 < limit)) {
            } else {
                break;
            }
            uint _e7 = i;
            if ((naga_mod(_e7, 2u) == 0u)) {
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

int naga_f2i32(float value) {
    return int(clamp(value, -2147483600.0, 2147483500.0));
}

[numthreads(64, 1, 1)]
void uninitialized(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    uint base = (uint)0;
    int value = (int)0;
    int chosen = (int)0;
    float weighted = (float)0;
    bool negative = (bool)0;
    uint magnitude = (uint)0;
    int total = (int)0;
    int iteration = (int)0;
    int copied = (int)0;
    int descending = (int)0;
    int iteration_1 = (int)0;
    int staged = (int)0;
    int remaining = (int)0;
    int partial = (int)0;
    int next = (int)0;
    int shadow = (int)0;
    int shadow_1 = (int)0;

    uint n_1 = n.value;
    uint i_1 = ((blockIdx.x * 64u) + threadIdx.x);
    if ((i_1 < n_1)) {
        base = (i_1 * 12u);
        int _e16 = asint(input.Load(i_1*4));
        value = _e16;
        if ((naga_mod(i_1, 2u) == 0u)) {
            int _e22 = value;
            chosen = asint(asuint(_e22) + asuint(int(7)));
        } else {
            int _e26 = value;
            chosen = asint(asuint(_e26) - asuint(int(4)));
        }
        int _e31 = chosen;
        uint _e32 = base;
        out_.Store(_e32*4, asuint(_e31));
        int _e35 = value;
        const int _e40 = select_value(_e35, (naga_mod(i_1, 3u) == 0u));
        uint _e41 = base;
        out_.Store(uint((_e41 + 1u))*4, asuint(_e40));
        int _e46 = value;
        weighted = ((float(_e46) * 1.5) + 2.0);
        float _e53 = weighted;
        uint _e55 = base;
        out_.Store(uint((_e55 + 2u))*4, asuint(naga_f2i32(_e53)));
        int _e60 = value;
        negative = (_e60 < int(0));
        bool _e64 = negative;
        uint _e65 = base;
        out_.Store(uint((_e65 + 3u))*4, asuint(int(_e64)));
        int _e71 = value;
        magnitude = uint(asint(asuint(_e71) + asuint(int(5))));
        uint _e76 = magnitude;
        uint _e79 = base;
        out_.Store(uint((_e79 + 4u))*4, asuint(int((_e76 * 3u))));
        const uint _e87 = accumulate(naga_mod(i_1, 5u));
        uint _e88 = base;
        out_.Store(uint((_e88 + 5u))*4, asuint(int(_e87)));
        total = int(0);
        {
            iteration = int(0);
            uint2 loop_bound_1 = uint2(4294967295u, 4294967295u);
            bool loop_init_1 = true;
            while(true) {
                if (all(loop_bound_1 == uint2(0u, 0u))) { break; }
                loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
                if (!loop_init_1) {
                    int _e108 = iteration;
                    iteration = asint(asuint(_e108) + asuint(int(1)));
                }
                loop_init_1 = false;
                int _e98 = iteration;
                if ((_e98 < int(3))) {
                } else {
                    break;
                }
                int _e101 = value;
                int _e102 = iteration;
                copied = asint(asuint(_e101) + asuint(_e102));
                int _e105 = copied;
                int _e106 = total;
                total = asint(asuint(_e106) + asuint(_e105));
            }
        }
        int _e111 = total;
        uint _e112 = base;
        out_.Store(uint((_e112 + 6u))*4, asuint(_e111));
        descending = int(0);
        iteration_1 = int(0);
        {
            uint2 loop_bound_2 = uint2(4294967295u, 4294967295u);
            bool loop_init_2 = true;
            while(true) {
                if (all(loop_bound_2 == uint2(0u, 0u))) { break; }
                loop_bound_2 -= uint2(loop_bound_2.y == 0u, 1u);
                if (!loop_init_2) {
                    int _e131 = iteration_1;
                    iteration_1 = asint(asuint(_e131) + asuint(int(1)));
                }
                loop_init_2 = false;
                int _e121 = iteration_1;
                if ((_e121 < int(3))) {
                } else {
                    break;
                }
                int _e124 = value;
                int _e125 = iteration_1;
                staged = asint(asuint(_e124) - asuint(_e125));
                int _e128 = staged;
                int _e129 = descending;
                descending = asint(asuint(_e129) + asuint(_e128));
            }
        }
        int _e134 = descending;
        uint _e135 = base;
        out_.Store(uint((_e135 + 7u))*4, asuint(_e134));
        remaining = int(2);
        int _e142 = value;
        partial = _e142;
        uint2 loop_bound_3 = uint2(4294967295u, 4294967295u);
        while(true) {
            if (all(loop_bound_3 == uint2(0u, 0u))) { break; }
            loop_bound_3 -= uint2(loop_bound_3.y == 0u, 1u);
            int _e144 = remaining;
            if ((_e144 > int(0))) {
            } else {
                break;
            }
            {
                int _e147 = partial;
                int _e148 = remaining;
                next = asint(asuint(_e147) + asuint(_e148));
                int _e151 = next;
                partial = _e151;
                int _e152 = remaining;
                remaining = asint(asuint(_e152) - asuint(int(1)));
            }
        }
        int _e155 = partial;
        uint _e156 = base;
        out_.Store(uint((_e156 + 8u))*4, asuint(_e155));
        int _e161 = value;
        shadow = _e161;
        {
            int _e163 = value;
            shadow_1 = asint(asuint(_e163) + asuint(int(10)));
            int _e167 = shadow_1;
            uint _e168 = base;
            out_.Store(uint((_e168 + 9u))*4, asuint(_e167));
        }
        int _e173 = shadow;
        uint _e174 = base;
        out_.Store(uint((_e174 + 10u))*4, asuint(_e173));
        int _e179 = value;
        const float _e181 = scaled(float(_e179));
        uint _e182 = base;
        out_.Store(uint((_e182 + 11u))*4, asuint(naga_f2i32(_e181)));
    }
}
