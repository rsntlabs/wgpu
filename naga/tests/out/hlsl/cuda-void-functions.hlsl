struct type_5 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

RWByteAddressBuffer out_ : register(u0);
cbuffer n : register(b1) { type_5 n; }

int next_value(int value_1)
{
    return asint(asuint(value_1) + asuint(int(1)));
}

int naga_f2i32(float value) {
    return int(clamp(value, -2147483600.0, 2147483500.0));
}

void consume(bool stop, int value_2, uint count, float scale)
{
    int value_3 = (int)0;

    value_3 = value_2;
    int _e5 = value_3;
    value_3 = int((uint(_e5) + count));
    if (stop) {
        return;
    }
    int _e9 = value_3;
    value_3 = naga_f2i32((float(_e9) * scale));
    return;
}

void forward(bool stop_1, int value_4)
{
    const int _e2 = next_value(value_4);
    consume(stop_1, _e2, 2u, 0.5);
    return;
}

uint naga_mod(uint lhs, uint rhs) {
    return lhs % (rhs == 0u ? 1u : rhs);
}

[numthreads(64, 1, 1)]
void void_functions(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    uint base = (uint)0;
    int value = (int)0;
    int iterations = (int)0;

    uint n_1 = n.value;
    uint i = ((blockIdx.x * 64u) + threadIdx.x);
    if ((i < n_1)) {
        base = (i * 6u);
        value = int(2);
        int _e16 = value;
        value = asint(asuint(_e16) + asuint(int(1)));
        consume(false, _e16, 1u, 1.5);
        int _e22 = value;
        uint _e23 = base;
        out_.Store(_e23*4, asuint(_e22));
        int _e26 = value;
        value = asint(asuint(_e26) + asuint(int(1)));
        const int _e29 = next_value(_e26);
        consume(true, _e29, 2u, 0.5);
        int _e33 = value;
        uint _e34 = base;
        out_.Store(uint((_e34 + 1u))*4, asuint(_e33));
        int _e43 = value;
        value = asint(asuint(_e43) + asuint(int(1)));
        forward((naga_mod(i, 2u) == 0u), _e43);
        int _e46 = value;
        uint _e47 = base;
        out_.Store(uint((_e47 + 2u))*4, asuint(_e46));
        iterations = int(0);
        {
            int _e57 = value;
            value = asint(asuint(_e57) + asuint(int(1)));
            consume((int(0) != int(0)), _e57, uint(int(0)), float(1u));
            uint2 loop_bound = uint2(4294967295u, 4294967295u);
            bool loop_init = true;
            while(true) {
                if (all(loop_bound == uint2(0u, 0u))) { break; }
                loop_bound -= uint2(loop_bound.y == 0u, 1u);
                if (!loop_init) {
                    int _e73 = value;
                    value = asint(asuint(_e73) + asuint(int(1)));
                    int _e76 = value;
                    consume(false, _e76, 0u, 1.0);
                }
                loop_init = false;
                int _e64 = iterations;
                if ((_e64 < int(3))) {
                } else {
                    break;
                }
                int _e67 = iterations;
                iterations = asint(asuint(_e67) + asuint(int(1)));
                int _e70 = iterations;
                if ((_e70 == int(1))) {
                    continue;
                }
            }
        }
        int _e80 = value;
        uint _e81 = base;
        out_.Store(uint((_e81 + 3u))*4, asuint(_e80));
        int _e86 = iterations;
        uint _e87 = base;
        out_.Store(uint((_e87 + 4u))*4, asuint(_e86));
        int _e92 = value;
        const int _e93 = next_value(_e92);
        uint _e94 = base;
        out_.Store(uint((_e94 + 5u))*4, asuint(_e93));
    }
}
