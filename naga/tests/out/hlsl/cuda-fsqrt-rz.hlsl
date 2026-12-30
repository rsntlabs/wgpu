ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);

uint _naga_sqrtf_rz(uint input_bits)
{
    uint significand = (uint)0;
    uint adjusted_exponent = (uint)0;
    uint upper_word = (uint)0;
    uint lower_word = (uint)0;
    uint root = (uint)0;
    uint remainder = (uint)0;
    uint iteration = (uint)0;

    uint _e5 = (input_bits & 2147483647u);
    if (((_e5 == 0u) || (input_bits == 2139095040u))) {
        return input_bits;
    }
    if ((((input_bits & 2147483648u) != 0u) || (_e5 > 2139095040u))) {
        return 2143289344u;
    }
    uint _e19 = (input_bits & 8388607u);
    uint _e20 = (_e5 >> 23u);
    significand = (_e19 | 8388608u);
    adjusted_exponent = (_e20 + 127u);
    if ((_e20 == 0u)) {
        uint _e28 = ((31u - firstbithigh(_e19)) - 8u);
        significand = (_e19 << _e28);
        adjusted_exponent = (128u - _e28);
    }
    uint _e32 = significand;
    uint _e33 = adjusted_exponent;
    uint _e34 = (_e33 & 1u);
    upper_word = (_e32 >> (9u - _e34));
    lower_word = (_e32 << (23u + _e34));
    root = 0u;
    remainder = 0u;
    iteration = 0u;
    uint2 loop_bound = uint2(4294967295u, 4294967295u);
    bool loop_init = true;
    while(true) {
        if (all(loop_bound == uint2(0u, 0u))) { break; }
        loop_bound -= uint2(loop_bound.y == 0u, 1u);
        if (!loop_init) {
            uint _e72 = iteration;
            iteration = (_e72 + 1u);
        }
        loop_init = false;
        uint _e50 = iteration;
        if ((_e50 >= 24u)) {
            break;
        }
        uint _e52 = upper_word;
        uint _e53 = lower_word;
        uint _e54 = root;
        uint _e55 = remainder;
        uint _e63 = ((_e55 << 2u) | (_e52 >> 14u));
        uint _e65 = ((_e54 << 2u) | 1u);
        bool _e66 = (_e63 >= _e65);
        uint _e69 = (_e54 << 1u);
        upper_word = (((_e52 << 2u) | (_e53 >> 30u)) & 65535u);
        lower_word = (_e53 << 2u);
        remainder = (_e66 ? (_e63 - _e65) : _e63);
        root = (_e66 ? (_e69 | 1u) : _e69);
    }
    uint _e74 = root;
    return (((_e33 >> 1u) << 23u) | (_e74 & 8388607u));
}

float truncated_sqrt(float value)
{
    const uint _e2 = _naga_sqrtf_rz(asuint(value));
    return asfloat(_e2);
}

int _fsqrt_rz(bool value_1)
{
    int local_4 = (int)0;

    if (value_1) {
        local_4 = int(7);
    } else {
        local_4 = int(9);
    }
    int _e6 = local_4;
    return _e6;
}

uint _naga_fabsf(uint input_bits_1)
{
    uint _e2 = (input_bits_1 & 2147483647u);
    return ((_e2 > 2139095040u) ? 2143289344u : _e2);
}

