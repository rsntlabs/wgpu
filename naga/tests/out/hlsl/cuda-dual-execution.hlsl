struct type_5 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

RWByteAddressBuffer out_ : register(u0);
ByteAddressBuffer input : register(t1);
cbuffer n : register(b2) { type_5 n; }

int step_(int value_1)
{
    int value_2 = (int)0;

    value_2 = value_1;
    int _e3 = value_2;
    value_2 = asint(asuint(_e3) + asuint(int(3)));
    int _e5 = value_2;
    return _e5;
}

int doubled(int value_3)
{
    const int _e1 = step_(value_3);
    return asint(asuint(_e1) * asuint(int(2)));
}

uint advance(uint value_4)
{
    return (value_4 + 5u);
}

uint retreat(uint value_5)
{
    return (value_5 - 2u);
}

float scale(float value_6, int bias)
{
    return ((value_6 * 2.0) + float(bias));
}

bool same(int left, int right)
{
    return (left == right);
}

void consume(bool stop, int value_7)
{
    int value_8 = (int)0;

    value_8 = value_7;
    if (stop) {
        return;
    }
    int _e3 = value_8;
    const int _e4 = doubled(_e3);
    value_8 = _e4;
    return;
}

void forward(bool stop_1, int value_9)
{
    const int _e2 = step_(value_9);
    consume(stop_1, _e2);
    return;
}

int device_only(int value_10)
{
    const int _e1 = step_(value_10);
    return asint(asuint(_e1) + asuint(int(1)));
}

uint naga_mod(uint lhs, uint rhs) {
    return lhs % (rhs == 0u ? 1u : rhs);
}

int naga_f2i32(float value) {
    return int(clamp(value, -2147483600.0, 2147483500.0));
}

[numthreads(64, 1, 1)]
void dual_execution(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    uint base = (uint)0;
    int value = (int)0;

    uint n_1 = n.value;
    uint i = ((blockIdx.x * 64u) + threadIdx.x);
    if ((i < n_1)) {
        base = (i * 12u);
        int _e16 = asint(input.Load(i*4));
        value = _e16;
        int _e18 = value;
        const int _e19 = step_(_e18);
        uint _e20 = base;
        out_.Store(_e20*4, asuint(_e19));
        int _e23 = value;
        uint _e24 = base;
        out_.Store(uint((_e24 + 1u))*4, asuint(_e23));
        int _e29 = value;
        const int _e30 = doubled(_e29);
        uint _e31 = base;
        out_.Store(uint((_e31 + 2u))*4, asuint(_e30));
        int _e36 = value;
        const uint _e38 = advance(uint(_e36));
        uint _e39 = base;
        out_.Store(uint((_e39 + 3u))*4, asuint(int(_e38)));
        int _e45 = value;
        const uint _e47 = retreat(uint(_e45));
        uint _e48 = base;
        out_.Store(uint((_e48 + 4u))*4, asuint(int(_e47)));
        int _e54 = value;
        const float _e57 = scale(float(_e54), int(4));
        uint _e58 = base;
        out_.Store(uint((_e58 + 5u))*4, asuint(naga_f2i32(_e57)));
        int _e64 = value;
        int _e66 = asint(input.Load(i*4));
        const bool _e67 = same(_e64, _e66);
        uint _e68 = base;
        out_.Store(uint((_e68 + 6u))*4, asuint(int(_e67)));
        int _e78 = value;
        value = asint(asuint(_e78) + asuint(int(1)));
        consume((naga_mod(i, 2u) == 0u), _e78);
        int _e81 = value;
        uint _e82 = base;
        out_.Store(uint((_e82 + 7u))*4, asuint(_e81));
        int _e91 = value;
        value = asint(asuint(_e91) + asuint(int(1)));
        forward((naga_mod(i, 2u) != 0u), _e91);
        int _e94 = value;
        uint _e95 = base;
        out_.Store(uint((_e95 + 8u))*4, asuint(_e94));
        int _e100 = value;
        int _e102 = asint(input.Load(i*4));
        const bool _e103 = same(_e100, _e102);
        uint _e104 = base;
        out_.Store(uint((_e104 + 9u))*4, asuint(int(_e103)));
        int _e110 = value;
        const int _e111 = step_(_e110);
        const int _e112 = device_only(_e111);
        uint _e113 = base;
        out_.Store(uint((_e113 + 10u))*4, asuint(_e112));
        int _e118 = value;
        uint _e119 = base;
        out_.Store(uint((_e119 + 11u))*4, asuint(_e118));
    }
}
