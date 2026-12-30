struct type_5 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

RWByteAddressBuffer out_ : register(u0);
ByteAddressBuffer input : register(t1);
cbuffer n : register(b2) { type_5 n; }

bool classify(bool value_1)
{
    return !(value_1);
}

int classify_1(int value_2)
{
    return asint(asuint(value_2) + asuint(int(10)));
}

uint classify_2(uint value_3)
{
    return (value_3 + 20u);
}

float classify_3(float value_4)
{
    return ((value_4 * 1.5) + 0.5);
}

int naga_f2i32(float value) {
    return int(clamp(value, -2147483600.0, 2147483500.0));
}

int rank(int left, float right)
{
    return asint(asuint(asint(asuint(left) * asuint(int(10)))) + asuint(naga_f2i32(right)));
}

int rank_1(float left_1, int right_1)
{
    return asint(asuint(asint(asuint(int(100)) + asuint(asint(asuint(naga_f2i32(left_1)) * asuint(int(10)))))) + asuint(right_1));
}

int pair(float left_2, int right_2)
{
    return asint(asuint(asint(asuint(naga_f2i32(left_2)) * asuint(int(10)))) + asuint(right_2));
}

int promote(uint left_3, float right_3)
{
    return asint(asuint(asint(asuint(int(200)) + asuint(int(left_3)))) + asuint(naga_f2i32(right_3)));
}

void touch(bool stop, int value_5)
{
    int value_6 = (int)0;

    value_6 = value_5;
    if (stop) {
        return;
    }
    int _e3 = value_6;
    const int _e4 = classify_1(_e3);
    value_6 = _e4;
    return;
}

int touch_1(int value_7)
{
    const int _e1 = classify_1(value_7);
    return asint(asuint(_e1) + asuint(int(3)));
}

int stage(int value_8)
{
    return asint(asuint(value_8) + asuint(int(2)));
}

int frozen(float value_9)
{
    const int _e2 = stage(naga_f2i32(value_9));
    return _e2;
}

int stage_1(float value_10)
{
    return asint(asuint(naga_f2i32(value_10)) + asuint(int(100)));
}

uint naga_mod(uint lhs, uint rhs) {
    return lhs % (rhs == 0u ? 1u : rhs);
}

[numthreads(64, 1, 1)]
void scalar_overloads(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    uint base = (uint)0;
    int value = (int)0;
    bool choose = (bool)0;
    int effect = (int)0;
    int nested = (int)0;
    int argument = (int)0;
    int captured = (int)0;

    uint n_1 = n.value;
    uint i = ((blockIdx.x * 64u) + threadIdx.x);
    if ((i < n_1)) {
        base = (i * 13u);
        int _e16 = asint(input.Load(i*4));
        value = _e16;
        choose = (naga_mod(i, 2u) == 0u);
        bool _e23 = choose;
        const bool _e24 = classify(_e23);
        uint _e25 = base;
        out_.Store(_e25*4, asuint(int(_e24)));
        int _e29 = value;
        const int _e30 = classify_1(_e29);
        uint _e31 = base;
        out_.Store(uint((_e31 + 1u))*4, asuint(_e30));
        int _e36 = value;
        const uint _e40 = classify_2(uint(asint(asuint(_e36) + asuint(int(16)))));
        uint _e41 = base;
        out_.Store(uint((_e41 + 2u))*4, asuint(int(_e40)));
        int _e47 = value;
        const float _e49 = classify_3(float(_e47));
        uint _e50 = base;
        out_.Store(uint((_e50 + 3u))*4, asuint(naga_f2i32(_e49)));
        bool _e56 = choose;
        int _e57 = value;
        const int _e62 = rank(int(_e56), (float(_e57) + 0.5));
        uint _e63 = base;
        out_.Store(uint((_e63 + 4u))*4, asuint(_e62));
        int _e68 = value;
        bool _e72 = choose;
        const int _e74 = rank_1((float(_e68) + 0.5), int(_e72));
        uint _e75 = base;
        out_.Store(uint((_e75 + 5u))*4, asuint(_e74));
        int _e80 = value;
        int _e84 = value;
        const int _e86 = promote(uint(asint(asuint(_e80) + asuint(int(16)))), float(_e84));
        uint _e87 = base;
        out_.Store(uint((_e87 + 6u))*4, asuint(_e86));
        int _e92 = value;
        effect = _e92;
        bool _e94 = choose;
        int _e95 = effect;
        effect = asint(asuint(_e95) + asuint(int(1)));
        touch(_e94, _e95);
        int _e98 = effect;
        uint _e99 = base;
        out_.Store(uint((_e99 + 7u))*4, asuint(_e98));
        int _e104 = effect;
        const int _e105 = touch_1(_e104);
        uint _e106 = base;
        out_.Store(uint((_e106 + 8u))*4, asuint(_e105));
        int _e111 = value;
        const int _e115 = frozen((float(_e111) + 0.75));
        uint _e116 = base;
        out_.Store(uint((_e116 + 9u))*4, asuint(_e115));
        int _e121 = value;
        const int _e125 = stage_1((float(_e121) + 0.75));
        uint _e126 = base;
        out_.Store(uint((_e126 + 10u))*4, asuint(_e125));
        int _e131 = effect;
        effect = asint(asuint(_e131) + asuint(int(1)));
        const int _e134 = classify_1(_e131);
        const int _e135 = touch_1(_e134);
        nested = _e135;
        int _e137 = nested;
        int _e140 = effect;
        uint _e142 = base;
        out_.Store(uint((_e142 + 11u))*4, asuint(asint(asuint(asint(asuint(_e137) * asuint(int(10)))) + asuint(_e140))));
        int _e147 = value;
        argument = asint(asuint(_e147) + asuint(int(8)));
        int _e151 = argument;
        int _e152 = argument;
        argument = asint(asuint(_e152) + asuint(int(1)));
        const int _e156 = pair(float(_e151), _e152);
        captured = _e156;
        int _e158 = captured;
        int _e161 = argument;
        uint _e163 = base;
        out_.Store(uint((_e163 + 12u))*4, asuint(asint(asuint(asint(asuint(_e158) * asuint(int(100)))) + asuint(_e161))));
    }
}
