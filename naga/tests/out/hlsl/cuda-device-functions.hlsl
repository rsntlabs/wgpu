struct type_5 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

RWByteAddressBuffer out_ : register(u0);
cbuffer n : register(b1) { type_5 n; }

float affine(float value_1, float scale, int offset)
{
    float value_2 = (float)0;

    value_2 = value_1;
    float _e4 = value_2;
    value_2 = (_e4 * scale);
    float _e6 = value_2;
    return (_e6 + float(offset));
}

bool nonnegative(int value_3)
{
    return (value_3 >= int(0));
}

uint naga_mod(uint lhs, uint rhs) {
    return lhs % (rhs == 0u ? 1u : rhs);
}

uint sum_steps(uint count, bool include_even)
{
    uint total = (uint)0;
    uint i = (uint)0;
    bool local = (bool)0;

    total = 0u;
    {
        i = 0u;
        uint2 loop_bound = uint2(4294967295u, 4294967295u);
        bool loop_init = true;
        while(true) {
            if (all(loop_bound == uint2(0u, 0u))) { break; }
            loop_bound -= uint2(loop_bound.y == 0u, 1u);
            if (!loop_init) {
                uint _e18 = i;
                i = (_e18 + uint(int(1)));
            }
            loop_init = false;
            uint _e6 = i;
            if ((_e6 < count)) {
            } else {
                break;
            }
            local = include_even;
            if (include_even) {
            } else {
                uint _e9 = i;
                local = (naga_mod(_e9, 2u) != 0u);
            }
            bool _e14 = local;
            if (_e14) {
                uint _e15 = i;
                uint _e16 = total;
                total = (_e16 + _e15);
            }
        }
    }
    uint _e22 = total;
    return _e22;
}

int naga_neg(int val) {
    return asint(-asuint(val));
}

int naga_f2i32(float value) {
    return int(clamp(value, -2147483600.0, 2147483500.0));
}

int choose(int value_4)
{
    const bool _e1 = nonnegative(value_4);
    if (_e1) {
        const float _e5 = affine(float(value_4), 2.0, int(1));
        return naga_f2i32(_e5);
    }
    return naga_neg(value_4);
}

int pair(int a, int b)
{
    return asint(asuint(asint(asuint(a) * asuint(int(10)))) + asuint(b));
}

[numthreads(64, 1, 1)]
void device_functions(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    uint base = (uint)0;
    int value = (int)0;
    int argument = (int)0;

    uint n_1 = n.value;
    uint i_1 = ((blockIdx.x * 64u) + threadIdx.x);
    if ((i_1 < n_1)) {
        base = (i_1 * 10u);
        value = asint(asuint(int(i_1)) - asuint(int(35)));
        argument = int(3);
        int _e20 = value;
        const int _e21 = choose(_e20);
        uint _e22 = base;
        out_.Store(_e22*4, asuint(_e21));
        int _e25 = value;
        const float _e29 = affine(float(_e25), 1.5, int(2));
        uint _e30 = base;
        out_.Store(uint((_e30 + 1u))*4, asuint(naga_f2i32(_e29)));
        const uint _e39 = sum_steps(uint(int(5)), true);
        uint _e40 = base;
        out_.Store(uint((_e40 + 2u))*4, asuint(int(_e39)));
        const uint _e50 = sum_steps(5u, (int(0) != int(0)));
        uint _e51 = base;
        out_.Store(uint((_e51 + 3u))*4, asuint(int(_e50)));
        int _e57 = value;
        const float _e63 = affine(float(_e57), float(2u), int(true));
        uint _e64 = base;
        out_.Store(uint((_e64 + 4u))*4, asuint(naga_f2i32(_e63)));
        int _e70 = value;
        uint _e71 = base;
        out_.Store(uint((_e71 + 5u))*4, asuint(_e70));
        int _e76 = value;
        const int _e77 = choose(_e76);
        int _e78 = value;
        const int _e81 = choose(asint(asuint(_e78) + asuint(int(1))));
        uint _e83 = base;
        out_.Store(uint((_e83 + 6u))*4, asuint(asint(asuint(_e77) + asuint(_e81))));
        int _e88 = value;
        const bool _e89 = nonnegative(_e88);
        uint _e90 = base;
        out_.Store(uint((_e90 + 7u))*4, asuint(int(_e89)));
        int _e96 = argument;
        int _e97 = argument;
        argument = asint(asuint(_e97) + asuint(int(1)));
        const int _e100 = pair(_e96, _e97);
        uint _e101 = base;
        out_.Store(uint((_e101 + 8u))*4, asuint(_e100));
        int _e106 = argument;
        uint _e107 = base;
        out_.Store(uint((_e107 + 9u))*4, asuint(_e106));
    }
}
