// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef uint type_4[1];

uint _naga_fmul_rn(
    uint left_bits,
    uint right_bits
) {
    uint _e8 = left_bits & 2147483647u;
    uint _e9 = right_bits & 2147483647u;
    uint _e11 = (left_bits ^ right_bits) & 2147483648u;
    if ((_e8 > 2139095040u) || (_e9 > 2139095040u)) {
        return 2143289344u;
    }
    bool _e17 = (_e8 == 2139095040u) || (_e9 == 2139095040u);
    bool _e20 = (_e8 == 0u) || (_e9 == 0u);
    if (_e17 && _e20) {
        return 2143289344u;
    }
    uint _e22 = _e11 | 2139095040u;
    if (_e17) {
        return _e22;
    }
    if (_e20) {
        return _e11;
    }
    uint _e26 = _e8 >> 23u;
    uint _e27 = _e9 >> 23u;
    bool _e28 = _e26 != 0u;
    bool _e29 = _e27 != 0u;
    uint _e34 = (_e8 & 8388607u) | (_e28 ? 8388608u : 0u);
    uint _e35 = (_e9 & 8388607u) | (_e29 ? 8388608u : 0u);
    uint _e38 = _e34 & 4095u;
    uint _e39 = _e35 & 4095u;
    uint _e40 = _e34 >> 12u;
    uint _e41 = _e35 >> 12u;
    uint _e42 = _e38 * _e39;
    uint _e47 = ((_e38 * _e41) + (_e40 * _e39)) + (_e42 >> 12u);
    uint _e50 = (_e40 * _e41) + (_e47 >> 12u);
    uint _e54 = (_e42 & 4095u) | ((_e47 & 4095u) << 12u);
    int _e64 = static_cast<int>((_e50 != 0u) ? (55u - metal::clz(_e50)) : (31u - metal::clz(_e54 | 1u)));
    int _e69 = as_type<int>(as_type<uint>(static_cast<int>(_e28 ? _e26 : 1u)) + as_type<uint>(static_cast<int>(_e29 ? _e27 : 1u)));
    int _e79 = as_type<int>(as_type<uint>(metal::max(as_type<int>(as_type<uint>(_e64) - as_type<uint>(23)), as_type<int>(as_type<uint>(151) - as_type<uint>(_e69)))) - as_type<uint>(3));
    uint _e103 = static_cast<uint>(metal::min(metal::max(_e79, 0), 31)) & 31u;
    uint _e131 = static_cast<uint>(metal::min(metal::max(as_type<int>(as_type<uint>(_e79) - as_type<uint>(24)), 0), 31)) & 31u;
    uint _e151 = (_e79 <= 0) ? (((_e50 << 24u) | _e54) << (static_cast<uint>(metal::min(metal::max(as_type<int>(as_type<uint>(0) - as_type<uint>(_e79)), 0), 31)) & 31u)) : ((_e79 < 24) ? (((_e50 << (static_cast<uint>(metal::min(metal::max(as_type<int>(as_type<uint>(24) - as_type<uint>(_e79)), 0), 31)) & 31u)) | (_e54 >> _e103)) | static_cast<uint>((_e54 & ((1u << _e103) - 1u)) != 0u)) : ((_e79 == 24) ? (_e50 | static_cast<uint>(_e54 != 0u)) : ((_e79 < 48) ? ((_e50 >> _e131) | static_cast<uint>(((_e50 & ((1u << _e131) - 1u)) != 0u) || (_e54 != 0u))) : static_cast<uint>((_e50 | _e54) != 0u))));
    uint _e155 = _e151 & 7u;
    uint _e156 = _e151 >> 3u;
    uint _e164 = _e156 + static_cast<uint>((_e155 > 4u) || ((_e155 == 4u) && ((_e156 & 1u) != 0u)));
    bool _e166 = _e164 >= 16777216u;
    uint _e168 = _e166 ? (_e164 >> 1u) : _e164;
    int _e170 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e64) + as_type<uint>(_e69))) - as_type<uint>(173))) + as_type<uint>(static_cast<int>(_e166)));
    if (_e170 >= 255) {
        return _e22;
    }
    return _e11 | ((((_e168 >= 8388608u) ? static_cast<uint>(metal::max(_e170, 1)) : 0u) << 23u) | (_e168 & 8388607u));
}

