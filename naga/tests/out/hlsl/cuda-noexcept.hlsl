static const bool Safe = true;

RWByteAddressBuffer output : register(u0);

int choose_noexcept(int value_1)
{
    return asint(asuint(int(10)) + asuint(value_1));
}

int choose_noexcept_1(uint value_2)
{
    return asint(asuint(int(20)) + asuint(int(value_2)));
}

uint combined_noexcept(uint a, uint b)
{
    return ((((a & 65535u) + (b & 65535u)) & 65535u) | (((((a >> 16u) & 65535u) + ((b >> 16u) & 65535u)) & 65535u) << 16u));
}

int skipped_noexcept()
{
    bool local_3 = (bool)0;

    return int(7);
}

int converted_noexcept()
{
    return int(9);
}

int false_noexcept()
{
    return int(13);
}

int reverse_noexcept()
{
    return int(14);
}

int default_noexcept(int value_3)
{
    return asint(asuint(value_3) + asuint(int(4)));
}

int float_bool_noexcept()
{
    return int(15);
}

int ZeroValueint() {
    return (int)0;
}

uint ZeroValueuint() {
    return (uint)0;
}

[numthreads(4, 1, 1)]
void noexcept_helpers(uint3 threadIdx : SV_GroupThreadID)
{
    int value = (int)0;
    bool local = (bool)0;
    bool local_1 = (bool)0;
    int local_2 = (int)0;
    int amount = (int)0;
    int old = (int)0;
    int amount_1 = (int)0;
    int old_1 = (int)0;
    uint scale = (uint)0;
    uint scale_1 = (uint)0;
    int amount_2 = (int)0;
    int old_2 = (int)0;
    int amount_3 = (int)0;
    int old_3 = (int)0;
    int amount_4 = (int)0;
    int old_4 = (int)0;
    int amount_5 = (int)0;
    int old_5 = (int)0;
    int amount_6 = (int)0;
    int old_6 = (int)0;

    uint lane = threadIdx.x;
    uint base = (4u + (lane * 18u));
    value = asint(asuint(int(lane)) + asuint(int(1)));
    amount = ZeroValueint();
    old = ZeroValueint();
    amount = int(2);
    int _e16 = value;
    old = _e16;
    int _e18 = amount;
    int _e19 = value;
    value = asint(asuint(_e19) + asuint(_e18));
    int _e21 = old;
    output.Store(base*4, asuint(uint(_e21)));
    amount_1 = ZeroValueint();
    old_1 = ZeroValueint();
    amount_1 = int(5);
    int _e31 = value;
    old_1 = _e31;
    int _e33 = amount_1;
    int _e34 = value;
    value = asint(asuint(_e34) + asuint(_e33));
    int _e36 = old_1;
    output.Store(uint((base + 1u))*4, asuint(uint(_e36)));
    int _e42 = value;
    output.Store(uint((base + 2u))*4, asuint(uint(_e42)));
    const int _e49 = choose_noexcept(int(1));
    output.Store(uint((base + 3u))*4, asuint(uint(_e49)));
    const int _e56 = choose_noexcept_1(1u);
    output.Store(uint((base + 4u))*4, asuint(uint(_e56)));
    scale = ZeroValueuint();
    scale = 3u;
    int _e66 = value;
    value = asint(asuint(_e66) + asuint(int(1)));
    uint _e70 = scale;
    scale_1 = ZeroValueuint();
    scale_1 = 5u;
    int _e76 = value;
    value = asint(asuint(_e76) + asuint(int(1)));
    uint _e80 = scale_1;
    const uint _e82 = combined_noexcept((uint(_e66) * _e70), (uint(_e76) * _e80));
    output.Store(uint((base + 5u))*4, asuint(_e82));
    int _e87 = value;
    output.Store(uint((base + 6u))*4, asuint(uint(_e87)));
    local = false;
    if (false) {
        amount_2 = ZeroValueint();
        old_2 = ZeroValueint();
        amount_2 = int(2);
        int _e101 = value;
        old_2 = _e101;
        int _e103 = amount_2;
        int _e104 = value;
        value = asint(asuint(_e104) + asuint(_e103));
        int _e106 = old_2;
        local = (_e106 != int(0));
    }
    local_1 = true;
    if (true) {
    } else {
        amount_3 = ZeroValueint();
        old_3 = ZeroValueint();
        amount_3 = int(2);
        int _e117 = value;
        old_3 = _e117;
        int _e119 = amount_3;
        int _e120 = value;
        value = asint(asuint(_e120) + asuint(_e119));
        int _e122 = old_3;
        local_1 = (_e122 != int(0));
    }
    if (((lane & 1u) == 0u)) {
        amount_4 = ZeroValueint();
        old_4 = ZeroValueint();
        amount_4 = int(2);
        int _e135 = value;
        old_4 = _e135;
        int _e137 = amount_4;
        int _e138 = value;
        value = asint(asuint(_e138) + asuint(_e137));
        int _e140 = old_4;
        local_2 = _e140;
    } else {
        amount_5 = ZeroValueint();
        old_5 = ZeroValueint();
        amount_5 = int(3);
        int _e148 = value;
        old_5 = _e148;
        int _e150 = amount_5;
        int _e151 = value;
        value = asint(asuint(_e151) + asuint(_e150));
        int _e153 = old_5;
        local_2 = _e153;
    }
    int _e155 = value;
    output.Store(uint((base + 7u))*4, asuint(uint(_e155)));
    amount_6 = ZeroValueint();
    old_6 = ZeroValueint();
    amount_6 = int(2);
    int _e167 = value;
    old_6 = _e167;
    int _e169 = amount_6;
    int _e170 = value;
    value = asint(asuint(_e170) + asuint(_e169));
    int _e172 = value;
    output.Store(uint((base + 8u))*4, asuint(uint(_e172)));
    int _e178 = value;
    output.Store(uint((base + 9u))*4, asuint(uint(asint(asuint(_e178) + asuint(int(1))))));
    int _e186 = value;
    output.Store(uint((base + 10u))*4, asuint(uint(asint(asuint(_e186) + asuint(int(2))))));
    int _e194 = value;
    output.Store(uint((base + 11u))*4, asuint(uint(asint(asuint(_e194) + asuint(int(3))))));
    const int _e202 = skipped_noexcept();
    output.Store(uint((base + 12u))*4, asuint(uint(_e202)));
    const int _e208 = converted_noexcept();
    output.Store(uint((base + 13u))*4, asuint(uint(_e208)));
    const int _e214 = false_noexcept();
    output.Store(uint((base + 14u))*4, asuint(uint(_e214)));
    const int _e220 = reverse_noexcept();
    output.Store(uint((base + 15u))*4, asuint(uint(_e220)));
    const int _e227 = default_noexcept(int(3));
    output.Store(uint((base + 16u))*4, asuint(uint(_e227)));
    const int _e233 = float_bool_noexcept();
    output.Store(uint((base + 17u))*4, asuint(uint(_e233)));
}
