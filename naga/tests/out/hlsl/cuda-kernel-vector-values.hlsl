struct type_5 {
    int2 value;
    int _end_pad_0;
    int _end_pad_1;
};

struct type_7 {
    uint2 value;
    int _end_pad_0;
    int _end_pad_1;
};

struct type_9 {
    float2 value;
    int _end_pad_0;
    int _end_pad_1;
};

struct type_10 {
    int4 value;
};

struct type_12 {
    uint4 value;
};

struct type_14 {
    float4 value;
};

RWByteAddressBuffer output : register(u0);
cbuffer signed2_1 : register(b1) { type_5 signed2_1; }
cbuffer unsigned2_1 : register(b2) { type_7 unsigned2_1; }
cbuffer real2_1 : register(b3) { type_9 real2_1; }
cbuffer signed4_1 : register(b4) { type_10 signed4_1; }
cbuffer unsigned4_1 : register(b5) { type_12 unsigned4_1; }
cbuffer real4_1 : register(b6) { type_14 real4_1; }

int sum_pair(int4 value)
{
    int4 value_1 = (int4)0;

    value_1 = value;
    int _e4 = value_1.x;
    int _e5 = value_1.y;
    return asint(asuint(_e4) + asuint(_e5));
}

[numthreads(4, 1, 1)]
void vector_values(uint3 threadIdx : SV_GroupThreadID, uint3 blockIdx : SV_GroupID)
{
    int2 signed2_ = (int2)0;
    uint2 unsigned2_ = (uint2)0;
    float2 real2_ = (float2)0;
    int4 signed4_ = (int4)0;
    uint4 unsigned4_ = (uint4)0;
    float4 real4_ = (float4)0;
    int2 original_signed = (int2)0;
    float2 original_real = (float2)0;
    uint4 original_unsigned = (uint4)0;

    int2 _e4 = signed2_1.value;
    signed2_ = _e4;
    uint2 _e8 = unsigned2_1.value;
    unsigned2_ = _e8;
    float2 _e12 = real2_1.value;
    real2_ = _e12;
    int4 _e16 = signed4_1.value;
    signed4_ = _e16;
    uint4 _e20 = unsigned4_1.value;
    unsigned4_ = _e20;
    float4 _e24 = real4_1.value;
    real4_ = _e24;
    uint lane = (threadIdx.x + (blockIdx.x * 4u));
    if ((lane >= 4u)) {
        return;
    }
    uint base = (4u + (lane * 12u));
    int2 _e37 = signed2_;
    original_signed = _e37;
    float2 _e39 = real2_;
    original_real = _e39;
    uint4 _e41 = unsigned4_;
    original_unsigned = _e41;
    int _e45 = signed2_.x;
    signed2_.x = asint(asuint(_e45) + asuint(int(lane)));
    int _e49 = signed2_.y;
    signed2_.y = asint(asuint(_e49) - asuint(int(lane)));
    uint _e52 = unsigned2_.x;
    unsigned2_.x = (_e52 + lane);
    uint _e55 = unsigned2_.y;
    unsigned2_.y = (_e55 + 2u);
    float _e60 = real2_.x;
    real2_.x = (_e60 + float(lane));
    float _e63 = real2_.y;
    real2_.y = (_e63 * 2.0);
    int _e67 = signed4_.x;
    int _e69 = signed4_.y;
    int _e72 = signed4_.z;
    int4 _e74 = signed4_;
    const int _e75 = sum_pair(_e74);
    signed4_ = int4(_e67, _e69, asint(asuint(_e72) + asuint(int(lane))), _e75);
    uint _e78 = unsigned4_.y;
    unsigned4_.x = (_e78 + 1u);
    uint _e83 = unsigned4_.w;
    unsigned4_.w = (_e83 + lane);
    int _e86 = signed2_.x;
    output.Store(base*4, asuint(uint(asint(asuint(_e86) + asuint(int(10))))));
    int _e93 = signed2_.y;
    output.Store(uint((base + 1u))*4, asuint(uint(_e93)));
    uint _e101 = unsigned2_.x;
    uint _e102 = unsigned2_.y;
    output.Store(uint((base + 2u))*4, asuint((_e101 + _e102)));
    float _e109 = real2_.x;
    output.Store(uint((base + 3u))*4, asuint(asuint(_e109)));
    float _e116 = real2_.y;
    output.Store(uint((base + 4u))*4, asuint(asuint(_e116)));
    int _e123 = signed4_.z;
    output.Store(uint((base + 5u))*4, asuint(uint(asint(asuint(_e123) + asuint(int(10))))));
    int _e132 = signed4_.w;
    output.Store(uint((base + 6u))*4, asuint(uint(_e132)));
    uint _e140 = unsigned4_.x;
    uint _e141 = unsigned4_.w;
    output.Store(uint((base + 7u))*4, asuint((_e140 + _e141)));
    float _e149 = real4_.x;
    float _e150 = real4_.y;
    float _e153 = real4_.z;
    float _e156 = real4_.w;
    output.Store(uint((base + 8u))*4, asuint(asuint((((_e149 + _e150) + _e153) + _e156))));
    int _e164 = original_signed.x;
    output.Store(uint((base + 9u))*4, asuint(uint(asint(asuint(_e164) + asuint(int(10))))));
    float _e173 = original_real.x;
    output.Store(uint((base + 10u))*4, asuint(asuint(_e173)));
    uint _e181 = original_unsigned.x;
    uint _e182 = original_unsigned.w;
    output.Store(uint((base + 11u))*4, asuint((_e181 + _e182)));
}
