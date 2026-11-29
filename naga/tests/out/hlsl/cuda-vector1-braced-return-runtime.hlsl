struct int1_ {
    int x;
};

struct uint1_ {
    uint x;
};

struct float1_ {
    float x;
};

struct type_5 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);
cbuffer count : register(b2) { type_5 count; }

int1_ ZeroValueint1_() {
    return (int1_)0;
}

int1_ return1_zero()
{
    int1_ local_26 = (int1_)0;

    local_26 = ZeroValueint1_();
    int1_ _e2 = local_26;
    const int1_ int1_1 = _e2;
    return int1_1;
}

uint1_ ZeroValueuint1_() {
    return (uint1_)0;
}

uint1_ return1_uzero()
{
    uint1_ local_27 = (uint1_)0;

    local_27 = ZeroValueuint1_();
    uint1_ _e2 = local_27;
    const uint1_ uint1_1 = _e2;
    return uint1_1;
}

float1_ ZeroValuefloat1_() {
    return (float1_)0;
}

float1_ return1_fzero()
{
    float1_ local_28 = (float1_)0;

    local_28 = ZeroValuefloat1_();
    float1_ _e2 = local_28;
    const float1_ float1_1 = _e2;
    return float1_1;
}

uint1_ return1_word(uint value)
{
    uint1_ local_29 = (uint1_)0;

    local_29.x = value;
    uint1_ _e3 = local_29;
    const uint1_ uint1_2 = _e3;
    return uint1_2;
}

float1_ return1_real()
{
    float1_ local_30 = (float1_)0;

    local_30.x = float(int(3));
    float1_ _e4 = local_30;
    const float1_ float1_2 = _e4;
    return float1_2;
}

float1_ return1_real_copy(float1_ value_1)
{
    float1_ value_2 = (float1_)0;
    float1_ local_31 = (float1_)0;

    value_2 = value_1;
    float1_ _e3 = value_2;
    local_31 = _e3;
    float1_ _e4 = local_31;
    const float1_ float1_3 = _e4;
    return float1_3;
}

int1_ return1_copy_int1_(int1_ value_3)
{
    int1_ value_4 = (int1_)0;
    int1_ local_32 = (int1_)0;

    value_4 = value_3;
    int1_ _e3 = value_4;
    local_32 = _e3;
    int1_ _e4 = local_32;
    const int1_ int1_2 = _e4;
    return int1_2;
}

uint1_ return1_copy_uint1_(uint1_ value_5)
{
    uint1_ value_6 = (uint1_)0;
    uint1_ local_33 = (uint1_)0;

    value_6 = value_5;
    uint1_ _e3 = value_6;
    local_33 = _e3;
    uint1_ _e4 = local_33;
    const uint1_ uint1_3 = _e4;
    return uint1_3;
}

int1_ Constructint1_(int arg0) {
    int1_ ret = (int1_)0;
    ret.x = arg0;
    return ret;
}

bool ZeroValuebool() {
    return (bool)0;
}

int ZeroValueint() {
    return (int)0;
}

uint ZeroValueuint() {
    return (uint)0;
}

int naga_f2i32(float value) {
    return int(clamp(value, -2147483600.0, 2147483500.0));
}

