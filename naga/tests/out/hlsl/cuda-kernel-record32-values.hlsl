struct Five_cuda_record_0_ {
    int a;
    uint b;
    float c;
    uint d;
    int e;
};

struct Six_cuda_record_1_ {
    int a;
    uint b;
    float c;
    uint d;
    int e;
    uint f;
};

struct Seven_cuda_record_2_ {
    int a;
    uint b;
    float c;
    uint d;
    int e;
    uint f;
    float g;
};

struct Eight_cuda_record_3_ {
    int a;
    uint b;
    float c;
    uint d;
    int e;
    uint f;
    float g;
    uint h;
};

struct Small_cuda_record_4_ {
    uint value;
};

struct type_4 {
    Five_cuda_record_0_ value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

struct type_5 {
    Six_cuda_record_1_ value;
    int _end_pad_0;
    int _end_pad_1;
};

struct type_6 {
    Seven_cuda_record_2_ value;
    int _end_pad_0;
};

struct type_7 {
    Eight_cuda_record_3_ value;
};

struct type_8 {
    Small_cuda_record_4_ value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

RWByteAddressBuffer output : register(u0);
cbuffer five_1 : register(b1) { type_4 five_1; }
cbuffer six_1 : register(b2) { type_5 six_1; }
cbuffer seven_1 : register(b3) { type_6 seven_1; }
cbuffer eight_1 : register(b4) { type_7 eight_1; }
cbuffer small_1 : register(b5) { type_8 small_1; }
ByteAddressBuffer input : register(t6);

uint ZeroValueuint() {
    return (uint)0;
}

uint naga_f2u32(float value) {
    return uint(clamp(value, 0.0, 4294967000.0));
}

Five_cuda_record_0_ ConstructFive_cuda_record_0_(int arg0, uint arg1, float arg2, uint arg3, int arg4) {
    Five_cuda_record_0_ ret = (Five_cuda_record_0_)0;
    ret.a = arg0;
    ret.b = arg1;
    ret.c = arg2;
    ret.d = arg3;
    ret.e = arg4;
    return ret;
}

[numthreads(4, 1, 1)]
void record32_values(uint3 threadIdx : SV_GroupThreadID, uint3 blockIdx : SV_GroupID)
{
    Five_cuda_record_0_ five = (Five_cuda_record_0_)0;
    Six_cuda_record_1_ six = (Six_cuda_record_1_)0;
    Seven_cuda_record_2_ seven = (Seven_cuda_record_2_)0;
    Eight_cuda_record_3_ eight = (Eight_cuda_record_3_)0;
    Small_cuda_record_4_ small = (Small_cuda_record_4_)0;
    Five_cuda_record_0_ original = (Five_cuda_record_0_)0;
    Seven_cuda_record_2_ saved = (Seven_cuda_record_2_)0;
    Eight_cuda_record_3_ changed = (Eight_cuda_record_3_)0;
    Five_cuda_record_0_ stored = (Five_cuda_record_0_)0;
    uint lane = (uint)0;

    Five_cuda_record_0_ _e4 = five_1.value;
    five = _e4;
    Six_cuda_record_1_ _e8 = six_1.value;
    six = _e8;
    Seven_cuda_record_2_ _e12 = seven_1.value;
    seven = _e12;
    Eight_cuda_record_3_ _e16 = eight_1.value;
    eight = _e16;
    Small_cuda_record_4_ _e20 = small_1.value;
    small = _e20;
    uint lane_1 = (threadIdx.x + (blockIdx.x * 4u));
    if ((lane_1 >= 4u)) {
        return;
    }
    uint base = (4u + (lane_1 * 12u));
    Five_cuda_record_0_ _e33 = five;
    original = _e33;
    Seven_cuda_record_2_ _e35 = seven;
    saved = _e35;
    lane = ZeroValueuint();
    lane = lane_1;
    uint _e40 = lane;
    int _e43 = five.e;
    five.e = asint(asuint(_e43) + asuint(int(_e40)));
    float _e48 = seven.g;
    seven.g = (_e48 + float(lane_1));
    Eight_cuda_record_3_ _e50 = eight;
    changed = _e50;
    uint _e53 = changed.h;
    changed.h = (_e53 + lane_1);
    Eight_cuda_record_3_ _e55 = changed;
    eight = _e55;
    Five_cuda_record_0_ _e58 = ConstructFive_cuda_record_0_(asint(input.Load(lane_1*20+0)), asuint(input.Load(lane_1*20+4)), asfloat(input.Load(lane_1*20+8)), asuint(input.Load(lane_1*20+12)), asint(input.Load(lane_1*20+16)));
    stored = _e58;
    int _e61 = original.e;
    output.Store(base*4, asuint(uint(asint(asuint(_e61) + asuint(int(30))))));
    int _e68 = five.e;
    output.Store(uint((base + 1u))*4, asuint(uint(asint(asuint(_e68) + asuint(int(30))))));
    int _e77 = six.e;
    output.Store(uint((base + 2u))*4, asuint(uint(asint(asuint(_e77) + asuint(int(30))))));
    uint _e86 = six.f;
    output.Store(uint((base + 3u))*4, asuint(_e86));
    float _e92 = seven.g;
    output.Store(uint((base + 4u))*4, asuint(asuint(_e92)));
    float _e99 = saved.g;
    output.Store(uint((base + 5u))*4, asuint(asuint(_e99)));
    uint _e106 = eight.h;
    output.Store(uint((base + 6u))*4, asuint(_e106));
    uint _e112 = eight.f;
    output.Store(uint((base + 7u))*4, asuint(_e112));
    float _e118 = eight.g;
    output.Store(uint((base + 8u))*4, asuint(asuint(_e118)));
    int _e125 = eight.e;
    output.Store(uint((base + 9u))*4, asuint(uint(asint(asuint(_e125) + asuint(int(30))))));
    uint _e134 = small.value;
    output.Store(uint((base + 10u))*4, asuint(_e134));
    int _e141 = stored.a;
    int _e142 = stored.e;
    uint _e146 = stored.b;
    uint _e149 = stored.d;
    float _e152 = stored.c;
    output.Store(uint((base + 11u))*4, asuint((((uint(asint(asuint(_e141) + asuint(_e142))) + _e146) + _e149) + naga_f2u32(_e152))));
}
