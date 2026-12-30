ByteAddressBuffer input : register(t0);
RWByteAddressBuffer output : register(u1);

uint _naga_fmul_rz(uint left_bits, uint right_bits)
{
    uint _e8 = (left_bits & 2147483647u);
    uint _e9 = (right_bits & 2147483647u);
    uint _e11 = ((left_bits ^ right_bits) & 2147483648u);
    if (((_e8 > 2139095040u) || (_e9 > 2139095040u))) {
        return 2143289344u;
    }
    bool _e17 = ((_e8 == 2139095040u) || (_e9 == 2139095040u));
    bool _e20 = ((_e8 == 0u) || (_e9 == 0u));
    if ((_e17 && _e20)) {
        return 2143289344u;
    }
    if (_e17) {
        return (_e11 | 2139095040u);
    }
    if (_e20) {
        return _e11;
    }
    uint _e26 = (_e8 >> 23u);
    uint _e27 = (_e9 >> 23u);
    bool _e28 = (_e26 != 0u);
    bool _e29 = (_e27 != 0u);
    uint _e34 = ((_e8 & 8388607u) | (_e28 ? 8388608u : 0u));
    uint _e35 = ((_e9 & 8388607u) | (_e29 ? 8388608u : 0u));
    uint _e38 = (_e34 & 4095u);
    uint _e39 = (_e35 & 4095u);
    uint _e40 = (_e34 >> 12u);
    uint _e41 = (_e35 >> 12u);
    uint _e42 = (_e38 * _e39);
    uint _e47 = (((_e38 * _e41) + (_e40 * _e39)) + (_e42 >> 12u));
    uint _e50 = ((_e40 * _e41) + (_e47 >> 12u));
    uint _e54 = ((_e42 & 4095u) | ((_e47 & 4095u) << 12u));
    int _e64 = int(((_e50 != 0u) ? (55u - (31u - firstbithigh(_e50))) : (31u - (31u - firstbithigh((_e54 | 1u))))));
    int _e69 = asint(asuint(int((_e28 ? _e26 : 1u))) + asuint(int((_e29 ? _e27 : 1u))));
    int _e72 = asint(asuint(asint(asuint(_e64) + asuint(_e69))) - asuint(int(173)));
    int _e79 = asint(asuint(max(asint(asuint(_e64) - asuint(int(23))), asint(asuint(int(151)) - asuint(_e69)))) - asuint(int(3)));
    uint _e103 = (uint(min(max(_e79, int(0)), int(31))) & 31u);
    uint _e131 = (uint(min(max(asint(asuint(_e79) - asuint(int(24))), int(0)), int(31))) & 31u);
    uint _e153 = (((_e79 <= int(0)) ? (((_e50 << 24u) | _e54) << (uint(min(max(asint(asuint(int(0)) - asuint(_e79)), int(0)), int(31))) & 31u)) : ((_e79 < int(24)) ? (((_e50 << (uint(min(max(asint(asuint(int(24)) - asuint(_e79)), int(0)), int(31))) & 31u)) | (_e54 >> _e103)) | uint(((_e54 & ((1u << _e103) - 1u)) != 0u))) : ((_e79 == int(24)) ? (_e50 | uint((_e54 != 0u))) : ((_e79 < int(48)) ? ((_e50 >> _e131) | uint((((_e50 & ((1u << _e131) - 1u)) != 0u) || (_e54 != 0u)))) : uint(((_e50 | _e54) != 0u)))))) >> 3u);
    if ((_e72 >= int(255))) {
        return (_e11 | 2139095039u);
    }
    return (_e11 | ((((_e153 >= 8388608u) ? uint(max(_e72, int(1))) : 0u) << 23u) | (_e153 & 8388607u)));
}

float truncate_product(float first, float second)
{
    const uint _e4 = _naga_fmul_rz(asuint(first), asuint(second));
    return asfloat(_e4);
}

