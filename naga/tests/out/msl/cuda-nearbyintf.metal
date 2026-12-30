// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef uint type_4[1];

uint _naga_rintf(
    uint input_bits
) {
    uint _e5 = input_bits & 2147483647u;
    uint _e13 = 1u << ((150u - (_e5 >> 23u)) & 31u);
    uint _e14 = _e13 - 1u;
    uint _e15 = input_bits & _e14;
    uint _e18 = input_bits & ~(_e14);
    uint _e20 = _e13 >> 1u;
    return (_e5 > 2139095040u) ? 2143289344u : ((_e5 >= 1258291200u) ? input_bits : ((_e5 < 1065353216u) ? ((_e5 == 0u) ? input_bits : ((input_bits & 2147483648u) | (((_e5 > 1056964608u) ? 1u : 0u) * 1065353216u))) : ((((_e15 > _e20) || ((_e15 == _e20) && ((_e18 & _e13) != 0u))) && (_e15 != 0u)) ? (_e18 + _e13) : _e18)));
}

float nearby_value(
    float value
) {
    uint _e2 = _naga_rintf(as_type<uint>(value));
    return as_type<float>(_e2);
}

int nearbyintf(
    bool value_1
) {
    int local_3 = {};
    if (value_1) {
        local_3 = 7;
    } else {
        local_3 = 9;
    }
    int _e6 = local_3;
    return _e6;
}

uint _naga_fabsf(
    uint input_bits_1
) {
    uint _e2 = input_bits_1 & 2147483647u;
    return (_e2 > 2139095040u) ? 2143289344u : _e2;
}

uint _naga_roundf(
    uint input_bits_2
) {
    uint _e5 = input_bits_2 & 2147483647u;
    uint _e6 = input_bits_2 & 2147483648u;
    uint _e13 = 1u << ((150u - (_e5 >> 23u)) & 31u);
    uint _e14 = _e13 - 1u;
    uint _e15 = input_bits_2 & _e14;
    uint _e18 = input_bits_2 & ~(_e14);
    return (_e5 > 2139095040u) ? 2143289344u : ((_e5 >= 1258291200u) ? input_bits_2 : ((_e5 < 1065353216u) ? ((_e5 == 0u) ? input_bits_2 : ((_e5 >= 1056964608u) ? (_e6 | 1065353216u) : _e6)) : (((_e15 >= (_e13 >> 1u)) && (_e15 != 0u)) ? (_e18 + _e13) : _e18)));
}

struct nearby_integersInput {
};
kernel void nearby_integers(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, device type_4 const& input [[buffer(0)]]
, device type_4& output [[buffer(1)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(2)]]
) {
    int cursor = {};
    bool local = {};
    bool local_1 = {};
    float local_2 = {};
    uint index = threadIdx.x + (blockIdx.x * 32u);
    if (index >= 32u) {
        return;
    }
    uint base = 4u + (index * 12u);
    uint _e15 = input[index];
    float value_2 = as_type<float>(_e15);
    uint _e18 = _naga_rintf(as_type<uint>(value_2));
    output[base] = as_type<uint>(as_type<float>(_e18));
    uint _e24 = _naga_rintf(as_type<uint>(value_2));
    output[static_cast<uint>(base + 1u)] = as_type<uint>(as_type<float>(_e24));
    float _e31 = nearby_value(value_2);
    output[static_cast<uint>(base + 2u)] = as_type<uint>(_e31);
    cursor = 0;
    int _e39 = cursor;
    cursor = as_type<int>(as_type<uint>(_e39) + as_type<uint>(1));
    uint _e46 = input[static_cast<uint>(index + static_cast<uint>(_e39))];
    float _e48 = nearby_value(as_type<float>(_e46));
    output[static_cast<uint>(base + 3u)] = as_type<uint>(_e48);
    local = false;
    if (false) {
        int _e56 = cursor;
        cursor = as_type<int>(as_type<uint>(_e56) + as_type<uint>(1));
        uint _e61 = _naga_rintf(as_type<uint>(static_cast<float>(_e56)));
        uint _e64 = _naga_fabsf(as_type<uint>(as_type<float>(_e61)));
        local = _e64 != 0u;
    }
    local_1 = true;
    if (true) {
    } else {
        int _e69 = cursor;
        cursor = as_type<int>(as_type<uint>(_e69) + as_type<uint>(1));
        uint _e74 = _naga_rintf(as_type<uint>(static_cast<float>(_e69)));
        uint _e77 = _naga_fabsf(as_type<uint>(as_type<float>(_e74)));
        local_1 = _e77 != 0u;
    }
    int _e80 = cursor;
    output[static_cast<uint>(base + 4u)] = static_cast<uint>(_e80);
    uint _e89 = _naga_rintf(as_type<uint>(-(0.5)));
    output[static_cast<uint>(base + 5u)] = as_type<uint>(as_type<float>(_e89));
    uint _e98 = _naga_rintf(as_type<uint>(2.5));
    output[static_cast<uint>(base + 6u)] = as_type<uint>(as_type<float>(_e98));
    uint _e107 = _naga_roundf(as_type<uint>(2.5));
    output[static_cast<uint>(base + 7u)] = as_type<uint>(as_type<float>(_e107));
    float _e116 = nearby_value(static_cast<float>(3u));
    output[static_cast<uint>(base + 8u)] = as_type<uint>(_e116);
    int _e123 = nearbyintf(true);
    output[static_cast<uint>(base + 9u)] = static_cast<uint>(_e123);
    if (true) {
        uint _e131 = _naga_rintf(as_type<uint>(value_2));
        uint _e134 = _naga_rintf(as_type<uint>(as_type<float>(_e131)));
        local_2 = as_type<float>(_e134);
    } else {
        int _e137 = cursor;
        cursor = as_type<int>(as_type<uint>(_e137) + as_type<uint>(1));
        uint _e142 = _naga_rintf(as_type<uint>(static_cast<float>(_e137)));
        local_2 = as_type<float>(_e142);
    }
    float _e146 = local_2;
    output[static_cast<uint>(base + 10u)] = as_type<uint>(_e146);
    int _e152 = cursor;
    output[static_cast<uint>(base + 11u)] = static_cast<uint>(_e152);
}
