// language: metal2.4
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
    uint size2;
};

struct int1_ {
    int x;
};
struct float1_ {
    float x;
};
struct uint1_ {
    uint x;
};
struct short1_ {
    short x;
};
struct ushort1_ {
    ushort x;
};
typedef int1_ type_5[1];
typedef uint type_6[1];
struct type_7 {
    uint value;
    char _pad1[12];
};

uint kind(
    float1_ value
) {
    float1_ value_1 = {};
    value_1 = value;
    return 11u;
}

uint kind_1(
    int1_ value_2
) {
    int1_ value_3 = {};
    value_3 = value_2;
    return 13u;
}

uint kind_2(
    uint1_ value_4
) {
    uint1_ value_5 = {};
    value_5 = value_4;
    return 17u;
}

uint kind_3(
    short1_ value_6
) {
    short1_ value_7 = {};
    value_7 = value_6;
    return 19u;
}

uint kind_4(
    ushort1_ value_8
) {
    ushort1_ value_9 = {};
    value_9 = value_8;
    return 23u;
}

uint kind_5(
    float value_10
) {
    return 31u;
}

uint kind_6(
    int value_11
) {
    return 37u;
}

uint kind_7(
    uint value_12
) {
    return 41u;
}

uint kind_8(
    short value_13
) {
    return 43u;
}

uint kind_9(
    ushort value_14
) {
    return 47u;
}

int1_ identity_int1_(
    int1_ value_15
) {
    int1_ value_16 = {};
    value_16 = value_15;
    int1_ _e2 = value_16;
    return _e2;
}

uint1_ identity_uint1_(
    uint1_ value_17
) {
    uint1_ value_18 = {};
    value_18 = value_17;
    uint1_ _e2 = value_18;
    return _e2;
}

struct single_component_vectorsInput {
};
[[max_total_threads_per_threadgroup(4)]] kernel void single_component_vectors(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_5 const& input [[buffer(0)]]
, device type_5& output [[buffer(1)]]
, device type_6& observations [[buffer(2)]]
, constant type_7& count [[buffer(3)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(4)]]
) {
    int1_ signed_value = {};
    uint1_ unsigned_value = {};
    float1_ floating = {};
    short1_ signed_half = {};
    ushort1_ unsigned_half = {};
    int1_ changed = {};
    int1_ result = {};
    uint count_1 = count.value;
    uint index = (blockIdx.x * 4u) + threadIdx.x;
    if (index >= count_1) {
        return;
    }
    int _e14 = input[index].x;
    int1_ _e16 = identity_int1_(int1_ {_e14});
    signed_value = _e16;
    int _e19 = signed_value.x;
    uint1_ _e22 = identity_uint1_(uint1_ {static_cast<uint>(_e19)});
    unsigned_value = _e22;
    int _e25 = signed_value.x;
    floating = float1_ {static_cast<float>(_e25 & 7) + 0.5};
    int _e34 = signed_value.x;
    signed_half = short1_ {static_cast<short>(_e34)};
    int _e39 = signed_value.x;
    unsigned_half = ushort1_ {static_cast<ushort>(_e39)};
    short _e44 = signed_half.x;
    signed_half.x = static_cast<short>(as_type<int>(as_type<uint>(static_cast<int>(_e44)) + as_type<uint>(1)));
    ushort _e50 = unsigned_half.x;
    unsigned_half.x = static_cast<ushort>(as_type<int>(as_type<uint>(static_cast<int>(_e50)) + as_type<uint>(1)));
    result = int1_ {};
    int1_ _e57 = signed_value;
    result = _e57;
    int _e60 = result.x;
    result.x = _e60 ^ 324508639;
    int1_ _e63 = result;
    changed = _e63;
    int1_ _e65 = changed;
    output[index] = _e65;
    uint base = index * 16u;
    int _e71 = signed_value.x;
    observations[base] = static_cast<uint>(_e71);
    int _e76 = changed.x;
    observations[static_cast<uint>(base + 1u)] = static_cast<uint>(_e76);
    uint _e83 = unsigned_value.x;
    observations[static_cast<uint>(base + 2u)] = _e83;
    float _e89 = floating.x;
    observations[static_cast<uint>(base + 3u)] = as_type<uint>(_e89);
    short _e96 = signed_half.x;
    observations[static_cast<uint>(base + 4u)] = static_cast<uint>(_e96);
    ushort _e103 = unsigned_half.x;
    observations[static_cast<uint>(base + 5u)] = static_cast<uint>(_e103);
    float1_ _e109 = floating;
    uint _e110 = kind(_e109);
    observations[static_cast<uint>(base + 6u)] = _e110;
    int1_ _e115 = signed_value;
    uint _e116 = kind_1(_e115);
    observations[static_cast<uint>(base + 7u)] = _e116;
    uint1_ _e121 = unsigned_value;
    uint _e122 = kind_2(_e121);
    observations[static_cast<uint>(base + 8u)] = _e122;
    short1_ _e127 = signed_half;
    uint _e128 = kind_3(_e127);
    observations[static_cast<uint>(base + 9u)] = _e128;
    ushort1_ _e133 = unsigned_half;
    uint _e134 = kind_4(_e133);
    observations[static_cast<uint>(base + 10u)] = _e134;
    float _e140 = floating.x;
    uint _e141 = kind_5(_e140);
    observations[static_cast<uint>(base + 11u)] = _e141;
    int _e147 = signed_value.x;
    uint _e148 = kind_6(_e147);
    observations[static_cast<uint>(base + 12u)] = _e148;
    uint _e154 = unsigned_value.x;
    uint _e155 = kind_7(_e154);
    observations[static_cast<uint>(base + 13u)] = _e155;
    short _e161 = signed_half.x;
    uint _e162 = kind_8(_e161);
    observations[static_cast<uint>(base + 14u)] = _e162;
    ushort _e168 = unsigned_half.x;
    uint _e169 = kind_9(_e168);
    observations[static_cast<uint>(base + 15u)] = _e169;
}
