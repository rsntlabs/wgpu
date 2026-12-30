static const int N_1 = int(4);

static uint3 threadIdx_1 = (uint3)0;
RWByteAddressBuffer output : register(u0);
ByteAddressBuffer input : register(t1);

int choose(int value)
{
    return asint(asuint(value) + asuint(int(10)));
}

int self_named_4_()
{
    return int(4);
}

int inherited_5_()
{
    return int(5);
}

int value_7_()
{
    return int(7);
}

int add_3_int(int value_1)
{
    return asint(asuint(value_1) + asuint(int(3)));
}

uint add_7_unsigned(uint value_2)
{
    return (value_2 + uint(int(7)));
}

uint mixed_unsigned_5_()
{
    return uint(int(5));
}

int mixed_int_8_()
{
    return int(8);
}

uint flags_true_4u()
{
    return (uint(true) + 4u);
}

int cast_value_3_()
{
    return int(3);
}

int comma_value_2_()
{
    return int(2);
}

int shifted_4_()
{
    return int(4);
}

int choose_20_unsigned(uint value_3)
{
    return asint(asuint(int(value_3)) + asuint(int(20)));
}

int choose_20_int(int value_4)
{
    return asint(asuint(value_4) + asuint(int(20)));
}

int skipped_thread_true()
{
    return int(true);
}

int skipped_grid_false()
{
    return int(false);
}

int skipped_call_true()
{
    return int(true);
}

int ZeroValueint() {
    return (int)0;
}

[numthreads(4, 1, 1)]
void integral_template_defaults(uint3 threadIdx : SV_GroupThreadID)
{
    int N = (int)0;
    int state = (int)0;
    bool local = (bool)0;
    bool local_1 = (bool)0;
    int index = (int)0;
    int old = (int)0;
    int old_1 = (int)0;
    int old_2 = (int)0;
    int old_3 = (int)0;
    int old_4 = (int)0;

    threadIdx_1 = threadIdx;
    uint lane = threadIdx.x;
    uint base = (4u + (lane * 24u));
    N = int(99);
    const int _e9 = self_named_4_();
    output.Store(base*4, asuint(uint(_e9)));
    const int _e13 = inherited_5_();
    output.Store(uint((base + 1u))*4, asuint(uint(_e13)));
    const int _e19 = value_7_();
    output.Store(uint((base + 2u))*4, asuint(uint(_e19)));
    const int _e25 = value_7_();
    output.Store(uint((base + 3u))*4, asuint(uint(_e25)));
    const int _e31 = value_7_();
    output.Store(uint((base + 4u))*4, asuint(uint(_e31)));
    const int _e38 = add_3_int(int(2));
    output.Store(uint((base + 5u))*4, asuint(uint(_e38)));
    const uint _e45 = add_7_unsigned(3u);
    output.Store(uint((base + 6u))*4, asuint(_e45));
    const uint _e50 = mixed_unsigned_5_();
    output.Store(uint((base + 7u))*4, asuint(_e50));
    const int _e55 = mixed_int_8_();
    output.Store(uint((base + 8u))*4, asuint(uint(_e55)));
    const uint _e61 = flags_true_4u();
    output.Store(uint((base + 9u))*4, asuint(_e61));
    const int _e66 = cast_value_3_();
    output.Store(uint((base + 10u))*4, asuint(uint(_e66)));
    const int _e72 = comma_value_2_();
    output.Store(uint((base + 11u))*4, asuint(uint(_e72)));
    const int _e78 = shifted_4_();
    output.Store(uint((base + 12u))*4, asuint(uint(_e78)));
    const int _e85 = choose(int(1));
    output.Store(uint((base + 13u))*4, asuint(uint(_e85)));
    const int _e92 = choose_20_unsigned(1u);
    output.Store(uint((base + 14u))*4, asuint(uint(_e92)));
    const int _e99 = choose_20_int(int(1));
    output.Store(uint((base + 15u))*4, asuint(uint(_e99)));
    state = asint(asuint(int(lane)) + asuint(int(1)));
    old = ZeroValueint();
    int _e111 = state;
    old = _e111;
    int _e113 = state;
    state = asint(asuint(_e113) + asuint(int(2)));
    int _e116 = old;
    output.Store(uint((base + 16u))*4, asuint(uint(_e116)));
    old_1 = ZeroValueint();
    int _e124 = state;
    old_1 = _e124;
    int _e126 = state;
    state = asint(asuint(_e126) + asuint(int(3)));
    int _e129 = old_1;
    output.Store(uint((base + 17u))*4, asuint(uint(_e129)));
    local = false;
    if (false) {
        old_2 = ZeroValueint();
        int _e139 = state;
        old_2 = _e139;
        int _e141 = state;
        state = asint(asuint(_e141) + asuint(int(2)));
        int _e144 = old_2;
        local = (_e144 != int(0));
    }
    local_1 = true;
    if (true) {
    } else {
        old_3 = ZeroValueint();
        int _e151 = state;
        old_3 = _e151;
        int _e153 = state;
        state = asint(asuint(_e153) + asuint(int(2)));
        int _e156 = old_3;
        local_1 = (_e156 != int(0));
    }
    old_4 = ZeroValueint();
    int _e161 = state;
    old_4 = _e161;
    int _e163 = state;
    state = asint(asuint(_e163) + asuint(int(2)));
    int _e166 = state;
    output.Store(uint((base + 18u))*4, asuint(uint(_e166)));
    const int _e172 = skipped_thread_true();
    output.Store(uint((base + 19u))*4, asuint(uint(_e172)));
    const int _e178 = skipped_grid_false();
    output.Store(uint((base + 20u))*4, asuint(uint(_e178)));
    const int _e184 = skipped_call_true();
    output.Store(uint((base + 21u))*4, asuint(uint(_e184)));
    index = int(0);
    int _e192 = index;
    index = asint(asuint(_e192) + asuint(int(1)));
    int _e198 = asint(input.Load(uint(_e192)*4));
    const int _e199 = add_3_int(_e198);
    output.Store(uint((base + 22u))*4, asuint(uint(_e199)));
    int _e205 = index;
    output.Store(uint((base + 23u))*4, asuint(uint(_e205)));
}
