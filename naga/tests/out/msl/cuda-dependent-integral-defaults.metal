// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef uint type_3[1];
typedef int type_4[1];
constant int Initial_1 = 6;

uint chain_6_6u_6_(
) {
    return static_cast<uint>(6);
}

uint chain_7_7u_7_(
) {
    return static_cast<uint>(7);
}

int merged_8_8_(
) {
    return 8;
}

uint flag_0_false(
) {
    return static_cast<uint>(false);
}

uint flag_1_true(
) {
    return static_cast<uint>(true);
}

uint cross_u002d_1_7u(
) {
    return 7u;
}

uint wide_65535ULL_65535u(
) {
    return 65535u;
}

uint mixed_unsigned_4_4_(
) {
    return static_cast<uint>(4);
}

int mixed_int_9_9_(
) {
    return 9;
}

uint choose_3_3_unsigned(
    uint value
) {
    return value + static_cast<uint>(3);
}

struct dependent_integral_defaultsInput {
};
kernel void dependent_integral_defaults(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_3& output [[buffer(0)]]
, device type_4 const& input [[buffer(1)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(2)]]
) {
    int Initial = {};
    int state = {};
    bool local = {};
    bool local_1 = {};
    int index = {};
    int old = {};
    int old_1 = {};
    int old_2 = {};
    int old_3 = {};
    uint lane = threadIdx.x;
    uint base = 4u + (lane * 16u);
    Initial = 99;
    uint _e8 = chain_6_6u_6_();
    output[base] = _e8;
    uint _e11 = chain_6_6u_6_();
    output[static_cast<uint>(base + 1u)] = _e11;
    uint _e16 = chain_6_6u_6_();
    output[static_cast<uint>(base + 2u)] = _e16;
    uint _e21 = chain_7_7u_7_();
    output[static_cast<uint>(base + 3u)] = _e21;
    int _e26 = merged_8_8_();
    output[static_cast<uint>(base + 4u)] = static_cast<uint>(_e26);
    uint _e32 = flag_0_false();
    output[static_cast<uint>(base + 5u)] = _e32;
    uint _e37 = flag_1_true();
    output[static_cast<uint>(base + 6u)] = _e37;
    uint _e42 = cross_u002d_1_7u();
    output[static_cast<uint>(base + 7u)] = _e42;
    uint _e47 = wide_65535ULL_65535u();
    output[static_cast<uint>(base + 8u)] = _e47;
    uint _e52 = mixed_unsigned_4_4_();
    output[static_cast<uint>(base + 9u)] = _e52;
    int _e57 = mixed_int_9_9_();
    output[static_cast<uint>(base + 10u)] = static_cast<uint>(_e57);
    uint _e64 = choose_3_3_unsigned(2u);
    output[static_cast<uint>(base + 11u)] = _e64;
    state = as_type<int>(as_type<uint>(static_cast<int>(lane)) + as_type<uint>(1));
    old = int {};
    int _e75 = state;
    old = _e75;
    int _e77 = state;
    state = as_type<int>(as_type<uint>(_e77) + as_type<uint>(2));
    int _e80 = old;
    output[static_cast<uint>(base + 12u)] = static_cast<uint>(_e80);
    local = false;
    if (false) {
        old_1 = int {};
        int _e90 = state;
        old_1 = _e90;
        int _e92 = state;
        state = as_type<int>(as_type<uint>(_e92) + as_type<uint>(99));
        int _e95 = old_1;
        local = _e95 != 0;
    }
    local_1 = true;
    if (true) {
    } else {
        old_2 = int {};
        int _e102 = state;
        old_2 = _e102;
        int _e104 = state;
        state = as_type<int>(as_type<uint>(_e104) + as_type<uint>(99));
        int _e107 = old_2;
        local_1 = _e107 != 0;
    }
    old_3 = int {};
    int _e112 = state;
    old_3 = _e112;
    int _e114 = state;
    state = as_type<int>(as_type<uint>(_e114) + as_type<uint>(3));
    int _e117 = state;
    output[static_cast<uint>(base + 13u)] = static_cast<uint>(_e117);
    index = 0;
    int _e125 = index;
    index = as_type<int>(as_type<uint>(_e125) + as_type<uint>(1));
    int _e131 = input[static_cast<uint>(_e125)];
    uint _e133 = choose_3_3_unsigned(static_cast<uint>(_e131));
    output[static_cast<uint>(base + 14u)] = _e133;
    int _e138 = index;
    output[static_cast<uint>(base + 15u)] = static_cast<uint>(_e138);
}
