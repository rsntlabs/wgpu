// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
};

typedef uint type_4[1];

uint _naga_divide_f32_(
    uint numerator_bits,
    uint denominator_bits
) {
    uint numerator_significand = {};
    int numerator_exponent = {};
    uint denominator_significand = {};
    int denominator_exponent = {};
    uint quotient = {};
    uint remainder = {};
    uint iteration = {};
    uint _e8 = numerator_bits & 2147483647u;
    uint _e9 = denominator_bits & 2147483647u;
    uint _e11 = (numerator_bits ^ denominator_bits) & 2147483648u;
    uint _e12 = _e11 | 2139095040u;
    bool _e16 = _e8 == 0u;
    bool _e17 = _e9 == 0u;
    bool _e19 = _e8 == 2139095040u;
    bool _e20 = _e9 == 2139095040u;
    if ((((_e8 > 2139095040u) || (_e9 > 2139095040u)) || (_e16 && _e17)) || (_e19 && _e20)) {
        return 2143289344u;
    }
    if (_e19 || _e17) {
        return _e12;
    }
    if (_e16 || _e20) {
        return _e11;
    }
    uint _e30 = _e8 & 8388607u;
    uint _e31 = _e8 >> 23u;
    numerator_significand = _e30 | 8388608u;
    numerator_exponent = as_type<int>(as_type<uint>(static_cast<int>(_e31)) - as_type<uint>(127));
    if (_e31 == 0u) {
        uint _e41 = metal::clz(_e30) - 8u;
        numerator_significand = _e30 << _e41;
        numerator_exponent = as_type<int>(as_type<uint>(-126) - as_type<uint>(static_cast<int>(_e41)));
    }
    uint _e46 = numerator_significand;
    int _e47 = numerator_exponent;
    uint _e52 = _e9 & 8388607u;
    uint _e53 = _e9 >> 23u;
    denominator_significand = _e52 | 8388608u;
    denominator_exponent = as_type<int>(as_type<uint>(static_cast<int>(_e53)) - as_type<uint>(127));
    if (_e53 == 0u) {
        uint _e63 = metal::clz(_e52) - 8u;
        denominator_significand = _e52 << _e63;
        denominator_exponent = as_type<int>(as_type<uint>(-126) - as_type<uint>(static_cast<int>(_e63)));
    }
    uint _e68 = denominator_significand;
    int _e69 = denominator_exponent;
    bool _e70 = _e46 < _e68;
    int _e75 = as_type<int>(as_type<uint>(as_type<int>(as_type<uint>(_e47) - as_type<uint>(_e69))) - as_type<uint>(static_cast<int>(_e70)));
    if (_e75 < -150) {
        return _e11;
    }
    quotient = 1u;
    remainder = (_e70 ? (_e46 << 1u) : _e46) - _e68;
    iteration = 0u;
    uint2 loop_bound = uint2(4294967295u);
    bool loop_init = true;
    while(true) {
        if (metal::all(loop_bound == uint2(0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        if (!loop_init) {
            uint _e94 = iteration;
            iteration = _e94 + 1u;
        }
        loop_init = false;
        uint _e83 = iteration;
        if (_e83 >= 23u) {
            break;
        }
        uint _e85 = remainder;
        uint _e86 = quotient;
        uint _e87 = _e85 << 1u;
        bool _e88 = _e87 >= _e68;
        remainder = _e88 ? (_e87 - _e68) : _e87;
        quotient = (_e86 << 1u) | (_e88 ? 1u : 0u);
    }
    uint _e96 = quotient;
    uint _e97 = remainder;
    if (_e75 < -126) {
        uint _e103 = static_cast<uint>(as_type<int>(as_type<uint>(-126) - as_type<uint>(_e75))) & 31u;
        uint _e104 = 1u << _e103;
        uint _e106 = _e96 & (_e104 - 1u);
        uint _e107 = _e104 >> 1u;
        uint _e108 = _e96 >> _e103;
        return _e11 | (_e108 + (((_e106 > _e107) || ((_e106 == _e107) && ((_e97 != 0u) || ((_e108 & 1u) != 0u)))) ? 1u : 0u));
    }
    uint _e120 = _e97 << 1u;
    uint _e128 = _e96 + (((_e120 > _e68) || ((_e120 == _e68) && ((_e96 & 1u) != 0u))) ? 1u : 0u);
    uint _e130 = _e128 >> 24u;
    int _e133 = as_type<int>(as_type<uint>(_e75) + as_type<uint>(static_cast<int>(_e130)));
    if (_e133 > 127) {
        return _e12;
    }
    return _e11 | ((static_cast<uint>(as_type<int>(as_type<uint>(_e133) + as_type<uint>(127))) << 23u) | ((_e128 >> _e130) & 8388607u));
}

float quotient_value(
    float first,
    float second
) {
    uint _e4 = _naga_divide_f32_(as_type<uint>(first), as_type<uint>(second));
    return as_type<float>(_e4);
}

int _fdiv_rn(
    bool first_1,
    bool second_1
) {
    int local_8 = {};
    if (first_1) {
        local_8 = 7;
    } else {
        local_8 = 9;
    }
    int _e6 = local_8;
    return _e6;
}

uint _naga_fabsf(
    uint input_bits
) {
    uint _e2 = input_bits & 2147483647u;
    return (_e2 > 2139095040u) ? 2143289344u : _e2;
}

struct divide_round_nearestInput {
};
kernel void divide_round_nearest(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, device type_4 const& input [[buffer(0)]]
, device type_4& output [[buffer(1)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(2)]]
) {
    int cursor = {};
    bool local = {};
    bool local_1 = {};
    int fast_cursor = {};
    uint local_2 = {};
    uint local_3 = {};
    uint local_4 = {};
    uint local_5 = {};
    uint local_6 = {};
    uint local_7 = {};
    uint index = threadIdx.x + (blockIdx.x * 32u);
    if (index >= 4096u) {
        return;
    }
    uint base = 4u + (index * 16u);
    uint _e18 = input[static_cast<uint>(index * 2u)];
    float first_2 = as_type<float>(_e18);
    uint _e26 = input[static_cast<uint>((index * 2u) + 1u)];
    float second_2 = as_type<float>(_e26);
    uint _e30 = _naga_divide_f32_(as_type<uint>(first_2), as_type<uint>(second_2));
    output[base] = as_type<uint>(as_type<float>(_e30));
    float _e35 = quotient_value(first_2, second_2);
    output[static_cast<uint>(base + 1u)] = as_type<uint>(_e35);
    cursor = 0;
    int _e45 = cursor;
    cursor = as_type<int>(as_type<uint>(_e45) + as_type<uint>(1));
    uint _e52 = input[static_cast<uint>((index * 2u) + static_cast<uint>(_e45))];
    int _e56 = cursor;
    cursor = as_type<int>(as_type<uint>(_e56) + as_type<uint>(1));
    uint _e63 = input[static_cast<uint>((index * 2u) + static_cast<uint>(_e56))];
    float _e65 = quotient_value(as_type<float>(_e52), as_type<float>(_e63));
    output[static_cast<uint>(base + 2u)] = as_type<uint>(_e65);
    local = false;
    if (false) {
        int _e73 = cursor;
        cursor = as_type<int>(as_type<uint>(_e73) + as_type<uint>(1));
        uint _e79 = _naga_divide_f32_(as_type<uint>(static_cast<float>(_e73)), as_type<uint>(first_2));
        uint _e82 = _naga_fabsf(as_type<uint>(as_type<float>(_e79)));
        local = _e82 != 0u;
    }
    local_1 = true;
    if (true) {
    } else {
        int _e87 = cursor;
        cursor = as_type<int>(as_type<uint>(_e87) + as_type<uint>(1));
        uint _e93 = _naga_divide_f32_(as_type<uint>(first_2), as_type<uint>(static_cast<float>(_e87)));
        uint _e96 = _naga_fabsf(as_type<uint>(as_type<float>(_e93)));
        local_1 = _e96 != 0u;
    }
    int _e99 = cursor;
    output[static_cast<uint>(base + 3u)] = static_cast<uint>(_e99);
    uint _e111 = _naga_divide_f32_(as_type<uint>(-(0.0)), as_type<uint>(-(0.0)));
    output[static_cast<uint>(base + 4u)] = as_type<uint>(as_type<float>(_e111));
    uint _e123 = _naga_divide_f32_(as_type<uint>(-(0.0)), as_type<uint>(0.0));
    output[static_cast<uint>(base + 5u)] = as_type<uint>(as_type<float>(_e123));
    float _e134 = quotient_value(static_cast<float>(2), static_cast<float>(3u));
    output[static_cast<uint>(base + 6u)] = as_type<uint>(_e134);
    int _e142 = _fdiv_rn(true, false);
    output[static_cast<uint>(base + 7u)] = static_cast<uint>(_e142);
    uint _e150 = _naga_divide_f32_(as_type<uint>(second_2), as_type<uint>(first_2));
    output[static_cast<uint>(base + 8u)] = as_type<uint>(as_type<float>(_e150));
    float _e159 = quotient_value(1.0, 3.0);
    output[static_cast<uint>(base + 9u)] = as_type<uint>(_e159);
    uint _e166 = as_type<uint>(second_2);
    uint _e168 = _e166 & 2147483647u;
    uint _e178 = _naga_divide_f32_(as_type<uint>(first_2), ((_e168 > 2122317824u) && (_e168 < 2139095040u)) ? ((_e166 & 2147483648u) | 2139095040u) : _e166);
    output[static_cast<uint>(base + 10u)] = as_type<uint>(as_type<float>(_e178));
    fast_cursor = 0;
    int _e189 = fast_cursor;
    fast_cursor = as_type<int>(as_type<uint>(_e189) + as_type<uint>(1));
    uint _e196 = input[static_cast<uint>((index * 2u) + static_cast<uint>(_e189))];
    int _e200 = fast_cursor;
    fast_cursor = as_type<int>(as_type<uint>(_e200) + as_type<uint>(1));
    uint _e207 = input[static_cast<uint>((index * 2u) + static_cast<uint>(_e200))];
    uint _e210 = as_type<uint>(as_type<float>(_e207));
    uint _e212 = _e210 & 2147483647u;
    uint _e222 = _naga_divide_f32_(as_type<uint>(as_type<float>(_e196)), ((_e212 > 2122317824u) && (_e212 < 2139095040u)) ? ((_e210 & 2147483648u) | 2139095040u) : _e210);
    output[static_cast<uint>(base + 11u)] = as_type<uint>(as_type<float>(_e222));
    int _e229 = fast_cursor;
    output[static_cast<uint>(base + 12u)] = static_cast<uint>(_e229);
    local_2 = 2122317824u;
    uint _e237 = local_2;
    local_3 = 2122317823u;
    uint _e241 = local_3;
    uint _e244 = as_type<uint>(as_type<float>(_e241));
    uint _e246 = _e244 & 2147483647u;
    uint _e256 = _naga_divide_f32_(as_type<uint>(as_type<float>(_e237)), ((_e246 > 2122317824u) && (_e246 < 2139095040u)) ? ((_e244 & 2147483648u) | 2139095040u) : _e244);
    output[static_cast<uint>(base + 13u)] = as_type<uint>(as_type<float>(_e256));
    local_4 = 2122317824u;
    uint _e265 = local_4;
    local_5 = 2122317824u;
    uint _e269 = local_5;
    uint _e272 = as_type<uint>(as_type<float>(_e269));
    uint _e274 = _e272 & 2147483647u;
    uint _e284 = _naga_divide_f32_(as_type<uint>(as_type<float>(_e265)), ((_e274 > 2122317824u) && (_e274 < 2139095040u)) ? ((_e272 & 2147483648u) | 2139095040u) : _e272);
    output[static_cast<uint>(base + 14u)] = as_type<uint>(as_type<float>(_e284));
    local_6 = 2122317824u;
    uint _e293 = local_6;
    local_7 = 2122317825u;
    uint _e297 = local_7;
    uint _e300 = as_type<uint>(as_type<float>(_e297));
    uint _e302 = _e300 & 2147483647u;
    uint _e312 = _naga_divide_f32_(as_type<uint>(as_type<float>(_e293)), ((_e302 > 2122317824u) && (_e302 < 2139095040u)) ? ((_e300 & 2147483648u) | 2139095040u) : _e300);
    output[static_cast<uint>(base + 15u)] = as_type<uint>(as_type<float>(_e312));
}