int _fmul_rz(bool first_1, bool second_1)
{
    int local_2 = (int)0;

    if (first_1) {
        local_2 = int(7);
    } else {
        local_2 = int(9);
    }
    int _e6 = local_2;
    return _e6;
}

uint _naga_fabsf(uint input_bits)
{
    uint _e2 = (input_bits & 2147483647u);
    return ((_e2 > 2139095040u) ? 2143289344u : _e2);
}

uint _naga_fmul_rn(uint left_bits_1, uint right_bits_1)
{
    uint _e8 = (left_bits_1 & 2147483647u);
    uint _e9 = (right_bits_1 & 2147483647u);
    uint _e11 = ((left_bits_1 ^ right_bits_1) & 2147483648u);
    if (((_e8 > 2139095040u) || (_e9 > 2139095040u))) {
        return 2143289344u;
    }
    bool _e17 = ((_e8 == 2139095040u) || (_e9 == 2139095040u));
    bool _e20 = ((_e8 == 0u) || (_e9 == 0u));
    if ((_e17 && _e20)) {
        return 2143289344u;
    }
    uint _e22 = (_e11 | 2139095040u);
    if (_e17) {
        return _e22;
    }
    if (_e20) {
        return _e11;
    }
    uint _e26 = (_e8 >> 23u);
    uint _e27 = (_e9 >> 23u);
    bool _e28 = (_e26 != 0u);
    bool _e29 = (_e27 != 0u);
    uint _e34 = ((_e8 & 8388607u) | (_e28 ? 8388608u : 0u));
    uint _e35 = ((_e9 & 8388607u) | (_e29 ? 8388608u : 0u));
    uint _e38 = (_e34 & 4095u);
    uint _e39 = (_e35 & 4095u);
    uint _e40 = (_e34 >> 12u);
    uint _e41 = (_e35 >> 12u);
    uint _e42 = (_e38 * _e39);
    uint _e47 = (((_e38 * _e41) + (_e40 * _e39)) + (_e42 >> 12u));
    uint _e50 = ((_e40 * _e41) + (_e47 >> 12u));
    uint _e54 = ((_e42 & 4095u) | ((_e47 & 4095u) << 12u));
    int _e64 = int(((_e50 != 0u) ? (55u - (31u - firstbithigh(_e50))) : (31u - (31u - firstbithigh((_e54 | 1u))))));
    int _e69 = asint(asuint(int((_e28 ? _e26 : 1u))) + asuint(int((_e29 ? _e27 : 1u))));
    int _e79 = asint(asuint(max(asint(asuint(_e64) - asuint(int(23))), asint(asuint(int(151)) - asuint(_e69)))) - asuint(int(3)));
    uint _e103 = (uint(min(max(_e79, int(0)), int(31))) & 31u);
    uint _e131 = (uint(min(max(asint(asuint(_e79) - asuint(int(24))), int(0)), int(31))) & 31u);
    uint _e151 = ((_e79 <= int(0)) ? (((_e50 << 24u) | _e54) << (uint(min(max(asint(asuint(int(0)) - asuint(_e79)), int(0)), int(31))) & 31u)) : ((_e79 < int(24)) ? (((_e50 << (uint(min(max(asint(asuint(int(24)) - asuint(_e79)), int(0)), int(31))) & 31u)) | (_e54 >> _e103)) | uint(((_e54 & ((1u << _e103) - 1u)) != 0u))) : ((_e79 == int(24)) ? (_e50 | uint((_e54 != 0u))) : ((_e79 < int(48)) ? ((_e50 >> _e131) | uint((((_e50 & ((1u << _e131) - 1u)) != 0u) || (_e54 != 0u)))) : uint(((_e50 | _e54) != 0u))))));
    uint _e155 = (_e151 & 7u);
    uint _e156 = (_e151 >> 3u);
    uint _e164 = (_e156 + uint(((_e155 > 4u) || ((_e155 == 4u) && ((_e156 & 1u) != 0u)))));
    bool _e166 = (_e164 >= 16777216u);
    uint _e168 = (_e166 ? (_e164 >> 1u) : _e164);
    int _e170 = asint(asuint(asint(asuint(asint(asuint(_e64) + asuint(_e69))) - asuint(int(173)))) + asuint(int(_e166)));
    if ((_e170 >= int(255))) {
        return _e22;
    }
    return (_e11 | ((((_e168 >= 8388608u) ? uint(max(_e170, int(1))) : 0u) << 23u) | (_e168 & 8388607u)));
}

