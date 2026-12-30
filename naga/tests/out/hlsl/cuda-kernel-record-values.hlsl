struct One_cuda_record_0_ {
    int x;
};

struct Two_cuda_record_1_ {
    uint x;
    float y;
};

struct Trio_cuda_record_2_ {
    int x;
    uint y;
    float z;
};

struct Four_cuda_record_3_ {
    int x;
    uint y;
    float z;
    uint w;
};

struct Twin_cuda_record_4_ {
    int x;
    uint y;
    float z;
};

struct type_4 {
    One_cuda_record_0_ value;
    int _end_pad_0;
    int _end_pad_1;
    int _end_pad_2;
};

struct type_5 {
    Two_cuda_record_1_ value;
    int _end_pad_0;
    int _end_pad_1;
};

struct type_6 {
    Trio_cuda_record_2_ value;
    int _end_pad_0;
};

struct type_7 {
    Four_cuda_record_3_ value;
};

RWByteAddressBuffer output : register(u0);
cbuffer one_1 : register(b1) { type_4 one_1; }
cbuffer two_1 : register(b2) { type_5 two_1; }
cbuffer three_1 : register(b3) { type_6 three_1; }
cbuffer four_1 : register(b4) { type_7 four_1; }
ByteAddressBuffer input : register(t5);

uint kind(Trio_cuda_record_2_ param)
{
    return 11u;
}

uint kind_1(Twin_cuda_record_4_ param_1)
{
    return 22u;
}

uint ZeroValueuint() {
    return (uint)0;
}

uint naga_f2u32(float value) {
    return uint(clamp(value, 0.0, 4294967000.0));
}

Trio_cuda_record_2_ ConstructTrio_cuda_record_2_(int arg0, uint arg1, float arg2) {
    Trio_cuda_record_2_ ret = (Trio_cuda_record_2_)0;
    ret.x = arg0;
    ret.y = arg1;
    ret.z = arg2;
    return ret;
}

[numthreads(4, 1, 1)]
void record_values(uint3 threadIdx : SV_GroupThreadID, uint3 blockIdx : SV_GroupID)
{
    One_cuda_record_0_ one = (One_cuda_record_0_)0;
    Two_cuda_record_1_ two = (Two_cuda_record_1_)0;
    Trio_cuda_record_2_ three = (Trio_cuda_record_2_)0;
    Four_cuda_record_3_ four = (Four_cuda_record_3_)0;
    Trio_cuda_record_2_ original = (Trio_cuda_record_2_)0;
    Four_cuda_record_3_ changed = (Four_cuda_record_3_)0;
    Twin_cuda_record_4_ other = (Twin_cuda_record_4_)0;
    Trio_cuda_record_2_ stored = (Trio_cuda_record_2_)0;
    uint lane = (uint)0;

    One_cuda_record_0_ _e4 = one_1.value;
    one = _e4;
    Two_cuda_record_1_ _e8 = two_1.value;
    two = _e8;
    Trio_cuda_record_2_ _e12 = three_1.value;
    three = _e12;
    Four_cuda_record_3_ _e16 = four_1.value;
    four = _e16;
    uint lane_1 = (threadIdx.x + (blockIdx.x * 4u));
    if ((lane_1 >= 4u)) {
        return;
    }
    uint base = (4u + (lane_1 * 12u));
    Trio_cuda_record_2_ _e29 = three;
    original = _e29;
    int _e33 = one.x;
    one.x = asint(asuint(_e33) + asuint(int(lane_1)));
    lane = ZeroValueuint();
    lane = lane_1;
    uint _e38 = lane;
    uint _e40 = three.y;
    three.y = (_e40 + _e38);
    int _e45 = three.x;
    three.x = asint(asuint(_e45) - asuint(int(lane_1)));
    Four_cuda_record_3_ _e47 = four;
    changed = _e47;
    int _e51 = changed.x;
    changed.x = asint(asuint(_e51) + asuint(int(lane_1)));
    uint _e54 = changed.y;
    changed.y = (_e54 + 1u);
    float _e58 = changed.z;
    changed.z = (_e58 * 2.0);
    Four_cuda_record_3_ _e61 = changed;
    four = _e61;
    int _e63 = original.x;
    other.x = _e63;
    uint _e67 = original.y;
    other.y = _e67;
    float _e70 = original.z;
    other.z = _e70;
    Trio_cuda_record_2_ _e74 = ConstructTrio_cuda_record_2_(asint(input.Load(lane_1*12+0)), asuint(input.Load(lane_1*12+4)), asfloat(input.Load(lane_1*12+8)));
    stored = _e74;
    int _e77 = one.x;
    output.Store(base*4, asuint(uint(asint(asuint(_e77) + asuint(int(10))))));
    uint _e84 = two.x;
    output.Store(uint((base + 1u))*4, asuint(_e84));
    float _e90 = two.y;
    output.Store(uint((base + 2u))*4, asuint(asuint(_e90)));
    int _e97 = three.x;
    output.Store(uint((base + 3u))*4, asuint(uint(asint(asuint(_e97) + asuint(int(20))))));
    uint _e106 = three.y;
    output.Store(uint((base + 4u))*4, asuint(_e106));
    float _e112 = three.z;
    output.Store(uint((base + 5u))*4, asuint(asuint(_e112)));
    int _e119 = four.x;
    output.Store(uint((base + 6u))*4, asuint(uint(asint(asuint(_e119) + asuint(int(20))))));
    uint _e128 = four.y;
    output.Store(uint((base + 7u))*4, asuint(_e128));
    float _e134 = four.z;
    output.Store(uint((base + 8u))*4, asuint(asuint(_e134)));
    uint _e141 = four.w;
    output.Store(uint((base + 9u))*4, asuint(_e141));
    uint _e147 = original.y;
    output.Store(uint((base + 10u))*4, asuint(_e147));
    Trio_cuda_record_2_ _e152 = three;
    const uint _e153 = kind(_e152);
    Twin_cuda_record_4_ _e154 = other;
    const uint _e155 = kind_1(_e154);
    int _e158 = stored.x;
    uint _e162 = stored.y;
    float _e165 = stored.z;
    output.Store(uint((base + 11u))*4, asuint(((((_e153 + _e155) + uint(_e158)) + _e162) + naga_f2u32(_e165))));
}