float product_value(
    float first,
    float second
) {
    uint _e4 = _naga_fmul_rn(as_type<uint>(first), as_type<uint>(second));
    return as_type<float>(_e4);
}

int _fmul_rn(
    bool first_1,
    bool second_1
) {
    int local_4 = {};
    if (first_1) {
        local_4 = 7;
    } else {
        local_4 = 9;
    }
    int _e6 = local_4;
    return _e6;
}

uint _naga_fabsf(
    uint input_bits
) {
    uint _e2 = input_bits & 2147483647u;
    return (_e2 > 2139095040u) ? 2143289344u : _e2;
}

struct multiply_round_nearestInput {
};
kernel void multiply_round_nearest(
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
    uint local_3 = {};
    uint index = threadIdx.x + (blockIdx.x * 32u);
    if (index >= 4096u) {
        return;
    }
    uint base = 4u + (index * 10u);
    uint _e18 = input[static_cast<uint>(index * 2u)];
    float first_2 = as_type<float>(_e18);
    uint _e26 = input[static_cast<uint>((index * 2u) + 1u)];
    float second_2 = as_type<float>(_e26);
    uint _e30 = _naga_fmul_rn(as_type<uint>(first_2), as_type<uint>(second_2));
    output[base] = as_type<uint>(as_type<float>(_e30));
    float _e35 = product_value(first_2, second_2);
    output[static_cast<uint>(base + 1u)] = as_type<uint>(_e35);
    cursor = 0;
    int _e45 = cursor;
    cursor = as_type<int>(as_type<uint>(_e45) + as_type<uint>(1));
    uint _e52 = input[static_cast<uint>((index * 2u) + static_cast<uint>(_e45))];
    int _e56 = cursor;
    cursor = as_type<int>(as_type<uint>(_e56) + as_type<uint>(1));
    uint _e63 = input[static_cast<uint>((index * 2u) + static_cast<uint>(_e56))];
    float _e65 = product_value(as_type<float>(_e52), as_type<float>(_e63));
    output[static_cast<uint>(base + 2u)] = as_type<uint>(_e65);
    local = false;
    if (false) {
        int _e73 = cursor;
        cursor = as_type<int>(as_type<uint>(_e73) + as_type<uint>(1));
        uint _e79 = _naga_fmul_rn(as_type<uint>(static_cast<float>(_e73)), as_type<uint>(first_2));
        uint _e82 = _naga_fabsf(as_type<uint>(as_type<float>(_e79)));
        local = _e82 != 0u;
    }
    local_1 = true;
    if (true) {
    } else {
        int _e87 = cursor;
        cursor = as_type<int>(as_type<uint>(_e87) + as_type<uint>(1));
        uint _e93 = _naga_fmul_rn(as_type<uint>(first_2), as_type<uint>(static_cast<float>(_e87)));
        uint _e96 = _naga_fabsf(as_type<uint>(as_type<float>(_e93)));
        local_1 = _e96 != 0u;
    }
    int _e99 = cursor;
    output[static_cast<uint>(base + 3u)] = static_cast<uint>(_e99);
    uint _e111 = _naga_fmul_rn(as_type<uint>(-(0.0)), as_type<uint>(-(0.0)));
    output[static_cast<uint>(base + 4u)] = as_type<uint>(as_type<float>(_e111));
    uint _e123 = _naga_fmul_rn(as_type<uint>(-(0.0)), as_type<uint>(0.0));
    output[static_cast<uint>(base + 5u)] = as_type<uint>(as_type<float>(_e123));
    float _e134 = product_value(static_cast<float>(2), static_cast<float>(3u));
    output[static_cast<uint>(base + 6u)] = as_type<uint>(_e134);
    int _e142 = _fmul_rn(true, false);
    output[static_cast<uint>(base + 7u)] = static_cast<uint>(_e142);
    uint _e150 = _naga_fmul_rn(as_type<uint>(second_2), as_type<uint>(first_2));
    output[static_cast<uint>(base + 8u)] = as_type<uint>(as_type<float>(_e150));
    local_2 = 1065353217u;
    uint _e159 = local_2;
    local_3 = 1065353214u;
    uint _e163 = local_3;
    uint _e167 = _naga_fmul_rn(as_type<uint>(as_type<float>(_e159)), as_type<uint>(as_type<float>(_e163)));
    output[static_cast<uint>(base + 9u)] = as_type<uint>(as_type<float>(_e167) - 1.0);
}