uint _naga_sqrtf(uint input_bits_2)
{
    uint significand_1 = (uint)0;
    uint adjusted_exponent_1 = (uint)0;
    uint upper_word_1 = (uint)0;
    uint lower_word_1 = (uint)0;
    uint root_1 = (uint)0;
    uint remainder_1 = (uint)0;
    uint iteration_1 = (uint)0;

    uint _e5 = (input_bits_2 & 2147483647u);
    if (((_e5 == 0u) || (input_bits_2 == 2139095040u))) {
        return input_bits_2;
    }
    if ((((input_bits_2 & 2147483648u) != 0u) || (_e5 > 2139095040u))) {
        return 2143289344u;
    }
    uint _e19 = (input_bits_2 & 8388607u);
    uint _e20 = (_e5 >> 23u);
    significand_1 = (_e19 | 8388608u);
    adjusted_exponent_1 = (_e20 + 127u);
    if ((_e20 == 0u)) {
        uint _e28 = ((31u - firstbithigh(_e19)) - 8u);
        significand_1 = (_e19 << _e28);
        adjusted_exponent_1 = (128u - _e28);
    }
    uint _e32 = significand_1;
    uint _e33 = adjusted_exponent_1;
    uint _e34 = (_e33 & 1u);
    upper_word_1 = (_e32 >> (9u - _e34));
    lower_word_1 = (_e32 << (23u + _e34));
    root_1 = 0u;
    remainder_1 = 0u;
    iteration_1 = 0u;
    uint2 loop_bound_1 = uint2(4294967295u, 4294967295u);
    bool loop_init_1 = true;
    while(true) {
        if (all(loop_bound_1 == uint2(0u, 0u))) { break; }
        loop_bound_1 -= uint2(loop_bound_1.y == 0u, 1u);
        if (!loop_init_1) {
            uint _e72 = iteration_1;
            iteration_1 = (_e72 + 1u);
        }
        loop_init_1 = false;
        uint _e50 = iteration_1;
        if ((_e50 >= 24u)) {
            break;
        }
        uint _e52 = upper_word_1;
        uint _e53 = lower_word_1;
        uint _e54 = root_1;
        uint _e55 = remainder_1;
        uint _e63 = ((_e55 << 2u) | (_e52 >> 14u));
        uint _e65 = ((_e54 << 2u) | 1u);
        bool _e66 = (_e63 >= _e65);
        uint _e69 = (_e54 << 1u);
        upper_word_1 = (((_e52 << 2u) | (_e53 >> 30u)) & 65535u);
        lower_word_1 = (_e53 << 2u);
        remainder_1 = (_e66 ? (_e63 - _e65) : _e63);
        root_1 = (_e66 ? (_e69 | 1u) : _e69);
    }
    uint _e74 = root_1;
    uint _e75 = remainder_1;
    return (((_e33 >> 1u) << 23u) | (((_e75 > _e74) ? (_e74 + 1u) : _e74) & 8388607u));
}

uint _naga_sqrtf_ru(uint input_bits_3)
{
    uint significand_2 = (uint)0;
    uint adjusted_exponent_2 = (uint)0;
    uint upper_word_2 = (uint)0;
    uint lower_word_2 = (uint)0;
    uint root_2 = (uint)0;
    uint remainder_2 = (uint)0;
    uint iteration_2 = (uint)0;

    uint _e5 = (input_bits_3 & 2147483647u);
    if (((_e5 == 0u) || (input_bits_3 == 2139095040u))) {
        return input_bits_3;
    }
    if ((((input_bits_3 & 2147483648u) != 0u) || (_e5 > 2139095040u))) {
        return 2143289344u;
    }
    uint _e19 = (input_bits_3 & 8388607u);
    uint _e20 = (_e5 >> 23u);
    significand_2 = (_e19 | 8388608u);
    adjusted_exponent_2 = (_e20 + 127u);
    if ((_e20 == 0u)) {
        uint _e28 = ((31u - firstbithigh(_e19)) - 8u);
        significand_2 = (_e19 << _e28);
        adjusted_exponent_2 = (128u - _e28);
    }
    uint _e32 = significand_2;
    uint _e33 = adjusted_exponent_2;
    uint _e34 = (_e33 & 1u);
    upper_word_2 = (_e32 >> (9u - _e34));
    lower_word_2 = (_e32 << (23u + _e34));
    root_2 = 0u;
    remainder_2 = 0u;
    iteration_2 = 0u;
    uint2 loop_bound_2 = uint2(4294967295u, 4294967295u);
    bool loop_init_2 = true;
    while(true) {
        if (all(loop_bound_2 == uint2(0u, 0u))) { break; }
        loop_bound_2 -= uint2(loop_bound_2.y == 0u, 1u);
        if (!loop_init_2) {
            uint _e72 = iteration_2;
            iteration_2 = (_e72 + 1u);
        }
        loop_init_2 = false;
        uint _e50 = iteration_2;
        if ((_e50 >= 24u)) {
            break;
        }
        uint _e52 = upper_word_2;
        uint _e53 = lower_word_2;
        uint _e54 = root_2;
        uint _e55 = remainder_2;
        uint _e63 = ((_e55 << 2u) | (_e52 >> 14u));
        uint _e65 = ((_e54 << 2u) | 1u);
        bool _e66 = (_e63 >= _e65);
        uint _e69 = (_e54 << 1u);
        upper_word_2 = (((_e52 << 2u) | (_e53 >> 30u)) & 65535u);
        lower_word_2 = (_e53 << 2u);
        remainder_2 = (_e66 ? (_e63 - _e65) : _e63);
        root_2 = (_e66 ? (_e69 | 1u) : _e69);
    }
    uint _e74 = root_2;
    uint _e75 = remainder_2;
    uint _e78 = ((_e75 > 0u) ? (_e74 + 1u) : _e74);
    return ((((_e33 >> 1u) + (_e78 >> 24u)) << 23u) | (_e78 & 8388607u));
}

