// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size6;
};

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
typedef uint type_3[1];
struct type_4 {
    Five_cuda_record_0_ value;
    char _pad1[12];
};
struct type_5 {
    Six_cuda_record_1_ value;
    char _pad1[8];
};
struct type_6 {
    Seven_cuda_record_2_ value;
    char _pad1[4];
};
struct type_7 {
    Eight_cuda_record_3_ value;
};
struct type_8 {
    Small_cuda_record_4_ value;
    char _pad1[12];
};
typedef Five_cuda_record_0_ type_9[1];
uint naga_f2u32(float value) {
    return static_cast<uint>(metal::clamp(value, 0.0, 4294967000.0));
}


struct record32_valuesInput {
};
kernel void record32_values(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, device type_3& output [[buffer(0)]]
, constant type_4& five_1 [[buffer(1)]]
, constant type_5& six_1 [[buffer(2)]]
, constant type_6& seven_1 [[buffer(3)]]
, constant type_7& eight_1 [[buffer(4)]]
, constant type_8& small_1 [[buffer(5)]]
, device type_9 const& input [[buffer(6)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(7)]]
) {
    Five_cuda_record_0_ five = {};
    Six_cuda_record_1_ six = {};
    Seven_cuda_record_2_ seven = {};
    Eight_cuda_record_3_ eight = {};
    Small_cuda_record_4_ small = {};
    Five_cuda_record_0_ original = {};
    Seven_cuda_record_2_ saved = {};
    Eight_cuda_record_3_ changed = {};
    Five_cuda_record_0_ stored = {};
    uint lane = {};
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
    uint lane_1 = threadIdx.x + (blockIdx.x * 4u);
    if (lane_1 >= 4u) {
        return;
    }
    uint base = 4u + (lane_1 * 12u);
    Five_cuda_record_0_ _e33 = five;
    original = _e33;
    Seven_cuda_record_2_ _e35 = seven;
    saved = _e35;
    lane = uint {};
    lane = lane_1;
    uint _e40 = lane;
    int _e43 = five.e;
    five.e = as_type<int>(as_type<uint>(_e43) + as_type<uint>(static_cast<int>(_e40)));
    float _e48 = seven.g;
    seven.g = _e48 + static_cast<float>(lane_1);
    Eight_cuda_record_3_ _e50 = eight;
    changed = _e50;
    uint _e53 = changed.h;
    changed.h = _e53 + lane_1;
    Eight_cuda_record_3_ _e55 = changed;
    eight = _e55;
    Five_cuda_record_0_ _e58 = input[lane_1];
    stored = _e58;
    int _e61 = original.e;
    output[base] = static_cast<uint>(as_type<int>(as_type<uint>(_e61) + as_type<uint>(30)));
    int _e68 = five.e;
    output[static_cast<uint>(base + 1u)] = static_cast<uint>(as_type<int>(as_type<uint>(_e68) + as_type<uint>(30)));
    int _e77 = six.e;
    output[static_cast<uint>(base + 2u)] = static_cast<uint>(as_type<int>(as_type<uint>(_e77) + as_type<uint>(30)));
    uint _e86 = six.f;
    output[static_cast<uint>(base + 3u)] = _e86;
    float _e92 = seven.g;
    output[static_cast<uint>(base + 4u)] = as_type<uint>(_e92);
    float _e99 = saved.g;
    output[static_cast<uint>(base + 5u)] = as_type<uint>(_e99);
    uint _e106 = eight.h;
    output[static_cast<uint>(base + 6u)] = _e106;
    uint _e112 = eight.f;
    output[static_cast<uint>(base + 7u)] = _e112;
    float _e118 = eight.g;
    output[static_cast<uint>(base + 8u)] = as_type<uint>(_e118);
    int _e125 = eight.e;
    output[static_cast<uint>(base + 9u)] = static_cast<uint>(as_type<int>(as_type<uint>(_e125) + as_type<uint>(30)));
    uint _e134 = small.value;
    output[static_cast<uint>(base + 10u)] = _e134;
    int _e141 = stored.a;
    int _e142 = stored.e;
    uint _e146 = stored.b;
    uint _e149 = stored.d;
    float _e152 = stored.c;
    output[static_cast<uint>(base + 11u)] = ((static_cast<uint>(as_type<int>(as_type<uint>(_e141) + as_type<uint>(_e142))) + _e146) + _e149) + naga_f2u32(_e152);
}
