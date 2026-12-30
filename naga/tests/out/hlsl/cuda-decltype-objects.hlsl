struct float3_ {
    float x;
    float y;
    float z;
};

struct DecltypeRecord_cuda_record_0_ {
    int tag;
    float3_ vector_;
};

struct float1_ {
    float x;
};

struct dim3_ {
    uint x;
    uint y;
    uint z;
};

static const uint GlobalWord = 7u;

RWByteAddressBuffer output : register(u0);

uint global_decltype_value()
{
    return GlobalWord;
}

void old_nullptr_value()
{
    return;
}

int vector_decltype_kind(float1_ value)
{
    float1_ value_1 = (float1_)0;

    value_1 = value;
    return int(2);
}

int copied_decltype_value_int(int value_2)
{
    return value_2;
}

int copied_decltype_value_unsigned(uint value_3)
{
    return int(value_3);
}

float1_ Constructfloat1_(float arg0) {
    float1_ ret = (float1_)0;
    ret.x = arg0;
    return ret;
}

float3_ Constructfloat3_(float arg0, float arg1, float arg2) {
    float3_ ret = (float3_)0;
    ret.x = arg0;
    ret.y = arg1;
    ret.z = arg2;
    return ret;
}

dim3_ Constructdim3_(uint arg0, uint arg1, uint arg2) {
    dim3_ ret = (dim3_)0;
    ret.x = arg0;
    ret.y = arg1;
    ret.z = arg2;
    return ret;
}

uint naga_f2u32(float value) {
    return uint(clamp(value, 0.0, 4294967000.0));
}

