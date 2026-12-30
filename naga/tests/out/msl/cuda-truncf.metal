// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef uint type_4[1];

uint _naga_truncf(
    uint input_bits
) {
    uint _e4 = input_bits & 2147483647u;
    return (_e4 > 2139095040u) ? 2143289344u : ((_e4 >= 1258291200u) ? input_bits : ((_e4 < 1065353216u) ? (input_bits & 2147483648u) : (input_bits & ~(((1u << ((150u - (_e4 >> 23u)) & 31u)) - 1u)))));
}

float truncated(
    float value
) {
    uint _e2 = _naga_truncf(as_type<uint>(value));
    return as_type<float>(_e2);
}

int truncf(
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

struct truncationsInput {
};
kernel void truncations(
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
    uint base = 4u + (index * 12u);
    uint _e15 = input[index];
    float value_2 = as_type<float>(_e15);
    uint _e18 = _naga_truncf(as_type<uint>(value_2));
    output[base] = as_type<uint>(as_type<float>(_e18));
    float _e23 = truncated(value_2);
    output[static_cast<uint>(base + 1u)] = as_type<uint>(_e23);
    cursor = 0;
    int _e31 = cursor;
    cursor = as_type<int>(as_type<uint>(_e31) + as_type<uint>(1));
    uint _e38 = input[static_cast<uint>(index + static_cast<uint>(_e31))];
    float _e40 = truncated(as_type<float>(_e38));
    output[static_cast<uint>(base + 2u)] = as_type<uint>(_e40);
    local = false;
    if (false) {
        int _e48 = cursor;
        cursor = as_type<int>(as_type<uint>(_e48) + as_type<uint>(1));
        uint _e53 = _naga_truncf(as_type<uint>(static_cast<float>(_e48)));
        uint _e56 = _naga_fabsf(as_type<uint>(as_type<float>(_e53)));
        local = _e56 != 0u;
    }
    local_1 = true;
    if (true) {
    } else {
        int _e61 = cursor;
        cursor = as_type<int>(as_type<uint>(_e61) + as_type<uint>(1));
        uint _e66 = _naga_truncf(as_type<uint>(static_cast<float>(_e61)));
        uint _e69 = _naga_fabsf(as_type<uint>(as_type<float>(_e66)));
        local_1 = _e69 != 0u;
    }
    int _e72 = cursor;
    output[static_cast<uint>(base + 3u)] = static_cast<uint>(_e72);
    uint _e81 = _naga_truncf(as_type<uint>(-(0.0)));
    output[static_cast<uint>(base + 4u)] = as_type<uint>(as_type<float>(_e81));
    uint _e91 = _naga_truncf(as_type<uint>(-(0.25)));
    output[static_cast<uint>(base + 5u)] = as_type<uint>(as_type<float>(_e91));
    uint _e101 = _naga_truncf(as_type<uint>(-(1.75)));
    output[static_cast<uint>(base + 6u)] = as_type<uint>(as_type<float>(_e101));
    float _e110 = truncated(static_cast<float>(3u));
    output[static_cast<uint>(base + 7u)] = as_type<uint>(_e110);
    int _e117 = truncf(true);
    output[static_cast<uint>(base + 8u)] = static_cast<uint>(_e117);
    if (true) {
        uint _e125 = _naga_truncf(as_type<uint>(value_2));
        local_2 = as_type<float>(_e125);
    } else {
        int _e128 = cursor;
        cursor = as_type<int>(as_type<uint>(_e128) + as_type<uint>(1));
        uint _e133 = _naga_truncf(as_type<uint>(static_cast<float>(_e128)));
        local_2 = as_type<float>(_e133);
    }
    float _e137 = local_2;
    output[static_cast<uint>(base + 9u)] = as_type<uint>(_e137);
    uint _e144 = _naga_truncf(as_type<uint>(value_2));
    uint _e147 = _naga_truncf(as_type<uint>(as_type<float>(_e144)));
    output[static_cast<uint>(base + 10u)] = as_type<uint>(as_type<float>(_e147));
    int _e154 = cursor;
    output[static_cast<uint>(base + 11u)] = static_cast<uint>(_e154);
}
