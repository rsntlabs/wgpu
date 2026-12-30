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

float rounded_even(
    float value
) {
    uint _e2 = _naga_rintf(as_type<uint>(value));
    return as_type<float>(_e2);
}

int rintf(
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

struct nearest_evenInput {
};
kernel void nearest_even(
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
    if (index >= 4096u) {
        return;
    }
    uint base = 4u + (index * 14u);
    uint _e15 = input[index];
    float value_2 = as_type<float>(_e15);
    uint _e18 = _naga_rintf(as_type<uint>(value_2));
    output[base] = as_type<uint>(as_type<float>(_e18));
    float _e23 = rounded_even(value_2);
    output[static_cast<uint>(base + 1u)] = as_type<uint>(_e23);
    cursor = 0;
    int _e31 = cursor;
    cursor = as_type<int>(as_type<uint>(_e31) + as_type<uint>(1));
    uint _e38 = input[static_cast<uint>(index + static_cast<uint>(_e31))];
    float _e40 = rounded_even(as_type<float>(_e38));
    output[static_cast<uint>(base + 2u)] = as_type<uint>(_e40);
    local = false;
    if (false) {
        int _e48 = cursor;
        cursor = as_type<int>(as_type<uint>(_e48) + as_type<uint>(1));
        uint _e53 = _naga_rintf(as_type<uint>(static_cast<float>(_e48)));
        uint _e56 = _naga_fabsf(as_type<uint>(as_type<float>(_e53)));
        local = _e56 != 0u;
    }
    local_1 = true;
    if (true) {
    } else {
        int _e61 = cursor;
        cursor = as_type<int>(as_type<uint>(_e61) + as_type<uint>(1));
        uint _e66 = _naga_rintf(as_type<uint>(static_cast<float>(_e61)));
        uint _e69 = _naga_fabsf(as_type<uint>(as_type<float>(_e66)));
        local_1 = _e69 != 0u;
    }
    int _e72 = cursor;
    output[static_cast<uint>(base + 3u)] = static_cast<uint>(_e72);
    uint _e81 = _naga_rintf(as_type<uint>(-(0.5)));
    output[static_cast<uint>(base + 4u)] = as_type<uint>(as_type<float>(_e81));
    uint _e90 = _naga_rintf(as_type<uint>(0.5));
    output[static_cast<uint>(base + 5u)] = as_type<uint>(as_type<float>(_e90));
    uint _e99 = _naga_rintf(as_type<uint>(2.5));
    output[static_cast<uint>(base + 6u)] = as_type<uint>(as_type<float>(_e99));
    uint _e108 = _naga_roundf(as_type<uint>(2.5));
    output[static_cast<uint>(base + 7u)] = as_type<uint>(as_type<float>(_e108));
    uint _e118 = _naga_rintf(as_type<uint>(-(2.5)));
    output[static_cast<uint>(base + 8u)] = as_type<uint>(as_type<float>(_e118));
    uint _e128 = _naga_roundf(as_type<uint>(-(2.5)));
    output[static_cast<uint>(base + 9u)] = as_type<uint>(as_type<float>(_e128));
    float _e137 = rounded_even(static_cast<float>(3u));
    output[static_cast<uint>(base + 10u)] = as_type<uint>(_e137);
    int _e144 = rintf(true);
    output[static_cast<uint>(base + 11u)] = static_cast<uint>(_e144);
    if (true) {
        uint _e152 = _naga_rintf(as_type<uint>(value_2));
        uint _e155 = _naga_rintf(as_type<uint>(as_type<float>(_e152)));
        local_2 = as_type<float>(_e155);
    } else {
        int _e158 = cursor;
        cursor = as_type<int>(as_type<uint>(_e158) + as_type<uint>(1));
        uint _e163 = _naga_rintf(as_type<uint>(static_cast<float>(_e158)));
        local_2 = as_type<float>(_e163);
    }
    float _e167 = local_2;
    output[static_cast<uint>(base + 12u)] = as_type<uint>(_e167);
    int _e173 = cursor;
    output[static_cast<uint>(base + 13u)] = static_cast<uint>(_e173);
}