[numthreads(32, 1, 1)]
void sqrt_round_zero(uint3 threadIdx : SV_GroupThreadID, uint3 blockIdx : SV_GroupID)
{
    int cursor = (int)0;
    bool local = (bool)0;
    bool local_1 = (bool)0;
    uint local_2 = (uint)0;
    float local_3 = (float)0;
    int directed_cursor = (int)0;

    uint index = (threadIdx.x + (blockIdx.x * 32u));
    if ((index >= 4096u)) {
        return;
    }
    uint base = (4u + (index * 14u));
    uint _e15 = asuint(input.Load(index*4));
    float value_2 = asfloat(_e15);
    const uint _e18 = _naga_sqrtf_rz(asuint(value_2));
    output.Store(base*4, asuint(asuint(asfloat(_e18))));
    const float _e23 = truncated_sqrt(value_2);
    output.Store(uint((base + 1u))*4, asuint(asuint(_e23)));
    cursor = int(0);
    int _e31 = cursor;
    cursor = asint(asuint(_e31) + asuint(int(1)));
    uint _e38 = asuint(input.Load(uint((index + uint(_e31)))*4));
    const float _e40 = truncated_sqrt(asfloat(_e38));
    output.Store(uint((base + 2u))*4, asuint(asuint(_e40)));
    local = false;
    if (false) {
        int _e48 = cursor;
        cursor = asint(asuint(_e48) + asuint(int(1)));
        const uint _e53 = _naga_sqrtf_rz(asuint(float(_e48)));
        const uint _e56 = _naga_fabsf(asuint(asfloat(_e53)));
        local = (_e56 != 0u);
    }
    local_1 = true;
    if (true) {
    } else {
        int _e61 = cursor;
        cursor = asint(asuint(_e61) + asuint(int(1)));
        const uint _e66 = _naga_sqrtf_rz(asuint(float(_e61)));
        const uint _e69 = _naga_fabsf(asuint(asfloat(_e66)));
        local_1 = (_e69 != 0u);
    }
    int _e72 = cursor;
    output.Store(uint((base + 3u))*4, asuint(uint(_e72)));
    const uint _e81 = _naga_sqrtf_rz(asuint(-(0.0)));
    output.Store(uint((base + 4u))*4, asuint(asuint(asfloat(_e81))));
    local_2 = 2139095040u;
    uint _e90 = local_2;
    const uint _e93 = _naga_sqrtf_rz(asuint(asfloat(_e90)));
    output.Store(uint((base + 5u))*4, asuint(asuint(asfloat(_e93))));
    const float _e102 = truncated_sqrt(float(4u));
    output.Store(uint((base + 6u))*4, asuint(asuint(_e102)));
    const int _e109 = _fsqrt_rz(true);
    output.Store(uint((base + 7u))*4, asuint(uint(_e109)));
    if (true) {
        const uint _e117 = _naga_sqrtf_rz(asuint(value_2));
        local_3 = asfloat(_e117);
    } else {
        int _e120 = cursor;
        cursor = asint(asuint(_e120) + asuint(int(1)));
        const uint _e125 = _naga_sqrtf_rz(asuint(float(_e120)));
        local_3 = asfloat(_e125);
    }
    float _e129 = local_3;
    output.Store(uint((base + 8u))*4, asuint(asuint(_e129)));
    const uint _e136 = _naga_sqrtf(asuint(value_2));
    output.Store(uint((base + 9u))*4, asuint(asuint(asfloat(_e136))));
    directed_cursor = int(0);
    int _e145 = directed_cursor;
    directed_cursor = asint(asuint(_e145) + asuint(int(1)));
    uint _e152 = asuint(input.Load(uint((index + uint(_e145)))*4));
    const uint _e155 = _naga_sqrtf_rz(asuint(asfloat(_e152)));
    output.Store(uint((base + 10u))*4, asuint(asuint(asfloat(_e155))));
    int _e162 = directed_cursor;
    output.Store(uint((base + 11u))*4, asuint(uint(_e162)));
    directed_cursor = int(0);
    int _e169 = directed_cursor;
    directed_cursor = asint(asuint(_e169) + asuint(int(1)));
    uint _e176 = asuint(input.Load(uint((index + uint(_e169)))*4));
    const uint _e179 = _naga_sqrtf_ru(asuint(asfloat(_e176)));
    output.Store(uint((base + 12u))*4, asuint(asuint(asfloat(_e179))));
    int _e186 = directed_cursor;
    output.Store(uint((base + 13u))*4, asuint(uint(_e186)));
}
