struct int1_ {
    int x;
};

struct type_3 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

struct uint1_ {
    uint x;
};

struct float1_ {
    float x;
};

ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);
cbuffer count : register(b2) { type_3 count; }

int1_ ZeroValueint1_() {
    return (int1_)0;
}

uint1_ ZeroValueuint1_() {
    return (uint1_)0;
}

float1_ ZeroValuefloat1_() {
    return (float1_)0;
}

int naga_f2i32(float value) {
    return int(clamp(value, -2147483600.0, 2147483500.0));
}

int1_ Constructint1_(int arg0) {
    int1_ ret = (int1_)0;
    ret.x = arg0;
    return ret;
}

[numthreads(4, 1, 1)]
void braced_vector1_assignment(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    int1_ value = (int1_)0;
    int1_ local = (int1_)0;
    int1_ local_1 = (int1_)0;
    uint local_2 = (uint)0;
    uint cursor = (uint)0;
    uint local_3 = (uint)0;
    int1_ local_4 = (int1_)0;
    uint1_ words = (uint1_)0;
    uint1_ local_5 = (uint1_)0;
    uint1_ empty_word = (uint1_)0;
    uint1_ local_6 = (uint1_)0;
    uint1_ copy = (uint1_)0;
    uint1_ local_7 = (uint1_)0;
    float1_ real = (float1_)0;
    float1_ local_8 = (float1_)0;
    float1_ empty_real = (float1_)0;
    float1_ local_9 = (float1_)0;
    float1_ copied_real = (float1_)0;
    float1_ local_10 = (float1_)0;
    uint local_11 = (uint)0;
    int1_ local_12 = (int1_)0;
    uint local_13 = (uint)0;
    int1_ local_14 = (int1_)0;
    uint local_15 = (uint)0;
    int1_ local_16 = (int1_)0;
    uint local_17 = (uint)0;
    int1_ local_18 = (int1_)0;
    int1_ local_19 = (int1_)0;
    int1_ local_20 = (int1_)0;

    uint count_1 = count.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    int1_ _e13 = Constructint1_(asint(input.Load(lane*4+0)));
    local_20 = _e13;
    int1_ _e15 = local_20;
    local_19 = _e15;
    int1_ _e17 = local_19;
    value = _e17;
    int _e20 = value.x;
    local.x = asint(asuint(_e20) + asuint(int(10)));
    int1_ _e25 = local;
    value = _e25;
    uint base = (1u + (lane * 8u));
    int1_ _e30 = value;
    {
        int1_ _value2 = _e30;
        output.Store(base*4+0, asuint(_value2.x));
    }
    local_1 = ZeroValueint1_();
    int1_ _e35 = local_1;
    value = _e35;
    int1_ _e36 = value;
    local_2 = uint((base + 6u));
    uint _e41 = local_2;
    {
        int1_ _value2 = _e36;
        output.Store(_e41*4+0, asuint(_value2.x));
    }
    cursor = 0u;
    uint _e45 = cursor;
    cursor = (_e45 + uint(int(1)));
    uint _e49 = cursor;
    local_4.x = int(_e49);
    int1_ _e53 = local_4;
    uint _e54 = cursor;
    cursor = (_e54 + uint(int(1)));
    local_3 = uint((base + _e54));
    uint _e61 = local_3;
    {
        int1_ _value2 = _e53;
        output.Store(_e61*4+0, asuint(_value2.x));
    }
    words.x = 7u;
    local_5 = ZeroValueuint1_();
    uint1_ _e68 = local_5;
    words = _e68;
    uint1_ _e69 = words;
    empty_word = _e69;
    int _e73 = asint(input.Load(0+lane*4));
    local_6.x = uint(_e73);
    uint1_ _e77 = local_6;
    words = _e77;
    copy.x = 0u;
    uint1_ _e81 = words;
    local_7 = _e81;
    uint1_ _e83 = local_7;
    copy = _e83;
    real.x = 9.0;
    local_8 = ZeroValuefloat1_();
    float1_ _e89 = local_8;
    real = _e89;
    float1_ _e90 = real;
    empty_real = _e90;
    local_9.x = 2.0;
    float1_ _e95 = local_9;
    real = _e95;
    copied_real.x = 0.0;
    float1_ _e99 = real;
    local_10 = _e99;
    float1_ _e101 = local_10;
    copied_real = _e101;
    uint _e102 = cursor;
    local_12.x = int(_e102);
    int1_ _e106 = local_12;
    local_11 = uint((base + 2u));
    uint _e111 = local_11;
    {
        int1_ _value2 = _e106;
        output.Store(_e111*4+0, asuint(_value2.x));
    }
    uint _e114 = empty_word.x;
    float _e117 = empty_real.x;
    local_14.x = asint(asuint(int(_e114)) + asuint(naga_f2i32(_e117)));
    int1_ _e122 = local_14;
    local_13 = uint((base + 3u));
    uint _e127 = local_13;
    {
        int1_ _value2 = _e122;
        output.Store(_e127*4+0, asuint(_value2.x));
    }
    uint _e130 = copy.x;
    local_16.x = int(_e130);
    int1_ _e134 = local_16;
    local_15 = uint((base + 4u));
    uint _e139 = local_15;
    {
        int1_ _value2 = _e134;
        output.Store(_e139*4+0, asuint(_value2.x));
    }
    float _e142 = copied_real.x;
    local_18.x = naga_f2i32(_e142);
    int1_ _e146 = local_18;
    local_17 = uint((base + 5u));
    uint _e151 = local_17;
    {
        int1_ _value2 = _e146;
        output.Store(_e151*4+0, asuint(_value2.x));
    }
}
