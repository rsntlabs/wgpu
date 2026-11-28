// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef uint type_2[1];
typedef float type_3[1];
struct type_4 {
    uint value;
    char _pad1[12];
};

uint _naga_truncf(
    uint input_bits
) {
    uint _e4 = input_bits & 2147483647u;
    return (_e4 > 2139095040u) ? 2143289344u : ((_e4 >= 1258291200u) ? input_bits : ((_e4 < 1065353216u) ? (input_bits & 2147483648u) : (input_bits & ~(((1u << ((150u - (_e4 >> 23u)) & 31u)) - 1u)))));
}

uint _naga_fadd_rn(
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

struct split_partsInput {
};
kernel void split_parts(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, device type_2 const& input [[buffer(0)]]
, device type_3& output [[buffer(1)]]
, constant type_4& count [[buffer(2)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(3)]]
) {
    uint local = {};
    float alias = {};
    uint local_1 = {};
    uint local_2 = {};
    uint cursor = {};
    uint counter = {};
    uint local_3 = {};
    uint local_4 = {};
    uint local_5 = {};
    float value = {};
    uint count_1 = count.value;
    uint index = threadIdx.x + (blockIdx.x * 4u);
    if (index >= count_1) {
        return;
    }
    uint base = 4u + (index * 8u);
    uint _e17 = input[index];
    float value_1 = as_type<float>(_e17);
    uint _e19 = as_type<uint>(value_1);
    uint _e21 = _e19 & 2147483647u;
    uint _e23 = _e19 & 2147483648u;
    uint _e25 = _naga_truncf(as_type<uint>(value_1));
    uint _e27 = _naga_fadd_rn(_e19, _e25 ^ 2147483648u);
    bool _e32 = _e21 > 2139095040u;
    float whole = as_type<float>(_e32 ? 2143289344u : _e25);
    output[base] = as_type<float>(_e32 ? 2143289344u : ((_e21 == 2139095040u) ? _e23 : ((_e27 & 2147483647u) | _e23)));
    local = static_cast<uint>(base + 1u);
    uint _e45 = local;
    output[_e45] = whole;
    alias = value_1;
    float _e48 = alias;
    uint _e49 = as_type<uint>(_e48);
    uint _e51 = _e49 & 2147483647u;
    uint _e53 = _e49 & 2147483648u;
    uint _e55 = _naga_truncf(as_type<uint>(_e48));
    uint _e57 = _naga_fadd_rn(_e49, _e55 ^ 2147483648u);
    bool _e62 = _e51 > 2139095040u;
    alias = as_type<float>(_e62 ? 2143289344u : _e55);
    local_1 = static_cast<uint>(base + 2u);
    uint _e73 = local_1;
    output[_e73] = as_type<float>(_e62 ? 2143289344u : ((_e51 == 2139095040u) ? _e53 : ((_e57 & 2147483647u) | _e53)));
    float _e75 = alias;
    local_2 = static_cast<uint>(base + 3u);
    uint _e80 = local_2;
    output[_e80] = _e75;
    cursor = base + 5u;
    counter = 0u;
    value = float {};
    value = value_1;
    uint _e90 = counter;
    counter = _e90 + static_cast<uint>(1);
    float _e94 = value;
    uint _e95 = cursor;
    cursor = _e95 + static_cast<uint>(1);
    uint _e99 = as_type<uint>(_e94);
    uint _e101 = _e99 & 2147483647u;
    uint _e103 = _e99 & 2147483648u;
    uint _e105 = _naga_truncf(as_type<uint>(_e94));
    uint _e107 = _naga_fadd_rn(_e99, _e105 ^ 2147483648u);
    bool _e112 = _e101 > 2139095040u;
    output[_e95] = as_type<float>(_e112 ? 2143289344u : _e105);
    local_3 = static_cast<uint>(base + 4u);
    uint _e124 = local_3;
    output[_e124] = as_type<float>(_e112 ? 2143289344u : ((_e101 == 2139095040u) ? _e103 : ((_e107 & 2147483647u) | _e103)));
    uint _e126 = cursor;
    local_4 = static_cast<uint>(base + 6u);
    uint _e132 = local_4;
    output[_e132] = static_cast<float>(_e126);
    uint _e134 = counter;
    local_5 = static_cast<uint>(base + 7u);
    uint _e140 = local_5;
    output[_e140] = static_cast<float>(_e134);
}
