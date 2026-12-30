struct type_3 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

RWByteAddressBuffer out_ : register(u0);
ByteAddressBuffer input : register(t1);
cbuffer n : register(b2) { type_3 n; }

int cached_type(int value_1)
{
    int next = asint(asuint(value_1) + asuint(int(1)));
    int result = asint(asuint(next) * asuint(int(2)));
    return result;
}

int pair_add(int left, int right)
{
    return asint(asuint(left) + asuint(right));
}

uint naga_mod(uint lhs, uint rhs) {
    return lhs % (rhs == 0u ? 1u : rhs);
}

int naga_f2i32(float value) {
    return int(clamp(value, -2147483600.0, 2147483500.0));
}

[numthreads(64, 1, 1)]
void local_declarators(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    uint base = (uint)0;
    int value = (int)0;
    int first = (int)0;
    int second = (int)0;
    int third = (int)0;
    int omitted = (int)0;
    int initialized = (int)0;
    int final = (int)0;
    int fixed = (int)0;
    int fixed_next = (int)0;
    int alias_first = (int)0;
    int alias_next = (int)0;
    bool positive = (bool)0;
    bool same = (bool)0;
    bool local = (bool)0;
    float low = (float)0;
    float high = (float)0;
    uint start = (uint)0;
    uint finish = (uint)0;
    int outside = (int)0;
    int outside_1 = (int)0;
    int derived = (int)0;
    int total = (int)0;
    int iteration = (int)0;
    int seed = (int)0;
    int term = (int)0;
    int copied = (int)0;
    int from_call = (int)0;
    int from_prior = (int)0;

    uint n_1 = n.value;
    uint i = ((blockIdx.x * 64u) + threadIdx.x);
    if ((i < n_1)) {
        base = (i * 12u);
        int _e16 = asint(input.Load(i*4));
        value = _e16;
        int _e18 = value;
        value = asint(asuint(_e18) + asuint(int(1)));
        first = _e18;
        int _e22 = value;
        value = asint(asuint(_e22) + asuint(int(1)));
        second = _e22;
        int _e26 = value;
        third = _e26;
        int _e28 = first;
        int _e31 = second;
        int _e35 = third;
        uint _e37 = base;
        out_.Store(_e37*4, asuint(asint(asuint(asint(asuint(asint(asuint(_e28) * asuint(int(100)))) + asuint(asint(asuint(_e31) * asuint(int(10)))))) + asuint(_e35))));
        int _e40 = value;
        uint _e41 = base;
        out_.Store(uint((_e41 + 1u))*4, asuint(_e40));
        int _e46 = value;
        initialized = asint(asuint(_e46) + asuint(int(3)));
        int _e50 = initialized;
        omitted = asint(asuint(_e50) + asuint(int(2)));
        int _e54 = omitted;
        int _e55 = initialized;
        final = asint(asuint(_e54) + asuint(_e55));
        int _e58 = final;
        uint _e59 = base;
        out_.Store(uint((_e59 + 2u))*4, asuint(_e58));
        int _e64 = value;
        fixed = asint(asuint(_e64) + asuint(int(1)));
        int _e68 = fixed;
        fixed_next = asint(asuint(_e68) + asuint(int(2)));
        int _e72 = fixed_next;
        uint _e73 = base;
        out_.Store(uint((_e73 + 3u))*4, asuint(_e72));
        int _e78 = value;
        alias_first = asint(asuint(_e78) + asuint(int(4)));
        int _e82 = alias_first;
        alias_next = asint(asuint(_e82) + asuint(int(1)));
        int _e86 = alias_next;
        uint _e87 = base;
        out_.Store(uint((_e87 + 4u))*4, asuint(_e86));
        int _e92 = value;
        positive = (_e92 > int(0));
        bool _e96 = positive;
        local = _e96;
        if (_e96) {
            int _e99 = asint(input.Load(i*4));
            int _e102 = value;
            local = (_e102 == asint(asuint(_e99) + asuint(int(2))));
        }
        bool _e104 = local;
        same = _e104;
        bool _e106 = same;
        uint _e107 = base;
        out_.Store(uint((_e107 + 5u))*4, asuint(int(_e106)));
        int _e113 = value;
        low = (float(_e113) * 0.5);
        float _e118 = low;
        high = (_e118 + 1.5);
        float _e122 = high;
        uint _e126 = base;
        out_.Store(uint((_e126 + 6u))*4, asuint(naga_f2i32((_e122 * 2.0))));
        start = naga_mod(i, 5u);
        uint _e134 = start;
        finish = (_e134 + 3u);
        uint _e138 = finish;
        uint _e139 = base;
        out_.Store(uint((_e139 + 7u))*4, asuint(int(_e138)));
        int _e145 = value;
        const int _e146 = cached_type(_e145);
        uint _e147 = base;
        out_.Store(uint((_e147 + 8u))*4, asuint(_e146));
        int _e152 = value;
        outside = _e152;
        {
            int _e154 = value;
            outside_1 = asint(asuint(_e154) + asuint(int(5)));
            int _e158 = outside_1;
            derived = asint(asuint(_e158) + asuint(int(2)));
            int _e162 = derived;
            uint _e163 = base;
            out_.Store(uint((_e163 + 9u))*4, asuint(_e162));
        }
        total = int(0);
        {
            iteration = int(0);
            int _e172 = value;
            seed = _e172;
            uint2 loop_bound = uint2(4294967295u, 4294967295u);
            bool loop_init = true;
            while(true) {
                if (all(loop_bound == uint2(0u, 0u))) { break; }
                loop_bound -= uint2(loop_bound.y == 0u, 1u);
                if (!loop_init) {
                    int _e189 = iteration;
                    iteration = asint(asuint(_e189) + asuint(int(1)));
                }
                loop_init = false;
                int _e174 = iteration;
                if ((_e174 < int(4))) {
                } else {
                    break;
                }
                int _e177 = iteration;
                if ((_e177 == int(1))) {
                    continue;
                }
                int _e180 = seed;
                int _e181 = iteration;
                term = asint(asuint(_e180) + asuint(_e181));
                int _e184 = term;
                copied = _e184;
                int _e186 = copied;
                int _e187 = total;
                total = asint(asuint(_e187) + asuint(_e186));
            }
        }
        int _e192 = total;
        uint _e193 = base;
        out_.Store(uint((_e193 + 10u))*4, asuint(_e192));
        int _e198 = value;
        const int _e200 = pair_add(_e198, int(2));
        from_call = _e200;
        int _e202 = from_call;
        const int _e204 = pair_add(_e202, int(3));
        from_prior = _e204;
        int _e206 = from_prior;
        int _e207 = outside;
        uint _e209 = base;
        out_.Store(uint((_e209 + 11u))*4, asuint(asint(asuint(_e206) + asuint(_e207))));
    }
}
