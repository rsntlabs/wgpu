// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef uint type_4[1];

uint _naga_fadd_rz(
    uint left_bits,
    uint right_bits
) {
    uint _e9 = left_bits & 2147483647u;
    uint _e10 = right_bits & 2147483647u;
    uint _e11 = left_bits & 2147483648u;
    uint _e12 = right_bits & 2147483648u;
    if ((_e9 > 2139095040u) || (_e10 > 2139095040u)) {
        return 2143289344u;
    }
    bool _e16 = _e9 == 2139095040u;
    bool _e17 = _e10 == 2139095040u;
    if ((_e16 && _e17) && (_e11 != _e12)) {
        return 2143289344u;
    }
    if (_e16) {
        return left_bits;
    }
    if (_e17) {
        return right_bits;
    }
    bool _e22 = _e9 >= _e10;
    uint _e23 = _e22 ? _e9 : _e10;
    uint _e24 = _e22 ? _e10 : _e9;
    uint _e25 = _e22 ? _e11 : _e12;
    uint _e29 = _e23 >> 23u;
    uint _e30 = _e24 >> 23u;
    bool _e31 = _e29 != 0u;
    bool _e32 = _e30 != 0u;
    uint _e39 = ((_e23 & 8388607u) | (_e31 ? 8388608u : 0u)) << 3u;
    uint _e40 = ((_e24 & 8388607u) | (_e32 ? 8388608u : 0u)) << 3u;
    uint _e41 = _e31 ? _e29 : 1u;
    uint _e43 = _e41 - (_e32 ? _e30 : 1u);
    uint _e48 = _e43 & 31u;
    uint _e59 = (_e43 < 32u) ? ((_e40 >> _e48) | static_cast<uint>((_e40 & ((1u << _e48) - 1u)) != 0u)) : static_cast<uint>(_e40 != 0u);
    uint _e62 = (_e11 == _e12) ? (_e39 + _e59) : (_e39 - _e59);
    if (_e62 == 0u) {
        return _e11 & _e12;
    }
    bool _e66 = _e62 >= 134217728u;
    uint _e71 = 1u & 31u;
    uint _e83 = _e66 ? ((1u < 32u) ? ((_e62 >> _e71) | static_cast<uint>((_e62 & ((1u << _e71) - 1u)) != 0u)) : static_cast<uint>(_e62 != 0u)) : _e62;
    uint _e85 = _e41 + static_cast<uint>(_e66);
    uint _e90 = metal::min(metal::clz(_e83) - 5u, _e85 - 1u);
    uint _e92 = _e85 - _e90;
    uint _e93 = (_e83 << _e90) >> 3u;
    if (_e92 >= 255u) {
        return _e25 | 2139095039u;
    }
    return _e25 | ((((_e93 >= 8388608u) ? _e92 : 0u) << 23u) | (_e93 & 8388607u));
}

float subtract_value(
    float first,
    float second
) {
    uint _e6 = _naga_fadd_rz(as_type<uint>(first), as_type<uint>(second) ^ 2147483648u);
    return as_type<float>(_e6);
}

int _fsub_rz(
    bool first_1,
    bool second_1
) {
    int local_3 = {};
    if (first_1) {
        local_3 = 7;
    } else {
        local_3 = 9;
    }
    int _e6 = local_3;
    return _e6;
}

uint _naga_fabsf(
    uint input_bits
) {
    uint _e2 = input_bits & 2147483647u;
    return (_e2 > 2139095040u) ? 2143289344u : _e2;
}

uint _naga_fadd_rn(
    uint left_bits_1,
    uint right_bits_1
) {
    uint _e9 = left_bits_1 & 2147483647u;
    uint _e10 = right_bits_1 & 2147483647u;
    uint _e11 = left_bits_1 & 2147483648u;
    uint _e12 = right_bits_1 & 2147483648u;
    if ((_e9 > 2139095040u) || (_e10 > 2139095040u)) {
        return 2143289344u;
    }
    bool _e16 = _e9 == 2139095040u;
    bool _e17 = _e10 == 2139095040u;
    if ((_e16 && _e17) && (_e11 != _e12)) {
        return 2143289344u;
    }
    if (_e16) {
        return left_bits_1;
    }
    if (_e17) {
        return right_bits_1;
    }
    bool _e22 = _e9 >= _e10;
    uint _e23 = _e22 ? _e9 : _e10;
    uint _e24 = _e22 ? _e10 : _e9;
    uint _e25 = _e22 ? _e11 : _e12;
    uint _e29 = _e23 >> 23u;
    uint _e30 = _e24 >> 23u;
    bool _e31 = _e29 != 0u;
    bool _e32 = _e30 != 0u;
    uint _e39 = ((_e23 & 8388607u) | (_e31 ? 8388608u : 0u)) << 3u;
    uint _e40 = ((_e24 & 8388607u) | (_e32 ? 8388608u : 0u)) << 3u;
    uint _e41 = _e31 ? _e29 : 1u;
    uint _e43 = _e41 - (_e32 ? _e30 : 1u);
    uint _e48 = _e43 & 31u;
    uint _e59 = (_e43 < 32u) ? ((_e40 >> _e48) | static_cast<uint>((_e40 & ((1u << _e48) - 1u)) != 0u)) : static_cast<uint>(_e40 != 0u);
    uint _e62 = (_e11 == _e12) ? (_e39 + _e59) : (_e39 - _e59);
    if (_e62 == 0u) {
        return _e11 & _e12;
    }
    bool _e66 = _e62 >= 134217728u;
    uint _e71 = 1u & 31u;
    uint _e83 = _e66 ? ((1u < 32u) ? ((_e62 >> _e71) | static_cast<uint>((_e62 & ((1u << _e71) - 1u)) != 0u)) : static_cast<uint>(_e62 != 0u)) : _e62;
    uint _e85 = _e41 + static_cast<uint>(_e66);
    uint _e90 = metal::min(metal::clz(_e83) - 5u, _e85 - 1u);
    uint _e91 = _e83 << _e90;
    uint _e95 = _e91 & 7u;
    uint _e96 = _e91 >> 3u;
    uint _e104 = _e96 + static_cast<uint>((_e95 > 4u) || ((_e95 == 4u) && ((_e96 & 1u) != 0u)));
    bool _e106 = _e104 >= 16777216u;
    uint _e108 = _e106 ? (_e104 >> 1u) : _e104;
    uint _e110 = (_e85 - _e90) + static_cast<uint>(_e106);
    if (_e110 >= 255u) {
        return _e25 | 2139095040u;
    }
    return _e25 | ((((_e108 >= 8388608u) ? _e110 : 0u) << 23u) | (_e108 & 8388607u));
}

