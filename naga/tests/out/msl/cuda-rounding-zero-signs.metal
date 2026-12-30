// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef uint type_2[1];

uint _naga_floorf(
    uint input_bits
) {
    uint _e5 = input_bits & 2147483647u;
    uint _e6 = input_bits & 2147483648u;
    uint _e14 = 1u << ((150u - (_e5 >> 23u)) & 31u);
    uint _e15 = _e14 - 1u;
    uint _e19 = input_bits & ~(_e15);
    return (_e5 > 2139095040u) ? 2143289344u : ((_e5 >= 1258291200u) ? input_bits : ((_e5 < 1065353216u) ? ((_e5 == 0u) ? input_bits : (_e6 | ((_e6 >> 31u) * 1065353216u))) : (((_e6 != 0u) && ((input_bits & _e15) != 0u)) ? (_e19 + _e14) : _e19)));
}

float floor_value(
    float value
) {
    uint _e2 = _naga_floorf(as_type<uint>(value));
    return as_type<float>(_e2);
}

uint _naga_ceilf(
    uint input_bits_1
) {
    uint _e5 = input_bits_1 & 2147483647u;
    uint _e6 = input_bits_1 & 2147483648u;
    uint _e13 = 1u << ((150u - (_e5 >> 23u)) & 31u);
    uint _e14 = _e13 - 1u;
    uint _e18 = input_bits_1 & ~(_e14);
    return (_e5 > 2139095040u) ? 2143289344u : ((_e5 >= 1258291200u) ? input_bits_1 : ((_e5 < 1065353216u) ? ((_e5 == 0u) ? input_bits_1 : (_e6 | ((1u - (_e6 >> 31u)) * 1065353216u))) : (((_e6 == 0u) && ((input_bits_1 & _e14) != 0u)) ? (_e18 + _e13) : _e18)));
}

float ceil_value(
    float value_1
) {
    uint _e2 = _naga_ceilf(as_type<uint>(value_1));
    return as_type<float>(_e2);
}

struct rounding_zero_signsInput {
};
kernel void rounding_zero_signs(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, device type_2 const& input [[user(fake0)]]
, device type_2& output [[user(fake0)]]
, constant _mslBufferSizes& _buffer_sizes [[user(fake0)]]
) {
    int cursor = {};
    uint index = threadIdx.x;
    uint bits = input[index];
    uint base = 4u + (index * 14u);
    uint _e11 = _naga_floorf(as_type<uint>(as_type<float>(bits)));
    output[base] = as_type<uint>(as_type<float>(_e11));
    uint _e18 = _naga_ceilf(as_type<uint>(as_type<float>(bits)));
    output[static_cast<uint>(base + 1u)] = as_type<uint>(as_type<float>(_e18));
    float _e26 = floor_value(as_type<float>(bits));
    output[static_cast<uint>(base + 2u)] = as_type<uint>(_e26);
    float _e33 = ceil_value(as_type<float>(bits));
    output[static_cast<uint>(base + 3u)] = as_type<uint>(_e33);
    uint _e41 = _naga_floorf(as_type<uint>(0.0));
    output[static_cast<uint>(base + 4u)] = as_type<uint>(as_type<float>(_e41));
    uint _e51 = _naga_floorf(as_type<uint>(-(0.0)));
    output[static_cast<uint>(base + 5u)] = as_type<uint>(as_type<float>(_e51));
    uint _e60 = _naga_ceilf(as_type<uint>(0.0));
    output[static_cast<uint>(base + 6u)] = as_type<uint>(as_type<float>(_e60));
    uint _e70 = _naga_ceilf(as_type<uint>(-(0.0)));
    output[static_cast<uint>(base + 7u)] = as_type<uint>(as_type<float>(_e70));
    uint _e79 = _naga_floorf(as_type<uint>(0.25));
    output[static_cast<uint>(base + 8u)] = as_type<uint>(as_type<float>(_e79));
    uint _e89 = _naga_ceilf(as_type<uint>(-(0.25)));
    output[static_cast<uint>(base + 9u)] = as_type<uint>(as_type<float>(_e89));
    cursor = 0;
    int _e98 = cursor;
    cursor = as_type<int>(as_type<uint>(_e98) + as_type<uint>(1));
    uint _e105 = input[static_cast<uint>(index + static_cast<uint>(_e98))];
    float _e107 = floor_value(as_type<float>(_e105));
    output[static_cast<uint>(base + 10u)] = as_type<uint>(_e107);
    int _e113 = cursor;
    cursor = as_type<int>(as_type<uint>(_e113) + as_type<uint>(1));
    float _e117 = ceil_value(static_cast<float>(_e113));
    output[static_cast<uint>(base + 11u)] = as_type<uint>(_e117);
    int _e123 = cursor;
    output[static_cast<uint>(base + 12u)] = static_cast<uint>(as_type<int>(as_type<uint>(_e123) - as_type<uint>(1)));
    int _e131 = cursor;
    output[static_cast<uint>(base + 13u)] = static_cast<uint>(_e131);
}
