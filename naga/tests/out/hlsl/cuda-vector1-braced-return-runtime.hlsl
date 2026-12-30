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
    int1_ local_10 = (int1_)0;

    local_10 = ZeroValueint1_();
    int1_ _e2 = local_10;
    const int1_ int1_1 = _e2;
    return int1_1;
}

uint1_ ZeroValueuint1_() {
    return (uint1_)0;
}

uint1_ return1_uzero()
{
    uint1_ local_11 = (uint1_)0;

    local_11 = ZeroValueuint1_();
    uint1_ _e2 = local_11;
    const uint1_ uint1_1 = _e2;
    return uint1_1;
}

float1_ ZeroValuefloat1_() {
    return (float1_)0;
}

float1_ return1_fzero()
{
    float1_ local_12 = (float1_)0;

    local_12 = ZeroValuefloat1_();
    float1_ _e2 = local_12;
    const float1_ float1_1 = _e2;
    return float1_1;
}

uint1_ return1_word(uint value)
{
    uint1_ local_13 = (uint1_)0;

    local_13.x = value;
    uint1_ _e3 = local_13;
    const uint1_ uint1_2 = _e3;
    return uint1_2;
}

float1_ return1_real()
{
    float1_ local_14 = (float1_)0;

    local_14.x = float(int(3));
    float1_ _e4 = local_14;
    const float1_ float1_2 = _e4;
    return float1_2;
}

float1_ return1_real_copy(float1_ value_1)
{
    float1_ value_2 = (float1_)0;
    float1_ local_15 = (float1_)0;

    value_2 = value_1;
    float1_ _e3 = value_2;
    local_15 = _e3;
    float1_ _e4 = local_15;
    const float1_ float1_3 = _e4;
    return float1_3;
}

int1_ return1_copy_int1_(int1_ value_3)
{
    int1_ value_4 = (int1_)0;
    int1_ local_16 = (int1_)0;

    value_4 = value_3;
    int1_ _e3 = value_4;
    local_16 = _e3;
    int1_ _e4 = local_16;
    const int1_ int1_2 = _e4;
    return int1_2;
}

uint1_ return1_copy_uint1_(uint1_ value_5)
{
    uint1_ value_6 = (uint1_)0;
    uint1_ local_17 = (uint1_)0;

    value_6 = value_5;
    uint1_ _e3 = value_6;
    local_17 = _e3;
    uint1_ _e4 = local_17;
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
    float1_ empty_real = (float1_)0;
    uint1_ word = (uint1_)0;
    float1_ real = (float1_)0;
    uint counter = (uint)0;
    int1_ local = (int1_)0;
    uint1_ copied = (uint1_)0;
    float1_ copied_real = (float1_)0;
    bool early = (bool)0;
    int1_ local_1 = (int1_)0;
    int local_2 = (int)0;
    int1_ local_3 = (int1_)0;
    int local_4 = (int)0;
    uint local_5 = (uint)0;
    uint local_6 = (uint)0;
    uint local_7 = (uint)0;
    uint local_8 = (uint)0;
    bool local_9 = (bool)0;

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
    {
        int1_ _value2 = Constructint1_(int(_e21));
        output.Store(uint((base + 1u))*4+0, asuint(_value2.x));
    }
    const float1_ _e28 = return1_fzero();
    empty_real = _e28;
    float _e31 = empty_real.x;
    {
        int1_ _value2 = Constructint1_(naga_f2i32(_e31));
        output.Store(uint((base + 2u))*4+0, asuint(_value2.x));
    }
    int _e41 = asint(input.Load(0+lane*4));
    const uint1_ _e43 = return1_word(uint(_e41));
    word = _e43;
    uint _e46 = word.x;
    {
        int1_ _value2 = Constructint1_(int(_e46));
        output.Store(uint((base + 3u))*4+0, asuint(_value2.x));
    }
    const float1_ _e53 = return1_real();
    real = _e53;
    float _e56 = real.x;
    {
        int1_ _value2 = Constructint1_(naga_f2i32(_e56));
        output.Store(uint((base + 4u))*4+0, asuint(_value2.x));
    }
    counter = 0u;
    early = ZeroValuebool();
    local_1 = ZeroValueint1_();
    local_2 = ZeroValueint();
    local_3 = ZeroValueint1_();
    local_4 = ZeroValueint();
    local_5 = ZeroValueuint();
    local_6 = ZeroValueuint();
    local_7 = ZeroValueuint();
    local_8 = ZeroValueuint();
    local_9 = false;
    uint2 loop_bound = uint2(4294967295u, 4294967295u);
    while(true) {
        if (all(loop_bound == uint2(0u, 0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        early = ((lane & 1u) != 0u);
        bool _e90 = early;
        if (_e90) {
            uint _e91 = counter;
            local_5 = _e91;
            uint _e93 = local_5;
            counter = (_e93 + uint(int(1)));
            uint _e97 = counter;
            local_6 = _e97;
            uint _e99 = local_6;
            local_2 = int(_e99);
            int _e102 = local_2;
            local_1.x = _e102;
            int1_ _e105 = local_1;
            local = _e105;
            local_9 = true;
            break;
        }
        uint _e108 = counter;
        counter = (_e108 + 3u);
        uint _e111 = counter;
        local_7 = _e111;
        uint _e113 = local_7;
        counter = (_e113 + uint(int(1)));
        uint _e117 = counter;
        local_8 = _e117;
        uint _e119 = local_8;
        local_4 = int(_e119);
        int _e122 = local_4;
        local_3.x = _e122;
        int1_ _e125 = local_3;
        local = _e125;
        local_9 = true;
        break;
        break;
    }
    int1_ _e129 = local;
    {
        int1_ _value2 = _e129;
        output.Store(uint((base + 5u))*4+0, asuint(_value2.x));
    }
    uint _e134 = counter;
    {
        int1_ _value2 = Constructint1_(int(_e134));
        output.Store(uint((base + 6u))*4+0, asuint(_value2.x));
    }
    int1_ _e142 = Constructint1_(asint(input.Load(lane*4+0)));
    const int1_ _e143 = return1_copy_int1_(_e142);
    {
        int1_ _value2 = _e143;
        output.Store(uint((base + 7u))*4+0, asuint(_value2.x));
    }
    int _e150 = asint(input.Load(0+lane*4));
    const uint1_ _e154 = return1_word((uint(_e150) + 1u));
    const uint1_ _e155 = return1_copy_uint1_(_e154);
    copied = _e155;
    uint _e158 = copied.x;
    {
        int1_ _value2 = Constructint1_(int(_e158));
        output.Store(uint((base + 8u))*4+0, asuint(_value2.x));
    }
    float1_ _e165 = real;
    const float1_ _e166 = return1_real_copy(_e165);
    copied_real = _e166;
    float _e169 = copied_real.x;
    {
        int1_ _value2 = Constructint1_(naga_f2i32(_e169));
        output.Store(uint((base + 9u))*4+0, asuint(_value2.x));
    }
}
