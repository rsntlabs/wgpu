struct int1_ {
    int x;
};

struct float1_ {
    float x;
};

struct uint1_ {
    uint x;
};

struct short1_ {
    int16_t x;
};

struct ushort1_ {
    uint16_t x;
};

struct type_7 {
    uint value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);
RWByteAddressBuffer observations : register(u2);
cbuffer count : register(b3) { type_7 count; }

uint kind(float1_ value)
{
    float1_ value_1 = (float1_)0;

    value_1 = value;
    return 11u;
}

uint kind_1(int1_ value_2)
{
    int1_ value_3 = (int1_)0;

    value_3 = value_2;
    return 13u;
}

uint kind_2(uint1_ value_4)
{
    uint1_ value_5 = (uint1_)0;

    value_5 = value_4;
    return 17u;
}

uint kind_3(short1_ value_6)
{
    short1_ value_7 = (short1_)0;

    value_7 = value_6;
    return 19u;
}

uint kind_4(ushort1_ value_8)
{
    ushort1_ value_9 = (ushort1_)0;

    value_9 = value_8;
    return 23u;
}

uint kind_5(float value_10)
{
    return 31u;
}

uint kind_6(int value_11)
{
    return 37u;
}

uint kind_7(uint value_12)
{
    return 41u;
}

uint kind_8(int16_t value_13)
{
    return 43u;
}

uint kind_9(uint16_t value_14)
{
    return 47u;
}

int1_ identity_int1_(int1_ value_15)
{
    int1_ value_16 = (int1_)0;

    value_16 = value_15;
    int1_ _e2 = value_16;
    const int1_ int1_1 = _e2;
    return int1_1;
}

uint1_ identity_uint1_(uint1_ value_17)
{
    uint1_ value_18 = (uint1_)0;

    value_18 = value_17;
    uint1_ _e2 = value_18;
    const uint1_ uint1_1 = _e2;
    return uint1_1;
}

int1_ Constructint1_(int arg0) {
    int1_ ret = (int1_)0;
    ret.x = arg0;
    return ret;
}

uint1_ Constructuint1_(uint arg0) {
    uint1_ ret = (uint1_)0;
    ret.x = arg0;
    return ret;
}

float1_ Constructfloat1_(float arg0) {
    float1_ ret = (float1_)0;
    ret.x = arg0;
    return ret;
}

short1_ Constructshort1_(int16_t arg0) {
    short1_ ret = (short1_)0;
    ret.x = arg0;
    return ret;
}

ushort1_ Constructushort1_(uint16_t arg0) {
    ushort1_ ret = (ushort1_)0;
    ret.x = arg0;
    return ret;
}

int1_ ZeroValueint1_() {
    return (int1_)0;
}

[numthreads(4, 1, 1)]
void single_component_vectors(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    int1_ signed_value = (int1_)0;
    uint1_ unsigned_value = (uint1_)0;
    float1_ floating = (float1_)0;
    short1_ signed_half = (short1_)0;
    ushort1_ unsigned_half = (ushort1_)0;
    int1_ changed = (int1_)0;
    int1_ result = (int1_)0;

    uint count_1 = count.value;
    uint index = ((blockIdx.x * 4u) + threadIdx.x);
    if ((index >= count_1)) {
        return;
    }
    int _e14 = asint(input.Load(0+index*4));
    const int1_ _e16 = identity_int1_(Constructint1_(_e14));
    signed_value = _e16;
    int _e19 = signed_value.x;
    const uint1_ _e22 = identity_uint1_(Constructuint1_(uint(_e19)));
    unsigned_value = _e22;
    int _e25 = signed_value.x;
    floating = Constructfloat1_((float((_e25 & int(7))) + 0.5));
    int _e34 = signed_value.x;
    signed_half = Constructshort1_(int16_t(_e34));
    int _e39 = signed_value.x;
    unsigned_half = Constructushort1_(uint16_t(_e39));
    int16_t _e44 = signed_half.x;
    signed_half.x = int16_t(asint(asuint(int(_e44)) + asuint(int(1))));
    uint16_t _e50 = unsigned_half.x;
    unsigned_half.x = uint16_t(asint(asuint(int(_e50)) + asuint(int(1))));
    result = ZeroValueint1_();
    int1_ _e57 = signed_value;
    result = _e57;
    int _e60 = result.x;
    result.x = (_e60 ^ int(324508639));
    int1_ _e63 = result;
    changed = _e63;
    int1_ _e65 = changed;
    {
        int1_ _value2 = _e65;
        output.Store(index*4+0, asuint(_value2.x));
    }
    uint base = (index * 16u);
    int _e71 = signed_value.x;
    observations.Store(base*4, asuint(uint(_e71)));
    int _e76 = changed.x;
    observations.Store(uint((base + 1u))*4, asuint(uint(_e76)));
    uint _e83 = unsigned_value.x;
    observations.Store(uint((base + 2u))*4, asuint(_e83));
    float _e89 = floating.x;
    observations.Store(uint((base + 3u))*4, asuint(asuint(_e89)));
    int16_t _e96 = signed_half.x;
    observations.Store(uint((base + 4u))*4, asuint(uint(_e96)));
    uint16_t _e103 = unsigned_half.x;
    observations.Store(uint((base + 5u))*4, asuint(uint(_e103)));
    float1_ _e109 = floating;
    const uint _e110 = kind(_e109);
    observations.Store(uint((base + 6u))*4, asuint(_e110));
    int1_ _e115 = signed_value;
    const uint _e116 = kind_1(_e115);
    observations.Store(uint((base + 7u))*4, asuint(_e116));
    uint1_ _e121 = unsigned_value;
    const uint _e122 = kind_2(_e121);
    observations.Store(uint((base + 8u))*4, asuint(_e122));
    short1_ _e127 = signed_half;
    const uint _e128 = kind_3(_e127);
    observations.Store(uint((base + 9u))*4, asuint(_e128));
    ushort1_ _e133 = unsigned_half;
    const uint _e134 = kind_4(_e133);
    observations.Store(uint((base + 10u))*4, asuint(_e134));
    float _e140 = floating.x;
    const uint _e141 = kind_5(_e140);
    observations.Store(uint((base + 11u))*4, asuint(_e141));
    int _e147 = signed_value.x;
    const uint _e148 = kind_6(_e147);
    observations.Store(uint((base + 12u))*4, asuint(_e148));
    uint _e154 = unsigned_value.x;
    const uint _e155 = kind_7(_e154);
    observations.Store(uint((base + 13u))*4, asuint(_e155));
    int16_t _e161 = signed_half.x;
    const uint _e162 = kind_8(_e161);
    observations.Store(uint((base + 14u))*4, asuint(_e162));
    uint16_t _e168 = unsigned_half.x;
    const uint _e169 = kind_9(_e168);
    observations.Store(uint((base + 15u))*4, asuint(_e169));
}
