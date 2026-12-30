ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);

uint _naga_divide_f32_rz(uint numerator_bits, uint denominator_bits)
{
    uint numerator_significand = (uint)0;
    int numerator_exponent = (int)0;
    uint denominator_significand = (uint)0;
    int denominator_exponent = (int)0;
    uint quotient = (uint)0;
    uint remainder = (uint)0;
    uint iteration = (uint)0;

    uint _e8 = (numerator_bits & 2147483647u);
    uint _e9 = (denominator_bits & 2147483647u);
    uint _e11 = ((numerator_bits ^ denominator_bits) & 2147483648u);
    bool _e16 = (_e8 == 0u);
    bool _e17 = (_e9 == 0u);
    bool _e19 = (_e8 == 2139095040u);
    bool _e20 = (_e9 == 2139095040u);
    if (((((_e8 > 2139095040u) || (_e9 > 2139095040u)) || (_e16 && _e17)) || (_e19 && _e20))) {
        return 2143289344u;
    }
    if ((_e19 || _e17)) {
        return (_e11 | 2139095040u);
    }
    if ((_e16 || _e20)) {
        return _e11;
    }
    uint _e30 = (_e8 & 8388607u);
    uint _e31 = (_e8 >> 23u);
    numerator_significand = (_e30 | 8388608u);
    numerator_exponent = asint(asuint(int(_e31)) - asuint(int(127)));
    if ((_e31 == 0u)) {
        uint _e41 = ((31u - firstbithigh(_e30)) - 8u);
        numerator_significand = (_e30 << _e41);
        numerator_exponent = asint(asuint(int(-126)) - asuint(int(_e41)));
    }
    uint _e46 = numerator_significand;
    int _e47 = numerator_exponent;
    uint _e52 = (_e9 & 8388607u);
    uint _e53 = (_e9 >> 23u);
    denominator_significand = (_e52 | 8388608u);
    denominator_exponent = asint(asuint(int(_e53)) - asuint(int(127)));
    if ((_e53 == 0u)) {
        uint _e63 = ((31u - firstbithigh(_e52)) - 8u);
        denominator_significand = (_e52 << _e63);
        denominator_exponent = asint(asuint(int(-126)) - asuint(int(_e63)));
    }
    uint _e68 = denominator_significand;
    int _e69 = denominator_exponent;
    bool _e70 = (_e46 < _e68);
    int _e75 = asint(asuint(asint(asuint(_e47) - asuint(_e69))) - asuint(int(_e70)));
    if ((_e75 < int(-150))) {
        return _e11;
    }
    quotient = 1u;
    remainder = ((_e70 ? (_e46 << 1u) : _e46) - _e68);
    iteration = 0u;
    uint2 loop_bound = uint2(4294967295u, 4294967295u);
    bool loop_init = true;
    while(true) {
        if (all(loop_bound == uint2(0u, 0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        if (!loop_init) {
            uint _e94 = iteration;
            iteration = (_e94 + 1u);
        }
        loop_init = false;
        uint _e83 = iteration;
        if ((_e83 >= 23u)) {
            break;
        }
        uint _e85 = remainder;
        uint _e86 = quotient;
        uint _e87 = (_e85 << 1u);
        bool _e88 = (_e87 >= _e68);
        remainder = (_e88 ? (_e87 - _e68) : _e87);
        quotient = ((_e86 << 1u) | (_e88 ? 1u : 0u));
    }
    uint _e96 = quotient;
    if ((_e75 < int(-126))) {
        return (_e11 | (_e96 >> (uint(asint(asuint(int(-126)) - asuint(_e75))) & 31u)));
    }
    if ((_e75 > int(127))) {
        return (_e11 | 2139095039u);
    }
    return (_e11 | ((uint(asint(asuint(_e75) + asuint(int(127)))) << 23u) | (_e96 & 8388607u)));
}

float truncated_quotient(float first, float second)
{
    const uint _e4 = _naga_divide_f32_rz(asuint(first), asuint(second));
    return asfloat(_e4);
}

int _fdiv_rz(bool first_1, bool second_1)
{
    int local_3 = (int)0;

    if (first_1) {
        local_3 = int(7);
    } else {
        local_3 = int(9);
    }
    int _e6 = local_3;
    return _e6;
}

uint _naga_fabsf(uint input_bits)
{
    uint _e2 = (input_bits & 2147483647u);
    return ((_e2 > 2139095040u) ? 2143289344u : _e2);
}

uint _naga_divide_f32_(uint numerator_bits_1, uint denominator_bits_1)
{
    uint numerator_significand_1 = (uint)0;
    int numerator_exponent_1 = (int)0;
    uint denominator_significand_1 = (uint)0;
    int denominator_exponent_1 = (int)0;
    uint quotient_1 = (uint)0;
    uint remainder_1 = (uint)0;
    uint iteration_1 = (uint)0;

    uint _e8 = (numerator_bits_1 & 2147483647u);
    uint _e9 = (denominator_bits_1 & 2147483647u);
    uint _e11 = ((numerator_bits_1 ^ denominator_bits_1) & 2147483648u);
    uint _e12 = (_e11 | 2139095040u);
    bool _e16 = (_e8 == 0u);
    bool _e17 = (_e9 == 0u);
    bool _e19 = (_e8 == 2139095040u);
    bool _e20 = (_e9 == 2139095040u);
    if (((((_e8 > 2139095040u) || (_e9 > 2139095040u)) || (_e16 && _e17)) || (_e19 && _e20))) {
        return 2143289344u;
    }
    if ((_e19 || _e17)) {
        return _e12;
    }
    if ((_e16 || _e20)) {
        return _e11;
    }
    uint _e30 = (_e8 & 8388607u);
    uint _e31 = (_e8 >> 23u);
    numerator_significand_1 = (_e30 | 8388608u);
    numerator_exponent_1 = asint(asuint(int(_e31)) - asuint(int(127)));
    if ((_e31 == 0u)) {
        uint _e41 = ((31u - firstbithigh(_e30)) - 8u);
        numerator_significand_1 = (_e30 << _e41);
        numerator_exponent_1 = asint(asuint(int(-126)) - asuint(int(_e41)));
    }
    uint _e46 = numerator_significand_1;
    int _e47 = numerator_exponent_1;
    uint _e52 = (_e9 & 8388607u);
    uint _e53 = (_e9 >> 23u);
    denominator_significand_1 = (_e52 | 8388608u);
    denominator_exponent_1 = asint(asuint(int(_e53)) - asuint(int(127)));
    if ((_e53 == 0u)) {
        uint _e63 = ((31u - firstbithigh(_e52)) - 8u);
        denominator_significand_1 = (_e52 << _e63);
        denominator_exponent_1 = asint(asuint(int(-126)) - asuint(int(_e63)));
    }
    uint _e68 = denominator_significand_1;
    int _e69 = denominator_exponent_1;
    bool _e70 = (_e46 < _e68);
    int _e75 = asint(asuint(asint(asuint(_e47) - asuint(_e69))) - asuint(int(_e70)));
    if ((_e75 < int(-150))) {
        return _e11;
    }
    quotient_1 = 1u;
    remainder_1 = ((_e70 ? (_e46 << 1u) : _e46) - _e68);
    iteration_1 = 0u;
    uint2 loop_bound_1 = uint2(4294967295u, 4294967295u);
    bool loop_init_1 = true;
    while(true) {
        if (all(loop_bound_1 == uint2(0u, 0u))) { break; }
        loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
        if (!loop_init_1) {
            uint _e94 = iteration_1;
            iteration_1 = (_e94 + 1u);
        }
        loop_init_1 = false;
        uint _e83 = iteration_1;
        if ((_e83 >= 23u)) {
            break;
        }
        uint _e85 = remainder_1;
        uint _e86 = quotient_1;
        uint _e87 = (_e85 << 1u);
        bool _e88 = (_e87 >= _e68);
        remainder_1 = (_e88 ? (_e87 - _e68) : _e87);
        quotient_1 = ((_e86 << 1u) | (_e88 ? 1u : 0u));
    }
    uint _e96 = quotient_1;
    uint _e97 = remainder_1;
    if ((_e75 < int(-126))) {
        uint _e103 = (uint(asint(asuint(int(-126)) - asuint(_e75))) & 31u);
        uint _e104 = (1u << _e103);
        uint _e106 = (_e96 & (_e104 - 1u));
        uint _e107 = (_e104 >> 1u);
        uint _e108 = (_e96 >> _e103);
        return (_e11 | (_e108 + (((_e106 > _e107) || ((_e106 == _e107) && ((_e97 != 0u) || ((_e108 & 1u) != 0u)))) ? 1u : 0u)));
    }
    uint _e120 = (_e97 << 1u);
    uint _e128 = (_e96 + (((_e120 > _e68) || ((_e120 == _e68) && ((_e96 & 1u) != 0u))) ? 1u : 0u));
    uint _e130 = (_e128 >> 24u);
    int _e133 = asint(asuint(_e75) + asuint(int(_e130)));
    if ((_e133 > int(127))) {
        return _e12;
    }
    return (_e11 | ((uint(asint(asuint(_e133) + asuint(int(127)))) << 23u) | ((_e128 >> _e130) & 8388607u)));
}

[numthreads(32, 1, 1)]
void divide_round_zero(uint3 threadIdx : SV_GroupThreadID, uint3 blockIdx : SV_GroupID)
{
    int cursor = (int)0;
    bool local = (bool)0;
    bool local_1 = (bool)0;
    float local_2 = (float)0;

    uint index = (threadIdx.x + (blockIdx.x * 32u));
    if ((index >= 4096u)) {
        return;
    }
    uint base = (4u + (index * 10u));
    uint _e18 = asuint(input.Load(uint((index * 2u))*4));
    float first_2 = asfloat(_e18);
    uint _e26 = asuint(input.Load(uint(((index * 2u) + 1u))*4));
    float second_2 = asfloat(_e26);
    const uint _e30 = _naga_divide_f32_rz(asuint(first_2), asuint(second_2));
    output.Store(base*4, asuint(asuint(asfloat(_e30))));
    const float _e35 = truncated_quotient(first_2, second_2);
    output.Store(uint((base + 1u))*4, asuint(asuint(_e35)));
    cursor = int(0);
    int _e45 = cursor;
    cursor = asint(asuint(_e45) + asuint(int(1)));
    uint _e52 = asuint(input.Load(uint(((index * 2u) + uint(_e45)))*4));
    int _e56 = cursor;
    cursor = asint(asuint(_e56) + asuint(int(1)));
    uint _e63 = asuint(input.Load(uint(((index * 2u) + uint(_e56)))*4));
    const float _e65 = truncated_quotient(asfloat(_e52), asfloat(_e63));
    output.Store(uint((base + 2u))*4, asuint(asuint(_e65)));
    local = false;
    if (false) {
        int _e73 = cursor;
        cursor = asint(asuint(_e73) + asuint(int(1)));
        const uint _e79 = _naga_divide_f32_rz(asuint(float(_e73)), asuint(first_2));
        const uint _e82 = _naga_fabsf(asuint(asfloat(_e79)));
        local = (_e82 != 0u);
    }
    local_1 = true;
    if (true) {
    } else {
        int _e87 = cursor;
        cursor = asint(asuint(_e87) + asuint(int(1)));
        const uint _e93 = _naga_divide_f32_rz(asuint(first_2), asuint(float(_e87)));
        const uint _e96 = _naga_fabsf(asuint(asfloat(_e93)));
        local_1 = (_e96 != 0u);
    }
    int _e99 = cursor;
    output.Store(uint((base + 3u))*4, asuint(uint(_e99)));
    const uint _e111 = _naga_divide_f32_rz(asuint(-(0.0)), asuint(-(0.0)));
    output.Store(uint((base + 4u))*4, asuint(asuint(asfloat(_e111))));
    const uint _e123 = _naga_divide_f32_rz(asuint(-(0.0)), asuint(0.0));
    output.Store(uint((base + 5u))*4, asuint(asuint(asfloat(_e123))));
    const float _e134 = truncated_quotient(float(int(2)), float(3u));
    output.Store(uint((base + 6u))*4, asuint(asuint(_e134)));
    const int _e142 = _fdiv_rz(true, false);
    output.Store(uint((base + 7u))*4, asuint(uint(_e142)));
    if (true) {
        const uint _e151 = _naga_divide_f32_rz(asuint(first_2), asuint(second_2));
        local_2 = asfloat(_e151);
    } else {
        int _e154 = cursor;
        cursor = asint(asuint(_e154) + asuint(int(1)));
        const uint _e160 = _naga_divide_f32_rz(asuint(float(_e154)), asuint(first_2));
        local_2 = asfloat(_e160);
    }
    float _e164 = local_2;
    output.Store(uint((base + 8u))*4, asuint(asuint(_e164)));
    const uint _e172 = _naga_divide_f32_(asuint(first_2), asuint(second_2));
    output.Store(uint((base + 9u))*4, asuint(asuint(asfloat(_e172))));
}