struct subtract_round_zeroInput {
};
kernel void subtract_round_zero(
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
    uint base = 4u + (index * 10u);
    uint _e18 = input[static_cast<uint>(index * 2u)];
    float first_2 = as_type<float>(_e18);
    uint _e26 = input[static_cast<uint>((index * 2u) + 1u)];
    float second_2 = as_type<float>(_e26);
    uint _e32 = _naga_fadd_rz(as_type<uint>(first_2), as_type<uint>(second_2) ^ 2147483648u);
    output[base] = as_type<uint>(as_type<float>(_e32));
    float _e37 = subtract_value(first_2, second_2);
    output[static_cast<uint>(base + 1u)] = as_type<uint>(_e37);
    cursor = 0;
    int _e47 = cursor;
    cursor = as_type<int>(as_type<uint>(_e47) + as_type<uint>(1));
    uint _e54 = input[static_cast<uint>((index * 2u) + static_cast<uint>(_e47))];
    int _e58 = cursor;
    cursor = as_type<int>(as_type<uint>(_e58) + as_type<uint>(1));
    uint _e65 = input[static_cast<uint>((index * 2u) + static_cast<uint>(_e58))];
    float _e67 = subtract_value(as_type<float>(_e54), as_type<float>(_e65));
    output[static_cast<uint>(base + 2u)] = as_type<uint>(_e67);
    local = false;
    if (false) {
        int _e75 = cursor;
        cursor = as_type<int>(as_type<uint>(_e75) + as_type<uint>(1));
        uint _e83 = _naga_fadd_rz(as_type<uint>(static_cast<float>(_e75)), as_type<uint>(first_2) ^ 2147483648u);
        uint _e86 = _naga_fabsf(as_type<uint>(as_type<float>(_e83)));
        local = _e86 != 0u;
    }
    local_1 = true;
    if (true) {
    } else {
        int _e91 = cursor;
        cursor = as_type<int>(as_type<uint>(_e91) + as_type<uint>(1));
        uint _e99 = _naga_fadd_rz(as_type<uint>(first_2), as_type<uint>(static_cast<float>(_e91)) ^ 2147483648u);
        uint _e102 = _naga_fabsf(as_type<uint>(as_type<float>(_e99)));
        local_1 = _e102 != 0u;
    }
    int _e105 = cursor;
    output[static_cast<uint>(base + 3u)] = static_cast<uint>(_e105);
    uint _e119 = _naga_fadd_rz(as_type<uint>(-(0.0)), as_type<uint>(-(0.0)) ^ 2147483648u);
    output[static_cast<uint>(base + 4u)] = as_type<uint>(as_type<float>(_e119));
    uint _e133 = _naga_fadd_rz(as_type<uint>(-(0.0)), as_type<uint>(0.0) ^ 2147483648u);
    output[static_cast<uint>(base + 5u)] = as_type<uint>(as_type<float>(_e133));
    float _e144 = subtract_value(static_cast<float>(1), static_cast<float>(2u));
    output[static_cast<uint>(base + 6u)] = as_type<uint>(_e144);
    int _e152 = _fsub_rz(true, false);
    output[static_cast<uint>(base + 7u)] = static_cast<uint>(_e152);
    if (true) {
        uint _e163 = _naga_fadd_rz(as_type<uint>(first_2), as_type<uint>(second_2) ^ 2147483648u);
        local_2 = as_type<float>(_e163);
    } else {
        int _e166 = cursor;
        cursor = as_type<int>(as_type<uint>(_e166) + as_type<uint>(1));
        uint _e174 = _naga_fadd_rz(as_type<uint>(static_cast<float>(_e166)), as_type<uint>(first_2) ^ 2147483648u);
        local_2 = as_type<float>(_e174);
    }
    float _e178 = local_2;
    output[static_cast<uint>(base + 8u)] = as_type<uint>(_e178);
    uint _e188 = _naga_fadd_rn(as_type<uint>(first_2), as_type<uint>(second_2) ^ 2147483648u);
    output[static_cast<uint>(base + 9u)] = as_type<uint>(as_type<float>(_e188));
}
