struct type_5 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

RWByteAddressBuffer out_ : register(u0);
ByteAddressBuffer input : register(t1);
cbuffer n : register(b2) { type_5 n; }

int increment(int value_1)
{
    int value_2 = (int)0;

    value_2 = value_1;
    int _e3 = value_2;
    value_2 = asint(asuint(_e3) + asuint(int(2)));
    int _e5 = value_2;
    return _e5;
}

int twice(int value_3)
{
    const int _e1 = increment(value_3);
    return asint(asuint(_e1) * asuint(int(2)));
}

int advance(int value_4)
{
    const int _e1 = twice(value_4);
    return asint(asuint(_e1) + asuint(int(1)));
}

int retreat(int value_5)
{
    return asint(asuint(value_5) - asuint(int(3)));
}

float scaled(float value_6)
{
    return ((value_6 * 1.5) + 0.5);
}

bool differs(int value_7, int other)
{
    return (value_7 != other);
}

void consume(bool stop, int value_8)
{
    int value_9 = (int)0;

    value_9 = value_8;
    if (stop) {
        return;
    }
    int _e3 = value_9;
    const int _e4 = advance(_e3);
    value_9 = _e4;
    return;
}

void forward(bool stop_1, int value_10)
{
    const int _e2 = retreat(value_10);
    consume(stop_1, _e2);
    return;
}

uint plus_one(uint value_11)
{
    return (value_11 + 1u);
}

uint naga_mod(uint lhs, uint rhs) {
    return lhs % (rhs == 0u ? 1u : rhs);
}

int naga_f2i32(float value) {
    return int(clamp(value, -2147483600.0, 2147483500.0));
}

[numthreads(64, 1, 1)]
void function_specifiers(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    uint base = (uint)0;
    int value = (int)0;
    bool choose = (bool)0;
    int effect = (int)0;

    uint n_1 = n.value;
    uint i = ((blockIdx.x * 64u) + threadIdx.x);
    if ((i < n_1)) {
        base = (i * 12u);
        int _e16 = asint(input.Load(i*4));
        value = _e16;
        choose = (naga_mod(i, 2u) == 0u);
        int _e23 = value;
        const int _e24 = increment(_e23);
        uint _e25 = base;
        out_.Store(_e25*4, asuint(_e24));
        int _e28 = value;
        const int _e29 = twice(_e28);
        uint _e30 = base;
        out_.Store(uint((_e30 + 1u))*4, asuint(_e29));
        int _e35 = value;
        const int _e36 = advance(_e35);
        uint _e37 = base;
        out_.Store(uint((_e37 + 2u))*4, asuint(_e36));
        int _e42 = value;
        const int _e43 = retreat(_e42);
        uint _e44 = base;
        out_.Store(uint((_e44 + 3u))*4, asuint(_e43));
        int _e49 = value;
        const float _e51 = scaled(float(_e49));
        uint _e52 = base;
        out_.Store(uint((_e52 + 4u))*4, asuint(naga_f2i32(_e51)));
        int _e58 = value;
        int _e60 = asint(input.Load(i*4));
        const bool _e61 = differs(_e58, _e60);
        uint _e62 = base;
        out_.Store(uint((_e62 + 5u))*4, asuint(int(_e61)));
        int _e68 = value;
        effect = _e68;
        bool _e70 = choose;
        int _e71 = effect;
        effect = asint(asuint(_e71) + asuint(int(1)));
        consume(_e70, _e71);
        int _e74 = effect;
        uint _e75 = base;
        out_.Store(uint((_e75 + 6u))*4, asuint(_e74));
        bool _e80 = choose;
        int _e82 = effect;
        effect = asint(asuint(_e82) + asuint(int(1)));
        forward(!(_e80), _e82);
        int _e85 = effect;
        uint _e86 = base;
        out_.Store(uint((_e86 + 7u))*4, asuint(_e85));
        int _e91 = effect;
        const int _e92 = advance(_e91);
        uint _e93 = base;
        out_.Store(uint((_e93 + 8u))*4, asuint(_e92));
        int _e98 = effect;
        const uint _e102 = plus_one(uint(asint(asuint(_e98) + asuint(int(16)))));
        uint _e103 = base;
        out_.Store(uint((_e103 + 9u))*4, asuint(int(_e102)));
        int _e109 = effect;
        int _e111 = asint(input.Load(i*4));
        const bool _e112 = differs(_e109, _e111);
        uint _e113 = base;
        out_.Store(uint((_e113 + 10u))*4, asuint(int(_e112)));
        int _e119 = effect;
        uint _e120 = base;
        out_.Store(uint((_e120 + 11u))*4, asuint(_e119));
    }
}
