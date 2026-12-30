// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef uint type_4[1];

uint _naga_sqrtf(
    uint input_bits
) {
    uint significand = {};
    uint adjusted_exponent = {};
    uint upper_word = {};
    uint lower_word = {};
    uint root = {};
    uint remainder = {};
    uint iteration = {};
    uint _e5 = input_bits & 2147483647u;
    if ((_e5 == 0u) || (input_bits == 2139095040u)) {
        return input_bits;
    }
    if (((input_bits & 2147483648u) != 0u) || (_e5 > 2139095040u)) {
        return 2143289344u;
    }
    uint _e19 = input_bits & 8388607u;
    uint _e20 = _e5 >> 23u;
    significand = _e19 | 8388608u;
    adjusted_exponent = _e20 + 127u;
    if (_e20 == 0u) {
        uint _e28 = metal::clz(_e19) - 8u;
        significand = _e19 << _e28;
        adjusted_exponent = 128u - _e28;
    }
    uint _e32 = significand;
    uint _e33 = adjusted_exponent;
    uint _e34 = _e33 & 1u;
    upper_word = _e32 >> (9u - _e34);
    lower_word = _e32 << (23u + _e34);
    root = 0u;
    remainder = 0u;
    iteration = 0u;
    uint2 loop_bound = uint2(4294967295u);
    bool loop_init = true;
    while(true) {
        if (metal::all(loop_bound == uint2(0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        if (!loop_init) {
            uint _e72 = iteration;
            iteration = _e72 + 1u;
        }
        loop_init = false;
        uint _e50 = iteration;
        if (_e50 >= 24u) {
            break;
        }
        uint _e52 = upper_word;
        uint _e53 = lower_word;
        uint _e54 = root;
        uint _e55 = remainder;
        uint _e63 = (_e55 << 2u) | (_e52 >> 14u);
        uint _e65 = (_e54 << 2u) | 1u;
        bool _e66 = _e63 >= _e65;
        uint _e69 = _e54 << 1u;
        upper_word = ((_e52 << 2u) | (_e53 >> 30u)) & 65535u;
        lower_word = _e53 << 2u;
        remainder = _e66 ? (_e63 - _e65) : _e63;
        root = _e66 ? (_e69 | 1u) : _e69;
    }
    uint _e74 = root;
    uint _e75 = remainder;
    return ((_e33 >> 1u) << 23u) | (((_e75 > _e74) ? (_e74 + 1u) : _e74) & 8388607u);
}

float sqrt_value(
    float value
) {
    uint _e2 = _naga_sqrtf(as_type<uint>(value));
    return as_type<float>(_e2);
}

int _fsqrt_rn(
    bool value_1
) {
    int local_4 = {};
    if (value_1) {
        local_4 = 7;
    } else {
        local_4 = 9;
    }
    int _e6 = local_4;
    return _e6;
}

uint _naga_fabsf(
    uint input_bits_1
) {
    uint _e2 = input_bits_1 & 2147483647u;
    return (_e2 > 2139095040u) ? 2143289344u : _e2;
}

struct sqrt_round_nearestInput {
};
kernel void sqrt_round_nearest(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, device type_4 const& input [[buffer(0)]]
, device type_4& output [[buffer(1)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(2)]]
) {
    int cursor = {};
    bool local = {};
    bool local_1 = {};
    uint local_2 = {};
    float local_3 = {};
    uint index = threadIdx.x + (blockIdx.x * 32u);
    if (index >= 4096u) {
        return;
    }
    uint base = 4u + (index * 10u);
    uint _e15 = input[index];
    float value_2 = as_type<float>(_e15);
    uint _e18 = _naga_sqrtf(as_type<uint>(value_2));
    output[base] = as_type<uint>(as_type<float>(_e18));
    float _e23 = sqrt_value(value_2);
    output[static_cast<uint>(base + 1u)] = as_type<uint>(_e23);
    cursor = 0;
    int _e31 = cursor;
    cursor = as_type<int>(as_type<uint>(_e31) + as_type<uint>(1));
    uint _e38 = input[static_cast<uint>(index + static_cast<uint>(_e31))];
    float _e40 = sqrt_value(as_type<float>(_e38));
    output[static_cast<uint>(base + 2u)] = as_type<uint>(_e40);
    local = false;
    if (false) {
        int _e48 = cursor;
        cursor = as_type<int>(as_type<uint>(_e48) + as_type<uint>(1));
        uint _e53 = _naga_sqrtf(as_type<uint>(static_cast<float>(_e48)));
        uint _e56 = _naga_fabsf(as_type<uint>(as_type<float>(_e53)));
        local = _e56 != 0u;
    }
    local_1 = true;
    if (true) {
    } else {
        int _e61 = cursor;
        cursor = as_type<int>(as_type<uint>(_e61) + as_type<uint>(1));
        uint _e66 = _naga_sqrtf(as_type<uint>(static_cast<float>(_e61)));
        uint _e69 = _naga_fabsf(as_type<uint>(as_type<float>(_e66)));
        local_1 = _e69 != 0u;
    }
    int _e72 = cursor;
    output[static_cast<uint>(base + 3u)] = static_cast<uint>(_e72);
    uint _e81 = _naga_sqrtf(as_type<uint>(-(0.0)));
    output[static_cast<uint>(base + 4u)] = as_type<uint>(as_type<float>(_e81));
    local_2 = 2139095040u;
    uint _e90 = local_2;
    uint _e93 = _naga_sqrtf(as_type<uint>(as_type<float>(_e90)));
    output[static_cast<uint>(base + 5u)] = as_type<uint>(as_type<float>(_e93));
    float _e102 = sqrt_value(static_cast<float>(4u));
    output[static_cast<uint>(base + 6u)] = as_type<uint>(_e102);
    int _e109 = _fsqrt_rn(true);
    output[static_cast<uint>(base + 7u)] = static_cast<uint>(_e109);
    if (true) {
        uint _e117 = _naga_sqrtf(as_type<uint>(value_2));
        local_3 = as_type<float>(_e117);
    } else {
        int _e120 = cursor;
        cursor = as_type<int>(as_type<uint>(_e120) + as_type<uint>(1));
        uint _e125 = _naga_sqrtf(as_type<uint>(static_cast<float>(_e120)));
        local_3 = as_type<float>(_e125);
    }
    float _e129 = local_3;
    output[static_cast<uint>(base + 8u)] = as_type<uint>(_e129);
    int _e135 = cursor;
    output[static_cast<uint>(base + 9u)] = static_cast<uint>(_e135);
}