uint _naga_fmul_rd(uint left_bits_2, uint right_bits_2)
{
    uint _e8 = (left_bits_2 & 2147483647u);
    uint _e9 = (right_bits_2 & 2147483647u);
    uint _e11 = ((left_bits_2 ^ right_bits_2) & 2147483648u);
    if (((_e8 > 2139095040u) || (_e9 > 2139095040u))) {
        return 2143289344u;
    }
    bool _e17 = ((_e8 == 2139095040u) || (_e9 == 2139095040u));
    bool _e20 = ((_e8 == 0u) || (_e9 == 0u));
    if ((_e17 && _e20)) {
        return 2143289344u;
    }
    uint _e22 = (_e11 | 2139095040u);
    if (_e17) {
        return _e22;
    }
    if (_e20) {
        return _e11;
    }
    uint _e26 = (_e8 >> 23u);
    uint _e27 = (_e9 >> 23u);
    bool _e28 = (_e26 != 0u);
    bool _e29 = (_e27 != 0u);
    uint _e34 = ((_e8 & 8388607u) | (_e28 ? 8388608u : 0u));
    uint _e35 = ((_e9 & 8388607u) | (_e29 ? 8388608u : 0u));
    uint _e38 = (_e34 & 4095u);
    uint _e39 = (_e35 & 4095u);
    uint _e40 = (_e34 >> 12u);
    uint _e41 = (_e35 >> 12u);
    uint _e42 = (_e38 * _e39);
    uint _e47 = (((_e38 * _e41) + (_e40 * _e39)) + (_e42 >> 12u));
    uint _e50 = ((_e40 * _e41) + (_e47 >> 12u));
    uint _e54 = ((_e42 & 4095u) | ((_e47 & 4095u) << 12u));
    int _e64 = int(((_e50 != 0u) ? (55u - (31u - firstbithigh(_e50))) : (31u - (31u - firstbithigh((_e54 | 1u))))));
    int _e69 = asint(asuint(int((_e28 ? _e26 : 1u))) + asuint(int((_e29 ? _e27 : 1u))));
    int _e79 = asint(asuint(max(asint(asuint(_e64) - asuint(int(23))), asint(asuint(int(151)) - asuint(_e69)))) - asuint(int(3)));
    uint _e103 = (uint(min(max(_e79, int(0)), int(31))) & 31u);
    uint _e131 = (uint(min(max(asint(asuint(_e79) - asuint(int(24))), int(0)), int(31))) & 31u);
    uint _e151 = ((_e79 <= int(0)) ? (((_e50 << 24u) | _e54) << (uint(min(max(asint(asuint(int(0)) - asuint(_e79)), int(0)), int(31))) & 31u)) : ((_e79 < int(24)) ? (((_e50 << (uint(min(max(asint(asuint(int(24)) - asuint(_e79)), int(0)), int(31))) & 31u)) | (_e54 >> _e103)) | uint(((_e54 & ((1u << _e103) - 1u)) != 0u))) : ((_e79 == int(24)) ? (_e50 | uint((_e54 != 0u))) : ((_e79 < int(48)) ? ((_e50 >> _e131) | uint((((_e50 & ((1u << _e131) - 1u)) != 0u) || (_e54 != 0u)))) : uint(((_e50 | _e54) != 0u))))));
    bool _e152 = (_e11 != 0u);
    uint _e160 = ((_e151 >> 3u) + uint((_e152 && ((_e151 & 7u) > 0u))));
    bool _e162 = (_e160 >= 16777216u);
    uint _e164 = (_e162 ? (_e160 >> 1u) : _e160);
    int _e166 = asint(asuint(asint(asuint(asint(asuint(_e64) + asuint(_e69))) - asuint(int(173)))) + asuint(int(_e162)));
    if ((_e166 >= int(255))) {
        return (_e152 ? _e22 : (_e11 | 2139095039u));
    }
    return (_e11 | ((((_e164 >= 8388608u) ? uint(max(_e166, int(1))) : 0u) << 23u) | (_e164 & 8388607u)));
}

