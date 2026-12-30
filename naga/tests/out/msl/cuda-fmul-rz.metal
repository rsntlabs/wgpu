// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef uint type_5[1];

uint _naga_fmul_rz(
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
    if (_e17) {
        return _e11 | 2139095040u;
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
    int _e72 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e64) + as_type<uint>(_e69))) - as_type<uint>(173));
    int _e79 = as_type<int>(as_type<uint>(metal::max(as_type<int>(as_type<uint>(_e64) - as_type<uint>(23)), as_type<int>(as_type<uint>(151) - as_type<uint>(_e69)))) - as_type<uint>(3));
    uint _e103 = static_cast<uint>(metal::min(metal::max(_e79, 0), 31)) & 31u;
    uint _e131 = static_cast<uint>(metal::min(metal::max(as_type<int>(as_type<uint>(_e79) - as_type<uint>(24)), 0), 31)) & 31u;
    uint _e153 = ((_e79 <= 0) ? (((_e50 << 24u) | _e54) << (static_cast<uint>(metal::min(metal::max(as_type<int>(as_type<uint>(0) - as_type<uint>(_e79)), 0), 31)) & 31u)) : ((_e79 < 24) ? (((_e50 << (static_cast<uint>(metal::min(metal::max(as_type<int>(as_type<uint>(24) - as_type<uint>(_e79)), 0), 31)) & 31u)) | (_e54 >> _e103)) | static_cast<uint>((_e54 & ((1u << _e103) - 1u)) != 0u)) : ((_e79 == 24) ? (_e50 | static_cast<uint>(_e54 != 0u)) : ((_e79 < 48) ? ((_e50 >> _e131) | static_cast<uint>(((_e50 & ((1u << _e131) - 1u)) != 0u) || (_e54 != 0u))) : static_cast<uint>((_e50 | _e54) != 0u))))) >> 3u;
    if (_e72 >= 255) {
        return _e11 | 2139095039u;
    }
    return _e11 | ((((_e153 >= 8388608u) ? static_cast<uint>(metal::max(_e72, 1)) : 0u) << 23u) | (_e153 & 8388607u));
}

float truncate_product(
    float first,
    float second
) {
    uint _e4 = _naga_fmul_rz(as_type<uint>(first), as_type<uint>(second));
    return as_type<float>(_e4);
}

int _fmul_rz(
    bool first_1,
    bool second_1
) {
    int local_2 = {};
    if (first_1) {
        local_2 = 7;
    } else {
        local_2 = 9;
    }
    int _e6 = local_2;
    return _e6;
}

uint _naga_fabsf(
    uint input_bits
) {
    uint _e2 = input_bits & 2147483647u;
    return (_e2 > 2139095040u) ? 2143289344u : _e2;
}

uint _naga_fmul_rn(
    uint left_bits_1,
    uint right_bits_1
) {
    uint _e8 = left_bits_1 & 2147483647u;
    uint _e9 = right_bits_1 & 2147483647u;
    uint _e11 = (left_bits_1 ^ right_bits_1) & 2147483648u;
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

uint _naga_fmul_rd(
    uint left_bits_2,
    uint right_bits_2
) {
    uint _e8 = left_bits_2 & 2147483647u;
    uint _e9 = right_bits_2 & 2147483647u;
    uint _e11 = (left_bits_2 ^ right_bits_2) & 2147483648u;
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
    bool _e152 = _e11 != 0u;
    uint _e160 = (_e151 >> 3u) + static_cast<uint>(_e152 && ((_e151 & 7u) > 0u));
    bool _e162 = _e160 >= 16777216u;
    uint _e164 = _e162 ? (_e160 >> 1u) : _e160;
    int _e166 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e64) + as_type<uint>(_e69))) - as_type<uint>(173))) + as_type<uint>(static_cast<int>(_e162)));
    if (_e166 >= 255) {
        return _e152 ? _e22 : (_e11 | 2139095039u);
    }
    return _e11 | ((((_e164 >= 8388608u) ? static_cast<uint>(metal::max(_e166, 1)) : 0u) << 23u) | (_e164 & 8388607u));
}

