// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
};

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
typedef uint type_3[1];
struct type_7 {
    DecltypeRecord_cuda_record_0_ inner[2];
};
struct dim3_ {
    uint x;
    uint y;
    uint z;
};
struct type_8 {
    float1_ inner[2];
};
struct type_9 {
    float3_ inner[2];
};
constant uint GlobalWord = 7u;

uint global_decltype_value(
) {
    return GlobalWord;
}

void old_nullptr_value(
) {
    return;
}

int vector_decltype_kind(
    float1_ value
) {
    float1_ value_1 = {};
    value_1 = value;
    return 2;
}

int copied_decltype_value_int(
    int value_2
) {
    return value_2;
}

int copied_decltype_value_unsigned(
    uint value_3
) {
    return static_cast<int>(value_3);
}
uint naga_f2u32(float value) {
    return static_cast<uint>(metal::clamp(value, 0.0, 4294967000.0));
}


struct decltype_objectsInput {
};
kernel void decltype_objects(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_3& output [[buffer(0)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(1)]]
) {
    int source = {};
    int counter = {};
    int mutable_value = {};
    int frozen_value = {};
    int Constant = {};
    int mutable_copy = {};
    int frozen_copy = {};
    int constant_copy = {};
    int local = {};
    int local_1 = {};
    int local_2 = {};
    float1_ one = {};
    float1_ one_copy = {};
    metal::float2 two = {};
    metal::float2 two_copy = {};
    float3_ three = {};
    float3_ three_copy = {};
    metal::float4 four = {};
    metal::float4 four_copy = {};
    DecltypeRecord_cuda_record_0_ record = {};
    DecltypeRecord_cuda_record_0_ record_copy = {};
    type_7 records = {};
    dim3_ shape = {};
    dim3_ default_shape = {};
    dim3_ explicit_shape = {};
    dim3_ braced_shape = {};
    int Hidden = {};
    int outer_copy = {};
    float Hidden_1 = {};
    float inner_copy = {};
    int after_copy = {};
    type_8 singles = {};
    type_9 triples = {};
    DecltypeRecord_cuda_record_0_ expression = {};
    uint lane = threadIdx.x;
    uint base = 4u + (lane * 25u);
    source = 1;
    counter = as_type<int>(as_type<uint>(static_cast<int>(lane)) + as_type<uint>(1));
    int first = counter;
    counter = as_type<int>(as_type<uint>(first) + as_type<uint>(1));
    int second = counter;
    counter = as_type<int>(as_type<uint>(second) + as_type<uint>(1));
    int third = counter;
    counter = as_type<int>(as_type<uint>(third) + as_type<uint>(1));
    int fourth = counter;
    counter = as_type<int>(as_type<uint>(fourth) + as_type<uint>(1));
    int fifth = counter;
    counter = as_type<int>(as_type<uint>(fifth) + as_type<uint>(1));
    int sixth = counter;
    counter = as_type<int>(as_type<uint>(sixth) + as_type<uint>(1));
    int seventh = counter;
    counter = as_type<int>(as_type<uint>(seventh) + as_type<uint>(1));
    output[base] = static_cast<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(first) + as_type<uint>(second))) + as_type<uint>(third))) + as_type<uint>(fourth))) + as_type<uint>(fifth))) + as_type<uint>(sixth))) + as_type<uint>(seventh)));
    int _e42 = counter;
    output[static_cast<uint>(base + 1u)] = static_cast<uint>(_e42);
    mutable_value = 1;
    frozen_value = 2;
    Constant = 3;
    mutable_copy = 4;
    frozen_copy = 5;
    constant_copy = 6;
    local = 1;
    int _e62 = local;
    output[static_cast<uint>(base + 2u)] = static_cast<uint>(_e62);
    local_1 = 2;
    int _e70 = local_1;
    output[static_cast<uint>(base + 3u)] = static_cast<uint>(_e70);
    local_2 = 2;
    int _e78 = local_2;
    output[static_cast<uint>(base + 4u)] = static_cast<uint>(_e78);
    uint _e84 = global_decltype_value();
    output[static_cast<uint>(base + 5u)] = _e84;
    one = float1_ {2.0};
    one_copy.x = 3.0;
    two = metal::float2(1.0, 2.0);
    two_copy.x = 3.0;
    two_copy.y = 4.0;
    three = float3_ {1.0, 2.0, 3.0};
    three_copy.x = 4.0;
    three_copy.y = 5.0;
    three_copy.z = 6.0;
    four = metal::float4(1.0, 2.0, 3.0, 4.0);
    four_copy.x = 5.0;
    four_copy.y = 6.0;
    four_copy.z = 7.0;
    four_copy.w = 8.0;
    float _e132 = one_copy.x;
    output[static_cast<uint>(base + 6u)] = naga_f2u32(_e132);
    float1_ _e138 = one_copy;
    int _e139 = vector_decltype_kind(_e138);
    output[static_cast<uint>(base + 7u)] = static_cast<uint>(_e139);
    float _e146 = two_copy.y;
    output[static_cast<uint>(base + 8u)] = naga_f2u32(_e146);
    float _e153 = three_copy.z;
    output[static_cast<uint>(base + 9u)] = naga_f2u32(_e153);
    float _e160 = four_copy.w;
    output[static_cast<uint>(base + 10u)] = naga_f2u32(_e160);
    record.tag = 1;
    record.vector.x = 2.0;
    record.vector.y = 3.0;
    record.vector.z = 4.0;
    record_copy.tag = 9;
    record_copy.vector.x = 5.0;
    record_copy.vector.y = 6.0;
    record_copy.vector.z = 7.0;
    records.inner[0].tag = 2;
    records.inner[0].vector.x = 3.0;
    records.inner[0].vector.y = 4.0;
    records.inner[0].vector.z = 5.0;
    records.inner[1].tag = 6;
    records.inner[1].vector.x = 7.0;
    records.inner[1].vector.y = 8.0;
    records.inner[1].vector.z = 9.0;
    int _e208 = record_copy.tag;
    float _e212 = record_copy.vector.y;
    output[static_cast<uint>(base + 11u)] = static_cast<uint>(_e208) + naga_f2u32(_e212);
    float _e223 = records.inner[1].vector.z;
    output[static_cast<uint>(base + 12u)] = naga_f2u32(_e223);
    shape = dim3_ {1u, 1u, 1u};
    default_shape = dim3_ {1u, 1u, 1u};
    explicit_shape = dim3_ {2u, 3u, 1u};
    braced_shape = dim3_ {4u, 5u, 1u};
    uint _e251 = default_shape.y;
    uint _e254 = default_shape.x;
    uint _e257 = default_shape.z;
    output[static_cast<uint>(base + 13u)] = (_e254 + (10u * _e251)) + (100u * _e257);
    uint _e267 = explicit_shape.y;
    uint _e270 = explicit_shape.x;
    uint _e273 = explicit_shape.z;
    output[static_cast<uint>(base + 14u)] = (_e270 + (10u * _e267)) + (100u * _e273);
    uint _e283 = braced_shape.y;
    uint _e286 = braced_shape.x;
    uint _e289 = braced_shape.z;
    output[static_cast<uint>(base + 15u)] = (_e286 + (10u * _e283)) + (100u * _e289);
    int _e298 = copied_decltype_value_int(7);
    output[static_cast<uint>(base + 16u)] = static_cast<uint>(_e298);
    int _e305 = copied_decltype_value_unsigned(9u);
    output[static_cast<uint>(base + 17u)] = static_cast<uint>(_e305);
    Hidden = 3;
    outer_copy = 4;
    int _e315 = outer_copy;
    output[static_cast<uint>(base + 18u)] = static_cast<uint>(_e315);
    {
        Hidden_1 = 2.0;
        inner_copy = 3.0;
        float _e325 = inner_copy;
        output[static_cast<uint>(base + 19u)] = naga_f2u32(_e325);
    }
    after_copy = 5;
    int _e333 = after_copy;
    output[static_cast<uint>(base + 20u)] = static_cast<uint>(_e333);
    old_nullptr_value();
    output[static_cast<uint>(base + 21u)] = static_cast<uint>(true);
    singles.inner[0].x = 2.0;
    singles.inner[1].x = 5.0;
    triples.inner[0].x = 1.0;
    triples.inner[0].y = 2.0;
    triples.inner[0].z = 3.0;
    triples.inner[1].x = 4.0;
    triples.inner[1].y = 5.0;
    triples.inner[1].z = 6.0;
    float _e370 = singles.inner[1].x;
    output[static_cast<uint>(base + 22u)] = naga_f2u32(_e370);
    float _e379 = triples.inner[1].z;
    output[static_cast<uint>(base + 23u)] = naga_f2u32(_e379);
    expression.tag = 10;
    expression.vector.x = 11.0;
    expression.vector.y = 12.0;
    expression.vector.z = 13.0;
    int _e396 = expression.tag;
    float _e400 = expression.vector.z;
    output[static_cast<uint>(base + 24u)] = static_cast<uint>(_e396) + naga_f2u32(_e400);
}
