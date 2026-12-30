// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
};

typedef uint type_3[1];
constant bool Safe = true;

int choose_noexcept(
    int value_1
) {
    return as_type<int>(as_type<uint>(10) + as_type<uint>(value_1));
}

int choose_noexcept_1(
    uint value_2
) {
    return as_type<int>(as_type<uint>(20) + as_type<uint>(static_cast<int>(value_2)));
}

uint combined_noexcept(
    uint a,
    uint b
) {
    return (((a & 65535u) + (b & 65535u)) & 65535u) | (((((a >> 16u) & 65535u) + ((b >> 16u) & 65535u)) & 65535u) << 16u);
}

int skipped_noexcept(
) {
    bool local_3 = {};
    return 7;
}

int converted_noexcept(
) {
    return 9;
}

int false_noexcept(
) {
    return 13;
}

int reverse_noexcept(
) {
    return 14;
}

int default_noexcept(
    int value_3
) {
    return as_type<int>(as_type<uint>(value_3) + as_type<uint>(4));
}

int float_bool_noexcept(
) {
    return 15;
}

struct noexcept_helpersInput {
};
kernel void noexcept_helpers(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_3& output [[buffer(0)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(1)]]
) {
    int value = {};
    bool local = {};
    bool local_1 = {};
    int local_2 = {};
    int amount = {};
    int old = {};
    int amount_1 = {};
    int old_1 = {};
    uint scale = {};
    uint scale_1 = {};
    int amount_2 = {};
    int old_2 = {};
    int amount_3 = {};
    int old_3 = {};
    int amount_4 = {};
    int old_4 = {};
    int amount_5 = {};
    int old_5 = {};
    int amount_6 = {};
    int old_6 = {};
    uint lane = threadIdx.x;
    uint base = 4u + (lane * 18u);
    value = as_type<int>(as_type<uint>(static_cast<int>(lane)) + as_type<uint>(1));
    amount = int {};
    old = int {};
    amount = 2;
    int _e16 = value;
    old = _e16;
    int _e18 = amount;
    int _e19 = value;
    value = as_type<int>(as_type<uint>(_e19) + as_type<uint>(_e18));
    int _e21 = old;
    output[base] = static_cast<uint>(_e21);
    amount_1 = int {};
    old_1 = int {};
    amount_1 = 5;
    int _e31 = value;
    old_1 = _e31;
    int _e33 = amount_1;
    int _e34 = value;
    value = as_type<int>(as_type<uint>(_e34) + as_type<uint>(_e33));
    int _e36 = old_1;
    output[static_cast<uint>(base + 1u)] = static_cast<uint>(_e36);
    int _e42 = value;
    output[static_cast<uint>(base + 2u)] = static_cast<uint>(_e42);
    int _e49 = choose_noexcept(1);
    output[static_cast<uint>(base + 3u)] = static_cast<uint>(_e49);
    int _e56 = choose_noexcept_1(1u);
    output[static_cast<uint>(base + 4u)] = static_cast<uint>(_e56);
    scale = uint {};
    scale = 3u;
    int _e66 = value;
    value = as_type<int>(as_type<uint>(_e66) + as_type<uint>(1));
    uint _e70 = scale;
    scale_1 = uint {};
    scale_1 = 5u;
    int _e76 = value;
    value = as_type<int>(as_type<uint>(_e76) + as_type<uint>(1));
    uint _e80 = scale_1;
    uint _e82 = combined_noexcept(static_cast<uint>(_e66) * _e70, static_cast<uint>(_e76) * _e80);
    output[static_cast<uint>(base + 5u)] = _e82;
    int _e87 = value;
    output[static_cast<uint>(base + 6u)] = static_cast<uint>(_e87);
    local = false;
    if (false) {
        amount_2 = int {};
        old_2 = int {};
        amount_2 = 2;
        int _e101 = value;
        old_2 = _e101;
        int _e103 = amount_2;
        int _e104 = value;
        value = as_type<int>(as_type<uint>(_e104) + as_type<uint>(_e103));
        int _e106 = old_2;
        local = _e106 != 0;
    }
    local_1 = true;
    if (true) {
    } else {
        amount_3 = int {};
        old_3 = int {};
        amount_3 = 2;
        int _e117 = value;
        old_3 = _e117;
        int _e119 = amount_3;
        int _e120 = value;
        value = as_type<int>(as_type<uint>(_e120) + as_type<uint>(_e119));
        int _e122 = old_3;
        local_1 = _e122 != 0;
    }
    if ((lane & 1u) == 0u) {
        amount_4 = int {};
        old_4 = int {};
        amount_4 = 2;
        int _e135 = value;
        old_4 = _e135;
        int _e137 = amount_4;
        int _e138 = value;
        value = as_type<int>(as_type<uint>(_e138) + as_type<uint>(_e137));
        int _e140 = old_4;
        local_2 = _e140;
    } else {
        amount_5 = int {};
        old_5 = int {};
        amount_5 = 3;
        int _e148 = value;
        old_5 = _e148;
        int _e150 = amount_5;
        int _e151 = value;
        value = as_type<int>(as_type<uint>(_e151) + as_type<uint>(_e150));
        int _e153 = old_5;
        local_2 = _e153;
    }
    int _e155 = value;
    output[static_cast<uint>(base + 7u)] = static_cast<uint>(_e155);
    amount_6 = int {};
    old_6 = int {};
    amount_6 = 2;
    int _e167 = value;
    old_6 = _e167;
    int _e169 = amount_6;
    int _e170 = value;
    value = as_type<int>(as_type<uint>(_e170) + as_type<uint>(_e169));
    int _e172 = value;
    output[static_cast<uint>(base + 8u)] = static_cast<uint>(_e172);
    int _e178 = value;
    output[static_cast<uint>(base + 9u)] = static_cast<uint>(as_type<int>(as_type<uint>(_e178) + as_type<uint>(1)));
    int _e186 = value;
    output[static_cast<uint>(base + 10u)] = static_cast<uint>(as_type<int>(as_type<uint>(_e186) + as_type<uint>(2)));
    int _e194 = value;
    output[static_cast<uint>(base + 11u)] = static_cast<uint>(as_type<int>(as_type<uint>(_e194) + as_type<uint>(3)));
    int _e202 = skipped_noexcept();
    output[static_cast<uint>(base + 12u)] = static_cast<uint>(_e202);
    int _e208 = converted_noexcept();
    output[static_cast<uint>(base + 13u)] = static_cast<uint>(_e208);
    int _e214 = false_noexcept();
    output[static_cast<uint>(base + 14u)] = static_cast<uint>(_e214);
    int _e220 = reverse_noexcept();
    output[static_cast<uint>(base + 15u)] = static_cast<uint>(_e220);
    int _e227 = default_noexcept(3);
    output[static_cast<uint>(base + 16u)] = static_cast<uint>(_e227);
    int _e233 = float_bool_noexcept();
    output[static_cast<uint>(base + 17u)] = static_cast<uint>(_e233);
}