uint _naga_fmul_ru(uint left_bits_3, uint right_bits_3)
{
    uint _e8 = (left_bits_3 & 2147483647u);
    uint _e9 = (right_bits_3 & 2147483647u);
    uint _e11 = ((left_bits_3 ^ right_bits_3) & 2147483648u);
    if (((_e8 > 2139095040u) || (_e9 > 2139095040u))) {
        return 2143289344u;
    }
    bool _e17 = ((_e8 == 2139095040u) || (_e9 == 2139095040u));
    bool _e20 = ((_e8 == 0u) || (_e9 == 0u));
    if ((_e17 && _e20)) {
        return 2143289344u;
    }
    uint _e22 = (_e11 | 2139095040u);
    if (_e17) {
        return _e22;
    }
    if (_e20) {
        return _e11;
    }
    uint _e26 = (_e8 >> 23u);
    uint _e27 = (_e9 >> 23u);
    bool _e28 = (_e26 != 0u);
    bool _e29 = (_e27 != 0u);
    uint _e34 = ((_e8 & 8388607u) | (_e28 ? 8388608u : 0u));
    uint _e35 = ((_e9 & 8388607u) | (_e29 ? 8388608u : 0u));
    uint _e38 = (_e34 & 4095u);
    uint _e39 = (_e35 & 4095u);
    uint _e40 = (_e34 >> 12u);
    uint _e41 = (_e35 >> 12u);
    uint _e42 = (_e38 * _e39);
    uint _e47 = (((_e38 * _e41) + (_e40 * _e39)) + (_e42 >> 12u));
    uint _e50 = ((_e40 * _e41) + (_e47 >> 12u));
    uint _e54 = ((_e42 & 4095u) | ((_e47 & 4095u) << 12u));
    int _e64 = int(((_e50 != 0u) ? (55u - (31u - firstbithigh(_e50))) : (31u - (31u - firstbithigh((_e54 | 1u))))));
    int _e69 = asint(asuint(int((_e28 ? _e26 : 1u))) + asuint(int((_e29 ? _e27 : 1u))));
    int _e79 = asint(asuint(max(asint(asuint(_e64) - asuint(int(23))), asint(asuint(int(151)) - asuint(_e69)))) - asuint(int(3)));
    uint _e103 = (uint(min(max(_e79, int(0)), int(31))) & 31u);
    uint _e131 = (uint(min(max(asint(asuint(_e79) - asuint(int(24))), int(0)), int(31))) & 31u);
    uint _e151 = ((_e79 <= int(0)) ? (((_e50 << 24u) | _e54) << (uint(min(max(asint(asuint(int(0)) - asuint(_e79)), int(0)), int(31))) & 31u)) : ((_e79 < int(24)) ? (((_e50 << (uint(min(max(asint(asuint(int(24)) - asuint(_e79)), int(0)), int(31))) & 31u)) | (_e54 >> _e103)) | uint(((_e54 & ((1u << _e103) - 1u)) != 0u))) : ((_e79 == int(24)) ? (_e50 | uint((_e54 != 0u))) : ((_e79 < int(48)) ? ((_e50 >> _e131) | uint((((_e50 & ((1u << _e131) - 1u)) != 0u) || (_e54 != 0u)))) : uint(((_e50 | _e54) != 0u))))));
    bool _e152 = (_e11 == 0u);
    uint _e160 = ((_e151 >> 3u) + uint((_e152 && ((_e151 & 7u) > 0u))));
    bool _e162 = (_e160 >= 16777216u);
    uint _e164 = (_e162 ? (_e160 >> 1u) : _e160);
    int _e166 = asint(asuint(asint(asuint(asint(asuint(_e64) + asuint(_e69))) - asuint(int(173)))) + asuint(int(_e162)));
    if ((_e166 >= int(255))) {
        return (_e152 ? _e22 : (_e11 | 2139095039u));
    }
    return (_e11 | ((((_e164 >= 8388608u) ? uint(max(_e166, int(1))) : 0u) << 23u) | (_e164 & 8388607u)));
}

