struct short3_ {
    int16_t x;
    int16_t y;
    int16_t z;
};

struct type_6 {
    uint16_t value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

struct ushort3_ {
    uint16_t x;
    uint16_t y;
    uint16_t z;
};

ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);
RWByteAddressBuffer observations : register(u2);
cbuffer count : register(b3) { type_6 count; }

uint promoted(int value)
{
    return 31u;
}

uint field_kind(uint16_t value_1)
{
    return 43u;
}

short3_ identity_short3_(short3_ value_2)
{
    short3_ value_3 = (short3_)0;

    value_3 = value_2;
    short3_ _e2 = value_3;
    const short3_ short3_1 = _e2;
    return short3_1;
}

uint16_t4 identity_ushort4_(uint16_t4 value_4)
{
    uint16_t4 value_5 = (uint16_t4)0;

    value_5 = value_4;
    uint16_t4 _e2 = value_5;
    return _e2;
}

int naga_neg(int val) {
    return asint(-asuint(val));
}

ushort3_ Constructushort3_(uint16_t arg0, uint16_t arg1, uint16_t arg2) {
    ushort3_ ret = (ushort3_)0;
    ret.x = arg0;
    ret.y = arg1;
    ret.z = arg2;
    return ret;
}

short3_ ZeroValueshort3_() {
    return (short3_)0;
}

short3_ Constructshort3_(int16_t arg0, int16_t arg1, int16_t arg2) {
    short3_ ret = (short3_)0;
    ret.x = arg0;
    ret.y = arg1;
    ret.z = arg2;
    return ret;
}

[numthreads(4, 1, 1)]
void integer16_vectors(uint3 blockIdx : SV_GroupID, uint3 threadIdx : SV_GroupThreadID)
{
    short3_ signed_triple = (short3_)0;
    int16_t2 signed_pair = (int16_t2)0;
    int16_t4 signed_quad = (int16_t4)0;
    int16_t4 copied_quad = (int16_t4)0;
    uint16_t2 unsigned_pair = (uint16_t2)0;
    ushort3_ unsigned_triple = (ushort3_)0;
    uint16_t4 unsigned_quad = (uint16_t4)0;
    short3_ result = (short3_)0;

    uint16_t count_1 = count.value;
    uint index = ((blockIdx.x * 4u) + threadIdx.x);
    if ((index >= uint(count_1))) {
        return;
    }
    short3_ _e14 = Constructshort3_(input.Load<int16_t>(index*6+0), input.Load<int16_t>(index*6+2), input.Load<int16_t>(index*6+4));
    const short3_ _e15 = identity_short3_(_e14);
    signed_triple = _e15;
    int16_t _e18 = signed_triple.x;
    int16_t _e20 = signed_triple.y;
    signed_pair = int16_t2(_e18, _e20);
    int16_t _e24 = signed_triple.x;
    int16_t _e26 = signed_triple.y;
    int16_t _e28 = signed_triple.z;
    signed_quad = int16_t4(_e24, _e26, _e28, int16_t(int(7)));
    int16_t4 _e33 = signed_quad;
    copied_quad = _e33;
    int16_t _e36 = signed_triple.x;
    int16_t _e38 = copied_quad.w;
    copied_quad.w = int16_t(asint(asuint(int(_e38)) + asuint(int(_e36))));
    int16_t _e44 = signed_triple.x;
    int16_t _e46 = signed_triple.y;
    unsigned_pair = uint16_t2(uint16_t(_e44), uint16_t(_e46));
    uint16_t _e52 = unsigned_pair.x;
    unsigned_pair.x = uint16_t(asint(asuint(int(_e52)) + asuint(int(1))));
    uint16_t _e58 = unsigned_pair.y;
    unsigned_pair.y = uint16_t(asint(asuint(int(_e58)) + asuint(int(1))));
    int16_t _e64 = signed_triple.x;
    int16_t _e66 = signed_triple.y;
    int16_t _e68 = signed_triple.z;
    unsigned_triple = Constructushort3_(uint16_t(_e64), uint16_t(_e66), uint16_t(_e68));
    int16_t _e75 = signed_triple.z;
    int16_t _e77 = signed_triple.y;
    int16_t _e79 = signed_triple.x;
    const uint16_t4 _e86 = identity_ushort4_(uint16_t4(uint16_t(_e75), uint16_t(_e77), uint16_t(_e79), uint16_t(65535u)));
    unsigned_quad = _e86;
    uint16_t _e89 = unsigned_quad.w;
    unsigned_quad.w = uint16_t(asint(asuint(int(_e89)) + asuint(int(2))));
    result = ZeroValueshort3_();
    short3_ _e96 = signed_triple;
    result = _e96;
    int16_t _e99 = result.x;
    result.x = int16_t(asint(asuint(int(_e99)) + asuint(int(3))));
    int16_t _e105 = result.y;
    result.y = int16_t(naga_neg(int(_e105)));
    int16_t _e111 = result.z;
    result.z = int16_t((int(_e111) ^ int(4951)));
    short3_ _e116 = result;
    {
        short3_ _value2 = _e116;
        output.Store(index*6+0, _value2.x);
        output.Store(index*6+2, _value2.y);
        output.Store(index*6+4, _value2.z);
    }
    uint base = (index * 16u);
    int16_t _e122 = signed_pair.x;
    observations.Store(base*4, asuint(uint(_e122)));
    int16_t _e127 = signed_pair.y;
    observations.Store(uint((base + 1u))*4, asuint(uint(_e127)));
    int16_t _e134 = copied_quad.x;
    observations.Store(uint((base + 2u))*4, asuint(uint(_e134)));
    int16_t _e141 = copied_quad.y;
    observations.Store(uint((base + 3u))*4, asuint(uint(_e141)));
    int16_t _e148 = copied_quad.z;
    observations.Store(uint((base + 4u))*4, asuint(uint(_e148)));
    int16_t _e155 = copied_quad.w;
    observations.Store(uint((base + 5u))*4, asuint(uint(_e155)));
    uint16_t _e162 = unsigned_pair.x;
    observations.Store(uint((base + 6u))*4, asuint(uint(_e162)));
    uint16_t _e169 = unsigned_pair.y;
    observations.Store(uint((base + 7u))*4, asuint(uint(_e169)));
    uint16_t _e177 = unsigned_triple.y;
    uint16_t _e181 = unsigned_triple.x;
    observations.Store(uint((base + 8u))*4, asuint(uint(asint(asuint(int(_e181)) + asuint(asint(asuint(int(3)) * asuint(int(_e177))))))));
    uint16_t _e190 = unsigned_triple.z;
    observations.Store(uint((base + 9u))*4, asuint(uint(_e190)));
    uint16_t _e197 = unsigned_quad.x;
    observations.Store(uint((base + 10u))*4, asuint(uint(_e197)));
    uint16_t _e204 = unsigned_quad.y;
    observations.Store(uint((base + 11u))*4, asuint(uint(_e204)));
    uint16_t _e211 = unsigned_quad.z;
    observations.Store(uint((base + 12u))*4, asuint(uint(_e211)));
    uint16_t _e218 = unsigned_quad.w;
    observations.Store(uint((base + 13u))*4, asuint(uint(_e218)));
    uint16_t _e225 = unsigned_triple.x;
    const uint _e227 = promoted(int(_e225));
    observations.Store(uint((base + 14u))*4, asuint(_e227));
    uint16_t _e233 = unsigned_triple.z;
    const uint _e234 = field_kind(_e233);
    observations.Store(uint((base + 15u))*4, asuint(_e234));
}
