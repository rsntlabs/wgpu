// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size5;
};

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
typedef uint type_3[1];
struct type_4 {
    One_cuda_record_0_ value;
    char _pad1[12];
};
struct type_5 {
    Two_cuda_record_1_ value;
    char _pad1[8];
};
struct type_6 {
    Trio_cuda_record_2_ value;
    char _pad1[4];
};
struct type_7 {
    Four_cuda_record_3_ value;
};
typedef Trio_cuda_record_2_ type_8[1];

uint kind(
    Trio_cuda_record_2_ param
) {
    return 11u;
}

uint kind_1(
    Twin_cuda_record_4_ param_1
) {
    return 22u;
}
uint naga_f2u32(float value) {
    return static_cast<uint>(metal::clamp(value, 0.0, 4294967000.0));
}


struct record_valuesInput {
};
kernel void record_values(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, device type_3& output [[buffer(0)]]
, constant type_4& one_1 [[buffer(1)]]
, constant type_5& two_1 [[buffer(2)]]
, constant type_6& three_1 [[buffer(3)]]
, constant type_7& four_1 [[buffer(4)]]
, device type_8 const& input [[buffer(5)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(6)]]
) {
    One_cuda_record_0_ one = {};
    Two_cuda_record_1_ two = {};
    Trio_cuda_record_2_ three = {};
    Four_cuda_record_3_ four = {};
    Trio_cuda_record_2_ original = {};
    Four_cuda_record_3_ changed = {};
    Twin_cuda_record_4_ other = {};
    Trio_cuda_record_2_ stored = {};
    uint lane = {};
    One_cuda_record_0_ _e4 = one_1.value;
    one = _e4;
    Two_cuda_record_1_ _e8 = two_1.value;
    two = _e8;
    Trio_cuda_record_2_ _e12 = three_1.value;
    three = _e12;
    Four_cuda_record_3_ _e16 = four_1.value;
    four = _e16;
    uint lane_1 = threadIdx.x + (blockIdx.x * 4u);
    if (lane_1 >= 4u) {
        return;
    }
    uint base = 4u + (lane_1 * 12u);
    Trio_cuda_record_2_ _e29 = three;
    original = _e29;
    int _e33 = one.x;
    one.x = as_type<int>(as_type<uint>(_e33) + as_type<uint>(static_cast<int>(lane_1)));
    lane = uint {};
    lane = lane_1;
    uint _e38 = lane;
    uint _e40 = three.y;
    three.y = _e40 + _e38;
    int _e45 = three.x;
    three.x = as_type<int>(as_type<uint>(_e45) - as_type<uint>(static_cast<int>(lane_1)));
    Four_cuda_record_3_ _e47 = four;
    changed = _e47;
    int _e51 = changed.x;
    changed.x = as_type<int>(as_type<uint>(_e51) + as_type<uint>(static_cast<int>(lane_1)));
    uint _e54 = changed.y;
    changed.y = _e54 + 1u;
    float _e58 = changed.z;
    changed.z = _e58 * 2.0;
    Four_cuda_record_3_ _e61 = changed;
    four = _e61;
    int _e63 = original.x;
    other.x = _e63;
    uint _e67 = original.y;
    other.y = _e67;
    float _e70 = original.z;
    other.z = _e70;
    Trio_cuda_record_2_ _e74 = input[lane_1];
    stored = _e74;
    int _e77 = one.x;
    output[base] = static_cast<uint>(as_type<int>(as_type<uint>(_e77) + as_type<uint>(10)));
    uint _e84 = two.x;
    output[static_cast<uint>(base + 1u)] = _e84;
    float _e90 = two.y;
    output[static_cast<uint>(base + 2u)] = as_type<uint>(_e90);
    int _e97 = three.x;
    output[static_cast<uint>(base + 3u)] = static_cast<uint>(as_type<int>(as_type<uint>(_e97) + as_type<uint>(20)));
    uint _e106 = three.y;
    output[static_cast<uint>(base + 4u)] = _e106;
    float _e112 = three.z;
    output[static_cast<uint>(base + 5u)] = as_type<uint>(_e112);
    int _e119 = four.x;
    output[static_cast<uint>(base + 6u)] = static_cast<uint>(as_type<int>(as_type<uint>(_e119) + as_type<uint>(20)));
    uint _e128 = four.y;
    output[static_cast<uint>(base + 7u)] = _e128;
    float _e134 = four.z;
    output[static_cast<uint>(base + 8u)] = as_type<uint>(_e134);
    uint _e141 = four.w;
    output[static_cast<uint>(base + 9u)] = _e141;
    uint _e147 = original.y;
    output[static_cast<uint>(base + 10u)] = _e147;
    Trio_cuda_record_2_ _e152 = three;
    uint _e153 = kind(_e152);
    Twin_cuda_record_4_ _e154 = other;
    uint _e155 = kind_1(_e154);
    int _e158 = stored.x;
    uint _e162 = stored.y;
    float _e165 = stored.z;
    output[static_cast<uint>(base + 11u)] = (((_e153 + _e155) + static_cast<uint>(_e158)) + _e162) + naga_f2u32(_e165);
}