float2 ZeroValuefloat2() {
    return (float2)0;
}

[numthreads(32, 1, 1)]
void multiply_round_zero(uint3 threadIdx : SV_GroupThreadID, uint3 blockIdx : SV_GroupID)
{
    int cursor = (int)0;
    bool local = (bool)0;
    bool local_1 = (bool)0;
    int directed_cursor = (int)0;
    float2 pair_first = (float2)0;
    float2 pair_second = (float2)0;
    float2 pair_rn = (float2)0;
    float2 pair_rz = (float2)0;
    float2 pair_rd = (float2)0;
    float2 pair_ru = (float2)0;
    float2 value = (float2)0;
    float2 value_1 = (float2)0;
    float2 value_2 = (float2)0;
    float2 value_3 = (float2)0;
    float2 value_4 = (float2)0;
    float2 value_5 = (float2)0;
    float2 value_6 = (float2)0;
    float2 value_7 = (float2)0;

    uint index = (threadIdx.x + (blockIdx.x * 32u));
    if ((index >= 4096u)) {
        return;
    }
    uint base = (4u + (index * 26u));
    uint _e18 = asuint(input.Load(uint((index * 2u))*4));
    float first_2 = asfloat(_e18);
    uint _e26 = asuint(input.Load(uint(((index * 2u) + 1u))*4));
    float second_2 = asfloat(_e26);
    const uint _e30 = _naga_fmul_rz(asuint(first_2), asuint(second_2));
    output.Store(base*4, asuint(asuint(asfloat(_e30))));
    const float _e35 = truncate_product(first_2, second_2);
    output.Store(uint((base + 1u))*4, asuint(asuint(_e35)));
    cursor = int(0);
    int _e45 = cursor;
    cursor = asint(asuint(_e45) + asuint(int(1)));
    uint _e52 = asuint(input.Load(uint(((index * 2u) + uint(_e45)))*4));
    int _e56 = cursor;
    cursor = asint(asuint(_e56) + asuint(int(1)));
    uint _e63 = asuint(input.Load(uint(((index * 2u) + uint(_e56)))*4));
    const float _e65 = truncate_product(asfloat(_e52), asfloat(_e63));
    output.Store(uint((base + 2u))*4, asuint(asuint(_e65)));
    local = false;
    if (false) {
        int _e73 = cursor;
        cursor = asint(asuint(_e73) + asuint(int(1)));
        const uint _e79 = _naga_fmul_rz(asuint(float(_e73)), asuint(first_2));
        const uint _e82 = _naga_fabsf(asuint(asfloat(_e79)));
        local = (_e82 != 0u);
    }
    local_1 = true;
    if (true) {
    } else {
        int _e87 = cursor;
        cursor = asint(asuint(_e87) + asuint(int(1)));
        const uint _e93 = _naga_fmul_rz(asuint(first_2), asuint(float(_e87)));
        const uint _e96 = _naga_fabsf(asuint(asfloat(_e93)));
        local_1 = (_e96 != 0u);
    }
    int _e99 = cursor;
    output.Store(uint((base + 3u))*4, asuint(uint(_e99)));
    const uint _e111 = _naga_fmul_rz(asuint(-(0.0)), asuint(-(0.0)));
    output.Store(uint((base + 4u))*4, asuint(asuint(asfloat(_e111))));
    const uint _e123 = _naga_fmul_rz(asuint(-(0.0)), asuint(0.0));
    output.Store(uint((base + 5u))*4, asuint(asuint(asfloat(_e123))));
    const float _e134 = truncate_product(float(int(2)), float(3u));
    output.Store(uint((base + 6u))*4, asuint(asuint(_e134)));
    const int _e142 = _fmul_rz(true, false);
    output.Store(uint((base + 7u))*4, asuint(uint(_e142)));
    const uint _e150 = _naga_fmul_rz(asuint(second_2), asuint(first_2));
    output.Store(uint((base + 8u))*4, asuint(asuint(asfloat(_e150))));
    const uint _e159 = _naga_fmul_rn(asuint(first_2), asuint(second_2));
    output.Store(uint((base + 9u))*4, asuint(asuint(asfloat(_e159))));
    directed_cursor = int(0);
    int _e170 = directed_cursor;
    directed_cursor = asint(asuint(_e170) + asuint(int(1)));
    uint _e177 = asuint(input.Load(uint(((index * 2u) + uint(_e170)))*4));
    int _e181 = directed_cursor;
    directed_cursor = asint(asuint(_e181) + asuint(int(1)));
    uint _e188 = asuint(input.Load(uint(((index * 2u) + uint(_e181)))*4));
    const uint _e192 = _naga_fmul_rd(asuint(asfloat(_e177)), asuint(asfloat(_e188)));
    output.Store(uint((base + 10u))*4, asuint(asuint(asfloat(_e192))));
    int _e199 = directed_cursor;
    output.Store(uint((base + 11u))*4, asuint(uint(_e199)));
    directed_cursor = int(0);
    int _e208 = directed_cursor;
    directed_cursor = asint(asuint(_e208) + asuint(int(1)));
    uint _e215 = asuint(input.Load(uint(((index * 2u) + uint(_e208)))*4));
    int _e219 = directed_cursor;
    directed_cursor = asint(asuint(_e219) + asuint(int(1)));
    uint _e226 = asuint(input.Load(uint(((index * 2u) + uint(_e219)))*4));
    const uint _e230 = _naga_fmul_ru(asuint(asfloat(_e215)), asuint(asfloat(_e226)));
    output.Store(uint((base + 12u))*4, asuint(asuint(asfloat(_e230))));
    int _e237 = directed_cursor;
    output.Store(uint((base + 13u))*4, asuint(uint(_e237)));
    uint other = (index ^ 1u);
    uint _e249 = asuint(input.Load(uint((other * 2u))*4));
    pair_first = float2(first_2, asfloat(_e249));
    uint _e259 = asuint(input.Load(uint(((other * 2u) + 1u))*4));
    pair_second = float2(second_2, asfloat(_e259));
    directed_cursor = int(0);
    float2 _e264 = pair_first;
    value = ZeroValuefloat2();
    value = _e264;
    int _e268 = directed_cursor;
    directed_cursor = asint(asuint(_e268) + asuint(int(1)));
    float2 _e271 = value;
    float2 _e272 = pair_second;
    value_1 = ZeroValuefloat2();
    value_1 = _e272;
    int _e276 = directed_cursor;
    directed_cursor = asint(asuint(_e276) + asuint(int(1)));
    float2 _e279 = value_1;
    const uint _e284 = _naga_fmul_rn(asuint(_e271.x), asuint(_e279.x));
    const uint _e290 = _naga_fmul_rn(asuint(_e271.y), asuint(_e279.y));
    pair_rn = float2(asfloat(_e284), asfloat(_e290));
    float _e295 = pair_rn.x;
    output.Store(uint((base + 14u))*4, asuint(asuint(_e295)));
    float _e302 = pair_rn.y;
    output.Store(uint((base + 15u))*4, asuint(asuint(_e302)));
    int _e308 = directed_cursor;
    output.Store(uint((base + 16u))*4, asuint(uint(_e308)));
    directed_cursor = int(0);
    float2 _e315 = pair_first;
    value_2 = ZeroValuefloat2();
    value_2 = _e315;
    int _e319 = directed_cursor;
    directed_cursor = asint(asuint(_e319) + asuint(int(1)));
    float2 _e322 = value_2;
    float2 _e323 = pair_second;
    value_3 = ZeroValuefloat2();
    value_3 = _e323;
    int _e327 = directed_cursor;
    directed_cursor = asint(asuint(_e327) + asuint(int(1)));
    float2 _e330 = value_3;
    const uint _e335 = _naga_fmul_rz(asuint(_e322.x), asuint(_e330.x));
    const uint _e341 = _naga_fmul_rz(asuint(_e322.y), asuint(_e330.y));
    pair_rz = float2(asfloat(_e335), asfloat(_e341));
    float _e346 = pair_rz.x;
    output.Store(uint((base + 17u))*4, asuint(asuint(_e346)));
    float _e353 = pair_rz.y;
    output.Store(uint((base + 18u))*4, asuint(asuint(_e353)));
    int _e359 = directed_cursor;
    output.Store(uint((base + 19u))*4, asuint(uint(_e359)));
    directed_cursor = int(0);
    float2 _e366 = pair_first;
    value_4 = ZeroValuefloat2();
    value_4 = _e366;
    int _e370 = directed_cursor;
    directed_cursor = asint(asuint(_e370) + asuint(int(1)));
    float2 _e373 = value_4;
    float2 _e374 = pair_second;
    value_5 = ZeroValuefloat2();
    value_5 = _e374;
    int _e378 = directed_cursor;
    directed_cursor = asint(asuint(_e378) + asuint(int(1)));
    float2 _e381 = value_5;
    const uint _e386 = _naga_fmul_rd(asuint(_e373.x), asuint(_e381.x));
    const uint _e392 = _naga_fmul_rd(asuint(_e373.y), asuint(_e381.y));
    pair_rd = float2(asfloat(_e386), asfloat(_e392));
    float _e397 = pair_rd.x;
    output.Store(uint((base + 20u))*4, asuint(asuint(_e397)));
    float _e404 = pair_rd.y;
    output.Store(uint((base + 21u))*4, asuint(asuint(_e404)));
    int _e410 = directed_cursor;
    output.Store(uint((base + 22u))*4, asuint(uint(_e410)));
    directed_cursor = int(0);
    float2 _e417 = pair_first;
    value_6 = ZeroValuefloat2();
    value_6 = _e417;
    int _e421 = directed_cursor;
    directed_cursor = asint(asuint(_e421) + asuint(int(1)));
    float2 _e424 = value_6;
    float2 _e425 = pair_second;
    value_7 = ZeroValuefloat2();
    value_7 = _e425;
    int _e429 = directed_cursor;
    directed_cursor = asint(asuint(_e429) + asuint(int(1)));
    float2 _e432 = value_7;
    const uint _e437 = _naga_fmul_ru(asuint(_e424.x), asuint(_e432.x));
    const uint _e443 = _naga_fmul_ru(asuint(_e424.y), asuint(_e432.y));
    pair_ru = float2(asfloat(_e437), asfloat(_e443));
    float _e448 = pair_ru.x;
    output.Store(uint((base + 23u))*4, asuint(asuint(_e448)));
    float _e455 = pair_ru.y;
    output.Store(uint((base + 24u))*4, asuint(asuint(_e455)));
    int _e461 = directed_cursor;
    output.Store(uint((base + 25u))*4, asuint(uint(_e461)));
}
