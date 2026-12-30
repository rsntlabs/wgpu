// language: metal1.0
#include <metal_stdlib>
#include <simd/simd.h>

using metal::uint;

struct _mslBufferSizes {
    uint size0;
    uint size1;
    uint size2;
};

typedef metal::uint2 type_4[1];
typedef uint type_5[1];
typedef int type_6[1];
struct type_7 {
    uint value;
    char _pad1[12];
};
struct type_9 {
    uint inner[2];
};

int naga_neg(int val) {
    return as_type<int>(-as_type<uint>(val));
}

metal::uint2 _naga_remquof(
    uint dividend_bits,
    uint divisor_bits
) {
    uint dividend_significand = {};
    int dividend_exponent = {};
    uint divisor_significand = {};
    int divisor_exponent = {};
    uint remainder = {};
    uint remaining_bits = {};
    uint quotient_1 = {};
    uint _e8 = dividend_bits & 2147483647u;
    uint _e9 = divisor_bits & 2147483647u;
    uint _e10 = dividend_bits & 2147483648u;
    if ((_e8 >= 2139095040u) || ((_e9 > 2139095040u) || (_e9 == 0u))) {
        return metal::uint2(2143289344u, 0u);
    }
    if ((_e8 == 0u) || (_e9 == 2139095040u)) {
        return metal::uint2(dividend_bits, 0u);
    }
    bool _e24 = ((dividend_bits ^ divisor_bits) & 2147483648u) != 0u;
    int _e25 = static_cast<int>(1u);
    if (_e8 == _e9) {
        return metal::uint2(_e10, as_type<uint>(_e24 ? naga_neg(_e25) : _e25));
    }
    uint _e34 = _e8 & 8388607u;
    uint _e35 = _e8 >> 23u;
    dividend_significand = _e34 | 8388608u;
    dividend_exponent = as_type<int>(as_type<uint>(static_cast<int>(_e35)) - as_type<uint>(127));
    if (_e35 == 0u) {
        uint _e45 = metal::clz(_e34) - 8u;
        dividend_significand = _e34 << _e45;
        dividend_exponent = as_type<int>(as_type<uint>(-126) - as_type<uint>(static_cast<int>(_e45)));
    }
    uint _e50 = dividend_significand;
    int _e51 = dividend_exponent;
    uint _e56 = _e9 & 8388607u;
    uint _e57 = _e9 >> 23u;
    divisor_significand = _e56 | 8388608u;
    divisor_exponent = as_type<int>(as_type<uint>(static_cast<int>(_e57)) - as_type<uint>(127));
    if (_e57 == 0u) {
        uint _e67 = metal::clz(_e56) - 8u;
        divisor_significand = _e56 << _e67;
        divisor_exponent = as_type<int>(as_type<uint>(-126) - as_type<uint>(static_cast<int>(_e67)));
    }
    uint _e72 = divisor_significand;
    int _e73 = divisor_exponent;
    remainder = _e50;
    int _e76 = as_type<int>(as_type<uint>(_e51) - as_type<uint>(_e73));
    if (_e76 < -1) {
        return metal::uint2(dividend_bits, 0u);
    }
    bool _e81 = _e76 == -1;
    uint _e83 = _e81 ? (_e72 << 1u) : _e72;
    remaining_bits = static_cast<uint>(_e81 ? 0 : _e76);
    quotient_1 = 0u;
    uint2 loop_bound = uint2(4294967295u);
    while(true) {
        if (metal::all(loop_bound == uint2(0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        uint _e89 = remaining_bits;
        if (_e89 == 0u) {
            break;
        }
        uint _e91 = remainder;
        bool _e92 = _e91 >= _e83;
        uint _e95 = quotient_1;
        quotient_1 = ((_e95 << 1u) | (_e92 ? 1u : 0u)) & 7u;
        remainder = (_e92 ? (_e91 - _e83) : _e91) << 1u;
        remaining_bits = _e89 - 1u;
    }
    uint _e102 = remainder;
    bool _e103 = _e102 >= _e83;
    uint _e105 = _e103 ? (_e102 - _e83) : _e102;
    uint _e106 = _e105 + _e105;
    bool _e110 = (_e106 > _e83) || ((_e106 == _e83) && _e103);
    uint _e114 = _e110 ? (_e83 - _e105) : _e105;
    uint _e115 = _e110 ? (_e10 ^ 2147483648u) : _e10;
    uint _e116 = quotient_1;
    quotient_1 = ((_e116 << 1u) | (_e103 ? 1u : 0u)) & 7u;
    uint _e121 = quotient_1;
    int _e125 = static_cast<int>((_e121 + (_e110 ? 1u : 0u)) & 7u);
    uint _e128 = as_type<uint>(_e24 ? naga_neg(_e125) : _e125);
    if (_e114 == 0u) {
        return metal::uint2(_e115, _e128);
    }
    uint _e133 = metal::clz(_e114) - 8u;
    uint _e134 = _e114 << _e133;
    int _e136 = as_type<int>(as_type<uint>(_e81 ? _e51 : _e73) - as_type<uint>(static_cast<int>(_e133)));
    return metal::uint2(_e115 | ((_e136 >= -126) ? ((static_cast<uint>(as_type<int>(as_type<uint>(_e136) + as_type<uint>(127))) << 23u) | (_e134 & 8388607u)) : (_e134 >> (static_cast<uint>(as_type<int>(as_type<uint>(-126) - as_type<uint>(_e136))) & 31u))), _e128);
}

uint _naga_remainderf(
    uint dividend_bits_1,
    uint divisor_bits_1
) {
    uint dividend_significand_1 = {};
    int dividend_exponent_1 = {};
    uint divisor_significand_1 = {};
    int divisor_exponent_1 = {};
    uint remainder_1 = {};
    uint remaining_bits_1 = {};
    uint _e8 = dividend_bits_1 & 2147483647u;
    uint _e9 = divisor_bits_1 & 2147483647u;
    uint _e10 = dividend_bits_1 & 2147483648u;
    if ((_e8 >= 2139095040u) || ((_e9 > 2139095040u) || (_e9 == 0u))) {
        return 2143289344u;
    }
    if ((_e8 == 0u) || (_e9 == 2139095040u)) {
        return dividend_bits_1;
    }
    if (_e8 == _e9) {
        return _e10;
    }
    uint _e24 = _e8 & 8388607u;
    uint _e25 = _e8 >> 23u;
    dividend_significand_1 = _e24 | 8388608u;
    dividend_exponent_1 = as_type<int>(as_type<uint>(static_cast<int>(_e25)) - as_type<uint>(127));
    if (_e25 == 0u) {
        uint _e35 = metal::clz(_e24) - 8u;
        dividend_significand_1 = _e24 << _e35;
        dividend_exponent_1 = as_type<int>(as_type<uint>(-126) - as_type<uint>(static_cast<int>(_e35)));
    }
    uint _e40 = dividend_significand_1;
    int _e41 = dividend_exponent_1;
    uint _e46 = _e9 & 8388607u;
    uint _e47 = _e9 >> 23u;
    divisor_significand_1 = _e46 | 8388608u;
    divisor_exponent_1 = as_type<int>(as_type<uint>(static_cast<int>(_e47)) - as_type<uint>(127));
    if (_e47 == 0u) {
        uint _e57 = metal::clz(_e46) - 8u;
        divisor_significand_1 = _e46 << _e57;
        divisor_exponent_1 = as_type<int>(as_type<uint>(-126) - as_type<uint>(static_cast<int>(_e57)));
    }
    uint _e62 = divisor_significand_1;
    int _e63 = divisor_exponent_1;
    remainder_1 = _e40;
    int _e66 = as_type<int>(as_type<uint>(_e41) - as_type<uint>(_e63));
    if (_e66 < -1) {
        return dividend_bits_1;
    }
    bool _e70 = _e66 == -1;
    uint _e72 = _e70 ? (_e62 << 1u) : _e62;
    remaining_bits_1 = static_cast<uint>(_e70 ? 0 : _e66);
    uint2 loop_bound_1 = uint2(4294967295u);
    while(true) {
        if (metal::all(loop_bound_1 == uint2(0u))) { break; }
        loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
        uint _e76 = remaining_bits_1;
        if (_e76 == 0u) {
            break;
        }
        uint _e78 = remainder_1;
        remainder_1 = ((_e78 >= _e72) ? (_e78 - _e72) : _e78) << 1u;
        remaining_bits_1 = _e76 - 1u;
    }
    uint _e84 = remainder_1;
    bool _e85 = _e84 >= _e72;
    uint _e87 = _e85 ? (_e84 - _e72) : _e84;
    uint _e88 = _e87 + _e87;
    bool _e92 = (_e88 > _e72) || ((_e88 == _e72) && _e85);
    uint _e96 = _e92 ? (_e72 - _e87) : _e87;
    uint _e97 = _e92 ? (_e10 ^ 2147483648u) : _e10;
    if (_e96 == 0u) {
        return _e97;
    }
    uint _e101 = metal::clz(_e96) - 8u;
    uint _e102 = _e96 << _e101;
    int _e104 = as_type<int>(as_type<uint>(_e70 ? _e41 : _e63) - as_type<uint>(static_cast<int>(_e101)));
    return _e97 | ((_e104 >= -126) ? ((static_cast<uint>(as_type<int>(as_type<uint>(_e104) + as_type<uint>(127))) << 23u) | (_e102 & 8388607u)) : (_e102 >> (static_cast<uint>(as_type<int>(as_type<uint>(-126) - as_type<uint>(_e104))) & 31u)));
}

struct remainder_partsInput {
};
kernel void remainder_parts(
  metal::uint3 threadIdx [[thread_position_in_threadgroup]]
, metal::uint3 blockIdx [[threadgroup_position_in_grid]]
, device type_4 const& input_1 [[buffer(0)]]
, device type_5& output_1 [[buffer(1)]]
, device type_6& quotients_1 [[buffer(2)]]
, constant type_7& count [[buffer(3)]]
, constant _mslBufferSizes& _buffer_sizes [[buffer(4)]]
) {
    type_9 input = {};
    type_9 output = {};
    type_9 quotients = {};
    uint cursor = {};
    uint counter = {};
    float x = {};
    float y = {};
    type_9 quotient = {};
    float value = {};
    float value_1 = {};
    type_9 local = {};
    uint local_1 = {};
    type_9 local_2 = {};
    uint local_3 = {};
    type_9 local_4 = {};
    uint local_5 = {};
    type_9 local_6 = {};
    uint local_7 = {};
    type_9 local_8 = {};
    uint local_9 = {};
    type_9 local_10 = {};
    uint local_11 = {};
    type_9 local_12 = {};
    uint local_13 = {};
    type_9 local_14 = {};
    uint local_15 = {};
    type_9 local_16 = {};
    uint local_17 = {};
    type_9 local_18 = {};
    uint local_19 = {};
    type_9 local_20 = {};
    uint local_21 = {};
    type_9 local_22 = {};
    uint local_23 = {};
    type_9 local_24 = {};
    uint local_25 = {};
    type_9 local_26 = {};
    uint local_27 = {};
    type_9 local_28 = {};
    uint local_29 = {};
    type_9 local_30 = {};
    uint local_31 = {};
    input = type_9 {};
    input.inner[0] = 2u;
    input.inner[1] = 0u;
    output = type_9 {};
    output.inner[0] = 3u;
    output.inner[1] = 0u;
    quotients = type_9 {};
    quotients.inner[0] = 4u;
    quotients.inner[1] = 0u;
    uint count_1 = count.value;
    uint index = threadIdx.x + (blockIdx.x * 4u);
    if (index >= count_1) {
        return;
    }
    uint base = 4u + (index * 10u);
    type_9 _e34 = input;
    local = _e34;
    uint _e37 = local.inner[1];
    local.inner[1] = _e37 + index;
    uint _e41 = local.inner[0];
    local_1 = static_cast<uint>(_e41);
    uint _e45 = local.inner[1];
    uint _e50 = input_1[static_cast<uint>(_e45)].x;
    float x_1 = as_type<float>(_e50);
    type_9 _e52 = input;
    local_2 = _e52;
    uint _e55 = local_2.inner[1];
    local_2.inner[1] = _e55 + index;
    uint _e59 = local_2.inner[0];
    local_3 = static_cast<uint>(_e59);
    uint _e63 = local_2.inner[1];
    uint _e67 = input_1[static_cast<uint>(_e63)].y;
    float y_1 = as_type<float>(_e67);
    metal::uint2 _e71 = _naga_remquof(as_type<uint>(x_1), as_type<uint>(y_1));
    int quotient_2 = as_type<int>(_e71.y);
    type_9 _e78 = output;
    local_4 = _e78;
    uint _e81 = local_4.inner[1];
    local_4.inner[1] = _e81 + base;
    uint _e85 = local_4.inner[0];
    local_5 = static_cast<uint>(_e85);
    uint _e89 = local_4.inner[1];
    output_1[static_cast<uint>(_e89)] = as_type<uint>(as_type<float>(_e71.x));
    type_9 _e94 = output;
    local_6 = _e94;
    uint _e100 = local_6.inner[1];
    local_6.inner[1] = _e100 + static_cast<uint>(base + 1u);
    uint _e104 = local_6.inner[0];
    local_7 = static_cast<uint>(_e104);
    uint _e108 = local_6.inner[1];
    output_1[static_cast<uint>(_e108)] = static_cast<uint>(quotient_2);
    type_9 _e112 = quotients;
    x = float {};
    y = float {};
    x = x_1;
    y = y_1;
    quotient = _e112;
    uint _e121 = quotient.inner[1];
    quotient.inner[1] = _e121 + index;
    float _e124 = x;
    float _e125 = y;
    type_9 _e127 = quotient;
    metal::uint2 _e130 = _naga_remquof(as_type<uint>(_e124), as_type<uint>(_e125));
    local_8 = _e127;
    uint _e137 = local_8.inner[0];
    local_9 = static_cast<uint>(_e137);
    uint _e141 = local_8.inner[1];
    quotients_1[static_cast<uint>(_e141)] = as_type<int>(_e130.y);
    type_9 _e146 = output;
    local_10 = _e146;
    uint _e152 = local_10.inner[1];
    local_10.inner[1] = _e152 + static_cast<uint>(base + 2u);
    uint _e156 = local_10.inner[0];
    local_11 = static_cast<uint>(_e156);
    uint _e160 = local_10.inner[1];
    output_1[static_cast<uint>(_e160)] = as_type<uint>(as_type<float>(_e130.x));
    type_9 _e163 = quotients;
    local_12 = _e163;
    uint _e166 = local_12.inner[1];
    local_12.inner[1] = _e166 + index;
    uint _e170 = local_12.inner[0];
    local_13 = static_cast<uint>(_e170);
    uint _e174 = local_12.inner[1];
    int _e177 = quotients_1[static_cast<uint>(_e174)];
    type_9 _e179 = output;
    local_14 = _e179;
    uint _e185 = local_14.inner[1];
    local_14.inner[1] = _e185 + static_cast<uint>(base + 3u);
    uint _e189 = local_14.inner[0];
    local_15 = static_cast<uint>(_e189);
    uint _e193 = local_14.inner[1];
    output_1[static_cast<uint>(_e193)] = static_cast<uint>(_e177);
    cursor = index;
    counter = 0u;
    value = float {};
    value = x_1;
    uint _e202 = counter;
    counter = _e202 + static_cast<uint>(1);
    float _e206 = value;
    value_1 = float {};
    value_1 = y_1;
    uint _e210 = counter;
    counter = _e210 + static_cast<uint>(1);
    float _e214 = value_1;
    type_9 _e215 = quotients;
    uint _e216 = cursor;
    cursor = _e216 + static_cast<uint>(1);
    metal::uint2 _e222 = _naga_remquof(as_type<uint>(_e206), as_type<uint>(_e214));
    local_16 = _e215;
    uint _e229 = local_16.inner[1];
    local_16.inner[1] = _e229 + _e216;
    uint _e233 = local_16.inner[0];
    local_17 = static_cast<uint>(_e233);
    uint _e237 = local_16.inner[1];
    quotients_1[static_cast<uint>(_e237)] = as_type<int>(_e222.y);
    type_9 _e241 = output;
    local_18 = _e241;
    uint _e247 = local_18.inner[1];
    local_18.inner[1] = _e247 + static_cast<uint>(base + 4u);
    uint _e251 = local_18.inner[0];
    local_19 = static_cast<uint>(_e251);
    uint _e255 = local_18.inner[1];
    output_1[static_cast<uint>(_e255)] = as_type<uint>(as_type<float>(_e222.x));
    type_9 _e258 = quotients;
    local_20 = _e258;
    uint _e261 = local_20.inner[1];
    local_20.inner[1] = _e261 + index;
    uint _e265 = local_20.inner[0];
    local_21 = static_cast<uint>(_e265);
    uint _e269 = local_20.inner[1];
    int _e272 = quotients_1[static_cast<uint>(_e269)];
    type_9 _e274 = output;
    local_22 = _e274;
    uint _e280 = local_22.inner[1];
    local_22.inner[1] = _e280 + static_cast<uint>(base + 5u);
    uint _e284 = local_22.inner[0];
    local_23 = static_cast<uint>(_e284);
    uint _e288 = local_22.inner[1];
    output_1[static_cast<uint>(_e288)] = static_cast<uint>(_e272);
    uint _e291 = counter;
    type_9 _e292 = output;
    local_24 = _e292;
    uint _e298 = local_24.inner[1];
    local_24.inner[1] = _e298 + static_cast<uint>(base + 6u);
    uint _e302 = local_24.inner[0];
    local_25 = static_cast<uint>(_e302);
    uint _e306 = local_24.inner[1];
    output_1[static_cast<uint>(_e306)] = _e291;
    uint _e309 = cursor;
    type_9 _e310 = output;
    local_26 = _e310;
    uint _e316 = local_26.inner[1];
    local_26.inner[1] = _e316 + static_cast<uint>(base + 7u);
    uint _e320 = local_26.inner[0];
    local_27 = static_cast<uint>(_e320);
    uint _e324 = local_26.inner[1];
    output_1[static_cast<uint>(_e324)] = _e309;
    uint _e329 = _naga_remainderf(as_type<uint>(x_1), as_type<uint>(y_1));
    type_9 _e332 = output;
    local_28 = _e332;
    uint _e338 = local_28.inner[1];
    local_28.inner[1] = _e338 + static_cast<uint>(base + 8u);
    uint _e342 = local_28.inner[0];
    local_29 = static_cast<uint>(_e342);
    uint _e346 = local_28.inner[1];
    output_1[static_cast<uint>(_e346)] = as_type<uint>(as_type<float>(_e329));
    type_9 _e352 = output;
    local_30 = _e352;
    uint _e358 = local_30.inner[1];
    local_30.inner[1] = _e358 + static_cast<uint>(base + 9u);
    uint _e362 = local_30.inner[0];
    local_31 = static_cast<uint>(_e362);
    uint _e366 = local_30.inner[1];
    output_1[static_cast<uint>(_e366)] = static_cast<uint>(quotient_2 < 0);
}