[numthreads(4, 1, 1)]
void vector1_braced_return(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    uint1_ empty_word = (uint1_)0;
    uint local = (uint)0;
    float1_ empty_real = (float1_)0;
    uint local_1 = (uint)0;
    uint1_ word = (uint1_)0;
    uint local_2 = (uint)0;
    float1_ real = (float1_)0;
    uint local_3 = (uint)0;
    uint counter = (uint)0;
    uint local_4 = (uint)0;
    int1_ local_5 = (int1_)0;
    uint local_6 = (uint)0;
    uint local_7 = (uint)0;
    uint1_ copied = (uint1_)0;
    uint local_8 = (uint)0;
    float1_ copied_real = (float1_)0;
    uint local_9 = (uint)0;
    bool early = (bool)0;
    int1_ local_10 = (int1_)0;
    int local_11 = (int)0;
    int1_ local_12 = (int1_)0;
    int local_13 = (int)0;
    uint local_14 = (uint)0;
    uint local_15 = (uint)0;
    uint local_16 = (uint)0;
    uint local_17 = (uint)0;
    bool local_18 = (bool)0;
    uint local_19 = (uint)0;
    uint local_20 = (uint)0;
    uint local_21 = (uint)0;
    uint local_22 = (uint)0;
    uint local_23 = (uint)0;
    int1_ local_24 = (int1_)0;
    int1_ local_25 = (int1_)0;

    uint count_1 = count.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    uint base = (1u + (lane * 12u));
    const int1_ _e15 = return1_zero();
    {
        int1_ _value2 = _e15;
        output.Store(base*4+0, asuint(_value2.x));
    }
    const uint1_ _e18 = return1_uzero();
    empty_word = _e18;
    uint _e21 = empty_word.x;
    local = uint((base + 1u));
    uint _e28 = local;
    {
        int1_ _value2 = Constructint1_(int(_e21));
        output.Store(_e28*4+0, asuint(_value2.x));
    }
    const float1_ _e30 = return1_fzero();
    empty_real = _e30;
    float _e33 = empty_real.x;
    local_1 = uint((base + 2u));
    uint _e40 = local_1;
    {
        int1_ _value2 = Constructint1_(naga_f2i32(_e33));
        output.Store(_e40*4+0, asuint(_value2.x));
    }
    int _e45 = asint(input.Load(0+lane*4));
    const uint1_ _e47 = return1_word(uint(_e45));
    word = _e47;
    uint _e50 = word.x;
    local_2 = uint((base + 3u));
    uint _e57 = local_2;
    {
        int1_ _value2 = Constructint1_(int(_e50));
        output.Store(_e57*4+0, asuint(_value2.x));
    }
    const float1_ _e59 = return1_real();
    real = _e59;
    float _e62 = real.x;
    local_3 = uint((base + 4u));
    uint _e69 = local_3;
    {
        int1_ _value2 = Constructint1_(naga_f2i32(_e62));
        output.Store(_e69*4+0, asuint(_value2.x));
    }
    counter = 0u;
    early = ZeroValuebool();
    local_10 = ZeroValueint1_();
    local_11 = ZeroValueint();
    local_12 = ZeroValueint1_();
    local_13 = ZeroValueint();
    local_14 = ZeroValueuint();
    local_15 = ZeroValueuint();
    local_16 = ZeroValueuint();
    local_17 = ZeroValueuint();
    local_18 = false;
    uint2 loop_bound = uint2(4294967295u, 4294967295u);
    while(true) {
        if (all(loop_bound == uint2(0u, 0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        early = ((lane & 1u) != 0u);
        bool _e98 = early;
        if (_e98) {
            uint _e99 = counter;
            local_19 = _e99;
            uint _e101 = local_19;
            local_14 = _e101;
            uint _e103 = local_14;
            counter = (_e103 + uint(int(1)));
            uint _e107 = counter;
            local_20 = _e107;
            uint _e109 = local_20;
            local_15 = _e109;
            uint _e111 = local_15;
            local_11 = int(_e111);
            int _e114 = local_11;
            local_10.x = _e114;
            int1_ _e117 = local_10;
            local_5 = _e117;
            local_18 = true;
            break;
        }
        uint _e120 = counter;
        local_21 = _e120;
        uint _e122 = local_21;
        counter = (_e122 + 3u);
        uint _e125 = counter;
        local_22 = _e125;
        uint _e127 = local_22;
        local_16 = _e127;
        uint _e129 = local_16;
        counter = (_e129 + uint(int(1)));
        uint _e133 = counter;
        local_23 = _e133;
        uint _e135 = local_23;
        local_17 = _e135;
        uint _e137 = local_17;
        local_13 = int(_e137);
        int _e140 = local_13;
        local_12.x = _e140;
        int1_ _e143 = local_12;
        local_5 = _e143;
        local_18 = true;
        break;
        break;
    }
    int1_ _e147 = local_5;
    local_4 = uint((base + 5u));
    uint _e152 = local_4;
    {
        int1_ _value2 = _e147;
        output.Store(_e152*4+0, asuint(_value2.x));
    }
    uint _e154 = counter;
    local_6 = uint((base + 6u));
    uint _e161 = local_6;
    {
        int1_ _value2 = Constructint1_(int(_e154));
        output.Store(_e161*4+0, asuint(_value2.x));
    }
    int1_ _e164 = Constructint1_(asint(input.Load(lane*4+0)));
    local_25 = _e164;
    int1_ _e166 = local_25;
    local_24 = _e166;
    int1_ _e168 = local_24;
    const int1_ _e169 = return1_copy_int1_(_e168);
    local_7 = uint((base + 7u));
    uint _e174 = local_7;
    {
        int1_ _value2 = _e169;
        output.Store(_e174*4+0, asuint(_value2.x));
    }
    int _e178 = asint(input.Load(0+lane*4));
    const uint1_ _e182 = return1_word((uint(_e178) + 1u));
    const uint1_ _e183 = return1_copy_uint1_(_e182);
    copied = _e183;
    uint _e186 = copied.x;
    local_8 = uint((base + 8u));
    uint _e193 = local_8;
    {
        int1_ _value2 = Constructint1_(int(_e186));
        output.Store(_e193*4+0, asuint(_value2.x));
    }
    float1_ _e195 = real;
    const float1_ _e196 = return1_real_copy(_e195);
    copied_real = _e196;
    float _e199 = copied_real.x;
    local_9 = uint((base + 9u));
    uint _e206 = local_9;
    {
        int1_ _value2 = Constructint1_(naga_f2i32(_e199));
        output.Store(_e206*4+0, asuint(_value2.x));
    }
}
