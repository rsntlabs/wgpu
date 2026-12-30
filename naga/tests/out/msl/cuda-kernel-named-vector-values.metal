// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size7;
};

struct int3_ {
    int x;
    int y;
    int z;
};
typedef uint type_2[1];
struct int1_ {
    int x;
};
struct type_3 {
    int1_ value;
    char _pad1[12];
};
struct uint1_ {
    uint x;
};
struct type_4 {
    uint1_ value;
    char _pad1[12];
};
struct float1_ {
    float x;
};
struct type_6 {
    float1_ value;
    char _pad1[12];
};
struct type_7 {
    int3_ value;
    char _pad1[4];
};
struct uint3_ {
    uint x;
    uint y;
    uint z;
};
struct type_8 {
    uint3_ value;
    char _pad1[4];
};
struct float3_ {
    float x;
    float y;
    float z;
};
struct type_9 {
    float3_ value;
    char _pad1[4];
};
typedef float3_ type_10[1];

int sum_pair(
    int3_ value
) {
    int3_ value_1 = {};
    value_1 = value;
    int _e4 = value_1.x;
    int _e5 = value_1.y;
    return as_type<int>(as_type<uint>(_e4) + as_type<uint>(_e5));
}

struct named_vectorsInput {
};
kernel void named_vectors(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, device type_2& output [[buffer(0)]]
, constant type_3& signed1_1 [[buffer(1)]]
, constant type_4& unsigned1_1 [[buffer(2)]]
, constant type_6& real1_1 [[buffer(3)]]
, constant type_7& signed3_1 [[buffer(4)]]
, constant type_8& unsigned3_1 [[buffer(5)]]
, constant type_9& real3_1 [[buffer(6)]]
, device type_10 const& input [[buffer(7)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(8)]]
) {
    int1_ signed1_ = {};
    uint1_ unsigned1_ = {};
    float1_ real1_ = {};
    int3_ signed3_ = {};
    uint3_ unsigned3_ = {};
    float3_ real3_ = {};
    int1_ original_signed = {};
    float1_ original_real = {};
    uint3_ original_unsigned = {};
    float3_ stored = {};
    int1_ _e4 = signed1_1.value;
    signed1_ = _e4;
    uint1_ _e8 = unsigned1_1.value;
    unsigned1_ = _e8;
    float1_ _e12 = real1_1.value;
    real1_ = _e12;
    int3_ _e16 = signed3_1.value;
    signed3_ = _e16;
    uint3_ _e20 = unsigned3_1.value;
    unsigned3_ = _e20;
    float3_ _e24 = real3_1.value;
    real3_ = _e24;
    uint lane = threadIdx.x + (blockIdx.x * 4u);
    if (lane >= 4u) {
        return;
    }
    uint base = 4u + (lane * 12u);
    int1_ _e37 = signed1_;
    original_signed = _e37;
    float1_ _e39 = real1_;
    original_real = _e39;
    uint3_ _e41 = unsigned3_;
    original_unsigned = _e41;
    int _e45 = signed1_.x;
    signed1_.x = as_type<int>(as_type<uint>(_e45) + as_type<uint>(static_cast<int>(lane)));
    uint _e48 = unsigned1_.x;
    unsigned1_.x = _e48 + lane;
    float _e52 = real1_.x;
    real1_.x = _e52 + static_cast<float>(lane);
    int _e55 = signed3_.x;
    int _e57 = signed3_.y;
    int _e60 = signed3_.z;
    signed3_ = int3_ {_e55, _e57, as_type<int>(as_type<uint>(_e60) + as_type<uint>(static_cast<int>(lane)))};
    uint _e64 = unsigned3_.y;
    unsigned3_.x = _e64 + 1u;
    uint _e69 = unsigned3_.z;
    unsigned3_.z = _e69 + lane;
    float3_ _e73 = input[lane];
    stored = _e73;
    int _e76 = signed1_.x;
    output[base] = static_cast<uint>(as_type<int>(as_type<uint>(_e76) + as_type<uint>(10)));
    uint _e83 = unsigned1_.x;
    output[static_cast<uint>(base + 1u)] = _e83;
    float _e89 = real1_.x;
    output[static_cast<uint>(base + 2u)] = as_type<uint>(_e89);
    int _e96 = signed3_.z;
    output[static_cast<uint>(base + 3u)] = static_cast<uint>(as_type<int>(as_type<uint>(_e96) + as_type<uint>(10)));
    int3_ _e104 = signed3_;
    int _e105 = sum_pair(_e104);
    output[static_cast<uint>(base + 4u)] = static_cast<uint>(_e105);
    uint _e113 = unsigned3_.x;
    uint _e114 = unsigned3_.z;
    output[static_cast<uint>(base + 5u)] = _e113 + _e114;
    float _e122 = real3_.x;
    float _e123 = real3_.y;
    float _e126 = real3_.z;
    output[static_cast<uint>(base + 6u)] = as_type<uint>((_e122 + _e123) + _e126);
    int _e134 = original_signed.x;
    output[static_cast<uint>(base + 7u)] = static_cast<uint>(as_type<int>(as_type<uint>(_e134) + as_type<uint>(10)));
    uint _e144 = original_unsigned.x;
    uint _e145 = original_unsigned.z;
    output[static_cast<uint>(base + 8u)] = _e144 + _e145;
    float _e152 = original_real.x;
    output[static_cast<uint>(base + 9u)] = as_type<uint>(_e152);
    float _e159 = stored.z;
    output[static_cast<uint>(base + 10u)] = as_type<uint>(_e159);
    float _e167 = stored.x;
    float _e168 = real3_.x;
    output[static_cast<uint>(base + 11u)] = as_type<uint>(_e167 + _e168);
}
