// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size1;
    uint size2;
};

typedef uint type_4[1];
typedef int type_5[1];
constant int N_1 = 4;

int choose(
    int value
) {
    return as_type<int>(as_type<uint>(value) + as_type<uint>(10));
}

int self_named_4_(
) {
    return 4;
}

int inherited_5_(
) {
    return 5;
}

int value_7_(
) {
    return 7;
}

int add_3_int(
    int value_1
) {
    return as_type<int>(as_type<uint>(value_1) + as_type<uint>(3));
}

uint add_7_unsigned(
    uint value_2
) {
    return value_2 + static_cast<uint>(7);
}

uint mixed_unsigned_5_(
) {
    return static_cast<uint>(5);
}

int mixed_int_8_(
) {
    return 8;
}

uint flags_true_4u(
) {
    return static_cast<uint>(true) + 4u;
}

int cast_value_3_(
) {
    return 3;
}

int comma_value_2_(
) {
    return 2;
}

int shifted_4_(
) {
    return 4;
}

int choose_20_unsigned(
    uint value_3
) {
    return as_type<int>(as_type<uint>(static_cast<int>(value_3)) + as_type<uint>(20));
}

int choose_20_int(
    int value_4
) {
    return as_type<int>(as_type<uint>(value_4) + as_type<uint>(20));
}

int skipped_thread_true(
) {
    return static_cast<int>(true);
}

int skipped_grid_false(
) {
    return static_cast<int>(false);
}

int skipped_call_true(
) {
    return static_cast<int>(true);
}

struct integral_template_defaultsInput {
};
kernel void integral_template_defaults(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_4& output [[buffer(0)]]
, device type_5 const& input [[buffer(1)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(2)]]
) {
    metal::uint3 threadIdx_1 = {};
    int N = {};
    int state = {};
    bool local = {};
    bool local_1 = {};
    int index = {};
    int old = {};
    int old_1 = {};
    int old_2 = {};
    int old_3 = {};
    int old_4 = {};
    threadIdx_1 = threadIdx;
    uint lane = threadIdx.x;
    uint base = 4u + (lane * 24u);
    N = 99;
    int _e9 = self_named_4_();
    output[base] = static_cast<uint>(_e9);
    int _e13 = inherited_5_();
    output[static_cast<uint>(base + 1u)] = static_cast<uint>(_e13);
    int _e19 = value_7_();
    output[static_cast<uint>(base + 2u)] = static_cast<uint>(_e19);
    int _e25 = value_7_();
    output[static_cast<uint>(base + 3u)] = static_cast<uint>(_e25);
    int _e31 = value_7_();
    output[static_cast<uint>(base + 4u)] = static_cast<uint>(_e31);
    int _e38 = add_3_int(2);
    output[static_cast<uint>(base + 5u)] = static_cast<uint>(_e38);
    uint _e45 = add_7_unsigned(3u);
    output[static_cast<uint>(base + 6u)] = _e45;
    uint _e50 = mixed_unsigned_5_();
    output[static_cast<uint>(base + 7u)] = _e50;
    int _e55 = mixed_int_8_();
    output[static_cast<uint>(base + 8u)] = static_cast<uint>(_e55);
    uint _e61 = flags_true_4u();
    output[static_cast<uint>(base + 9u)] = _e61;
    int _e66 = cast_value_3_();
    output[static_cast<uint>(base + 10u)] = static_cast<uint>(_e66);
    int _e72 = comma_value_2_();
    output[static_cast<uint>(base + 11u)] = static_cast<uint>(_e72);
    int _e78 = shifted_4_();
    output[static_cast<uint>(base + 12u)] = static_cast<uint>(_e78);
    int _e85 = choose(1);
    output[static_cast<uint>(base + 13u)] = static_cast<uint>(_e85);
    int _e92 = choose_20_unsigned(1u);
    output[static_cast<uint>(base + 14u)] = static_cast<uint>(_e92);
    int _e99 = choose_20_int(1);
    output[static_cast<uint>(base + 15u)] = static_cast<uint>(_e99);
    state = as_type<int>(as_type<uint>(static_cast<int>(lane)) + as_type<uint>(1));
    old = int {};
    int _e111 = state;
    old = _e111;
    int _e113 = state;
    state = as_type<int>(as_type<uint>(_e113) + as_type<uint>(2));
    int _e116 = old;
    output[static_cast<uint>(base + 16u)] = static_cast<uint>(_e116);
    old_1 = int {};
    int _e124 = state;
    old_1 = _e124;
    int _e126 = state;
    state = as_type<int>(as_type<uint>(_e126) + as_type<uint>(3));
    int _e129 = old_1;
    output[static_cast<uint>(base + 17u)] = static_cast<uint>(_e129);
    local = false;
    if (false) {
        old_2 = int {};
        int _e139 = state;
        old_2 = _e139;
        int _e141 = state;
        state = as_type<int>(as_type<uint>(_e141) + as_type<uint>(2));
        int _e144 = old_2;
        local = _e144 != 0;
    }
    local_1 = true;
    if (true) {
    } else {
        old_3 = int {};
        int _e151 = state;
        old_3 = _e151;
        int _e153 = state;
        state = as_type<int>(as_type<uint>(_e153) + as_type<uint>(2));
        int _e156 = old_3;
        local_1 = _e156 != 0;
    }
    old_4 = int {};
    int _e161 = state;
    old_4 = _e161;
    int _e163 = state;
    state = as_type<int>(as_type<uint>(_e163) + as_type<uint>(2));
    int _e166 = state;
    output[static_cast<uint>(base + 18u)] = static_cast<uint>(_e166);
    int _e172 = skipped_thread_true();
    output[static_cast<uint>(base + 19u)] = static_cast<uint>(_e172);
    int _e178 = skipped_grid_false();
    output[static_cast<uint>(base + 20u)] = static_cast<uint>(_e178);
    int _e184 = skipped_call_true();
    output[static_cast<uint>(base + 21u)] = static_cast<uint>(_e184);
    index = 0;
    int _e192 = index;
    index = as_type<int>(as_type<uint>(_e192) + as_type<uint>(1));
    int _e198 = input[static_cast<uint>(_e192)];
    int _e199 = add_3_int(_e198);
    output[static_cast<uint>(base + 22u)] = static_cast<uint>(_e199);
    int _e205 = index;
    output[static_cast<uint>(base + 23u)] = static_cast<uint>(_e205);
}
