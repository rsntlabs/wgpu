// language: metal2.4
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
    uint size2;
};

struct short3_ {
    short x;
    short y;
    short z;
};
typedef short3_ type_4[1];
typedef uint type_5[1];
struct type_6 {
    ushort value;
    char _pad1[14];
};
struct ushort3_ {
    ushort x;
    ushort y;
    ushort z;
};

uint promoted(
    int value
) {
    return 31u;
}

uint field_kind(
    ushort value_1
) {
    return 43u;
}

short3_ identity_short3_(
    short3_ value_2
) {
    short3_ value_3 = {};
    value_3 = value_2;
    short3_ _e2 = value_3;
    return _e2;
}

metal::ushort4 identity_ushort4_(
    metal::ushort4 value_4
) {
    metal::ushort4 value_5 = {};
    value_5 = value_4;
    metal::ushort4 _e2 = value_5;
    return _e2;
}
int naga_neg(int val) {
    return as_type<int>(-as_type<uint>(val));
}


struct integer16_vectorsInput {
};
[[max_total_threads_per_threadgroup(4)]] kernel void integer16_vectors(
  metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_4 const& input [[buffer(0)]]
, device type_4& output [[buffer(1)]]
, device type_5& observations [[buffer(2)]]
, constant type_6& count [[buffer(3)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(4)]]
) {
    short3_ signed_triple = {};
    metal::short2 signed_pair = {};
    metal::short4 signed_quad = {};
    metal::short4 copied_quad = {};
    metal::ushort2 unsigned_pair = {};
    ushort3_ unsigned_triple = {};
    metal::ushort4 unsigned_quad = {};
    short3_ result = {};
    ushort count_1 = count.value;
    uint index = (blockIdx.x * 4u) + threadIdx.x;
    if (index >= static_cast<uint>(count_1)) {
        return;
    }
    short3_ _e14 = input[index];
    short3_ _e15 = identity_short3_(_e14);
    signed_triple = _e15;
    short _e18 = signed_triple.x;
    short _e20 = signed_triple.y;
    signed_pair = metal::short2(_e18, _e20);
    short _e24 = signed_triple.x;
    short _e26 = signed_triple.y;
    short _e28 = signed_triple.z;
    signed_quad = metal::short4(_e24, _e26, _e28, static_cast<short>(7));
    metal::short4 _e33 = signed_quad;
    copied_quad = _e33;
    short _e36 = signed_triple.x;
    short _e38 = copied_quad.w;
    copied_quad.w = static_cast<short>(as_type<int>(as_type<uint>(static_cast<int>(_e38)) + as_type<uint>(static_cast<int>(_e36))));
    short _e44 = signed_triple.x;
    short _e46 = signed_triple.y;
    unsigned_pair = metal::ushort2(static_cast<ushort>(_e44), static_cast<ushort>(_e46));
    ushort _e52 = unsigned_pair.x;
    unsigned_pair.x = static_cast<ushort>(as_type<int>(as_type<uint>(static_cast<int>(_e52)) + as_type<uint>(1)));
    ushort _e58 = unsigned_pair.y;
    unsigned_pair.y = static_cast<ushort>(as_type<int>(as_type<uint>(static_cast<int>(_e58)) + as_type<uint>(1)));
    short _e64 = signed_triple.x;
    short _e66 = signed_triple.y;
    short _e68 = signed_triple.z;
    unsigned_triple = ushort3_ {static_cast<ushort>(_e64), static_cast<ushort>(_e66), static_cast<ushort>(_e68)};
    short _e75 = signed_triple.z;
    short _e77 = signed_triple.y;
    short _e79 = signed_triple.x;
    metal::ushort4 _e86 = identity_ushort4_(metal::ushort4(static_cast<ushort>(_e75), static_cast<ushort>(_e77), static_cast<ushort>(_e79), static_cast<ushort>(65535u)));
    unsigned_quad = _e86;
    ushort _e89 = unsigned_quad.w;
    unsigned_quad.w = static_cast<ushort>(as_type<int>(as_type<uint>(static_cast<int>(_e89)) + as_type<uint>(2)));
    result = short3_ {};
    short3_ _e96 = signed_triple;
    result = _e96;
    short _e99 = result.x;
    result.x = static_cast<short>(as_type<int>(as_type<uint>(static_cast<int>(_e99)) + as_type<uint>(3)));
    short _e105 = result.y;
    result.y = static_cast<short>(naga_neg(static_cast<int>(_e105)));
    short _e111 = result.z;
    result.z = static_cast<short>(static_cast<int>(_e111) ^ 4951);
    short3_ _e116 = result;
    output[index] = _e116;
    uint base = index * 16u;
    short _e122 = signed_pair.x;
    observations[base] = static_cast<uint>(_e122);
    short _e127 = signed_pair.y;
    observations[static_cast<uint>(base + 1u)] = static_cast<uint>(_e127);
    short _e134 = copied_quad.x;
    observations[static_cast<uint>(base + 2u)] = static_cast<uint>(_e134);
    short _e141 = copied_quad.y;
    observations[static_cast<uint>(base + 3u)] = static_cast<uint>(_e141);
    short _e148 = copied_quad.z;
    observations[static_cast<uint>(base + 4u)] = static_cast<uint>(_e148);
    short _e155 = copied_quad.w;
    observations[static_cast<uint>(base + 5u)] = static_cast<uint>(_e155);
    ushort _e162 = unsigned_pair.x;
    observations[static_cast<uint>(base + 6u)] = static_cast<uint>(_e162);
    ushort _e169 = unsigned_pair.y;
    observations[static_cast<uint>(base + 7u)] = static_cast<uint>(_e169);
    ushort _e177 = unsigned_triple.y;
    ushort _e181 = unsigned_triple.x;
    observations[static_cast<uint>(base + 8u)] = static_cast<uint>(as_type<int>(as_type<uint>(static_cast<int>(_e181)) + as_type<uint>(as_type<int>(as_type<uint>(3) * as_type<uint>(static_cast<int>(_e177))))));
    ushort _e190 = unsigned_triple.z;
    observations[static_cast<uint>(base + 9u)] = static_cast<uint>(_e190);
    ushort _e197 = unsigned_quad.x;
    observations[static_cast<uint>(base + 10u)] = static_cast<uint>(_e197);
    ushort _e204 = unsigned_quad.y;
    observations[static_cast<uint>(base + 11u)] = static_cast<uint>(_e204);
    ushort _e211 = unsigned_quad.z;
    observations[static_cast<uint>(base + 12u)] = static_cast<uint>(_e211);
    ushort _e218 = unsigned_quad.w;
    observations[static_cast<uint>(base + 13u)] = static_cast<uint>(_e218);
    ushort _e225 = unsigned_triple.x;
    uint _e227 = promoted(static_cast<int>(_e225));
    observations[static_cast<uint>(base + 14u)] = _e227;
    ushort _e233 = unsigned_triple.z;
    uint _e234 = field_kind(_e233);
    observations[static_cast<uint>(base + 15u)] = _e234;
}
