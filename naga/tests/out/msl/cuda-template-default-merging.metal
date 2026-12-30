// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef uint type_2[1];
typedef int type_3[1];
constant int Count_1 = 5;

int kind(
    uint value_6
) {
    return 2;
}

uint value_unsigned_5_(
) {
    return static_cast<uint>(5);
}

uint self_named_unsigned(
) {
    return static_cast<uint>(9);
}

int choose_3_(
    int value_7
) {
    return as_type<int>(as_type<uint>(3) + as_type<uint>(value_7));
}

int choose_5_(
    uint value_8
) {
    return as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(20) + as_type<uint>(5))) + as_type<uint>(static_cast<int>(value_8)));
}

int choose_7_(
    int value_9
) {
    return as_type<int>(as_type<uint>(7) + as_type<uint>(value_9));
}

uint caller_1_(
) {
    uint _e0 = value_unsigned_5_();
    return _e0;
}

struct template_default_mergingInput {
};
kernel void template_default_merging(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_2& output [[buffer(0)]]
, device type_3 const& input [[buffer(1)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(2)]]
) {
    int Count = {};
    int state = {};
    bool local = {};
    bool local_1 = {};
    int index = {};
    int value = {};
    int old = {};
    uint value_1 = {};
    int old_1 = {};
    int value_2 = {};
    int old_2 = {};
    int value_3 = {};
    int old_3 = {};
    int value_4 = {};
    int old_4 = {};
    int value_5 = {};
    int old_5 = {};
    uint lane = threadIdx.x;
    uint base = 4u + (lane * 16u);
    Count = 99;
    uint _e8 = value_unsigned_5_();
    output[base] = _e8;
    uint _e11 = value_unsigned_5_();
    output[static_cast<uint>(base + 1u)] = _e11;
    uint _e16 = value_unsigned_5_();
    output[static_cast<uint>(base + 2u)] = _e16;
    uint _e21 = value_unsigned_5_();
    output[static_cast<uint>(base + 3u)] = _e21;
    uint _e26 = self_named_unsigned();
    output[static_cast<uint>(base + 4u)] = _e26;
    uint _e31 = value_unsigned_5_();
    int _e32 = kind(_e31);
    output[static_cast<uint>(base + 5u)] = static_cast<uint>(_e32);
    int _e39 = choose_3_(1);
    output[static_cast<uint>(base + 6u)] = static_cast<uint>(_e39);
    int _e46 = choose_5_(1u);
    output[static_cast<uint>(base + 7u)] = static_cast<uint>(_e46);
    int _e53 = choose_7_(1);
    output[static_cast<uint>(base + 8u)] = static_cast<uint>(_e53);
    uint _e59 = caller_1_();
    output[static_cast<uint>(base + 9u)] = _e59;
    state = as_type<int>(as_type<uint>(static_cast<int>(lane)) + as_type<uint>(1));
    value = int {};
    old = int {};
    value = 1;
    int _e74 = state;
    old = _e74;
    int _e76 = value;
    int _e79 = state;
    state = as_type<int>(as_type<uint>(_e79) + as_type<uint>(as_type<int>(as_type<uint>(2) + as_type<uint>(_e76))));
    int _e81 = old;
    output[static_cast<uint>(base + 10u)] = static_cast<uint>(_e81);
    value_1 = uint {};
    old_1 = int {};
    value_1 = 2u;
    int _e93 = state;
    old_1 = _e93;
    uint _e95 = value_1;
    int _e99 = state;
    state = as_type<int>(as_type<uint>(_e99) + as_type<uint>(as_type<int>(as_type<uint>(3) + as_type<uint>(static_cast<int>(_e95)))));
    int _e101 = old_1;
    output[static_cast<uint>(base + 11u)] = static_cast<uint>(_e101);
    local = false;
    if (false) {
        value_2 = int {};
        old_2 = int {};
        value_2 = 9;
        int _e115 = state;
        old_2 = _e115;
        int _e117 = value_2;
        int _e120 = state;
        state = as_type<int>(as_type<uint>(_e120) + as_type<uint>(as_type<int>(as_type<uint>(2) + as_type<uint>(_e117))));
        int _e122 = old_2;
        local = _e122 != 0;
    }
    local_1 = true;
    if (true) {
    } else {
        value_3 = int {};
        old_3 = int {};
        value_3 = 9;
        int _e133 = state;
        old_3 = _e133;
        int _e135 = value_3;
        int _e138 = state;
        state = as_type<int>(as_type<uint>(_e138) + as_type<uint>(as_type<int>(as_type<uint>(2) + as_type<uint>(_e135))));
        int _e140 = old_3;
        local_1 = _e140 != 0;
    }
    value_4 = int {};
    old_4 = int {};
    value_4 = 0;
    int _e149 = state;
    old_4 = _e149;
    int _e151 = value_4;
    int _e154 = state;
    state = as_type<int>(as_type<uint>(_e154) + as_type<uint>(as_type<int>(as_type<uint>(2) + as_type<uint>(_e151))));
    int _e156 = state;
    output[static_cast<uint>(base + 12u)] = static_cast<uint>(_e156);
    index = 0;
    int _e164 = index;
    index = as_type<int>(as_type<uint>(_e164) + as_type<uint>(1));
    int _e170 = input[static_cast<uint>(_e164)];
    value_5 = int {};
    old_5 = int {};
    value_5 = _e170;
    int _e176 = state;
    old_5 = _e176;
    int _e178 = value_5;
    int _e181 = state;
    state = as_type<int>(as_type<uint>(_e181) + as_type<uint>(as_type<int>(as_type<uint>(2) + as_type<uint>(_e178))));
    int _e183 = old_5;
    output[static_cast<uint>(base + 13u)] = static_cast<uint>(_e183);
    int _e189 = state;
    output[static_cast<uint>(base + 14u)] = static_cast<uint>(_e189);
    int _e195 = index;
    output[static_cast<uint>(base + 15u)] = static_cast<uint>(_e195);
}