uint _naga_fmul_ru(
    uint left_bits_3,
    uint right_bits_3
) {
    uint _e8 = left_bits_3 & 2147483647u;
    uint _e9 = right_bits_3 & 2147483647u;
    uint _e11 = (left_bits_3 ^ right_bits_3) & 2147483648u;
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
    bool _e152 = _e11 == 0u;
    uint _e160 = (_e151 >> 3u) + static_cast<uint>(_e152 && ((_e151 & 7u) > 0u));
    bool _e162 = _e160 >= 16777216u;
    uint _e164 = _e162 ? (_e160 >> 1u) : _e160;
    int _e166 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e64) + as_type<uint>(_e69))) - as_type<uint>(173))) + as_type<uint>(static_cast<int>(_e162)));
    if (_e166 >= 255) {
        return _e152 ? _e22 : (_e11 | 2139095039u);
    }
    return _e11 | ((((_e164 >= 8388608u) ? static_cast<uint>(metal::max(_e166, 1)) : 0u) << 23u) | (_e164 & 8388607u));
}

struct multiply_round_zeroInput {
};
kernel void multiply_round_zero(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, device type_5 const& input [[buffer(0)]]
, device type_5& output [[buffer(1)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(2)]]
) {
    int cursor = {};
    bool local = {};
    bool local_1 = {};
    int directed_cursor = {};
    metal::float2 pair_first = {};
    metal::float2 pair_second = {};
    metal::float2 pair_rn = {};
    metal::float2 pair_rz = {};
    metal::float2 pair_rd = {};
    metal::float2 pair_ru = {};
    metal::float2 value = {};
    metal::float2 value_1 = {};
    metal::float2 value_2 = {};
    metal::float2 value_3 = {};
    metal::float2 value_4 = {};
    metal::float2 value_5 = {};
    metal::float2 value_6 = {};
    metal::float2 value_7 = {};
    uint index = threadIdx.x + (blockIdx.x * 32u);
    if (index >= 4096u) {
        return;
    }
    uint base = 4u + (index * 26u);
    uint _e18 = input[static_cast<uint>(index * 2u)];
    float first_2 = as_type<float>(_e18);
    uint _e26 = input[static_cast<uint>((index * 2u) + 1u)];
    float second_2 = as_type<float>(_e26);
    uint _e30 = _naga_fmul_rz(as_type<uint>(first_2), as_type<uint>(second_2));
    output[base] = as_type<uint>(as_type<float>(_e30));
    float _e35 = truncate_product(first_2, second_2);
    output[static_cast<uint>(base + 1u)] = as_type<uint>(_e35);
    cursor = 0;
    int _e45 = cursor;
    cursor = as_type<int>(as_type<uint>(_e45) + as_type<uint>(1));
    uint _e52 = input[static_cast<uint>((index * 2u) + static_cast<uint>(_e45))];
    int _e56 = cursor;
    cursor = as_type<int>(as_type<uint>(_e56) + as_type<uint>(1));
    uint _e63 = input[static_cast<uint>((index * 2u) + static_cast<uint>(_e56))];
    float _e65 = truncate_product(as_type<float>(_e52), as_type<float>(_e63));
    output[static_cast<uint>(base + 2u)] = as_type<uint>(_e65);
    local = false;
    if (false) {
        int _e73 = cursor;
        cursor = as_type<int>(as_type<uint>(_e73) + as_type<uint>(1));
        uint _e79 = _naga_fmul_rz(as_type<uint>(static_cast<float>(_e73)), as_type<uint>(first_2));
        uint _e82 = _naga_fabsf(as_type<uint>(as_type<float>(_e79)));
        local = _e82 != 0u;
    }
    local_1 = true;
    if (true) {
    } else {
        int _e87 = cursor;
        cursor = as_type<int>(as_type<uint>(_e87) + as_type<uint>(1));
        uint _e93 = _naga_fmul_rz(as_type<uint>(first_2), as_type<uint>(static_cast<float>(_e87)));
        uint _e96 = _naga_fabsf(as_type<uint>(as_type<float>(_e93)));
        local_1 = _e96 != 0u;
    }
    int _e99 = cursor;
    output[static_cast<uint>(base + 3u)] = static_cast<uint>(_e99);
    uint _e111 = _naga_fmul_rz(as_type<uint>(-(0.0)), as_type<uint>(-(0.0)));
    output[static_cast<uint>(base + 4u)] = as_type<uint>(as_type<float>(_e111));
    uint _e123 = _naga_fmul_rz(as_type<uint>(-(0.0)), as_type<uint>(0.0));
    output[static_cast<uint>(base + 5u)] = as_type<uint>(as_type<float>(_e123));
    float _e134 = truncate_product(static_cast<float>(2), static_cast<float>(3u));
    output[static_cast<uint>(base + 6u)] = as_type<uint>(_e134);
    int _e142 = _fmul_rz(true, false);
    output[static_cast<uint>(base + 7u)] = static_cast<uint>(_e142);
    uint _e150 = _naga_fmul_rz(as_type<uint>(second_2), as_type<uint>(first_2));
    output[static_cast<uint>(base + 8u)] = as_type<uint>(as_type<float>(_e150));
    uint _e159 = _naga_fmul_rn(as_type<uint>(first_2), as_type<uint>(second_2));
    output[static_cast<uint>(base + 9u)] = as_type<uint>(as_type<float>(_e159));
    directed_cursor = 0;
    int _e170 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e170) + as_type<uint>(1));
    uint _e177 = input[static_cast<uint>((index * 2u) + static_cast<uint>(_e170))];
    int _e181 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e181) + as_type<uint>(1));
    uint _e188 = input[static_cast<uint>((index * 2u) + static_cast<uint>(_e181))];
    uint _e192 = _naga_fmul_rd(as_type<uint>(as_type<float>(_e177)), as_type<uint>(as_type<float>(_e188)));
    output[static_cast<uint>(base + 10u)] = as_type<uint>(as_type<float>(_e192));
    int _e199 = directed_cursor;
    output[static_cast<uint>(base + 11u)] = static_cast<uint>(_e199);
    directed_cursor = 0;
    int _e208 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e208) + as_type<uint>(1));
    uint _e215 = input[static_cast<uint>((index * 2u) + static_cast<uint>(_e208))];
    int _e219 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e219) + as_type<uint>(1));
    uint _e226 = input[static_cast<uint>((index * 2u) + static_cast<uint>(_e219))];
    uint _e230 = _naga_fmul_ru(as_type<uint>(as_type<float>(_e215)), as_type<uint>(as_type<float>(_e226)));
    output[static_cast<uint>(base + 12u)] = as_type<uint>(as_type<float>(_e230));
    int _e237 = directed_cursor;
    output[static_cast<uint>(base + 13u)] = static_cast<uint>(_e237);
    uint other = index ^ 1u;
    uint _e249 = input[static_cast<uint>(other * 2u)];
    pair_first = metal::float2(first_2, as_type<float>(_e249));
    uint _e259 = input[static_cast<uint>((other * 2u) + 1u)];
    pair_second = metal::float2(second_2, as_type<float>(_e259));
    directed_cursor = 0;
    metal::float2 _e264 = pair_first;
    value = metal::float2 {};
    value = _e264;
    int _e268 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e268) + as_type<uint>(1));
    metal::float2 _e271 = value;
    metal::float2 _e272 = pair_second;
    value_1 = metal::float2 {};
    value_1 = _e272;
    int _e276 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e276) + as_type<uint>(1));
    metal::float2 _e279 = value_1;
    uint _e284 = _naga_fmul_rn(as_type<uint>(_e271.x), as_type<uint>(_e279.x));
    uint _e290 = _naga_fmul_rn(as_type<uint>(_e271.y), as_type<uint>(_e279.y));
    pair_rn = metal::float2(as_type<float>(_e284), as_type<float>(_e290));
    float _e295 = pair_rn.x;
    output[static_cast<uint>(base + 14u)] = as_type<uint>(_e295);
    float _e302 = pair_rn.y;
    output[static_cast<uint>(base + 15u)] = as_type<uint>(_e302);
    int _e308 = directed_cursor;
    output[static_cast<uint>(base + 16u)] = static_cast<uint>(_e308);
    directed_cursor = 0;
    metal::float2 _e315 = pair_first;
    value_2 = metal::float2 {};
    value_2 = _e315;
    int _e319 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e319) + as_type<uint>(1));
    metal::float2 _e322 = value_2;
    metal::float2 _e323 = pair_second;
    value_3 = metal::float2 {};
    value_3 = _e323;
    int _e327 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e327) + as_type<uint>(1));
    metal::float2 _e330 = value_3;
    uint _e335 = _naga_fmul_rz(as_type<uint>(_e322.x), as_type<uint>(_e330.x));
    uint _e341 = _naga_fmul_rz(as_type<uint>(_e322.y), as_type<uint>(_e330.y));
    pair_rz = metal::float2(as_type<float>(_e335), as_type<float>(_e341));
    float _e346 = pair_rz.x;
    output[static_cast<uint>(base + 17u)] = as_type<uint>(_e346);
    float _e353 = pair_rz.y;
    output[static_cast<uint>(base + 18u)] = as_type<uint>(_e353);
    int _e359 = directed_cursor;
    output[static_cast<uint>(base + 19u)] = static_cast<uint>(_e359);
    directed_cursor = 0;
    metal::float2 _e366 = pair_first;
    value_4 = metal::float2 {};
    value_4 = _e366;
    int _e370 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e370) + as_type<uint>(1));
    metal::float2 _e373 = value_4;
    metal::float2 _e374 = pair_second;
    value_5 = metal::float2 {};
    value_5 = _e374;
    int _e378 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e378) + as_type<uint>(1));
    metal::float2 _e381 = value_5;
    uint _e386 = _naga_fmul_rd(as_type<uint>(_e373.x), as_type<uint>(_e381.x));
    uint _e392 = _naga_fmul_rd(as_type<uint>(_e373.y), as_type<uint>(_e381.y));
    pair_rd = metal::float2(as_type<float>(_e386), as_type<float>(_e392));
    float _e397 = pair_rd.x;
    output[static_cast<uint>(base + 20u)] = as_type<uint>(_e397);
    float _e404 = pair_rd.y;
    output[static_cast<uint>(base + 21u)] = as_type<uint>(_e404);
    int _e410 = directed_cursor;
    output[static_cast<uint>(base + 22u)] = static_cast<uint>(_e410);
    directed_cursor = 0;
    metal::float2 _e417 = pair_first;
    value_6 = metal::float2 {};
    value_6 = _e417;
    int _e421 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e421) + as_type<uint>(1));
    metal::float2 _e424 = value_6;
    metal::float2 _e425 = pair_second;
    value_7 = metal::float2 {};
    value_7 = _e425;
    int _e429 = directed_cursor;
    directed_cursor = as_type<int>(as_type<uint>(_e429) + as_type<uint>(1));
    metal::float2 _e432 = value_7;
    uint _e437 = _naga_fmul_ru(as_type<uint>(_e424.x), as_type<uint>(_e432.x));
    uint _e443 = _naga_fmul_ru(as_type<uint>(_e424.y), as_type<uint>(_e432.y));
    pair_ru = metal::float2(as_type<float>(_e437), as_type<float>(_e443));
    float _e448 = pair_ru.x;
    output[static_cast<uint>(base + 23u)] = as_type<uint>(_e448);
    float _e455 = pair_ru.y;
    output[static_cast<uint>(base + 24u)] = as_type<uint>(_e455);
    int _e461 = directed_cursor;
    output[static_cast<uint>(base + 25u)] = static_cast<uint>(_e461);
}