[numthreads(4, 1, 1)]
void decltype_objects(uint3 threadIdx : SV_GroupThreadID)
{
    int source = (int)0;
    int counter = (int)0;
    int mutable_value = (int)0;
    int frozen_value = (int)0;
    int Constant = (int)0;
    int mutable_copy = (int)0;
    int frozen_copy = (int)0;
    int constant_copy = (int)0;
    int local = (int)0;
    int local_1 = (int)0;
    int local_2 = (int)0;
    float1_ one = (float1_)0;
    float1_ one_copy = (float1_)0;
    float2 two = (float2)0;
    float2 two_copy = (float2)0;
    float3_ three = (float3_)0;
    float3_ three_copy = (float3_)0;
    float4 four = (float4)0;
    float4 four_copy = (float4)0;
    DecltypeRecord_cuda_record_0_ record = (DecltypeRecord_cuda_record_0_)0;
    DecltypeRecord_cuda_record_0_ record_copy = (DecltypeRecord_cuda_record_0_)0;
    DecltypeRecord_cuda_record_0_ records[2] = (DecltypeRecord_cuda_record_0_[2])0;
    dim3_ shape = (dim3_)0;
    dim3_ default_shape = (dim3_)0;
    dim3_ explicit_shape = (dim3_)0;
    dim3_ braced_shape = (dim3_)0;
    int Hidden = (int)0;
    int outer_copy = (int)0;
    float Hidden_1 = (float)0;
    float inner_copy = (float)0;
    int after_copy = (int)0;
    float1_ singles[2] = (float1_[2])0;
    float3_ triples[2] = (float3_[2])0;
    DecltypeRecord_cuda_record_0_ expression = (DecltypeRecord_cuda_record_0_)0;

    uint lane = threadIdx.x;
    uint base = (4u + (lane * 25u));
    source = int(1);
    counter = asint(asuint(int(lane)) + asuint(int(1)));
    int first = counter;
    counter = asint(asuint(first) + asuint(int(1)));
    int second = counter;
    counter = asint(asuint(second) + asuint(int(1)));
    int third = counter;
    counter = asint(asuint(third) + asuint(int(1)));
    int fourth = counter;
    counter = asint(asuint(fourth) + asuint(int(1)));
    int fifth = counter;
    counter = asint(asuint(fifth) + asuint(int(1)));
    int sixth = counter;
    counter = asint(asuint(sixth) + asuint(int(1)));
    int seventh = counter;
    counter = asint(asuint(seventh) + asuint(int(1)));
    output.Store(base*4, asuint(uint(asint(asuint(asint(asuint(asint(asuint(asint(asuint(asint(asuint(asint(asuint(first) + asuint(second))) + asuint(third))) + asuint(fourth))) + asuint(fifth))) + asuint(sixth))) + asuint(seventh)))));
    int _e42 = counter;
    output.Store(uint((base + 1u))*4, asuint(uint(_e42)));
    mutable_value = int(1);
    frozen_value = int(2);
    Constant = int(3);
    mutable_copy = int(4);
    frozen_copy = int(5);
    constant_copy = int(6);
    local = int(1);
    int _e62 = local;
    output.Store(uint((base + 2u))*4, asuint(uint(_e62)));
    local_1 = int(2);
    int _e70 = local_1;
    output.Store(uint((base + 3u))*4, asuint(uint(_e70)));
    local_2 = int(2);
    int _e78 = local_2;
    output.Store(uint((base + 4u))*4, asuint(uint(_e78)));
    const uint _e84 = global_decltype_value();
    output.Store(uint((base + 5u))*4, asuint(_e84));
    one = Constructfloat1_(2.0);
    one_copy.x = 3.0;
    two = float2(1.0, 2.0);
    two_copy.x = 3.0;
    two_copy.y = 4.0;
    three = Constructfloat3_(1.0, 2.0, 3.0);
    three_copy.x = 4.0;
    three_copy.y = 5.0;
    three_copy.z = 6.0;
    four = float4(1.0, 2.0, 3.0, 4.0);
    four_copy.x = 5.0;
    four_copy.y = 6.0;
    four_copy.z = 7.0;
    four_copy.w = 8.0;
    float _e132 = one_copy.x;
    output.Store(uint((base + 6u))*4, asuint(naga_f2u32(_e132)));
    float1_ _e138 = one_copy;
    const int _e139 = vector_decltype_kind(_e138);
    output.Store(uint((base + 7u))*4, asuint(uint(_e139)));
    float _e146 = two_copy.y;
    output.Store(uint((base + 8u))*4, asuint(naga_f2u32(_e146)));
    float _e153 = three_copy.z;
    output.Store(uint((base + 9u))*4, asuint(naga_f2u32(_e153)));
    float _e160 = four_copy.w;
    output.Store(uint((base + 10u))*4, asuint(naga_f2u32(_e160)));
    record.tag = int(1);
    record.vector_.x = 2.0;
    record.vector_.y = 3.0;
    record.vector_.z = 4.0;
    record_copy.tag = int(9);
    record_copy.vector_.x = 5.0;
    record_copy.vector_.y = 6.0;
    record_copy.vector_.z = 7.0;
    records[0].tag = int(2);
    records[0].vector_.x = 3.0;
    records[0].vector_.y = 4.0;
    records[0].vector_.z = 5.0;
    records[1].tag = int(6);
    records[1].vector_.x = 7.0;
    records[1].vector_.y = 8.0;
    records[1].vector_.z = 9.0;
    int _e208 = record_copy.tag;
    float _e212 = record_copy.vector_.y;
    output.Store(uint((base + 11u))*4, asuint((uint(_e208) + naga_f2u32(_e212))));
    float _e223 = records[int(1)].vector_.z;
    output.Store(uint((base + 12u))*4, asuint(naga_f2u32(_e223)));
    shape = Constructdim3_(1u, 1u, 1u);
    default_shape = Constructdim3_(1u, 1u, 1u);
    explicit_shape = Constructdim3_(2u, 3u, 1u);
    braced_shape = Constructdim3_(4u, 5u, 1u);
    uint _e251 = default_shape.y;
    uint _e254 = default_shape.x;
    uint _e257 = default_shape.z;
    output.Store(uint((base + 13u))*4, asuint(((_e254 + (10u * _e251)) + (100u * _e257))));
    uint _e267 = explicit_shape.y;
    uint _e270 = explicit_shape.x;
    uint _e273 = explicit_shape.z;
    output.Store(uint((base + 14u))*4, asuint(((_e270 + (10u * _e267)) + (100u * _e273))));
    uint _e283 = braced_shape.y;
    uint _e286 = braced_shape.x;
    uint _e289 = braced_shape.z;
    output.Store(uint((base + 15u))*4, asuint(((_e286 + (10u * _e283)) + (100u * _e289))));
    const int _e298 = copied_decltype_value_int(int(7));
    output.Store(uint((base + 16u))*4, asuint(uint(_e298)));
    const int _e305 = copied_decltype_value_unsigned(9u);
    output.Store(uint((base + 17u))*4, asuint(uint(_e305)));
    Hidden = int(3);
    outer_copy = int(4);
    int _e315 = outer_copy;
    output.Store(uint((base + 18u))*4, asuint(uint(_e315)));
    {
        Hidden_1 = 2.0;
        inner_copy = 3.0;
        float _e325 = inner_copy;
        output.Store(uint((base + 19u))*4, asuint(naga_f2u32(_e325)));
    }
    after_copy = int(5);
    int _e333 = after_copy;
    output.Store(uint((base + 20u))*4, asuint(uint(_e333)));
    old_nullptr_value();
    output.Store(uint((base + 21u))*4, asuint(uint(true)));
    singles[0].x = 2.0;
    singles[1].x = 5.0;
    triples[0].x = 1.0;
    triples[0].y = 2.0;
    triples[0].z = 3.0;
    triples[1].x = 4.0;
    triples[1].y = 5.0;
    triples[1].z = 6.0;
    float _e370 = singles[int(1)].x;
    output.Store(uint((base + 22u))*4, asuint(naga_f2u32(_e370)));
    float _e379 = triples[int(1)].z;
    output.Store(uint((base + 23u))*4, asuint(naga_f2u32(_e379)));
    expression.tag = int(10);
    expression.vector_.x = 11.0;
    expression.vector_.y = 12.0;
    expression.vector_.z = 13.0;
    int _e396 = expression.tag;
    float _e400 = expression.vector_.z;
    output.Store(uint((base + 24u))*4, asuint((uint(_e396) + naga_f2u32(_e400))));
}
