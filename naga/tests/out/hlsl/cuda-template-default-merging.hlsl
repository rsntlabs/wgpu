static const int Count_1 = int(5);

RWByteAddressBuffer output : register(u0);
ByteAddressBuffer input : register(t1);

int kind(uint value_6)
{
    return int(2);
}

uint value_unsigned_5_()
{
    return uint(int(5));
}

uint self_named_unsigned()
{
    return uint(int(9));
}

int choose_3_(int value_7)
{
    return asint(asuint(int(3)) + asuint(value_7));
}

int choose_5_(uint value_8)
{
    return asint(asuint(asint(asuint(int(20)) + asuint(int(5)))) + asuint(int(value_8)));
}

int choose_7_(int value_9)
{
    return asint(asuint(int(7)) + asuint(value_9));
}

uint caller_1_()
{
    const uint _e0 = value_unsigned_5_();
    return _e0;
}

int ZeroValueint() {
    return (int)0;
}

uint ZeroValueuint() {
    return (uint)0;
}

[numthreads(4, 1, 1)]
void template_default_merging(uint3 threadIdx : SV_GroupThreadID)
{
    int Count = (int)0;
    int state = (int)0;
    bool local = (bool)0;
    bool local_1 = (bool)0;
    int index = (int)0;
    int value = (int)0;
    int old = (int)0;
    uint value_1 = (uint)0;
    int old_1 = (int)0;
    int value_2 = (int)0;
    int old_2 = (int)0;
    int value_3 = (int)0;
    int old_3 = (int)0;
    int value_4 = (int)0;
    int old_4 = (int)0;
    int value_5 = (int)0;
    int old_5 = (int)0;

    uint lane = threadIdx.x;
    uint base = (4u + (lane * 16u));
    Count = int(99);
    const uint _e8 = value_unsigned_5_();
    output.Store(base*4, asuint(_e8));
    const uint _e11 = value_unsigned_5_();
    output.Store(uint((base + 1u))*4, asuint(_e11));
    const uint _e16 = value_unsigned_5_();
    output.Store(uint((base + 2u))*4, asuint(_e16));
    const uint _e21 = value_unsigned_5_();
    output.Store(uint((base + 3u))*4, asuint(_e21));
    const uint _e26 = self_named_unsigned();
    output.Store(uint((base + 4u))*4, asuint(_e26));
    const uint _e31 = value_unsigned_5_();
    const int _e32 = kind(_e31);
    output.Store(uint((base + 5u))*4, asuint(uint(_e32)));
    const int _e39 = choose_3_(int(1));
    output.Store(uint((base + 6u))*4, asuint(uint(_e39)));
    const int _e46 = choose_5_(1u);
    output.Store(uint((base + 7u))*4, asuint(uint(_e46)));
    const int _e53 = choose_7_(int(1));
    output.Store(uint((base + 8u))*4, asuint(uint(_e53)));
    const uint _e59 = caller_1_();
    output.Store(uint((base + 9u))*4, asuint(_e59));
    state = asint(asuint(int(lane)) + asuint(int(1)));
    value = ZeroValueint();
    old = ZeroValueint();
    value = int(1);
    int _e74 = state;
    old = _e74;
    int _e76 = value;
    int _e79 = state;
    state = asint(asuint(_e79) + asuint(asint(asuint(int(2)) + asuint(_e76))));
    int _e81 = old;
    output.Store(uint((base + 10u))*4, asuint(uint(_e81)));
    value_1 = ZeroValueuint();
    old_1 = ZeroValueint();
    value_1 = 2u;
    int _e93 = state;
    old_1 = _e93;
    uint _e95 = value_1;
    int _e99 = state;
    state = asint(asuint(_e99) + asuint(asint(asuint(int(3)) + asuint(int(_e95)))));
    int _e101 = old_1;
    output.Store(uint((base + 11u))*4, asuint(uint(_e101)));
    local = false;
    if (false) {
        value_2 = ZeroValueint();
        old_2 = ZeroValueint();
        value_2 = int(9);
        int _e115 = state;
        old_2 = _e115;
        int _e117 = value_2;
        int _e120 = state;
        state = asint(asuint(_e120) + asuint(asint(asuint(int(2)) + asuint(_e117))));
        int _e122 = old_2;
        local = (_e122 != int(0));
    }
    local_1 = true;
    if (true) {
    } else {
        value_3 = ZeroValueint();
        old_3 = ZeroValueint();
        value_3 = int(9);
        int _e133 = state;
        old_3 = _e133;
        int _e135 = value_3;
        int _e138 = state;
        state = asint(asuint(_e138) + asuint(asint(asuint(int(2)) + asuint(_e135))));
        int _e140 = old_3;
        local_1 = (_e140 != int(0));
    }
    value_4 = ZeroValueint();
    old_4 = ZeroValueint();
    value_4 = int(0);
    int _e149 = state;
    old_4 = _e149;
    int _e151 = value_4;
    int _e154 = state;
    state = asint(asuint(_e154) + asuint(asint(asuint(int(2)) + asuint(_e151))));
    int _e156 = state;
    output.Store(uint((base + 12u))*4, asuint(uint(_e156)));
    index = int(0);
    int _e164 = index;
    index = asint(asuint(_e164) + asuint(int(1)));
    int _e170 = asint(input.Load(uint(_e164)*4));
    value_5 = ZeroValueint();
    old_5 = ZeroValueint();
    value_5 = _e170;
    int _e176 = state;
    old_5 = _e176;
    int _e178 = value_5;
    int _e181 = state;
    state = asint(asuint(_e181) + asuint(asint(asuint(int(2)) + asuint(_e178))));
    int _e183 = old_5;
    output.Store(uint((base + 13u))*4, asuint(uint(_e183)));
    int _e189 = state;
    output.Store(uint((base + 14u))*4, asuint(uint(_e189)));
    int _e195 = index;
    output.Store(uint((base + 15u))*4, asuint(uint(_e195)));
}
