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
    type_9 local = {};
    type_9 local_1 = {};
    type_9 local_2 = {};
    type_9 local_3 = {};
    uint local_4 = {};
    type_9 local_5 = {};
    uint local_6 = {};
    type_9 local_7 = {};
    float local_8 = {};
    type_9 local_9 = {};
    uint local_10 = {};
    type_9 local_11 = {};
    uint cursor = {};
    uint counter = {};
    type_9 local_12 = {};
    uint local_13 = {};
    type_9 local_14 = {};
    type_9 local_15 = {};
    uint local_16 = {};
    type_9 local_17 = {};
    type_9 local_18 = {};
    uint local_19 = {};
    type_9 local_20 = {};
    uint local_21 = {};
    type_9 local_22 = {};
    uint local_23 = {};
    type_9 local_24 = {};
    uint local_25 = {};
    float x = {};
    float y = {};
    type_9 quotient = {};
    type_9 local_26 = {};
    float value = {};
    float value_1 = {};
    type_9 local_27 = {};
    uint local_28 = {};
    uint local_29 = {};
    type_9 local_30 = {};
    uint local_31 = {};
    uint local_32 = {};
    type_9 local_33 = {};
    uint local_34 = {};
    uint local_35 = {};
    type_9 local_36 = {};
    uint local_37 = {};
    uint local_38 = {};
    type_9 local_39 = {};
    uint local_40 = {};
    uint local_41 = {};
    type_9 local_42 = {};
    uint local_43 = {};
    uint local_44 = {};
    type_9 local_45 = {};
    uint local_46 = {};
    uint local_47 = {};
    type_9 local_48 = {};
    uint local_49 = {};
    uint local_50 = {};
    type_9 local_51 = {};
    uint local_52 = {};
    uint local_53 = {};
    type_9 local_54 = {};
    uint local_55 = {};
    uint local_56 = {};
    type_9 local_57 = {};
    uint local_58 = {};
    uint local_59 = {};
    type_9 local_60 = {};
    uint local_61 = {};
    uint local_62 = {};
    type_9 local_63 = {};
    uint local_64 = {};
    uint local_65 = {};
    type_9 local_66 = {};
    uint local_67 = {};
    uint local_68 = {};
    type_9 local_69 = {};
    uint local_70 = {};
    uint local_71 = {};
    type_9 local_72 = {};
    uint local_73 = {};
    uint local_74 = {};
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
    type_9 _e36 = local;
    local_27 = _e36;
    uint _e39 = local_27.inner[1];
    local_27.inner[1] = _e39 + index;
    uint _e43 = local_27.inner[0];
    local_28 = static_cast<uint>(_e43);
    uint _e47 = local_27.inner[1];
    local_29 = static_cast<uint>(_e47);
    uint _e50 = local_29;
    uint _e54 = input_1[_e50].x;
    float x_1 = as_type<float>(_e54);
    type_9 _e56 = input;
    local_1 = _e56;
    type_9 _e58 = local_1;
    local_30 = _e58;
    uint _e61 = local_30.inner[1];
    local_30.inner[1] = _e61 + index;
    uint _e65 = local_30.inner[0];
    local_31 = static_cast<uint>(_e65);
    uint _e69 = local_30.inner[1];
    local_32 = static_cast<uint>(_e69);
    uint _e72 = local_32;
    uint _e75 = input_1[_e72].y;
    float y_1 = as_type<float>(_e75);
    metal::uint2 _e79 = _naga_remquof(as_type<uint>(x_1), as_type<uint>(y_1));
    int quotient_2 = as_type<int>(_e79.y);
    type_9 _e86 = output;
    local_2 = _e86;
    type_9 _e88 = local_2;
    local_33 = _e88;
    uint _e91 = local_33.inner[1];
    local_33.inner[1] = _e91 + base;
    uint _e95 = local_33.inner[0];
    local_34 = static_cast<uint>(_e95);
    uint _e99 = local_33.inner[1];
    local_35 = static_cast<uint>(_e99);
    uint _e102 = local_35;
    output_1[_e102] = as_type<uint>(as_type<float>(_e79.x));
    type_9 _e106 = output;
    local_3 = _e106;
    local_4 = static_cast<uint>(base + 1u);
    type_9 _e112 = local_3;
    local_36 = _e112;
    uint _e114 = local_4;
    uint _e116 = local_36.inner[1];
    local_36.inner[1] = _e116 + _e114;
    uint _e120 = local_36.inner[0];
    local_37 = static_cast<uint>(_e120);
    uint _e124 = local_36.inner[1];
    local_38 = static_cast<uint>(_e124);
    uint _e127 = local_38;
    output_1[_e127] = static_cast<uint>(quotient_2);
    type_9 _e130 = quotients;
    local_7 = _e130;
    x = float {};
    y = float {};
    x = x_1;
    y = y_1;
    type_9 _e138 = local_7;
    quotient = _e138;
    uint _e141 = quotient.inner[1];
    quotient.inner[1] = _e141 + index;
    float _e144 = x;
    float _e145 = y;
    type_9 _e147 = quotient;
    local_26 = _e147;
    metal::uint2 _e151 = _naga_remquof(as_type<uint>(_e144), as_type<uint>(_e145));
    type_9 _e156 = local_26;
    local_39 = _e156;
    uint _e159 = local_39.inner[0];
    local_40 = static_cast<uint>(_e159);
    uint _e163 = local_39.inner[1];
    local_41 = static_cast<uint>(_e163);
    uint _e166 = local_41;
    quotients_1[_e166] = as_type<int>(_e151.y);
    local_8 = as_type<float>(_e151.x);
    float _e170 = local_8;
    type_9 _e172 = output;
    local_5 = _e172;
    local_6 = static_cast<uint>(base + 2u);
    type_9 _e178 = local_5;
    local_42 = _e178;
    uint _e180 = local_6;
    uint _e182 = local_42.inner[1];
    local_42.inner[1] = _e182 + _e180;
    uint _e186 = local_42.inner[0];
    local_43 = static_cast<uint>(_e186);
    uint _e190 = local_42.inner[1];
    local_44 = static_cast<uint>(_e190);
    uint _e193 = local_44;
    output_1[_e193] = as_type<uint>(_e170);
    type_9 _e195 = quotients;
    local_11 = _e195;
    type_9 _e197 = local_11;
    local_45 = _e197;
    uint _e200 = local_45.inner[1];
    local_45.inner[1] = _e200 + index;
    uint _e204 = local_45.inner[0];
    local_46 = static_cast<uint>(_e204);
    uint _e208 = local_45.inner[1];
    local_47 = static_cast<uint>(_e208);
    uint _e211 = local_47;
    int _e213 = quotients_1[_e211];
    type_9 _e215 = output;
    local_9 = _e215;
    local_10 = static_cast<uint>(base + 3u);
    type_9 _e221 = local_9;
    local_48 = _e221;
    uint _e223 = local_10;
    uint _e225 = local_48.inner[1];
    local_48.inner[1] = _e225 + _e223;
    uint _e229 = local_48.inner[0];
    local_49 = static_cast<uint>(_e229);
    uint _e233 = local_48.inner[1];
    local_50 = static_cast<uint>(_e233);
    uint _e236 = local_50;
    output_1[_e236] = static_cast<uint>(_e213);
    cursor = index;
    counter = 0u;
    value = float {};
    value = x_1;
    uint _e244 = counter;
    counter = _e244 + static_cast<uint>(1);
    float _e248 = value;
    value_1 = float {};
    value_1 = y_1;
    uint _e252 = counter;
    counter = _e252 + static_cast<uint>(1);
    float _e256 = value_1;
    type_9 _e257 = quotients;
    local_14 = _e257;
    uint _e259 = cursor;
    cursor = _e259 + static_cast<uint>(1);
    metal::uint2 _e265 = _naga_remquof(as_type<uint>(_e248), as_type<uint>(_e256));
    type_9 _e270 = local_14;
    local_51 = _e270;
    uint _e273 = local_51.inner[1];
    local_51.inner[1] = _e273 + _e259;
    uint _e277 = local_51.inner[0];
    local_52 = static_cast<uint>(_e277);
    uint _e281 = local_51.inner[1];
    local_53 = static_cast<uint>(_e281);
    uint _e284 = local_53;
    quotients_1[_e284] = as_type<int>(_e265.y);
    type_9 _e287 = output;
    local_12 = _e287;
    local_13 = static_cast<uint>(base + 4u);
    type_9 _e293 = local_12;
    local_54 = _e293;
    uint _e295 = local_13;
    uint _e297 = local_54.inner[1];
    local_54.inner[1] = _e297 + _e295;
    uint _e301 = local_54.inner[0];
    local_55 = static_cast<uint>(_e301);
    uint _e305 = local_54.inner[1];
    local_56 = static_cast<uint>(_e305);
    uint _e308 = local_56;
    output_1[_e308] = as_type<uint>(as_type<float>(_e265.x));
    type_9 _e310 = quotients;
    local_17 = _e310;
    type_9 _e312 = local_17;
    local_57 = _e312;
    uint _e315 = local_57.inner[1];
    local_57.inner[1] = _e315 + index;
    uint _e319 = local_57.inner[0];
    local_58 = static_cast<uint>(_e319);
    uint _e323 = local_57.inner[1];
    local_59 = static_cast<uint>(_e323);
    uint _e326 = local_59;
    int _e328 = quotients_1[_e326];
    type_9 _e330 = output;
    local_15 = _e330;
    local_16 = static_cast<uint>(base + 5u);
    type_9 _e336 = local_15;
    local_60 = _e336;
    uint _e338 = local_16;
    uint _e340 = local_60.inner[1];
    local_60.inner[1] = _e340 + _e338;
    uint _e344 = local_60.inner[0];
    local_61 = static_cast<uint>(_e344);
    uint _e348 = local_60.inner[1];
    local_62 = static_cast<uint>(_e348);
    uint _e351 = local_62;
    output_1[_e351] = static_cast<uint>(_e328);
    uint _e353 = counter;
    type_9 _e354 = output;
    local_18 = _e354;
    local_19 = static_cast<uint>(base + 6u);
    type_9 _e360 = local_18;
    local_63 = _e360;
    uint _e362 = local_19;
    uint _e364 = local_63.inner[1];
    local_63.inner[1] = _e364 + _e362;
    uint _e368 = local_63.inner[0];
    local_64 = static_cast<uint>(_e368);
    uint _e372 = local_63.inner[1];
    local_65 = static_cast<uint>(_e372);
    uint _e375 = local_65;
    output_1[_e375] = _e353;
    uint _e377 = cursor;
    type_9 _e378 = output;
    local_20 = _e378;
    local_21 = static_cast<uint>(base + 7u);
    type_9 _e384 = local_20;
    local_66 = _e384;
    uint _e386 = local_21;
    uint _e388 = local_66.inner[1];
    local_66.inner[1] = _e388 + _e386;
    uint _e392 = local_66.inner[0];
    local_67 = static_cast<uint>(_e392);
    uint _e396 = local_66.inner[1];
    local_68 = static_cast<uint>(_e396);
    uint _e399 = local_68;
    output_1[_e399] = _e377;
    uint _e403 = _naga_remainderf(as_type<uint>(x_1), as_type<uint>(y_1));
    type_9 _e406 = output;
    local_22 = _e406;
    local_23 = static_cast<uint>(base + 8u);
    type_9 _e412 = local_22;
    local_69 = _e412;
    uint _e414 = local_23;
    uint _e416 = local_69.inner[1];
    local_69.inner[1] = _e416 + _e414;
    uint _e420 = local_69.inner[0];
    local_70 = static_cast<uint>(_e420);
    uint _e424 = local_69.inner[1];
    local_71 = static_cast<uint>(_e424);
    uint _e427 = local_71;
    output_1[_e427] = as_type<uint>(as_type<float>(_e403));
    type_9 _e432 = output;
    local_24 = _e432;
    local_25 = static_cast<uint>(base + 9u);
    type_9 _e438 = local_24;
    local_72 = _e438;
    uint _e440 = local_25;
    uint _e442 = local_72.inner[1];
    local_72.inner[1] = _e442 + _e440;
    uint _e446 = local_72.inner[0];
    local_73 = static_cast<uint>(_e446);
    uint _e450 = local_72.inner[1];
    local_74 = static_cast<uint>(_e450);
    uint _e453 = local_74;
    output_1[_e453] = static_cast<uint>(quotient_2 < 0);
}
