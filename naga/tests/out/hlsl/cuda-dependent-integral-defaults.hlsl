static const int Initial_1 = int(6);

RWByteAddressBuffer output : register(u0);
ByteAddressBuffer input : register(t1);

uint chain_6_6u_6_()
{
    return uint(int(6));
}

uint chain_7_7u_7_()
{
    return uint(int(7));
}

int merged_8_8_()
{
    return int(8);
}

uint flag_0_false()
{
    return uint(false);
}

uint flag_1_true()
{
    return uint(true);
}

uint cross_u002d_1_7u()
{
    return 7u;
}

uint wide_65535ULL_65535u()
{
    return 65535u;
}

uint mixed_unsigned_4_4_()
{
    return uint(int(4));
}

int mixed_int_9_9_()
{
    return int(9);
}

uint choose_3_3_unsigned(uint value)
{
    return (value + uint(int(3)));
}

int ZeroValueint() {
    return (int)0;
}

[numthreads(4, 1, 1)]
void dependent_integral_defaults(uint3 threadIdx : SV_GroupThreadID)
{
    int Initial = (int)0;
    int state = (int)0;
    bool local = (bool)0;
    bool local_1 = (bool)0;
    int index = (int)0;
    int old = (int)0;
    int old_1 = (int)0;
    int old_2 = (int)0;
    int old_3 = (int)0;

    uint lane = threadIdx.x;
    uint base = (4u + (lane * 16u));
    Initial = int(99);
    const uint _e8 = chain_6_6u_6_();
    output.Store(base*4, asuint(_e8));
    const uint _e11 = chain_6_6u_6_();
    output.Store(uint((base + 1u))*4, asuint(_e11));
    const uint _e16 = chain_6_6u_6_();
    output.Store(uint((base + 2u))*4, asuint(_e16));
    const uint _e21 = chain_7_7u_7_();
    output.Store(uint((base + 3u))*4, asuint(_e21));
    const int _e26 = merged_8_8_();
    output.Store(uint((base + 4u))*4, asuint(uint(_e26)));
    const uint _e32 = flag_0_false();
    output.Store(uint((base + 5u))*4, asuint(_e32));
    const uint _e37 = flag_1_true();
    output.Store(uint((base + 6u))*4, asuint(_e37));
    const uint _e42 = cross_u002d_1_7u();
    output.Store(uint((base + 7u))*4, asuint(_e42));
    const uint _e47 = wide_65535ULL_65535u();
    output.Store(uint((base + 8u))*4, asuint(_e47));
    const uint _e52 = mixed_unsigned_4_4_();
    output.Store(uint((base + 9u))*4, asuint(_e52));
    const int _e57 = mixed_int_9_9_();
    output.Store(uint((base + 10u))*4, asuint(uint(_e57)));
    const uint _e64 = choose_3_3_unsigned(2u);
    output.Store(uint((base + 11u))*4, asuint(_e64));
    state = asint(asuint(int(lane)) + asuint(int(1)));
    old = ZeroValueint();
    int _e75 = state;
    old = _e75;
    int _e77 = state;
    state = asint(asuint(_e77) + asuint(int(2)));
    int _e80 = old;
    output.Store(uint((base + 12u))*4, asuint(uint(_e80)));
    local = false;
    if (false) {
        old_1 = ZeroValueint();
        int _e90 = state;
        old_1 = _e90;
        int _e92 = state;
        state = asint(asuint(_e92) + asuint(int(99)));
        int _e95 = old_1;
        local = (_e95 != int(0));
    }
    local_1 = true;
    if (true) {
    } else {
        old_2 = ZeroValueint();
        int _e102 = state;
        old_2 = _e102;
        int _e104 = state;
        state = asint(asuint(_e104) + asuint(int(99)));
        int _e107 = old_2;
        local_1 = (_e107 != int(0));
    }
    old_3 = ZeroValueint();
    int _e112 = state;
    old_3 = _e112;
    int _e114 = state;
    state = asint(asuint(_e114) + asuint(int(3)));
    int _e117 = state;
    output.Store(uint((base + 13u))*4, asuint(uint(_e117)));
    index = int(0);
    int _e125 = index;
    index = asint(asuint(_e125) + asuint(int(1)));
    int _e131 = asint(input.Load(uint(_e125)*4));
    const uint _e133 = choose_3_3_unsigned(uint(_e131));
    output.Store(uint((base + 14u))*4, asuint(_e133));
    int _e138 = index;
    output.Store(uint((base + 15u))*4, asuint(uint(_e138)));
}
