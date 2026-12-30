struct type_3 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

RWByteAddressBuffer out_ : register(u0);
ByteAddressBuffer input : register(t1);
cbuffer n : register(b2) { type_3 n; }

void consume(int value_1)
{
    if ((value_1 < int(0))) {
        return;
    } else {
        return;
    }
}

int pair_add(int left_1, int right_1)
{
    return asint(asuint(left_1) + asuint(right_1));
}

uint naga_mod(uint lhs, uint rhs) {
    return lhs % (rhs == 0u ? 1u : rhs);
}

[numthreads(64, 1, 1)]
void comma(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    uint base = (uint)0;
    int value = (int)0;
    bool choose = (bool)0;
    int x = (int)0;
    int sequenced = (int)0;
    int target = (int)0;
    int rhs = (int)0;
    int middle = (int)0;
    int selected = (int)0;
    int local = (int)0;
    int left = (int)0;
    int right = (int)0;
    int identity = (int)0;
    uint position = (uint)0;
    int effect = (int)0;
    int total = (int)0;
    int iteration = (int)0;
    int current = (int)0;
    int ticks = (int)0;
    int passes = (int)0;
    int argument = (int)0;
    int first = (int)0;
    int second = (int)0;

    uint n_1 = n.value;
    uint i = ((blockIdx.x * 64u) + threadIdx.x);
    if ((i < n_1)) {
        base = (i * 12u);
        int _e16 = asint(input.Load(i*4));
        value = _e16;
        choose = (naga_mod(i, 2u) == 0u);
        int _e23 = value;
        x = _e23;
        int _e25 = x;
        x = asint(asuint(_e25) + asuint(int(2)));
        int _e28 = x;
        x = asint(asuint(_e28) * asuint(int(3)));
        int _e31 = x;
        sequenced = asint(asuint(_e31) - asuint(int(1)));
        int _e35 = sequenced;
        uint _e36 = base;
        out_.Store(_e36*4, asuint(_e35));
        int _e39 = x;
        uint _e40 = base;
        out_.Store(uint((_e40 + 1u))*4, asuint(_e39));
        target = int(0);
        int _e47 = value;
        target = _e47;
        int _e48 = target;
        target = asint(asuint(_e48) + asuint(int(4)));
        int _e51 = target;
        uint _e52 = base;
        out_.Store(uint((_e52 + 2u))*4, asuint(_e51));
        int _e57 = value;
        target = asint(asuint(_e57) + asuint(int(1)));
        int _e60 = target;
        rhs = asint(asuint(_e60) + asuint(int(3)));
        int _e64 = rhs;
        int _e67 = target;
        uint _e69 = base;
        out_.Store(uint((_e69 + 3u))*4, asuint(asint(asuint(asint(asuint(_e64) * asuint(int(10)))) + asuint(_e67))));
        middle = int(0);
        bool _e76 = choose;
        if (_e76) {
            int _e77 = value;
            middle = asint(asuint(_e77) + asuint(int(2)));
            int _e80 = middle;
            local = asint(asuint(_e80) + asuint(int(3)));
        } else {
            int _e84 = value;
            local = asint(asuint(_e84) - asuint(int(2)));
        }
        int _e89 = local;
        selected = _e89;
        int _e91 = selected;
        int _e94 = middle;
        uint _e96 = base;
        out_.Store(uint((_e96 + 4u))*4, asuint(asint(asuint(asint(asuint(_e91) * asuint(int(10)))) + asuint(_e94))));
        int _e101 = value;
        left = _e101;
        int _e103 = value;
        right = asint(asuint(_e103) + asuint(int(10)));
        int _e107 = value;
        consume(_e107);
        bool _e108 = choose;
        if (_e108) {
            int _e109 = left;
            left = asint(asuint(_e109) + asuint(int(3)));
        } else {
            int _e112 = right;
            right = asint(asuint(_e112) + asuint(int(3)));
        }
        int _e115 = left;
        int _e118 = right;
        uint _e120 = base;
        out_.Store(uint((_e120 + 5u))*4, asuint(asint(asuint(asint(asuint(_e115) * asuint(int(100)))) + asuint(_e118))));
        int _e125 = value;
        identity = _e125;
        int _e127 = identity;
        identity = asint(asuint(_e127) + asuint(int(1)));
        consume(_e127);
        int _e130 = identity;
        identity = asint(asuint(_e130) + asuint(int(1)));
        int _e133 = identity;
        uint _e134 = base;
        out_.Store(uint((_e134 + 6u))*4, asuint(_e133));
        uint _e139 = base;
        position = (_e139 + 4u);
        uint _e143 = position;
        position = (_e143 + 2u);
        int _e146 = value;
        uint _e151 = position;
        position = (_e151 + uint(int(1)));
        uint _e155 = position;
        out_.Store(_e155*4, asuint(asint(asuint(asint(asuint(_e146) * asuint(int(2)))) + asuint(int(2)))));
        int _e157 = value;
        effect = _e157;
        int _e159 = effect;
        effect = asint(asuint(_e159) + asuint(int(1)));
        consume(_e159);
        int _e162 = effect;
        effect = asint(asuint(_e162) + asuint(int(1)));
        consume(_e162);
        int _e165 = effect;
        effect = asint(asuint(_e165) + asuint(int(1)));
        consume(_e165);
        int _e168 = effect;
        effect = asint(asuint(_e168) + asuint(int(1)));
        consume(_e168);
        int _e171 = effect;
        uint _e172 = base;
        out_.Store(uint((_e172 + 8u))*4, asuint(_e171));
        total = int(0);
        {
            iteration = int(0);
            int _e181 = value;
            current = _e181;
            uint2 loop_bound = uint2(4294967295u, 4294967295u);
            bool loop_init = true;
            while(true) {
                if (all(loop_bound == uint2(0u, 0u))) { break; }
                loop_bound -= uint2(loop_bound.y == 0u, 1u);
                if (!loop_init) {
                    int _e192 = iteration;
                    iteration = asint(asuint(_e192) + asuint(int(1)));
                    int _e195 = current;
                    current = asint(asuint(_e195) + asuint(int(2)));
                }
                loop_init = false;
                int _e183 = iteration;
                if ((_e183 < int(4))) {
                } else {
                    break;
                }
                int _e186 = iteration;
                if ((_e186 != int(1))) {
                    int _e189 = current;
                    int _e190 = total;
                    total = asint(asuint(_e190) + asuint(_e189));
                } else {
                    continue;
                }
            }
        }
        int _e198 = total;
        uint _e199 = base;
        out_.Store(uint((_e199 + 9u))*4, asuint(_e198));
        int _e204 = value;
        ticks = _e204;
        passes = int(0);
        {
            int _e208 = value;
            ticks = asint(asuint(_e208) + asuint(int(1)));
            passes = int(0);
            uint2 loop_bound_1 = uint2(4294967295u, 4294967295u);
            bool loop_init_1 = true;
            while(true) {
                if (all(loop_bound_1 == uint2(0u, 0u))) { break; }
                loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
                if (!loop_init_1) {
                    int _e218 = ticks;
                    ticks = asint(asuint(_e218) + asuint(int(2)));
                }
                loop_init_1 = false;
                int _e212 = passes;
                passes = asint(asuint(_e212) + asuint(int(1)));
                int _e215 = passes;
                if ((_e215 < int(4))) {
                } else {
                    break;
                }
            }
        }
        int _e221 = ticks;
        int _e224 = passes;
        uint _e226 = base;
        out_.Store(uint((_e226 + 10u))*4, asuint(asint(asuint(asint(asuint(_e221) * asuint(int(10)))) + asuint(_e224))));
        int _e231 = value;
        argument = _e231;
        int _e233 = argument;
        argument = asint(asuint(_e233) + asuint(int(1)));
        int _e236 = argument;
        const int _e238 = pair_add(_e236, int(2));
        first = _e238;
        int _e240 = first;
        const int _e242 = pair_add(_e240, int(3));
        second = _e242;
        int _e244 = second;
        int _e247 = argument;
        uint _e249 = base;
        out_.Store(uint((_e249 + 11u))*4, asuint(asint(asuint(asint(asuint(_e244) * asuint(int(10)))) + asuint(_e247))));
    }
}
