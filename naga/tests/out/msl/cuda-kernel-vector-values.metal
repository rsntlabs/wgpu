// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
};

typedef uint type_3[1];
struct type_5 {
    metal::int2 value;
    char _pad1[8];
};
struct type_7 {
    metal::uint2 value;
    char _pad1[8];
};
struct type_9 {
    metal::float2 value;
    char _pad1[8];
};
struct type_10 {
    metal::int4 value;
};
struct type_12 {
    metal::uint4 value;
};
struct type_14 {
    metal::float4 value;
};

int sum_pair(
    metal::int4 value
) {
    metal::int4 value_1 = {};
    value_1 = value;
    int _e4 = value_1.x;
    int _e5 = value_1.y;
    return as_type<int>(as_type<uint>(_e4) + as_type<uint>(_e5));
}

struct vector_valuesInput {
};
kernel void vector_values(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, device type_3& output [[buffer(0)]]
, constant type_5& signed2_1 [[buffer(1)]]
, constant type_7& unsigned2_1 [[buffer(2)]]
, constant type_9& real2_1 [[buffer(3)]]
, constant type_10& signed4_1 [[buffer(4)]]
, constant type_12& unsigned4_1 [[buffer(5)]]
, constant type_14& real4_1 [[buffer(6)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(7)]]
) {
    metal::int2 signed2_ = {};
    metal::uint2 unsigned2_ = {};
    metal::float2 real2_ = {};
    metal::int4 signed4_ = {};
    metal::uint4 unsigned4_ = {};
    metal::float4 real4_ = {};
    metal::int2 original_signed = {};
    metal::float2 original_real = {};
    metal::uint4 original_unsigned = {};
    metal::int2 _e4 = signed2_1.value;
    signed2_ = _e4;
    metal::uint2 _e8 = unsigned2_1.value;
    unsigned2_ = _e8;
    metal::float2 _e12 = real2_1.value;
    real2_ = _e12;
    metal::int4 _e16 = signed4_1.value;
    signed4_ = _e16;
    metal::uint4 _e20 = unsigned4_1.value;
    unsigned4_ = _e20;
    metal::float4 _e24 = real4_1.value;
    real4_ = _e24;
    uint lane = threadIdx.x + (blockIdx.x * 4u);
    if (lane >= 4u) {
        return;
    }
    uint base = 4u + (lane * 12u);
    metal::int2 _e37 = signed2_;
    original_signed = _e37;
    metal::float2 _e39 = real2_;
    original_real = _e39;
    metal::uint4 _e41 = unsigned4_;
    original_unsigned = _e41;
    int _e45 = signed2_.x;
    signed2_.x = as_type<int>(as_type<uint>(_e45) + as_type<uint>(static_cast<int>(lane)));
    int _e49 = signed2_.y;
    signed2_.y = as_type<int>(as_type<uint>(_e49) - as_type<uint>(static_cast<int>(lane)));
    uint _e52 = unsigned2_.x;
    unsigned2_.x = _e52 + lane;
    uint _e55 = unsigned2_.y;
    unsigned2_.y = _e55 + 2u;
    float _e60 = real2_.x;
    real2_.x = _e60 + static_cast<float>(lane);
    float _e63 = real2_.y;
    real2_.y = _e63 * 2.0;
    int _e67 = signed4_.x;
    int _e69 = signed4_.y;
    int _e72 = signed4_.z;
    metal::int4 _e74 = signed4_;
    int _e75 = sum_pair(_e74);
    signed4_ = metal::int4(_e67, _e69, as_type<int>(as_type<uint>(_e72) + as_type<uint>(static_cast<int>(lane))), _e75);
    uint _e78 = unsigned4_.y;
    unsigned4_.x = _e78 + 1u;
    uint _e83 = unsigned4_.w;
    unsigned4_.w = _e83 + lane;
    int _e86 = signed2_.x;
    output[base] = static_cast<uint>(as_type<int>(as_type<uint>(_e86) + as_type<uint>(10)));
    int _e93 = signed2_.y;
    output[static_cast<uint>(base + 1u)] = static_cast<uint>(_e93);
    uint _e101 = unsigned2_.x;
    uint _e102 = unsigned2_.y;
    output[static_cast<uint>(base + 2u)] = _e101 + _e102;
    float _e109 = real2_.x;
    output[static_cast<uint>(base + 3u)] = as_type<uint>(_e109);
    float _e116 = real2_.y;
    output[static_cast<uint>(base + 4u)] = as_type<uint>(_e116);
    int _e123 = signed4_.z;
    output[static_cast<uint>(base + 5u)] = static_cast<uint>(as_type<int>(as_type<uint>(_e123) + as_type<uint>(10)));
    int _e132 = signed4_.w;
    output[static_cast<uint>(base + 6u)] = static_cast<uint>(_e132);
    uint _e140 = unsigned4_.x;
    uint _e141 = unsigned4_.w;
    output[static_cast<uint>(base + 7u)] = _e140 + _e141;
    float _e149 = real4_.x;
    float _e150 = real4_.y;
    float _e153 = real4_.z;
    float _e156 = real4_.w;
    output[static_cast<uint>(base + 8u)] = as_type<uint>(((_e149 + _e150) + _e153) + _e156);
    int _e164 = original_signed.x;
    output[static_cast<uint>(base + 9u)] = static_cast<uint>(as_type<int>(as_type<uint>(_e164) + as_type<uint>(10)));
    float _e173 = original_real.x;
    output[static_cast<uint>(base + 10u)] = as_type<uint>(_e173);
    uint _e181 = original_unsigned.x;
    uint _e182 = original_unsigned.w;
    output[static_cast<uint>(base + 11u)] = _e181 + _e182;
}
