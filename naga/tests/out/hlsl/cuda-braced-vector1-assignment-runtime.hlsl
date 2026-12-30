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
    uint cursor = (uint)0;
    int1_ local_2 = (int1_)0;
    uint1_ words = (uint1_)0;
    uint1_ local_3 = (uint1_)0;
    uint1_ empty_word = (uint1_)0;
    uint1_ local_4 = (uint1_)0;
    uint1_ copy = (uint1_)0;
    float1_ real = (float1_)0;
    float1_ local_5 = (float1_)0;
    float1_ empty_real = (float1_)0;
    float1_ local_6 = (float1_)0;
    float1_ copied_real = (float1_)0;
    int1_ local_7 = (int1_)0;
    int1_ local_8 = (int1_)0;
    int1_ local_9 = (int1_)0;
    int1_ local_10 = (int1_)0;

    uint count_1 = count.value;
    uint lane = ((blockIdx.x * 4u) + threadIdx.x);
    if ((lane >= count_1)) {
        return;
    }
    int1_ _e13 = Constructint1_(asint(input.Load(lane*4+0)));
    value = _e13;
    int _e16 = value.x;
    local.x = asint(asuint(_e16) + asuint(int(10)));
    int1_ _e21 = local;
    value = _e21;
    uint base = (1u + (lane * 8u));
    int1_ _e26 = value;
    {
        int1_ _value2 = _e26;
        output.Store(base*4+0, asuint(_value2.x));
    }
    local_1 = ZeroValueint1_();
    int1_ _e31 = local_1;
    value = _e31;
    int1_ _e32 = value;
    {
        int1_ _value2 = _e32;
        output.Store(uint((base + 6u))*4+0, asuint(_value2.x));
    }
    cursor = 0u;
    uint _e39 = cursor;
    cursor = (_e39 + uint(int(1)));
    uint _e43 = cursor;
    local_2.x = int(_e43);
    int1_ _e47 = local_2;
    uint _e48 = cursor;
    cursor = (_e48 + uint(int(1)));
    {
        int1_ _value2 = _e47;
        output.Store(uint((base + _e48))*4+0, asuint(_value2.x));
    }
    words.x = 7u;
    local_3 = ZeroValueuint1_();
    uint1_ _e60 = local_3;
    words = _e60;
    uint1_ _e61 = words;
    empty_word = _e61;
    int _e65 = asint(input.Load(0+lane*4));
    local_4.x = uint(_e65);
    uint1_ _e69 = local_4;
    words = _e69;
    copy.x = 0u;
    uint1_ _e73 = words;
    copy = _e73;
    real.x = 9.0;
    local_5 = ZeroValuefloat1_();
    float1_ _e79 = local_5;
    real = _e79;
    float1_ _e80 = real;
    empty_real = _e80;
    local_6.x = 2.0;
    float1_ _e85 = local_6;
    real = _e85;
    copied_real.x = 0.0;
    float1_ _e89 = real;
    copied_real = _e89;
    uint _e90 = cursor;
    local_7.x = int(_e90);
    int1_ _e94 = local_7;
    {
        int1_ _value2 = _e94;
        output.Store(uint((base + 2u))*4+0, asuint(_value2.x));
    }
    uint _e100 = empty_word.x;
    float _e103 = empty_real.x;
    local_8.x = asint(asuint(int(_e100)) + asuint(naga_f2i32(_e103)));
    int1_ _e108 = local_8;
    {
        int1_ _value2 = _e108;
        output.Store(uint((base + 3u))*4+0, asuint(_value2.x));
    }
    uint _e114 = copy.x;
    local_9.x = int(_e114);
    int1_ _e118 = local_9;
    {
        int1_ _value2 = _e118;
        output.Store(uint((base + 4u))*4+0, asuint(_value2.x));
    }
    float _e124 = copied_real.x;
    local_10.x = naga_f2i32(_e124);
    int1_ _e128 = local_10;
    {
        int1_ _value2 = _e128;
        output.Store(uint((base + 5u))*4+0, asuint(_value2.x));
    }
}
