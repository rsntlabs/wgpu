#version 310 es

precision highp float;
precision highp int;

layout(local_size_x = 4, local_size_y = 1, local_size_z = 1) in;

struct float3_ {
    float x;
    float y;
    float z;
};
struct DecltypeRecord_cuda_record_0_ {
    int tag;
    float3_ vector;
};
struct float1_ {
    float x;
};
struct dim3_ {
    uint x;
    uint y;
    uint z;
};
const uint GlobalWord = 7u;

layout(std430) buffer type_3_block_0Compute { uint _group_0_binding_0_cs[]; };


uint global_decltype_value() {
    return GlobalWord;
}

void old_nullptr_value() {
    return;
}

int vector_decltype_kind(float1_ value) {
    float1_ value_1 = float1_(0.0);
    value_1 = value;
    return 2;
}

int copied_decltype_value_int(int value_2) {
    return value_2;
}

int copied_decltype_value_unsigned(uint value_3) {
    return int(value_3);
}

void main() {
    uvec3 threadIdx = gl_LocalInvocationID;
    int source = 0;
    int counter = 0;
    int mutable_value = 0;
    int frozen_value = 0;
    int Constant = 0;
    int mutable_copy = 0;
    int frozen_copy = 0;
    int constant_copy = 0;
    int local = 0;
    int local_1 = 0;
    int local_2 = 0;
    float1_ one = float1_(0.0);
    float1_ one_copy = float1_(0.0);
    vec2 two = vec2(0.0);
    vec2 two_copy = vec2(0.0);
    float3_ three = float3_(0.0, 0.0, 0.0);
    float3_ three_copy = float3_(0.0, 0.0, 0.0);
    vec4 four = vec4(0.0);
    vec4 four_copy = vec4(0.0);
    DecltypeRecord_cuda_record_0_ record = DecltypeRecord_cuda_record_0_(0, float3_(0.0, 0.0, 0.0));
    DecltypeRecord_cuda_record_0_ record_copy = DecltypeRecord_cuda_record_0_(0, float3_(0.0, 0.0, 0.0));
    DecltypeRecord_cuda_record_0_ records[2] = DecltypeRecord_cuda_record_0_[2](DecltypeRecord_cuda_record_0_(0, float3_(0.0, 0.0, 0.0)), DecltypeRecord_cuda_record_0_(0, float3_(0.0, 0.0, 0.0)));
    dim3_ shape = dim3_(0u, 0u, 0u);
    dim3_ default_shape = dim3_(0u, 0u, 0u);
    dim3_ explicit_shape = dim3_(0u, 0u, 0u);
    dim3_ braced_shape = dim3_(0u, 0u, 0u);
    int Hidden = 0;
    int outer_copy = 0;
    float Hidden_1 = 0.0;
    float inner_copy = 0.0;
    int after_copy = 0;
    float1_ singles[2] = float1_[2](float1_(0.0), float1_(0.0));
    float3_ triples[2] = float3_[2](float3_(0.0, 0.0, 0.0), float3_(0.0, 0.0, 0.0));
    DecltypeRecord_cuda_record_0_ expression = DecltypeRecord_cuda_record_0_(0, float3_(0.0, 0.0, 0.0));
    uint lane = threadIdx.x;
    uint base = (4u + (lane * 25u));
    source = 1;
    counter = (int(lane) + 1);
    int first = counter;
    counter = (first + 1);
    int second = counter;
    counter = (second + 1);
    int third = counter;
    counter = (third + 1);
    int fourth = counter;
    counter = (fourth + 1);
    int fifth = counter;
    counter = (fifth + 1);
    int sixth = counter;
    counter = (sixth + 1);
    int seventh = counter;
    counter = (seventh + 1);
    _group_0_binding_0_cs[base] = uint(((((((first + second) + third) + fourth) + fifth) + sixth) + seventh));
    int _e42 = counter;
    _group_0_binding_0_cs[uint((base + 1u))] = uint(_e42);
    mutable_value = 1;
    frozen_value = 2;
    Constant = 3;
    mutable_copy = 4;
    frozen_copy = 5;
    constant_copy = 6;
    local = 1;
    int _e62 = local;
    _group_0_binding_0_cs[uint((base + 2u))] = uint(_e62);
    local_1 = 2;
    int _e70 = local_1;
    _group_0_binding_0_cs[uint((base + 3u))] = uint(_e70);
    local_2 = 2;
    int _e78 = local_2;
    _group_0_binding_0_cs[uint((base + 4u))] = uint(_e78);
    uint _e84 = global_decltype_value();
    _group_0_binding_0_cs[uint((base + 5u))] = _e84;
    one = float1_(2.0);
    one_copy.x = 3.0;
    two = vec2(1.0, 2.0);
    two_copy.x = 3.0;
    two_copy.y = 4.0;
    three = float3_(1.0, 2.0, 3.0);
    three_copy.x = 4.0;
    three_copy.y = 5.0;
    three_copy.z = 6.0;
    four = vec4(1.0, 2.0, 3.0, 4.0);
    four_copy.x = 5.0;
    four_copy.y = 6.0;
    four_copy.z = 7.0;
    four_copy.w = 8.0;
    float _e132 = one_copy.x;
    _group_0_binding_0_cs[uint((base + 6u))] = uint(_e132);
    float1_ _e138 = one_copy;
    int _e139 = vector_decltype_kind(_e138);
    _group_0_binding_0_cs[uint((base + 7u))] = uint(_e139);
    float _e146 = two_copy.y;
    _group_0_binding_0_cs[uint((base + 8u))] = uint(_e146);
    float _e153 = three_copy.z;
    _group_0_binding_0_cs[uint((base + 9u))] = uint(_e153);
    float _e160 = four_copy.w;
    _group_0_binding_0_cs[uint((base + 10u))] = uint(_e160);
    record.tag = 1;
    record.vector.x = 2.0;
    record.vector.y = 3.0;
    record.vector.z = 4.0;
    record_copy.tag = 9;
    record_copy.vector.x = 5.0;
    record_copy.vector.y = 6.0;
    record_copy.vector.z = 7.0;
    records[0].tag = 2;
    records[0].vector.x = 3.0;
    records[0].vector.y = 4.0;
    records[0].vector.z = 5.0;
    records[1].tag = 6;
    records[1].vector.x = 7.0;
    records[1].vector.y = 8.0;
    records[1].vector.z = 9.0;
    int _e208 = record_copy.tag;
    float _e212 = record_copy.vector.y;
    _group_0_binding_0_cs[uint((base + 11u))] = (uint(_e208) + uint(_e212));
    float _e223 = records[1].vector.z;
    _group_0_binding_0_cs[uint((base + 12u))] = uint(_e223);
    shape = dim3_(1u, 1u, 1u);
    default_shape = dim3_(1u, 1u, 1u);
    explicit_shape = dim3_(2u, 3u, 1u);
    braced_shape = dim3_(4u, 5u, 1u);
    uint _e251 = default_shape.y;
    uint _e254 = default_shape.x;
    uint _e257 = default_shape.z;
    _group_0_binding_0_cs[uint((base + 13u))] = ((_e254 + (10u * _e251)) + (100u * _e257));
    uint _e267 = explicit_shape.y;
    uint _e270 = explicit_shape.x;
    uint _e273 = explicit_shape.z;
    _group_0_binding_0_cs[uint((base + 14u))] = ((_e270 + (10u * _e267)) + (100u * _e273));
    uint _e283 = braced_shape.y;
    uint _e286 = braced_shape.x;
    uint _e289 = braced_shape.z;
    _group_0_binding_0_cs[uint((base + 15u))] = ((_e286 + (10u * _e283)) + (100u * _e289));
    int _e298 = copied_decltype_value_int(7);
    _group_0_binding_0_cs[uint((base + 16u))] = uint(_e298);
    int _e305 = copied_decltype_value_unsigned(9u);
    _group_0_binding_0_cs[uint((base + 17u))] = uint(_e305);
    Hidden = 3;
    outer_copy = 4;
    int _e315 = outer_copy;
    _group_0_binding_0_cs[uint((base + 18u))] = uint(_e315);
    {
        Hidden_1 = 2.0;
        inner_copy = 3.0;
        float _e325 = inner_copy;
        _group_0_binding_0_cs[uint((base + 19u))] = uint(_e325);
    }
    after_copy = 5;
    int _e333 = after_copy;
    _group_0_binding_0_cs[uint((base + 20u))] = uint(_e333);
    old_nullptr_value();
    _group_0_binding_0_cs[uint((base + 21u))] = uint(true);
    singles[0].x = 2.0;
    singles[1].x = 5.0;
    triples[0].x = 1.0;
    triples[0].y = 2.0;
    triples[0].z = 3.0;
    triples[1].x = 4.0;
    triples[1].y = 5.0;
    triples[1].z = 6.0;
    float _e370 = singles[1].x;
    _group_0_binding_0_cs[uint((base + 22u))] = uint(_e370);
    float _e379 = triples[1].z;
    _group_0_binding_0_cs[uint((base + 23u))] = uint(_e379);
    expression.tag = 10;
    expression.vector.x = 11.0;
    expression.vector.y = 12.0;
    expression.vector.z = 13.0;
    int _e396 = expression.tag;
    float _e400 = expression.vector.z;
    _group_0_binding_0_cs[uint((base + 24u))] = (uint(_e396) + uint(_e400));
}

